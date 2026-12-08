import os
import pymysql

conn = pymysql.connect(
    host="localhost",
    port=3306,
    user="root",
    password=os.environ.get("MYSQL_PASSWORD", ""),
    database="study_db",
    charset="utf8mb4",
)
try:
    with conn.cursor() as cur:
        cur.execute("SELECT id,name,score FROM students")
        for row in cur.fetchall():
            print(row)

        cur.execute(
            "INSERT INTO students (name,age,major,score) VALUES(%s,%s,%s,%s)",
            ("测试", 20, "测试专业", 60.0),
        )
        conn.commit()
        print("新 id:", cur.lastrowid)
finally:
    conn.close()
