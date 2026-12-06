"""Week 4 交付物：学生管理小系统（MySQL + pymysql）
菜单：1 查全部  2 添加  3 修改  4 删除  0 退出
"""

import os
import pymysql

password = os.environ.get("MYSQL_PASSWORD", "")


def get_conn():
    return pymysql.connect(
        host="localhost",
        port=3306,
        user="root",
        password=password,
        database="study_db",
        charset="utf8mb4",
    )


# ---------- 1. 查全部 ----------
def list_students():
    conn = get_conn()
    try:
        with conn.cursor(pymysql.cursors.DictCursor) as cursor:
            cursor.execute("SELECT id, name, age, major, score FROM students ORDER BY id")
            rows = cursor.fetchall()

        if not rows:
            print("（暂无学生）")
            return

        print(f"\n共 {len(rows)} 条：")
        print(f"{'id':>3} | {'姓名':<6} | {'年龄':>3} | {'专业':<8} | {'成绩':>6}")
        print("-" * 45)
        for r in rows:
            print(f"{r['id']:>3} | {r['name']:<6} | {r['age']:>3} | {r['major']:<8} | {r['score']:>6}")
    finally:
        conn.close()


# ---------- 2. 添加 ----------
def add_student():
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
    student_id = input_int("要修改的学生 id: ", 1)
    if student_id is None:
        return

    # 先查出来，确认存在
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


# ---------- 输入校验工具 ----------
def input_int(prompt, min_value=None, max_value=None):
    """读整数，不合法返回 None。"""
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
    """读小数，不合法返回 None；allow_empty=True 时空输入也算 None（表示跳过）。"""
    raw = input(prompt).strip()
    if not raw:
        return None if allow_empty else _float_error(prompt, min_value, max_value)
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


def _float_error(prompt, min_value, max_value):
    print("不能为空")
    return None


# ---------- 主菜单 ----------
def main():
    menu = """
========== 学生管理系统 ==========
  1. 查看全部学生
  2. 添加学生
  3. 修改学生
  4. 删除学生
  0. 退出
==================================
"""
    actions = {
        "1": list_students,
        "2": add_student,
        "3": update_student,
        "4": delete_student,
    }

    while True:
        print(menu)
        choice = input("请选择: ").strip()

        if choice == "0":
            print("已退出")
            break

        action = actions.get(choice)
        if action is None:
            print("无效选项，请输入 0-4")
            continue

        try:
            action()
        except pymysql.Error as e:
            print(f"数据库操作失败：{e}")


if __name__ == "__main__":
    main()