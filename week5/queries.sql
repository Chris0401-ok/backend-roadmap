-- ============================================
-- Week 5：student-course-score 10 条多表查询
-- 日期：2026-12-12
-- 前提：先执行 schema.sql 建好 5 张表和测试数据
-- ============================================

USE study_db;

-- 1. 每个学生的总分和平均分，按总分降序
SELECT s.name AS 姓名,
       SUM(sc.score) AS 总分,
       ROUND(AVG(sc.score),2) AS 平均分
  FROM students s
  JOIN scores sc ON s.id = sc.student_id
  GROUP BY s.id,s.name
  ORDER BY 总分 DESC;

-- 2. 每个学生的总分排名（第 1 名到第 4 名）
-- 写法 A：窗口函数（推荐，MySQL 8+）
SELECT s.name AS 姓名,
       SUM(sc.score) AS 总分,
       ROW_NUMBER() OVER (ORDER BY SUM(sc.score) DESC) AS 名次
  FROM students s
  JOIN scores sc ON s.id = sc.student_id
  GROUP BY s.id, s.name
  ORDER BY 名次;

-- 写法 B：只排序取前 4（不够精确，仅作对比）
SELECT s.name AS 姓名,
       SUM(sc.score) AS 总分
  FROM students s
  JOIN scores sc ON s.id = sc.student_id
  GROUP BY s.id,s.name
  ORDER BY 总分 DESC
  LIMIT 4; 

-- 3. 每门课的平均分、最高分、最低分、参考人数
SELECT co.name AS 课程,
       ROUND(AVG(sc.score), 2) AS 平均分,
       MAX(sc.score) AS 最高分,
       MIN(sc.score) AS 最低分,
       COUNT(*) AS 参考人数
FROM courses co
JOIN scores sc ON co.id = sc.course_id
GROUP BY co.id, co.name;

-- 4. 每个班级的平均分
SELECT c.name AS 班级, ROUND(AVG(sc.score), 2) AS 平均分
FROM classes c
JOIN students s ON c.id = s.class_id
JOIN scores sc ON s.id = sc.student_id
GROUP BY c.id, c.name;

-- 5. 每个学生的班级 + 总分（3 表）
SELECT s.name AS 学生, c.name AS 班级, SUM(sc.score) AS 总分
FROM students s
JOIN classes c ON s.class_id = c.id
JOIN scores sc ON s.id = sc.student_id
GROUP BY s.id, s.name, c.name
ORDER BY 总分 DESC;

-- 6. 每门课的教师 + 平均分（3 表）
SELECT co.name AS 课程, t.name AS 教师, ROUND(AVG(sc.score), 2) AS 平均分
FROM courses co
JOIN teachers t ON co.teacher_id = t.id
JOIN scores sc ON co.id = sc.course_id
GROUP BY co.id, co.name, t.name;

-- 7. 总分高于全体平均总分的学生
SELECT s.name, SUM(sc.score) AS total
FROM students s
JOIN scores sc ON s.id = sc.student_id
GROUP BY s.id, s.name
HAVING SUM(sc.score) > (
    SELECT AVG(t.total) FROM (
        SELECT SUM(score) AS total FROM scores GROUP BY student_id
    ) t
)
ORDER BY total DESC;

-- 8. 找出缺考记录（学生有课但没成绩）
SELECT s.name AS 学生, co.name AS 课程
FROM students s
CROSS JOIN courses co
WHERE NOT EXISTS (
    SELECT 1 FROM scores sc
    WHERE sc.student_id = s.id AND sc.course_id = co.id
);

-- 9. 每个班级每门课的平均分（两级分组）
SELECT c.name AS 班级, co.name AS 课程, ROUND(AVG(sc.score), 2) AS 平均分
FROM classes c
JOIN students s ON c.id = s.class_id
JOIN scores sc ON s.id = sc.student_id
JOIN courses co ON sc.course_id = co.id
GROUP BY c.id, c.name, co.id, co.name
ORDER BY c.id, co.id;

-- 10. 90 分以上的成绩明细：学生、班级、课程、教师、分数
SELECT s.name AS 学生, c.name AS 班级, co.name AS 课程,
       t.name AS 教师, sc.score AS 成绩
FROM scores sc
JOIN students s  ON sc.student_id = s.id
JOIN classes c   ON s.class_id = c.id
JOIN courses co  ON sc.course_id = co.id
JOIN teachers t  ON co.teacher_id = t.id
WHERE sc.score >= 90
ORDER BY sc.score DESC;
