-- 1.给 orders.user_id 建索引，并用 EXPLAIN 说明有没有用上； 
CREATE INDEX idx_orders_user_id ON orders(user_id);
EXPLAIN SELECT * FROM orders WHERE user_id = 2;

-- 2.判断下面三条会不会走索引，并说明原因：
-- WHERE status LIKE '%paid%'
-- 答：不能，左边有 %，无法从索引开头定位

-- WHERE id + 1 = 5
-- 答：不能，索引列上做了运算，改成 id = 4 才行

-- WHERE DATE(order_date) = '2026-11-01'
-- 答：不能，函数包住了索引列，改成范围查询才行


-- 3.写一个转账事务：张三扣 300 给李四，要求出错能整体撤销；
SET autocommit = 0;

START TRANSACTION;
UPDATE accounts SET balance = balance - 300 WHERE id = 1;
UPDATE accounts SET balance = balance + 300 WHERE id = 2;
COMMIT;

SET autocommit = 1;

-- 4.查每个用户的订单数和订单总额（要用户名）；
SELECT u.name AS 用户名,COUNT(o.id) AS 订单数,COALESCE(SUM(o.amount),0) AS 订单总额
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id,u.name
ORDER BY u.id;

-- 5.找出没有任何订单的用户（写两种写法）。
-- 方法一：
SELECT u.name AS 用户名
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
WHERE o.id IS NULL;

-- 方法二：
SELECT u.name
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.user_id = u.id
);
