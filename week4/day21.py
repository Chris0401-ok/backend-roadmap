"""Day 21：pymysql 增删改 + 参数化查询（2026-12-05）"""

import os
import pymysql

password = os.environ.get("MYSQL_PASSWORD", "")


# ---------- 1. 连接 ----------
def get_conn():
    return pymysql.connect(
        host="localhost",
        port=3306,
        user="root",
        password=password,
        database="study_db",
        charset="utf8mb4",
    )


# ---------- 2. 插入 ----------
def insert_student(name, age, major, score):
    """插入一名学生，返回新记录的 id。"""
    conn = get_conn()
    try:
        with conn.cursor() as cursor:
            sql = "INSERT INTO students (name, age, major, score) VALUES (%s, %s, %s, %s)"
            cursor.execute(sql, (name, age, major, score))
            conn.commit()

            new_id = cursor.lastrowid
            print(f"[插入] 成功，新 id = {new_id}")
            return new_id
    finally:
        conn.close()


# ---------- 3. 修改 ----------
def update_score(student_id, new_score):
    """修改成绩，返回受影响的行数（0 表示没有变化）。"""
    conn = get_conn()
    try:
        with conn.cursor() as cursor:
            sql = "UPDATE students SET score = %s WHERE id = %s"
            affected = cursor.execute(sql, (new_score, student_id))
            conn.commit()

            print(f"[修改] 更新 {affected} 行")
            return affected
    finally:
        conn.close()


# ---------- 4. 删除 ----------
def delete_student(student_id):
    """删除学生，返回受影响的行数。"""
    conn = get_conn()
    try:
        with conn.cursor() as cursor:
            sql = "DELETE FROM students WHERE id = %s"
            affected = cursor.execute(sql, (student_id,))
            conn.commit()

            print(f"[删除] 删除 {affected} 行")
            return affected
    finally:
        conn.close()


# ---------- 5. 查询（用来验证前三个操作） ----------
def list_students():
    conn = get_conn()
    try:
        with conn.cursor(pymysql.cursors.DictCursor) as cursor:
            cursor.execute("SELECT id, name, age, major, score FROM students ORDER BY id")
            rows = cursor.fetchall()
            print(f"\n[查询] 共 {len(rows)} 条：")
            for r in rows:
                print(f"  {r['id']:>2} | {r['name']:<4} | {r['age']} | {r['major']:<6} | {r['score']}")
    finally:
        conn.close()


# ---------- 6. 主流程：插入 → 修改 → 删除，跑完不留数据 ----------
if __name__ == "__main__":
    print("=== 初始数据 ===")
    list_students()

    print("\n=== 插入 周八 ===")
    new_id = insert_student("周八", 22, "人工智能", 91.00)
    list_students()

    print("\n=== 把周八的成绩改成 95.50 ===")
    update_score(new_id, 95.50)
    list_students()

    print("\n=== 删除 周八 ===")
    delete_student(new_id)
    list_students()