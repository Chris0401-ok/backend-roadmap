"""Week 5 报表：班级成绩单（pymysql + 5 表 JOIN + 行转列）

运行：先执行 schema.sql 建表，再
    $env:MYSQL_PASSWORD="你的密码"
    python week5/report.py
"""

import os
import pymysql

password = os.environ.get("MYSQL_PASSWORD", "")


def get_conn():
    """建立数据库连接。"""
    return pymysql.connect(
        host="localhost",
        port=3306,
        user="root",
        password=password,
        database="study_db",
        charset="utf8mb4",
    )


def fetch_scores():
    """查每个学生三门课的成绩、总分、均分（行转列）。"""
    sql = """
        SELECT c.id           AS class_id,
               c.name         AS class_name,
               s.id           AS student_id,
               s.name         AS student_name,
               MAX(CASE WHEN co.name = '数据库原理'   THEN sc.score END) AS db_score,
               MAX(CASE WHEN co.name = 'Python 编程' THEN sc.score END) AS py_score,
               MAX(CASE WHEN co.name = '计算机网络'   THEN sc.score END) AS net_score,
               SUM(sc.score)              AS total,
               ROUND(AVG(sc.score), 2)    AS avg_score
        FROM students s
        JOIN classes c  ON s.class_id = c.id
        JOIN scores sc  ON s.id = sc.student_id
        JOIN courses co ON sc.course_id = co.id
        GROUP BY c.id, c.name, s.id, s.name
        ORDER BY c.id, total DESC
    """
    conn = get_conn()
    try:
        with conn.cursor(pymysql.cursors.DictCursor) as cursor:
            cursor.execute(sql)
            return cursor.fetchall()
    finally:
        conn.close()


def add_rank(rows):
    """按总分给所有学生排名（并列同分给同名次）。"""
    sorted_rows = sorted(rows, key=lambda r: r["total"], reverse=True)
    rank = 0
    last_total = None
    for i, r in enumerate(sorted_rows, start=1):
        if r["total"] != last_total:
            rank = i
            last_total = r["total"]
        r["rank"] = rank
    return sorted_rows


def print_report(rows):
    """按班级打印成绩单。"""
    rank_map = {r["student_id"]: r["rank"] for r in rows}

    # 按班级分组
    classes = {}
    for r in rows:
        classes.setdefault((r["class_id"], r["class_name"]), []).append(r)

    for (class_id, class_name), students in sorted(classes.items()):
        print(f"\n{'=' * 62}")
        print(f"{class_name} 成绩单")
        print(f"{'=' * 62}")
        print(f"{'姓名':<6}{'数据库':>9}{'Python':>9}{'网络':>8}{'总分':>10}{'均分':>9}{'名次':>6}")
        print("-" * 62)
        for r in sorted(students, key=lambda x: x["total"], reverse=True):
            db = f"{r['db_score']:.2f}" if r["db_score"] is not None else "缺考"
            py = f"{r['py_score']:.2f}" if r["py_score"] is not None else "缺考"
            net = f"{r['net_score']:.2f}" if r["net_score"] is not None else "缺考"
            print(
                f"{r['student_name']:<6}"
                f"{db:>9}{py:>9}{net:>8}"
                f"{r['total']:>10.2f}{r['avg_score']:>9.2f}"
                f"{rank_map[r['student_id']]:>6}"
            )
    print()


def main():
    """查询 → 排名 → 打印。"""
    rows = fetch_scores()
    if not rows:
        print("没有数据，先执行 week5/schema.sql")
        return
    rows = add_rank(rows)
    print_report(rows)


if __name__ == "__main__":
    main()