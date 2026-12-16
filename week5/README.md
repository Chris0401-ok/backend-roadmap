# Week 5：学生成绩管理系统（5 表设计 + 多表查询 + Python 报表）

用 5 张表模拟教务场景：建表、外键、多表 JOIN、聚合、行转列，最后用 pymysql 输出班级成绩单。

## 表结构

| 表 | 说明 | 关键字段 |
|---|---|---|
| `classes` | 班级 | id, name, grade |
| `students` | 学生 | id, name, gender, class_id |
| `teachers` | 教师 | id, name, subject |
| `courses` | 课程 | id, name, credit, teacher_id |
| `scores` | 成绩（中间表） | id, student_id, course_id, score, exam_date |

关系：

```
classes 1 ──< students
teachers 1 ──< courses
students >──< courses   通过 scores 中间表
```

约束：

- 4 个外键：`students.class_id`、`courses.teacher_id`、`scores.student_id`、`scores.course_id`
- 1 个唯一约束 `uk_student_course (student_id, course_id)`：一个学生一门课只有一条成绩

## 文件

| 文件 | 内容 |
|---|---|
| `schema.sql` | 建表 + 测试数据（2 班 / 4 学生 / 3 教师 / 3 课程 / 12 成绩）+ 4 条验证查询 |
| `queries.sql` | 10 条多表查询（聚合、排名、缺考、两级分组、5 表全连） |
| `report.py` | pymysql 输出班级成绩单（5 表 JOIN + 条件聚合行转列 + 排名） |
| `test.sql` | 闭卷测试 10 条（9 对），含第 3 题的两种严格写法 |

## 运行

```powershell
# 1. 建库建表：在 SQLyog 里执行 schema.sql
# 2. 查询练习：执行 queries.sql
# 3. 生成成绩单
$env:MYSQL_PASSWORD="你的密码"
python week5/report.py
```

预期输出：

```
==============================================================
计算机2101 成绩单
==============================================================
姓名        数据库   Python      网络        总分       均分  名次
--------------------------------------------------------------
李四       95.00    87.50    91.00    273.50    91.17     1
张三       88.50    92.00    79.00    259.50    86.50     2
```

## 亮点

- **条件聚合行转列**：`MAX(CASE WHEN co.name = '数据库原理' THEN sc.score END)`
  一条 SQL 把明细变成“一人一行、课程成列”
- **并列同名次排名**：`1, 2, 2, 4` 标准排法（记录 `last_total` 比较）
- **严格取组内最大值**：子查询元组匹配，或 `ROW_NUMBER() OVER (PARTITION BY ...)`
- **反连接找缺失**：`CROSS JOIN` + `NOT EXISTS` 找缺考记录
- **加权平均**：平均售价这类指标用 `SUM(值×量)/SUM(量)`，不能用 `AVG(值)`