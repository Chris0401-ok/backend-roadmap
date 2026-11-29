SELECT * FROM accounts;

-- 建表
CREATE TABLE accounts (
  id INT PRIMARY KEY AUTO_INCREMENT,
  NAME VARCHAR(50) NOT NULL,
  balance DECIMAL(10,2) NOT NULL
);

INSERT INTO accounts (NAME, balance) VALUES
('张三', 1000.00),
('李四', 1000.00);

SELECT * FROM accounts;

-- 关闭自动提交
SELECT @@autocommit;   -- 预期 1
SET autocommit = 0;
SELECT @@autocommit;   -- 预期 0

-- 转账（成功）
START TRANSACTION;

UPDATE accounts SET balance = balance - 200 WHERE id = 1;
UPDATE accounts SET balance = balance + 200 WHERE id = 2;

SELECT * FROM accounts;

COMMIT;


-- 转账（失败）
START TRANSACTION;

UPDATE accounts SET balance = balance - 500 WHERE id = 1;

SELECT * FROM accounts;   -- 事务内：张三 300.00

ROLLBACK;

SELECT * FROM accounts;   -- 回滚后：张三 800.00（回到步骤 3 的结果）



SET autocommit = 1;








