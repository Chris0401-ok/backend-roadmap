"""Week 4 交付物：学生管理小系统（MySQL + pymysql）

菜单：1 查全部  2 添加  3 修改  4 删除  5 按专业查  6 按成绩查  0 退出
数据库密码从环境变量 MYSQL_PASSWORD 读取，不写死在代码里。
"""

import os
import pymysql

password = os.environ.get("MYSQL_PASSWORD", "")


# ---------- 连接与错误处理 ----------
def get_conn():
    """建立并返回一个 MySQL 连接；连接参数集中在函数内，改配置只改这一处。"""
    return pymysql.connect(
        host="localhost",
        port=3306,
        user="root",
        password=password,
        database="study_db",
        charset="utf8mb4",
    )


def friendly_db_error(err):
    """把 pymysql 的英文报错翻译成可读提示，返回一句中文。"""
    code = err.args[0] if err.args else None
    hints = {
        1045: "用户名或密码错误（检查环境变量 MYSQL_PASSWORD）",
        1049: "数据库 study_db 不存在（先执行建库建表 SQL）",
        1146: "表 students 不存在（先执行建表 SQL）",
        2003: "连不上 MySQL 服务（确认 MySQL 已启动、端口 3306 可用）",
        1062: "数据重复（违反唯一约束）",
    }
    return hints.get(code, f"数据库出错（错误码 {code}）：{err}")


# ---------- 公共：打印学生表格 ----------
def print_students(rows):
    """把查询结果按表格打印；rows 为字典列表，空列表时给出提示。"""
    if not rows:
        print("（没有符合条件的记录）")
        return

    print(f"\n共 {len(rows)} 条：")
    print(f"{'id':>3} | {'姓名':<6} | {'年龄':>3} | {'专业':<8} | {'成绩':>6}")
    print("-" * 45)
    for r in rows:
        print(f"{r['id']:>3} | {r['name']:<6} | {r['age']:>3} | {r['major']:<8} | {r['score']:>6}")


# ---------- 1. 查全部 ----------
def list_students():
    """查询并打印全部学生，按 id 升序。"""
    conn = get_conn()
    try:
        with conn.cursor(pymysql.cursors.DictCursor) as cursor:
            cursor.execute("SELECT id, name, age, major, score FROM students ORDER BY id")
            rows = cursor.fetchall()
        print_students(rows)
    finally:
        conn.close()


# ---------- 2. 添加 ----------
def add_student():
    """从键盘读取学生信息并插入数据库；任何一项非法都直接返回，不写数据。"""
    name = input("姓名: ").strip()
    if not name:
        print("姓名不能为空")
        return

    age = input_int("年龄: ", 1, 120)
    if age is None:
        return

    major = input("专业: ").strip() or "未填写"

    score = input_float("成绩: ", 0, 100)
    if score is None:
        return

    conn = get_conn()
    try:
        with conn.cursor() as cursor:
            cursor.execute(
                "INSERT INTO students (name, age, major, score) VALUES (%s, %s, %s, %s)",
                (name, age, major, score),
            )
            conn.commit()
            print(f"添加成功，新 id = {cursor.lastrowid}")
    finally:
        conn.close()


# ---------- 3. 修改 ----------
def update_student():
    """按 id 修改学生：先确认记录存在，再只更新用户填写了的字段。"""
    student_id = input_int("要修改的学生 id: ", 1)
    if student_id is None:
        return

    conn = get_conn()
    try:
        with conn.cursor(pymysql.cursors.DictCursor) as cursor:
            cursor.execute("SELECT * FROM students WHERE id = %s", (student_id,))
            student = cursor.fetchone()

        if not student:
            print(f"id = {student_id} 不存在")
            return

        print(f"当前：{student['name']} | {student['age']} | {student['major']} | {student['score']}")

        new_score = input_float("新成绩（回车跳过）: ", 0, 100, allow_empty=True)
        new_major = input("新专业（回车跳过）: ").strip()

        if new_score is None and not new_major:
            print("没有填写任何要修改的内容，已取消")
            return

        with conn.cursor() as cursor:
            if new_score is not None:
                cursor.execute("UPDATE students SET score = %s WHERE id = %s", (new_score, student_id))
            if new_major:
                cursor.execute("UPDATE students SET major = %s WHERE id = %s", (new_major, student_id))
            affected = cursor.rowcount
            conn.commit()
            print(f"修改完成，受影响 {affected} 行")
    finally:
        conn.close()


# ---------- 4. 删除 ----------
def delete_student():
    """按 id 删除学生，需要用户输入 y 二次确认。"""
    student_id = input_int("要删除的学生 id: ", 1)
    if student_id is None:
        return

    confirm = input(f"确认删除 id={student_id}？（y/N）: ").strip().lower()
    if confirm != "y":
        print("已取消")
        return

    conn = get_conn()
    try:
        with conn.cursor() as cursor:
            affected = cursor.execute("DELETE FROM students WHERE id = %s", (student_id,))
            conn.commit()
        print(f"删除 {affected} 行" if affected else f"id = {student_id} 不存在")
    finally:
        conn.close()


# ---------- 5. 按专业查 ----------
def search_by_major():
    """输入专业关键词，模糊查询该专业的所有学生。"""
    keyword = input("专业（支持部分匹配，如“计算”）: ").strip()
    if not keyword:
        print("专业不能为空")
        return

    conn = get_conn()
    try:
        with conn.cursor(pymysql.cursors.DictCursor) as cursor:
            cursor.execute(
                "SELECT id, name, age, major, score FROM students WHERE major LIKE %s ORDER BY id",
                (f"%{keyword}%",),
            )
            rows = cursor.fetchall()
        print_students(rows)
    finally:
        conn.close()


# ---------- 6. 按成绩查 ----------
def search_by_score():
    """按成绩区间筛选并按成绩降序；上下限留空表示不限。"""
    min_score = input_float("最低分（回车不限）: ", 0, 100, allow_empty=True)
    max_score = input_float("最高分（回车不限）: ", 0, 100, allow_empty=True)

    if min_score is not None and max_score is not None and min_score > max_score:
        print("最低分不能大于最高分")
        return

    sql = "SELECT id, name, age, major, score FROM students WHERE 1=1"
    params = []
    if min_score is not None:
        sql += " AND score >= %s"
        params.append(min_score)
    if max_score is not None:
        sql += " AND score <= %s"
        params.append(max_score)
    sql += " ORDER BY score DESC"

    conn = get_conn()
    try:
        with conn.cursor(pymysql.cursors.DictCursor) as cursor:
            cursor.execute(sql, tuple(params))
            rows = cursor.fetchall()
        print_students(rows)
    finally:
        conn.close()


# ---------- 输入校验工具 ----------
def input_int(prompt, min_value=None, max_value=None):
    """读取整数，非法（非数字或超范围）时打印提示并返回 None。"""
    raw = input(prompt).strip()
    try:
        value = int(raw)
    except ValueError:
        print("请输入整数")
        return None
    if min_value is not None and value < min_value:
        print(f"不能小于 {min_value}")
        return None
    if max_value is not None and value > max_value:
        print(f"不能大于 {max_value}")
        return None
    return value


def input_float(prompt, min_value=None, max_value=None, allow_empty=False):
    """读取小数，非法时返回 None；allow_empty=True 时空输入也返回 None（表示跳过）。"""
    raw = input(prompt).strip()
    if not raw:
        if not allow_empty:
            print("不能为空")
        return None

    try:
        value = float(raw)
    except ValueError:
        print("请输入数字")
        return None
    if min_value is not None and value < min_value:
        print(f"不能小于 {min_value}")
        return None
    if max_value is not None and value > max_value:
        print(f"不能大于 {max_value}")
        return None
    return value


# ---------- 主菜单 ----------
def main():
    """显示菜单并根据用户选择调用对应功能，直到用户选择 0 退出。"""
    menu = """
========== 学生管理系统 ==========
  1. 查看全部学生
  2. 添加学生
  3. 修改学生
  4. 删除学生
  5. 按专业查询
  6. 按成绩查询
  0. 退出
==================================
"""
    actions = {
        "1": list_students,
        "2": add_student,
        "3": update_student,
        "4": delete_student,
        "5": search_by_major,
        "6": search_by_score,
    }

    while True:
        print(menu)
        choice = input("请选择: ").strip()

        if choice == "0":
            print("已退出")
            break

        action = actions.get(choice)
        if action is None:
            print("无效选项，请输入 0-6")
            continue

        try:
            action()
        except pymysql.Error as e:
            print(f"[错误] {friendly_db_error(e)}")
        except KeyboardInterrupt:
            print("\n已中断，返回菜单")
        except Exception as e:
            print(f"[错误] 未知错误：{e}")


if __name__ == "__main__":
    main()