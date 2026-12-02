-- ============================================
-- 事务演示：转账场景（Week 3 交付物）
-- 日期：2026-12-02
-- 目的：证明事务的原子性——要么全成，要么全败
-- ============================================

USE study_db;
-- 1.建表
DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts(
  id INT PRIMARY KEY AUTO_INCREMENT,
  NAME VARCHAR(50) NOT NULL,
  balance DECIMAL(10,2) NOT NULL
);

INSERT INTO accounts (NAME,balance) VALUES
('张三',1000.00),
('李四',1000.00);

SELECT * FROM accounts;

-- 2.转账成功：张三 -> 李四200元
SET autocommit = 0;

START TRANSACTION;
UPDATE accounts SET balance = balance - 200 WHERE id = 1;
UPDATE accounts SET balance = balance + 200 WHERE id = 2;
COMMIT;

SELECT * FROM accounts;
-- 预期：张三 800.00、李四 1200.00，总额仍是 2000（一致性）

-- 3.回滚：扣钱后不提交，撤销
START TRANSACTION;
UPDATE accounts SET balance = balance - 500 WHERE id = 1;
SELECT * FROM accounts; -- 事务内：张三 300.00
ROLLBACK;
SELECT * FROM accounts; -- 回滚后：张三 800.00


-- 4.余额不足时整体撤销
START TRANSACTION;

UPDATE accounts SET balance = balance - 500 WHERE id = 1;

-- 检查余额是否变负（实际代码里用IF判断后决定COMMIT还是ROLLBACK）
SELECT balance FROM accounts WHERE id = 1;  -- 事物内： -4200.00

ROLLBACK;   -- 余额不足，撤销

SELECT * FROM accounts;
-- 预期：张三仍是 800.00，没有被扣成负数

-- 5.收尾
SET autocommit = 1;












