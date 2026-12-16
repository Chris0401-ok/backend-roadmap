-- 每个学生的总分，按总分降序；
SELECT s.name, SUM(sc.score) AS total
FROM students s
JOIN scores sc ON s.id = sc.student_id
GROUP BY s.id, s.name
ORDER BY total DESC;

-- 每门课的参考人数 + 平均分；
SELECT co.name, COUNT(*) AS cnt, ROUND(AVG(sc.score), 2) AS avg_score
FROM courses co
JOIN scores sc ON co.id = sc.course_id
GROUP BY co.id, co.name;

-- 每个班级的最高分：班级名、学生名、分数；
-- 注意：下面这条能跑，但 s.name 不在 GROUP BY 里，MySQL 会给任意学生名，属于取巧写法
SELECT c.name AS 班级, s.name AS 学生, MAX(sc.score) AS 最高分
FROM classes c
JOIN students s ON c.id = s.class_id
JOIN scores sc ON s.id = sc.student_id
GROUP BY c.id, c.name;

-- 第 3 题严格写法 A：子查询 + 元组匹配（并列最高都会返回）
SELECT c.name AS 班级, s.name AS 学生, sc.score AS 最高分
FROM scores sc
JOIN students s ON sc.student_id = s.id
JOIN classes c  ON s.class_id = c.id
WHERE (s.class_id, sc.score) IN (
    SELECT s2.class_id, MAX(sc2.score)
    FROM scores sc2
    JOIN students s2 ON sc2.student_id = s2.id
    GROUP BY s2.class_id
)
ORDER BY c.id;

-- 第 3 题严格写法 B：窗口函数分组编号取 rn = 1（MySQL 8+）
SELECT 班级, 学生, 最高分
FROM (
    SELECT c.name AS 班级,
           s.name AS 学生,
           sc.score AS 最高分,
           ROW_NUMBER() OVER (PARTITION BY c.id ORDER BY sc.score DESC) AS rn
    FROM scores sc
    JOIN students s ON sc.student_id = s.id
    JOIN classes c  ON s.class_id = c.id
) t
WHERE rn = 1
ORDER BY 班级;

-- 每个学生的班级 + 姓名 + 均分（3 表）；
SELECT s.name AS 学生, c.name AS 班级, ROUND(AVG(sc.score), 2) AS 均分
FROM students s
JOIN classes c ON s.class_id = c.id
JOIN scores sc ON s.id = sc.student_id
GROUP BY s.id, s.name, c.name
ORDER BY 均分 DESC;

-- 平均分高于 85 的课程（课程名 + 平均分）；
SELECT co.name, ROUND(AVG(sc.score), 2) AS avg_score
FROM courses co
JOIN scores sc ON co.id = sc.course_id
GROUP BY co.id, co.name
HAVING AVG(sc.score) > 85;

-- 找出完全没有成绩的学生；
SELECT s.name
FROM students s
WHERE NOT EXISTS (
    SELECT 1 FROM scores sc WHERE sc.student_id = s.id
);

-- 低于 80 分的成绩明细：学生、课程、成绩；
SELECT s.name AS 学生, co.name AS 课程, sc.score
FROM scores sc
JOIN students s ON sc.student_id = s.id
JOIN courses co ON sc.course_id = co.id
WHERE sc.score < 80
ORDER BY sc.score;

-- 每个班级每门课的最高分（两级分组）；
SELECT c.name AS 班级, co.name AS 课程, MAX(sc.score) AS 最高分
FROM classes c
JOIN students s ON c.id = s.class_id
JOIN scores sc ON s.id = sc.student_id
JOIN courses co ON sc.course_id = co.id
GROUP BY c.id, c.name, co.id, co.name
ORDER BY c.id, co.id;

-- 总分前 2 名的学生；
SELECT s.name, SUM(sc.score) AS total
FROM students s
JOIN scores sc ON s.id = sc.student_id
GROUP BY s.id, s.name
ORDER BY total DESC
LIMIT 2;

-- 每门课的教师姓名 + 学分 + 平均分（3 表）。
SELECT co.name AS 课程, t.name AS 教师, co.credit AS 学分,
       ROUND(AVG(sc.score), 2) AS 平均分
FROM courses co
JOIN teachers t ON co.teacher_id = t.id
JOIN scores sc ON co.id = sc.course_id
GROUP BY co.id, co.name, t.name, co.credit;
