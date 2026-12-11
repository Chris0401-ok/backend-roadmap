-- ============================================
-- Week 5：student-course-score 5 表系统
-- 日期：2026-12-11
-- 关系：
--   classes 1─< students
--   teachers 1─< courses
--   students >─< courses  通过 scores 中间表
-- ============================================

USE study_db;

-- 按依赖顺序删（先删子表，再删父表），保证本脚本可以反复执行
DROP TABLE IF EXISTS scores;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS teachers;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS classes;

-- 1. 班级
CREATE TABLE classes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  grade VARCHAR(20) NOT NULL
);

-- 2. 学生（属于一个班级）
CREATE TABLE students (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  gender ENUM('男', '女') NOT NULL,
  class_id INT NOT NULL,
  CONSTRAINT fk_students_class FOREIGN KEY (class_id) REFERENCES classes(id)
);

-- 3. 教师
CREATE TABLE teachers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  subject VARCHAR(50) NOT NULL
);

-- 4. 课程（属于一个教师）
CREATE TABLE courses (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  credit DECIMAL(3,1) NOT NULL,
  teacher_id INT NOT NULL,
  CONSTRAINT fk_courses_teacher FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

-- 5. 成绩（学生 × 课程，中间表）
CREATE TABLE scores (
  id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  score DECIMAL(5,2) NOT NULL,
  exam_date DATE,
  CONSTRAINT fk_scores_student FOREIGN KEY (student_id) REFERENCES students(id),
  CONSTRAINT fk_scores_course FOREIGN KEY (course_id) REFERENCES courses(id),
  CONSTRAINT uk_student_course UNIQUE (student_id, course_id)
);

-- ============================================
-- 测试数据
-- ============================================

-- 班级
INSERT INTO classes (name, grade) VALUES
('计算机2101', '2021级'),
('软件2102', '2021级');

-- 学生
INSERT INTO students (name, gender, class_id) VALUES
('张三', '男', 1),
('李四', '女', 1),
('王五', '男', 2),
('赵六', '女', 2);

-- 教师
INSERT INTO teachers (name, subject) VALUES
('陈老师', '数据库'),
('刘老师', 'Python'),
('孙老师', '计算机网络');

-- 课程
INSERT INTO courses (name, credit, teacher_id) VALUES
('数据库原理', 4.0, 1),
('Python 编程', 3.5, 2),
('计算机网络', 3.0, 3);

-- 成绩（4 学生 × 3 课程 = 12 条）
INSERT INTO scores (student_id, course_id, score, exam_date) VALUES
(1, 1, 88.50, '2026-01-10'),
(1, 2, 92.00, '2026-01-12'),
(1, 3, 79.00, '2026-01-14'),
(2, 1, 95.00, '2026-01-10'),
(2, 2, 87.50, '2026-01-12'),
(2, 3, 91.00, '2026-01-14'),
(3, 1, 72.00, '2026-01-10'),
(3, 2, 68.50, '2026-01-12'),
(3, 3, 80.00, '2026-01-14'),
(4, 1, 85.00, '2026-01-10'),
(4, 2, 90.00, '2026-01-12'),
(4, 3, 76.50, '2026-01-14');

-- ============================================
-- 验证：各表行数应为 2 / 4 / 3 / 3 / 12
-- ============================================
SELECT
  (SELECT COUNT(*) FROM classes)  AS classes,
  (SELECT COUNT(*) FROM students) AS students,
  (SELECT COUNT(*) FROM teachers) AS teachers,
  (SELECT COUNT(*) FROM courses)  AS courses,
  (SELECT COUNT(*) FROM scores)   AS scores;


-- ============================================
-- 关联验证 1：每个学生属于哪个班（2 表 JOIN，4 行）
-- ============================================
SELECT s.name AS 学生, c.name AS 班级
FROM students s
JOIN classes c ON s.class_id = c.id
ORDER BY s.id;


-- ============================================
-- 关联验证 2：每门课由谁教、几个学分（2 表 JOIN，3 行）
-- ============================================
SELECT co.name AS 课程, t.name AS 教师, co.credit AS 学分
FROM courses co
JOIN teachers t ON co.teacher_id = t.id
ORDER BY co.id;


-- ============================================
-- 关联验证 3：5 表全连（12 行）
-- 学生 + 班级 + 课程 + 教师 + 成绩
-- 面试常问“你项目里最复杂的查询”，就是这条
-- ============================================
SELECT s.name  AS 学生,
       c.name  AS 班级,
       co.name AS 课程,
       t.name  AS 教师,
       sc.score AS 成绩
FROM scores sc
JOIN students s  ON sc.student_id = s.id
JOIN classes c   ON s.class_id = c.id
JOIN courses co  ON sc.course_id = co.id
JOIN teachers t  ON co.teacher_id = t.id
ORDER BY s.id, co.id;