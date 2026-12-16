-- LeetCode 175. 组合两个表（2026-11-20）
-- 考点：LEFT JOIN 保留没有地址的人
SELECT p.firstName,
       p.lastName,
       a.city,
       a.state
FROM Person p
LEFT JOIN Address a ON p.personId = a.personId;


-- LeetCode 181. 超过经理收入的员工（2026-11-21）
-- 考点：同一张表 JOIN 两次（自连接），用 e 和 m 两个别名区分“员工”和“经理”
select e.name as Employee
from employee e
join employee m on e.managerid = m.id
where e.salary > m.salary;


-- LeetCode 182. 查找重复的电子邮箱（2026-11-22）
-- 考点：GROUP BY 分组 + HAVING 过滤聚合结果；WHERE 在分组前执行，不能放 COUNT(*)
SELECT email
FROM Person
GROUP BY email
HAVING COUNT(*) > 1;


-- LeetCode 183. 从不订购的客户（2026-11-23）
-- 考点：LEFT JOIN 找“右表没有匹配”的行；比 NOT IN 更安全（NOT IN 遇到 NULL 会返回空）
SELECT c.name AS Customers
FROM Customers c
LEFT JOIN Orders o ON c.id = o.customerId
WHERE o.id IS NULL;

-- 等价写法（客户表里没有 NULL 时可用）：
-- SELECT name AS Customers
-- FROM Customers
-- WHERE id NOT IN (SELECT customerId FROM Orders);


-- LeetCode 196. 删除重复的电子邮箱（2026-11-24）
-- 考点：DELETE 也能用 JOIN；p1.id > p2.id 保证只删 id 大的，留下 id 最小的那行
DELETE p1
FROM Person p1
JOIN Person p2
  ON p1.email = p2.email
 AND p1.id > p2.id;

-- 另一种写法（MySQL 不允许 DELETE 子查询直接查同一张表，要先套一层派生表）：
-- DELETE FROM Person
-- WHERE id NOT IN (
--     SELECT id FROM (
--         SELECT MIN(id) AS id FROM Person GROUP BY email
--     ) t
-- );


-- LeetCode 197. 上升的温度（2026-11-25）
-- 考点：同一张表自连接 + DATEDIFF 找“昨天”；DATEDIFF(w1, w2) = 1 表示 w1 比 w2 晚一天
SELECT w1.id
FROM Weather w1
JOIN Weather w2
  ON DATEDIFF(w1.recordDate, w2.recordDate) = 1
WHERE w1.temperature > w2.temperature;


-- LeetCode 595. 大的国家（2026-11-26）
-- 考点：两个独立条件用 OR；写成 AND 会因为“面积大 且 人口多”同时满足而查空
SELECT name, population, area
FROM World
WHERE area >= 3000000
   OR population >= 25000000;


-- LeetCode 620. 有趣的电影（2026-11-27）
-- 考点：<> 不等于；id % 2 = 1 判奇数；ORDER BY 放最后且要在 % 运算之外
SELECT *
FROM cinema
WHERE description <> 'boring'
  AND id % 2 = 1
ORDER BY rating DESC;


-- LeetCode 627. 变更性别（2026-11-28）
-- 考点：一条 UPDATE + CASE 互换两值；写成两条 UPDATE 会互相覆盖
UPDATE Salary
SET sex = CASE
              WHEN sex = 'm' THEN 'f'
              ELSE 'm'
          END;


-- LeetCode 596. 超过 5 名学生的课（2026-11-29）
-- 考点：GROUP BY 分组 + HAVING 过滤聚合；至少 5 名所以用 >=；WHERE 里不能放 COUNT
SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(student) >= 5;


-- LeetCode 584. 寻找用户推荐人（2026-11-30）
-- 考点：NULL 参与比较结果是 NULL，不是真；所以 referee_id <> 2 会漏掉 NULL 行
--       必须显式加 OR referee_id IS NULL
SELECT name
FROM Customer
WHERE referee_id IS NULL
   OR referee_id <> 2;


-- LeetCode 586. 订单最多的客户（2026-12-01）
-- 考点：GROUP BY 分组 + ORDER BY COUNT(*) DESC + LIMIT 1
-- 进阶：若有并列第一，LIMIT 1 会漏；官方数据保证唯一，所以够用
SELECT customer_number
FROM Orders
GROUP BY customer_number
ORDER BY COUNT(*) DESC
LIMIT 1;


-- LeetCode 607. 销售员（2026-12-02）
-- 考点：先找出“和 RED 做过生意的人”，再整体排除；
--       不能用 WHERE c.name <> 'RED'（会漏掉“既和 RED 也和别人做生意”的人）
SELECT s.name
FROM SalesPerson s
WHERE s.sales_id NOT IN (
    SELECT o.sales_id
    FROM Orders o
    JOIN Company c ON o.com_id = c.com_id
    WHERE c.name = 'RED'
);

-- 更安全的等价写法（NOT IN 遇 NULL 会返回空，NOT EXISTS 不受影响）：
-- SELECT s.name
-- FROM SalesPerson s
-- WHERE NOT EXISTS (
--     SELECT 1
--     FROM Orders o
--     JOIN Company c ON o.com_id = c.com_id
--     WHERE o.sales_id = s.sales_id AND c.name = 'RED'
-- );


-- LeetCode 610. 判断三角形（2026-12-03）
-- 考点：三角形条件是“任意两边之和大于第三边”，三个条件缺一不可，用 AND 串在一个 WHEN 里
SELECT x, y, z,
       CASE
           WHEN x + y > z AND x + z > y AND y + z > x THEN 'Yes'
           ELSE 'No'
       END AS triangle
FROM Triangle;


-- LeetCode 1148. 文章浏览 I（2026-12-04）
-- 考点：author_id = viewer_id 表示“自己看了自己的文章”；DISTINCT 去重（同一作者可能看多篇）；
--       输出列名必须是 id，所以要 AS id
SELECT DISTINCT author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id;


-- LeetCode 1173. 即时食物配送 I（2026-12-05）
-- 考点：IF(条件,1,0) 做条件计数，SUM/COUNT 算比例，*100 转百分比，ROUND 保留两位
SELECT ROUND(
           SUM(IF(order_date = customer_pref_delivery_date, 1, 0))
           / COUNT(*) * 100,
           2
       ) AS immediate_percentage
FROM Delivery;


-- LeetCode 1729. 求关注者的数量（2026-12-06）
-- 考点：GROUP BY user_id + COUNT(follower_id)；COUNT(字段) 比 COUNT(*) 更稳（忽略 NULL）
SELECT user_id,
       COUNT(follower_id) AS followers_count
FROM Followers
GROUP BY user_id
ORDER BY user_id;


-- LeetCode 1517. 查找拥有有效邮箱的用户（2026-12-07）
-- 考点：REGEXP 正则
--   ^[A-Za-z]            必须以字母开头
--   [A-Za-z0-9_.-]*      后面可跟字母/数字/下划线/点/横线
--   @leetcode\.com$      必须以 @leetcode.com 结尾（\. 转义成字面点）
-- MySQL 字符串里反斜杠要写两个：'...\\.com$'
SELECT user_id, name, mail
FROM Users
WHERE mail REGEXP '^[A-Za-z][A-Za-z0-9_.-]*@leetcode\\.com$';


-- LeetCode 1527. 患某种疾病的患者（2026-12-08）
-- 考点：conditions 是空格分隔的编码，必须匹配“完整的 DIABETES1”这个词
--   (^| )DIABETES1( |$)  → 前面是开头或空格，后面是空格或结尾
--   不能只写 LIKE '%DIABETES1%'，否则 DIABETES10 也会被查出来
SELECT patient_id, patient_name, conditions
FROM Patients
WHERE conditions REGEXP '(^| )DIABETES1( |$)';


-- LeetCode 1667. 修复表中的名字（2026-12-10）
-- 考点：LEFT(name,1) 取首字母转大写 + SUBSTRING(name,2) 取剩余转小写 + CONCAT 拼接
SELECT user_id,
       CONCAT(UPPER(LEFT(name, 1)), LOWER(SUBSTRING(name, 2))) AS name
FROM Users
ORDER BY user_id;


-- LeetCode 1084. 销售分析 III（2026-12-11）
-- 考点：要判断“整组”的日期范围，必须 GROUP BY 后用 MIN/MAX 聚合判断
--       用 WHERE sale_date BETWEEN 会误把“Q1 卖过、Q2 也卖过”的产品算进来
SELECT p.product_id, p.product_name
FROM Product p
JOIN Sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING MIN(s.sale_date) >= '2019-01-01'
   AND MAX(s.sale_date) <= '2019-03-31';


-- LeetCode 1141. 查询近 30 天活跃用户数（2026-12-12）
-- 考点：COUNT(DISTINCT user_id) 去重；日期区间是 (截止日-30, 截止日]，左开右闭
SELECT activity_date AS day,
       COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date > '2019-06-27'
  AND activity_date <= '2019-07-27'
GROUP BY activity_date;


-- LeetCode 1174. 即时食物配送 II（2026-12-14）
-- 考点：只统计每个客户的“首单”，元组 IN 子查询一次匹配两个字段
--   (customer_id, order_date) IN (SELECT customer_id, MIN(order_date) ... GROUP BY customer_id)
-- 与 1173 的区别：1173 算所有订单，1174 只算首单
SELECT ROUND(
           AVG(IF(order_date = customer_pref_delivery_date, 1, 0)) * 100,
           2
       ) AS immediate_percentage
FROM Delivery
WHERE (customer_id, order_date) IN (
    SELECT customer_id, MIN(order_date)
    FROM Delivery
    GROUP BY customer_id
);


-- LeetCode 1211. 查询结果的质量和占比（2026-12-15）
-- 考点：quality 是 AVG(rating/position) —— 逐行相除再求平均，
--       不等于 AVG(rating)/AVG(position)；poor 是条件计数求百分比
SELECT query_name,
       ROUND(AVG(rating / position), 2) AS quality,
       ROUND(SUM(IF(rating < 3, 1, 0)) / COUNT(*) * 100, 2) AS poor_query_percentage
FROM Queries
WHERE query_name IS NOT NULL
GROUP BY query_name;


-- LeetCode 1251. 平均售价（2026-12-16）
-- 考点：加权平均 = SUM(units × price) / SUM(units)，不能用 AVG(price)
--       日期区间条件写在 JOIN 的 ON 里；没卖过的商品用 IFNULL 补 0
SELECT p.product_id,
       ROUND(IFNULL(SUM(u.units * p.price) / SUM(u.units), 0), 2) AS average_price
FROM Prices p
JOIN UnitsSold u
  ON p.product_id = u.product_id
 AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;



