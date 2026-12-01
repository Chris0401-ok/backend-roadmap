USE study_db;
SHOW INDEX FROM idx_test;


-- 1：覆盖索引（不回表）
EXPLAIN SELECT user_id FROM idx_test WHERE user_id = 2;


--  2：需要回表
EXPLAIN SELECT * FROM idx_test WHERE user_id = 2;


-- 3：复合索引的覆盖效果
-- 建一个覆盖 user_id + status 的复合索引
CREATE INDEX idx_user_status ON idx_test(user_id, STATUS);

-- 只查这两列 → 应该能覆盖
EXPLAIN SELECT user_id, STATUS FROM idx_test WHERE user_id = 2;

-- 多查一列 amount → 覆盖不了，要回表
EXPLAIN SELECT user_id, STATUS, amount FROM idx_test WHERE user_id = 2;

-- 4：ORDER BY 能不能用上索引
-- 按索引列排序
EXPLAIN SELECT user_id FROM idx_test ORDER BY user_id;

-- 按非索引列排序
EXPLAIN SELECT user_id FROM idx_test ORDER BY amount;

-- 5：选择性（为什么有些索引没效果）
-- user_id 只有 3 个不同值 / 1000 行
SELECT COUNT(DISTINCT user_id) AS 不同用户数, COUNT(*) AS 总行数 FROM idx_test;

-- id 是主键，1000 个不同值
SELECT COUNT(DISTINCT id) AS 不同id数, COUNT(*) AS 总行数 FROM idx_test;

