"""Day 20：pymysql 连接 MySQL，查全部学生（2026-12-04）"""

import os
import pymysql

password = os.environ.get("MYSQL_PASSWORD", "")

conn = pymysql.connect(
    host="localhost",
    port=3306,
    user="root",
    password=password,
    database="study_db",
    charset="utf8mb4",
)

try:
    with conn.cursor(pymysql.cursors.DictCursor) as cursor:
        cursor.execute("SELECT id, name, age, major, score FROM students")
        rows = cursor.fetchall()

        print(f"共 {len(rows)} 条记录")
        for row in rows:
            print(f"{row['id']:>2} | {row['name']:<4} | {row['age']} | {row['major']:<6} | {row['score']}")
finally:
    conn.close()