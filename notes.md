# Week 1 笔记

## 2026-11-13

### 今天学了
- 建库、建表、INSERT、SELECT，github建仓库---->git
- WHERE、ORDER BY、LIMIT、LIKE、BETWEEN...AND...
- SQLZoo刷了select专题的习题

### 踩的坑
- `INSERT` 最后一行用了逗号，导致后面的 `SELECT` 报语法错误 1064。
- 解决：最后一行数据后面用分号 `;`，SQL 语句之间用分号隔开

- 'BETWEEN...AND...' 查询日期间隔的时候 日期条件没有用单引号括上导致查询不出结果
- 解决：加上条件日期的单引号

### 明天
- 加练 UPDATE/DELETE、NULL/IN/DISTINCT、聚合查询；复习 10 条查询。



## 2026-11-15
### 今天学了
- SQL查询语句的使用方法：UPDATE/DELETE/NULL/IN/DISTINCT + 聚合查询（COUNT/SUM/AVG/GROUP BY/HAVING）
- SQLZoo刷了专题的习题

### 踩的坑
- select选择的多个对象多加 逗号 导致报语法错误 1064
- 解决：删除多余逗号---->注意一下
 
### 明天
- 复盘 + 10 条限时测试


## 2026-11-16
### 今天学了
- SQL查询语句的复习 聚合函数的使用
- SQLZoo刷了sum+count的习题
- 10 条限时测试：10/10 全对

### 踩的坑
-  WHERE 里不能直接使用聚合函数作为条件，要用的话用having
- Having和Where的区别：
- WHERE（分组前过滤）：在数据分组和计算聚合函数之前执行。此时 SUM() 还没算出来，所以 WHERE 后面不能写 SUM(area) > 15000000

- HAVING（分组后过滤）：在数据分组并计算完聚合函数之后执行。所以它专门用来对 SUM()、COUNT() 等聚合后的结果进行过滤
 
### 明天（2026-11-17 周二）
- 今天 10/10，单表查询和聚合已过关，不再复盘错题
- 加练 10 条聚合查询，限时完成，重点练 GROUP BY + HAVING + ORDER BY 聚合结果
- 预习 INNER JOIN：理解“两张表通过 id 关联”，写 3 条简单 JOIN
- SQLZoo：SUM and COUNT 剩余题目，做完对答案
- 新建 `week1/day04.sql`，保存后 Commit + Push


## 2026-11-17
### 今天学了
- SQL查询语句的复习 聚合函数的使用
- 加练 10 条聚合查询测试：10/10 全对
- SQLZoo刷了sum+count的剩余习题
- 预习 INNER JOIN：理解“两张表通过 id 关联”，写了 3 条简单 JOIN
- 表别名：`users u`、`orders o`

### 踩的坑
- ORDER BY、GROUP BY、WHERE的顺序写错导致报错
- 解决：ORDER BY 要放在 GROUOP BY后面；WHERE放在FROM后GROUOP BY前
- 注意：SELECT -> FROM -> WHERE -> GROUP BY -> HAVING -> ORDER BY -> LIMIT
 
### 明天（2026-11-18 周三）
- 10 条 JOIN 加练：JOIN + GROUP BY + HAVING + ORDER BY
- 预习 LEFT JOIN：保留左表所有行，右表没有匹配就是 NULL
- SQLZoo `JOIN` 章节做 2-3 题
- 新建 `week1/day05.sql`，保存后 Commit + Push


## 2026-11-18
### 今天学了
- SQL的内连接复习 10条语句 ，left join 8条语句全部自己独立完成
- SQLZoo刷了专项习题
- 看了20分钟b站尚硅谷数据库视频

### 踩的坑
- 条件写在where中导致输出结果不符合题目要求
- 解决：写在 on 中
- 注意：ON 和 WHERE区别：
- ON 决定“两张表怎么连起来”（包括连哪些行）；WHERE 决定“连完以后留下哪些行”
- INNER JOIN 里两者结果一样，只有 LEFT JOIN 时差别才暴露
 
### 明天（2026-11-19 周四）
- 混合查询
- 更新notes.md
- SQLZoo 刷对应习题
- 新建 `week1/day06.sql`，保存后 Commit + Push



## 2026-11-19

### 今天学了
- 复习ON 和 WHERE 的区别：ON 决定怎么连，WHERE 决定连完留哪些行
- LEFT JOIN + WHERE 过滤右表会使结果退化成 INNER JOIN
- 要保留左表所有行，右表条件必须写 在ON

### 踩的坑
- 把 LEFT JOIN 的右表条件写到 WHERE，导致“应该显示 0”的行消失

### 明天（2026-11-20 周五）
- Week 2 开始：多表 JOIN（5 张表）
- 新建 day07.sql



## 2026-11-20（Week 2 第 1 天）

### 今天学了
- 建了 3 张新表：categories、products、order_items，加上 users、orders 共 5 张表
- 表关系：users.id → orders.user_id；orders.id → order_items.order_id；
  products.id → order_items.product_id；categories.id → products.category_id
- 三表/四表 JOIN：从哪张表出发，就顺着外键一张张接
- 金额必须用明细算：SUM(p.price * oi.quantity)，不能用 orders.amount 直接乘
- 开始刷 LeetCode SQL 50，完成了 175 ：组合两个表

### 今天完成
- `week2/day07.sql`：建表 + 插数据 + 6 条多表 JOIN
- `week2/leetcode.sql`：LeetCode 175

### 踩的坑
- 多表 JOIN 的 ON 条件写错表之间的关系：
  错：`JOIN products p ON oi.order_id = p.id`
  对：`JOIN products p ON oi.product_id = p.id`
  原因：order_items 里关联商品的是 product_id，不是 order_id

- SQL 文件里中文说明没加 `--` 注释符，整段执行会报语法错误
  解决：说明写成 `-- 每个订单的总金额（单价 × 数量）`

- 疑问：为什么不直接用 `orders.amount * orders.quantity`？
  答：orders 是"一单一行"，amount 已是整单总价；
  一单买多个商品时，orders 里没有每个商品的单价和数量，
  只能靠 order_items + products 逐条算，再加总

### SQL 执行顺序（已记住）
SELECT → FROM → WHERE → GROUP BY → HAVING → ORDER BY → LIMIT

### 明天（2026-11-21 周六）
- 造一个"一单两件商品"的订单，验证 orders.amount 和明细算出来的金额对不上
- LeetCode：每天 1 题 → 181 超过经理收入的员工（自连接）
- SQLZoo More JOIN
- 新建 `week2/day08.sql`，保存后 Commit + Push

### LeetCode 刷题顺序（每天 1 题，不要一次刷多题）
- [x] 175 组合两个表（LEFT JOIN）
- [x] 181 超过经理收入的员工（自连接）
- [x] 182 查找重复的电子邮箱（GROUP BY + HAVING）
- [x] 183 从不订购的客户（LEFT JOIN + IS NULL）
- [x] 196 删除重复的电子邮箱
- [x] 197 上升的温度（日期 + 自连接）
- [x] 595 大的国家（OR）
- [x] 620 有趣的电影（取模 + ORDER BY）
- [x] 627 变更性别（UPDATE + CASE）
- [x] 596 超过 5 名学生的课（GROUP BY + HAVING）
- [x] 584 寻找用户推荐人（NULL 处理）
- [x] 586 订单最多的客户（GROUP BY + ORDER BY COUNT）
- [x] 607 销售员（NOT IN / NOT EXISTS）
- [x] 610 判断三角形（CASE + 三条件 AND）
- [x] 1148 文章浏览 I（DISTINCT + 列别名）
- [x] 1173 即时食物配送 I（IF 计数 + ROUND）
- [x] 1729 求关注者的数量（GROUP BY + COUNT）
- [x] 1517 查找拥有有效邮箱的用户（REGEXP）
- [x] 1527 患某种疾病的患者（REGEXP 词边界）
- [x] 1667 修复表中的名字（字符串函数）
- [x] 1084 销售分析 III（GROUP BY + MIN/MAX）
- [x] 1141 查询近 30 天活跃用户数（COUNT DISTINCT + 日期区间）
- [x] 1174 即时食物配送 II（元组 IN + 首单）
- [x] 1211 查询结果的质量和占比（比值的平均 + 条件计数）
- [x] 1251 平均售价（加权平均）
- 176、177、178、180 是中等/窗口函数，等 Week 3 学完再回来做


## 2026-11-21（周六）

### 今天学了
- 9 条多表 JOIN 加练：用户订单数、商品销量、商品销售额、分类商品数与均价、
  买过某分类的用户、订单数 Top N、订单明细小计、无明细订单、最近一单商品
- LEFT JOIN 统计数量要用 `COUNT(o.id)`，不能用 `COUNT(*)`，否则没匹配的行会被算成 1
- 5 张表 ER 图：users→orders→order_items←products←categories
- LeetCode 181：同一张表 JOIN 两次（自连接）

### 踩的坑
- "每个用户最近一次下单的商品名"查出 0 行：订单 6–10 没有 order_items 明细，
  三个人的最近一单都没明细，JOIN 后全被过滤；
  补了 3 条明细（订单 8、9、10）后正常。
  教训：查不出结果先 `SELECT COUNT(*)` 确认数据，再怀疑 SQL。
- ER 图第一次导出把新旧两张图叠在一起（旧图还有 email、order_time 这些不存在的字段），
  重导后只留 5 张表。
- 中文说明又忘了加 `--`，整段执行报错 1064。

### 明天（2026-11-22 周日）
- 给 5 张表补 4 个外键约束
- LeetCode 182
- 重导 ER 图
- 周日复盘


## 2026-11-22（周日）

### 今天完成
- 给 5 张表补了 4 个外键：orders.user_id、order_items.order_id、
  order_items.product_id、products.category_id，用 information_schema 验证到 4 行
- LeetCode 182：GROUP BY + HAVING COUNT(*) > 1
- ER 图重导，只保留 5 张表
- 本周复盘（见下）

### 踩的坑
- 外键要先建主表再建从表，否则报 1215/1452
- `HAVING` 里才能放聚合函数，`WHERE COUNT(*) > 1` 会报错

### 档位
本周：标准档（实际约 8 小时）
下周：标准档（7–8 小时）
理由：正常上课 + 兼职约 5 小时 + 健身 4 次，没有整块时间；
本档已完成 Week 2 前半段，不需要冲刺档。

### 本周复盘
1. 实际学了几小时？约 8 小时。
2. 交出了什么？
   - 11.16 限时测试 10 条：10/10
   - 11.17 聚合加练 10 条：10/10
   - 11.18 10 条 JOIN + 8 条 LEFT JOIN
   - 11.19 8 条混合查询，搞懂 ON / WHERE
   - 11.20 5 张表体系 + 6 条多表 JOIN + LeetCode 175
   - 11.21 9 条 JOIN + 5 表 ER 图 + LeetCode 181
   - 11.22 4 个外键 + LeetCode 182 + ER 图重导
   - GitHub：day01–day08 已提交
3. 卡在哪？都是小问题，已全部解决：
   - LEFT JOIN 右表条件写 WHERE 会退化成 INNER JOIN
   - 多表 JOIN 的 ON 写错关联字段
   - 中文说明没加 `--`
   - order_items 误插进 orders，多出 id=11 脏数据
   - 订单 6–10 缺明细导致查空
   - ER 图导出残留旧图
4. 下周最重要的一件事？
   按文档推进：11.26 前完成 Week 2 全部（子查询、UNION、限时 8 条），
   11.27 进入 Week 3 索引与事务。不额外加任务，也不拖进度。

### 明天（2026-11-23 周一）
- 子查询：`WHERE amount > (SELECT AVG(...))`，写 5 条，存 `week2/day09.sql`
- LeetCode 183 从不订购的客户
- Commit + Push


## 2026-11-23（周一）

### 今天学了
- 子查询三种用法：
  1. 标量子查询：`WHERE amount > (SELECT AVG(amount) FROM orders)`
  2. IN 子查询：`WHERE id IN (SELECT user_id FROM orders ...)`
  3. 相关子查询：内层引用外层字段 `o.user_id`，外层每行重算一次
- 相关子查询的典型场景：比"自己所在分组"的平均值高
  `WHERE o.amount > (SELECT AVG(o2.amount) FROM orders o2 WHERE o2.user_id = o.user_id)`
- `NOT IN` 与 `NULL` 的坑：子查询结果里有 NULL 时，整个 NOT IN 返回空
- LeetCode 183：找"右表没有匹配"用 `LEFT JOIN ... WHERE 右表.id IS NULL`

### 今天完成
- `week2/day09.sql`：5 条子查询
  1. 高于平均金额的订单 → 3 行（899、459、299）
  2. 等于最高金额的一单 → 1 行（899）
  3. 买过"显示器"的用户 → 2 行（张三、李四）
  4. 从没下过单的用户 → 0 行（三个用户都有单）
  5. 高于自己均价的订单 → 4 行
- `week2/leetcode.sql`：追加 183（LEFT JOIN 版 + NOT IN 版注释）

### 明天（2026-11-24 周二）
- 子查询进阶：`EXISTS` / `NOT EXISTS`，写 5 条，存 `week2/day10.sql`
- LeetCode 196 删除重复的电子邮箱
- Commit + Push


## 2026-11-24（周二）

### 今天学了
- `EXISTS` / `NOT EXISTS`：只判断子查询"有没有返回行"，不关心返回什么，
  所以子查询里写 `SELECT 1` 就够，不用 `SELECT *`
- 相关子查询必须把外层字段写进内层：`WHERE o.user_id = u.id`，
  漏掉就变成全表判断，结果全错
- `EXISTS` 和 `IN` 怎么选：
  - 子查询结果集小 → 用 `IN`
  - 外层表小、子查询表大 → 用 `EXISTS`（找到一条就停）
  - 涉及 `NULL` → 用 `NOT EXISTS`（`NOT IN` 遇 NULL 会返回空）
- `DELETE` 也能用 `JOIN`：
  `DELETE p1 FROM Person p1 JOIN Person p2 ON p1.email = p2.email AND p1.id > p2.id`
  靠 `p1.id > p2.id` 保证留下 id 最小的那行

### 今天完成
- `week2/day10.sql`：5 条 EXISTS / NOT EXISTS
  1. 有过订单的用户 → 3 行（张三、李四、王五）
  2. 没有订单的用户 → 0 行
  3. 买过"配件"类商品的用户 → 2 行（李四、王五）
  4. 从未买过"数码"类商品的用户 → 1 行（王五）
  5. 有 cancelled 订单的用户 → 1 行（张三）
- `week2/leetcode.sql`：追加 196（DELETE + JOIN 写法）

### 踩的坑
- 第 4 条写成 `c.name LIKE'数码'`：没加通配符时 `LIKE` 等价于 `=`，
  这次结果对，但 `LIKE` 本意是模糊匹配，精确比较应该直接用 `=`
- 5 条注释都加了 `--`，前几次的错没再犯

### 明天（2026-11-25 周三）
- `UNION` / `CASE`，写 4 条，存 `week2/day11.sql`
- LeetCode 197 上升的温度
- Commit + Push


## 2026-11-25（周三）

### 今天学了
- `UNION` / `UNION ALL`：
  - `UNION` 会去重（要排序，慢）；`UNION ALL` 不去重（快）
  - 能确定没有重复时，一律用 `UNION ALL`
  - 两段 `SELECT` 的列数必须相同，列名以第一段为准
  - `ORDER BY` 只能写在最后一段
- `CASE WHEN ... THEN ... ELSE ... END`：
  - 从上往下匹配，第一个成立就停，所以范围小的要写在前面
  - `< 50` 必须写在 `BETWEEN 50 AND 300` 前面
- `CASE` + 聚合：`SUM(CASE WHEN 条件 THEN 1 ELSE 0 END)` 做条件计数
  - `ELSE 0` 不能省，否则不满足条件返回 NULL，整组 SUM 变 NULL
  - 等价写法：`COUNT(CASE WHEN 条件 THEN 1 END)`
- LeetCode 197：同一张表自连接 + `DATEDIFF(w1, w2) = 1` 找"昨天"

### 今天完成
- `week2/day11.sql`：4 条 UNION / CASE
  1. UNION 合并"金额 ≥ 500"和"cancelled" → 2 行（订单 4、7）
  2. UNION ALL 统计状态单数 → paid 9、cancelled 1
  3. CASE 打标签 → 小额 4、中额 4、大额 2
  4. CASE + 聚合 → 张三 3/1、李四 3/0、王五 3/0
- `week2/leetcode.sql`：追加 197（自连接 + DATEDIFF）

### 踩的坑
- 第 1 条用了 `SELECT *`：两段列数和顺序一致才能 UNION，
  表结构一改就会报错，规范写法是把列名都写出来
- 4 条注释都加了 `--`，连续两天没再犯

### 明天（2026-11-26 周四）
- Week 2 收尾：限时 30 分钟，从空白写 8 条（JOIN + 子查询 + CASE）
- LeetCode 595 大的国家
- 更新 README，Week 2 结束检查


## 2026-11-26（周四）· Week 2 收尾

### 限时测试结果
闭卷 30 分钟，8 条：**7 对 1 错**。
错的：第 6 题（CASE 统计金额档位）。

### 今天学了
- `GROUP BY` 写成 `GROUP BY 档位`（用 SELECT 里的别名）MySQL 能跑，
  但标准 SQL 要在 `GROUP BY` 里重复整个 `CASE` 表达式，换数据库就报错
- `CASE` 没有 `ELSE` 时，不满足任何 `WHEN` 的行返回 `NULL`，
  会单独聚成一组 `NULL`；这次数据刚好全覆盖，所以没暴露
- 分组统计后一定加 `ORDER BY`，否则行的顺序是随机的，
  和预期结果“看起来不一样”，容易被误判为写错
- LeetCode 595：两个独立条件用 `OR`，写成 `AND` 会查空

### 第 6 题的正确写法

```sql
SELECT
  CASE
    WHEN amount > 300 THEN '大额'
    WHEN amount BETWEEN 50 AND 300 THEN '中额'
    ELSE '小额'
  END AS 档位,
  COUNT(*) AS cnt
FROM orders
GROUP BY 档位
ORDER BY cnt DESC;
```

预期 3 行：中额 4、小额 4、大额 2

### 今天完成
- `week2/day12.sql`：限时 8 条
- `week2/leetcode.sql`：追加 595
- `README.md`：补 Week 2 进度、目录、5 表说明、LeetCode 清单

### Week 2 结束检查
- [x] 15 条 JOIN 能写出来（day07 六条 + day08 九条）
- [x] 5 表 ER 图（er.png）
- [x] 4 个外键
- [x] LeetCode 175 / 181 / 182 / 183 / 196 / 197 / 595
- [x] README 更新
- [ ] 第 6 题重写一遍（明天开始前 5 分钟做）

### 明天（2026-11-27 周五）
- Week 3 开始：索引概念、创建/删除索引、复合索引、最左前缀
- 存 `week3/day13.sql`
- LeetCode 620 有趣的电影


## 2026-11-27（周五）· Week 3 第 1 天

### 今天学了
- 索引 = 书的目录：不扫全表，先查目录再定位行
- `EXPLAIN` 看三个关键列：
  - `type`：`ALL` = 全表扫；`ref` = 走索引
  - `key`：实际用了哪个索引，`NULL` = 没用索引
  - `rows`：预计扫描行数
- **小表看不出索引效果**：几十行时优化器直接全表扫，
  必须造 1000 行以上（今天建了 `idx_test` 灌 1000 行）
- 复合索引 `(user_id, status)` 遵循**最左前缀**：
  - `WHERE user_id = ? AND status = ?` → 用得上
  - `WHERE user_id = ?` → 用得上
  - `WHERE status = ?` → **用不上**，因为跳过最左列
- 三种索引失效：
  1. 左边模糊 `LIKE '%paid%'`
  2. 索引列上做运算 `id + 1 = 5`
  3. 函数包住索引列 `DATE(created_at) = ...`
  → 第 3 种改写成范围查询就能用上索引
- 索引不是越多越好：每个索引都会拖慢 `INSERT/UPDATE`，还占空间

### 今天完成
- `week3/day13.sql`：
  - 建 `idx_test` 灌 1000 行
  - 无索引 → 建 `idx_user_id` → 再 EXPLAIN 对比
  - 复合索引 `idx_user_status` + 最左前缀 3 个实验
  - `SHOW INDEX` / `DROP INDEX`
  - 3 个索引失效实验 + 改写验证
- `week2/leetcode.sql`：追加 620

### 关键预期结果（记下来，明天加真实索引时对照）
| 场景 | type | key |
|---|---|---|
| 无索引 WHERE user_id | ALL | NULL |
| 有 idx_user_id | ref | idx_user_id |
| 复合索引 + 两个条件 | ref | idx_user_status |
| 复合索引 + 只用 status | ALL | NULL |
| LIKE '%paid%' | ALL | NULL |
| id + 1 = 5 | ALL | NULL |

### 踩的坑
- 索引第一天最容易的错觉：以为建了索引就一定走索引，
  实际优化器有成本判断，小表宁可全表扫

### 明天（2026-11-28 周六）
- 给 `orders.user_id`、`orders.created_at` 加索引
- 用 `EXPLAIN` 对比加索引前后，截图存 `week3/explain.md`
- LeetCode 627 变更性别
- Commit + Push


## 2026-11-28（周六）· Week 3 第 2 天

### 今天学了
- `EXPLAIN` 判断有没有走索引，只看两列：`type` 是不是 `ALL`、`key` 是不是 `NULL`
- 加索引前后实测（`idx_test` 1000 行，`WHERE user_id = 2`）：
  | 指标 | 加索引前 | 加索引后 |
  |---|---|---|
  | type | ALL | ref |
  | key | NULL | idx_user_id |
  | rows | 1000 | 333 |
  | filtered | 10.00 | 100.00 |
- `key_len = 4` 表示索引用了一个 INT 字段（4 字节）
- `ref = const` 表示条件里是常量，直接拿常量去索引里定位
- `filtered = 100.00` 表示索引定位出来的行全部满足条件，不用二次过滤
- 小表（10 行的 `orders`）加索引也看不出效果，优化器会直接全表扫
- 索引有代价：占磁盘 + 拖慢 `INSERT/UPDATE/DELETE`

### 今天完成
- `week3/day14.sql`：给 `orders` 加了 `idx_orders_user_id`、`idx_orders_order_date` 两个索引
- `week3/explain_before_small.png`、`week3/explain_after_small.png`：两张 EXPLAIN 截图
  （原图各 6 MB，裁到结果区 + 压成调色板 PNG，降到 56 KB / 63 KB）
- `week3/explain.md`：截图 + 前后字段对照表 + 自己的解释 + 三种索引失效写法
- `week2/leetcode.sql`：追加 627

### 踩的坑
- 截图文件各 6 MB，仓库会变大；后续截图只截结果区再压缩
- 图片不能打包成 zip 交给仓库：Markdown 显示不出来，面试官也不会解压
- 判断索引有没有生效，不只看“建了没有”，而是要看 `EXPLAIN` 的 `key`

### 明天（2026-11-29 周日）
- 事务：ACID、`START TRANSACTION` / `COMMIT` / `ROLLBACK`
- 写“转账”事务，演示回滚 → `week3/day15.sql`
- LeetCode 596 超过 5 名学生的课
- 周日复盘


## 2026-11-29（周日）· Week 3 第 3 天 + 周复盘

### 今天学了
- 事务 ACID：原子性（全成或全败）、一致性（总额不变）、隔离性（互不干扰）、持久性（提交后落盘）
- `START TRANSACTION` 开启事务；`COMMIT` 提交；`ROLLBACK` 撤销
- **MySQL 默认 `autocommit = 1`**，每条语句自动提交，所以做事务实验前必须
  `SET autocommit = 0;`，否则 `ROLLBACK` 没效果，做完记得改回 1
- 转账演示：扣钱 + 加钱必须放在同一个事务里，否则会出现"钱扣了但没到账"
- LeetCode 596：按 `class` 分组 + `HAVING COUNT(student) >= 5`

### 今天完成
- `week3/day15.sql`：`accounts` 表 + COMMIT 成功版 + ROLLBACK 回滚版
- `week2/leetcode.sql`：追加 596

### 本周复盘（11.23–11.29）
- 档位：标准档（约 8 小时）
- 时间分布：子查询 / EXISTS / UNION-CASE 四天每天约 1.5 小时；
  **索引和事务投入偏少**，各约 1 小时
- 交出的东西（全部完成）：
  - `week2/day09.sql` 子查询 5 条
  - `week2/day10.sql` EXISTS 5 条
  - `week2/day11.sql` UNION / CASE 4 条
  - `week2/day12.sql` Week 2 限时 8 条（7/8）
  - `week3/day13.sql` 索引基础 + 最左前缀实验
  - `week3/day14.sql` orders 索引 + EXPLAIN 对比
  - `week3/day15.sql` 事务
  - `week3/explain.md` + 两张压缩截图
  - LeetCode 183 / 196 / 197 / 620 / 627 / 596
- 下周最重要的一件事：**按期进 Week 4**（12.4 开始 pymysql），
  索引和事务的欠账在 11.30–12.3 这几天补掉，不拖到 Week 4

### 明天（2026-11-30 周一）
- 隔离级别：脏读 / 不可重复读 / 幻读，各写一个能复现的实验
- 存 `week3/day16.sql`
- LeetCode 584 寻找用户推荐人


## 2026-11-30（周一）· Week 3 第 4 天

### 今天学了
- 查看默认隔离级别：`SELECT @@transaction_isolation;` → `REPEATABLE-READ`
- 隔离级别用 `SET SESSION TRANSACTION ISOLATION LEVEL xxx;`（SESSION = 当前连接，
  开两个标签页就有两个独立的会话）
- **脏读**（READ UNCOMMITTED）：B 读到了 A 还没提交的 9999
- **不可重复读**（READ COMMITTED）：同一个事务里 A 第一次读 1000，B 改并提交后，
  A 第二次读变成 1500
- **幻读**（REPEATABLE READ）：A 事务内两次 `COUNT(*)` 都是 1，
  B 插入并提交后 A 仍看到 1（InnoDB 用 MVCC 保证快照一致）
- MySQL InnoDB 的 REPEATABLE READ 靠 **MVCC + Next-Key Lock（间隙锁）** 基本解决幻读，
  所以真正的幻读很难复现，面试时说清这点即可

### 三种问题 × 四级隔离

| 隔离级别 | 脏读 | 不可重复读 | 幻读 |
|---|---|---|---|
| READ UNCOMMITTED | 会 | 会 | 会 |
| READ COMMITTED | 不会 | 会 | 会 |
| REPEATABLE READ | 不会 | 不会 | 基本不会 |
| SERIALIZABLE | 不会 | 不会 | 不会 |

### 今天完成（三个实验都跑通，结果与预期一致）
- 脏读：B 读到 **9999.00**（A 未提交）
- 不可重复读：A 两次读到 **1000.00 → 1500.00**
- 幻读：A 两次 `COUNT(*)` 都是 **1**，`COMMIT` 后变成 **2**
- `week3/day16.sql`：三个实验完整脚本
- `week2/leetcode.sql`：追加 584

### 踩的坑
- 隔离级别是**会话级**的，只用同一个标签页做不出隔离效果，必须两个标签页
- `SET SESSION ...` 只影响当前连接，重连就回到默认值
- 幻读在 RR 下不易复现，不能因此认为“幻读不存在”，要理解是间隙锁挡住了

### 明天（2026-12-1 周二）
- 索引补强：复合索引、覆盖索引、更多 `EXPLAIN` 场景对比
- 存 `week3/day17.sql`
- LeetCode 586 订单最多的客户


## 2026-12-01（周二）· Week 3 第 5 天

### 今天学了
- **覆盖索引**：`EXPLAIN` 的 `Extra` 里出现 `Using index`，
  说明查的字段全在索引里，**不用回表**读整行
- **回表**：`SELECT *` 时索引里只有 `user_id`，还要拿主键回主键索引读整行，
  所以 `Extra` 里没有 `Using index`
- **复合索引的覆盖范围**：建 `(user_id, status)` 后，
  查 `user_id, status` 能覆盖；多查一列 `amount` 就覆盖不了，要回表
- **`ORDER BY` 和索引**：按索引列排序（`ORDER BY user_id`）能用上索引的有序性；
  按非索引列排序（`ORDER BY amount`）会出现 `Using filesort`
  （不是用磁盘，是“额外排了一次序”，数据量大时很慢）
- **选择性** = 不同值数 / 总行数：
  - `user_id`：3 / 1000 = 0.003（低），查一个值命中 1/3 的行
  - `id`：1000 / 1000 = 1（最高），主键查一行
  → 索引要建在**选择性高**的列上（id、email、phone），
    不要建在只有几个值的列上（status、gender）
  - 例外：数据严重倾斜时（99% 是 paid），查少数值（cancelled）索引依然有效

### 今天完成（5 组 EXPLAIN 都跑通，结果与预期一致）
- `week3/day17.sql`：
  1. 覆盖索引 `SELECT user_id` → `Using index`
  2. `SELECT *` → 无 `Using index`（回表）
  3. 复合索引 `(user_id, status)`：查两列可覆盖，多查 `amount` 不可覆盖
  4. `ORDER BY user_id` 用索引有序性；`ORDER BY amount` → `Using filesort`
  5. 选择性对比：`user_id` 3 个值 vs `id` 1000 个值
- `week2/leetcode.sql`：追加 586

### 踩的坑
- `Using filesort` 名字有误导性，不是写磁盘文件，是额外排序
- 覆盖索引能不能成立，取决于 **SELECT 的列**，不是 WHERE 的列
- 低选择性列建索引不是“完全没用”，是“大部分查询没用”

### 明天（2026-12-2 周三）
- 事务综合：把转账 + 隔离级别整理成 `week3/transaction.sql`
- 补 ACID 与隔离级别的对应关系，能口头讲清
- LeetCode 607 销售员


## 2026-12-02（周三）· Week 3 第 6 天

### 今天完成
- `week3/day18.sql`：事务交付物，5 段齐全
  1. 建表 + 初始数据（张三 1000、李四 1000，总额 2000）
  2. 转账成功：`COMMIT` 后张三 800、李四 1200
  3. 回滚：事务内扣 500 看到 300，`ROLLBACK` 后回到 800
  4. 余额不足：扣 5000 后事务内是 -4200，`ROLLBACK` 后仍 800
  5. 收尾：`SET autocommit = 1` 改回自动提交
- `week2/leetcode.sql`：追加 607

### 面试口头讲解（练到能一口气说完）

```text
1. 事务是一组要么全成功、要么全失败的操作。
2. 四个特性 ACID：
   A 原子性——扣钱和加钱必须一起成功；
   C 一致性——转账前后总额不变，2000 还是 2000；
   I 隔离性——并发时别人看不到你事务中间的状态；
   D 持久性——COMMIT 之后断电也不丢。
3. 例子：转账时如果不放在同一个事务里，
   可能出现“钱扣了但对方没收到”。
4. 隔离级别解决并发问题：
   READ UNCOMMITTED 会脏读；
   READ COMMITTED 解决脏读，但仍有不可重复读；
   REPEATABLE READ 是 MySQL 默认，解决不可重复读，
   并用 MVCC + 间隙锁基本解决幻读；
   SERIALIZABLE 全解决但最慢。
```

### 踩的坑
- 全选一次跑完，只看得到最后一个 `SELECT` 的结果，中间余额变化看不到；
  必须分段执行
- 中途报错会让 `autocommit` 停在 0，跑完要 `SELECT @@autocommit;` 确认是 1
- `NOT IN` 子查询遇到 NULL 会返回空，`NOT EXISTS` 不受影响

### 明天（2026-12-3 周四）
- Week 3 限时测试：5 条查询 + 解释 3 个概念
- 存 `week3/day19.sql`
- Week 3 结束检查 + 提交
- LeetCode 610 判断三角形


## 2026-12-03（周四）· Week 3 结业测试

### 限时测试结果：4/5
| 题 | 内容 | 结果 |
|---|---|---|
| 1 | 建索引 + EXPLAIN | ✅ |
| 2 | 三条索引失效判断 | ✅ |
| 3 | 转账事务 | ✅ |
| 4 | 每用户订单数 + 总额 | ✅ |
| 5 | 没有订单的用户（两种写法） | ❌ 当时只写出 LEFT JOIN 一种 |

**第 5 题的两种写法（必须都能默写）**：

```sql
-- 写法 A：LEFT JOIN
SELECT u.name
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
WHERE o.id IS NULL;

-- 写法 B：NOT EXISTS
SELECT u.name
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.user_id = u.id
);
```

两种结果一样；区别是 A 用“右表没匹配”判断，B 用“子查询没返回行”判断。
`NOT EXISTS` 不受 `NULL` 影响，数据有 `NULL` 时更安全。

### 三个概念的口头解释
1. **索引失效**：最左前缀缺失、索引列上做运算/函数、左模糊 `LIKE '%x'`、选择性太低；
   小表全表扫是成本判断，不算失效。
2. **事务 / ACID**：一组要么全成要么全败的操作；原子性、一致性、隔离性、持久性；
   例子是转账扣钱加钱必须同事务。
3. **隔离级别**：RU 会脏读；RC 解决脏读但有不可重复读；RR（MySQL 默认）解决不可重复读，
   用 MVCC + 间隙锁基本解决幻读；SERIALIZABLE 全解决但最慢。

### 今天完成
- `week3/day19.sql`：限时 5 条（含第 5 题的两种写法）
- `week2/leetcode.sql`：追加 610

### 踩的坑
- 第 5 题卡在“只会一种写法”：说明 `NOT EXISTS` 还没形成条件反射
  以后看到“没有/从未”要立刻想到 **LEFT JOIN + IS NULL** 和 **NOT EXISTS** 两种
- 第 1 题要能说清“小表可能仍走全表扫”，别把“没走索引”一律当写错

### Week 3 结束检查
- [x] day13–day19 齐全
- [x] explain.md + 两张截图
- [x] LeetCode 到 610
- [x] 三个概念能口头讲
- [ ] README 标记 Week 3 完成

### 明天（2026-12-4 周五）
- **Week 4 开始**：pymysql 连接 MySQL
- 跑通“查全部学生”，存 `week4/day20.py`
- LeetCode 1141（简单题热身）


## 2026-12-04（周五）· Week 4 第 1 天

### 今天完成
- `week4/students` 表：5 条学生数据（姓名/年龄/专业/成绩）
- `week4/day20.py`：pymysql 连接 MySQL，查全部学生并格式化打印
- 运行成功：共 5 条记录，5 行全部正确
- `week2/leetcode.sql`：追加 1148

### 环境踩坑记录（今天花了不少时间）
1. **确认 pymysql 是否已装**：先 `python -c "import pymysql"`，
   不要直接装，避免装到另一个 Python 环境
2. **`pymysql.__version__` 显示 2.2.8 是正常的**：
   这是作者为兼容 Django（假装自己是 mysqlclient 2.2.8）故意写的，
   真版本看 `pip show pymysql`（1.2.4）或 `pymysql.VERSION_STRING`
3. **PyCharm 解释器**：必须选 `D:\Python\python.exe`
   （Settings → Project → Python Interpreter → Add → System Interpreter）
4. **状态栏的 "Python 3.10" 是语言级别，不是解释器**：
   解释器看 Run 窗口第一行 `D:\Python\python.exe ...`
5. **`1045 Access denied ... (using password: NO)`**：
   `using password: NO` 说明代码收到的是空密码，不是密码错——
   是 Run Configuration 里的 `MYSQL_PASSWORD` 没设上
6. **环境变量格式**：`PYTHONUNBUFFERED=1;MYSQL_PASSWORD=密码`（分号分隔、等号无空格、不加引号）
7. **`.idea` 被误放到 `week4/`**：因为是在子目录新建了 PyCharm 项目；
   已在 `.gitignore` 加 `.idea/`，以后只用 `File → Open` 打开 `backend-roadmap`

### 代码要点（day20.py）
- 密码从环境变量读，不写死在代码里（不安全）
- `DictCursor` 返回字典，按列名取值
- `with conn.cursor(...) as cursor` 自动关 cursor
- `finally: conn.close()` 保证连接关闭
- `DECIMAL` 字段返回 `Decimal` 对象，打印是 `85.50`

### 明天（2026-12-5 周六）
- pymysql 增删改查：`INSERT` / `UPDATE` / `DELETE`，注意 `conn.commit()`
- 参数化查询 `%s` 防注入
- 存 `week4/day21.py`
- LeetCode 1173（简单题）


## 2026-12-05（周六）· Week 4 第 2 天

### 今天学了
- `pymysql` 三种写操作：`INSERT` / `UPDATE` / `DELETE`，都要 `conn.commit()`
- **`affected = cursor.execute(...)` 返回的是“值真正改变的行数”**：
  把成绩改成和原来一样的值 → 返回 0，这不是没找到，是“没有变化”
- 想知道“匹配到几行”，要连接时加 `client_flag=pymysql.constants.CLIENT.FOUND_ROWS`，
  日常不需要
- **插入后要拿 `cursor.lastrowid`**，不要在主流程里写死 id
- 参数化查询：`sql = "... WHERE name = %s"` + `cursor.execute(sql, (name,))`
  - 单参数元组**必须有逗号** `(name,)`，否则会被当成可迭代对象拆开
  - 拼接字符串会被 SQL 注入，参数化不会（`%s` 的值会被转义）
- 连接用 `get_conn()` 封装，避免到处复制连接参数

### 今天完成
- `week4/day21.py`：连接封装 + 插入 + 修改 + 删除 + 查询验证
- 运行结果：
  - 插入成功，新 id = 7
  - 修改 id=6 → `更新 0 行`（因为值本来就是 95.50，没变化）
  - 删除 id=6 → `删除 1 行`
  - 最终剩 6 条（新插入的 id=7 保留，后续手动清理）
- `week2/leetcode.sql`：追加 1173

### 踩的坑
- **主流程写死 id**：`update_score(6, ...)` / `delete_student(6)` 操作的是旧数据，
  新插入的 id=7 没被处理。正确做法：`new_id = insert_student(...)` 用返回值
- `更新 0 行` 一开始容易误判为“没找到记录”，实际是“值没变化”
- **`return new_id` 前必须先赋值**：`new_id = cursor.lastrowid` 写在 `return` 前面，
  否则报 `NameError: name 'new_id' is not defined`
- **`cursor.lastrowid` 只在 `INSERT` 后有值**，`UPDATE`/`DELETE` 之后是 0，
  判断影响行数要用 `cursor.execute()` 的返回值 `affected`
- 脚本在 `__main__` 里写死插入，**每运行一次就多一条数据**（不幂等）；
  改法是“自己插的自己删”，或用菜单让用户触发
- 演示数据残留：测试完记得 `DELETE FROM students WHERE name = '周八';` 保持干净

### 最终代码结构（week4/day21.py）
```text
get_conn()          连接封装
insert_student()    INSERT → return new_id
update_score()      UPDATE → return affected
delete_student()    DELETE → return affected
list_students()     查询验证
__main__            插入 → 修改 → 删除，结束时数据回到 5 条
```

### 最终运行结果
- 插入：新 id 有值
- 修改：更新 1 行
- 删除：删除 1 行
- 结束：回到 5 条

### 明天（2026-12-6 周日）
- 把 day20 + day21 整理成 `week4/student_manage.py`：
  带菜单（1 查全部 / 2 添加 / 3 修改 / 4 删除 / 0 退出）
- 存 `week4/day22.py` 或直接整理为项目文件
- 周日复盘
- LeetCode 1731（简单题）


## 2026-12-06（周日）· Week 4 第 3 天 + 周复盘

### 今天完成
- `week4/student_manage.py`：带菜单的学生管理系统
  - 1 查全部（表头对齐，空表有提示）
  - 2 添加（姓名非空、年龄 1–120、成绩 0–100 校验）
  - 3 修改（先 SELECT 确认存在，可只改成绩或只改专业）
  - 4 删除（二次确认 y/N）
  - 0 退出
- 输入校验全部测过：非法选项、空姓名、`abc`、年龄 200、成绩 150、不存在的 id → 都不崩
- `week2/leetcode.sql`：追加 1729

### 今天学了
- **菜单程序的结构**：`menu` 字符串 + `actions` 字典分发 + `while True`
  用字典比一长串 `if/elif` 好维护，加功能只改字典
- **输入校验的意义**：所有外部输入都当不可信，
  非法输入返回 `None`，主流程判断 `None` 就中止，不往数据库写
- **修改前先 SELECT**：避免“改了 0 行还以为成功”
- **删除要二次确认**：防误删，真实系统都这么做
- **`AUTO_INCREMENT` 只增不减**：删掉的号不复用，所以新插入是 21 而不是 6；
  跳号是正常的，不能把 id 当“第几个”用，要序号用 `ROW_NUMBER()`

### 本周复盘（11.30–12.6）
- 档位：标准档（约 8 小时）
- 产出（全部完成）：
  - `week3/day16.sql` 隔离级别实验（脏读 / 不可重复读 / 幻读）
  - `week3/day17.sql` 覆盖索引 / 回表 / filesort / 选择性
  - `week3/day18.sql` 事务交付物
  - `week3/day19.sql` Week 3 结业测试（4/5）
  - `week4/day20.py` pymysql 连接查询
  - `week4/day21.py` pymysql 增删改 + 参数化
  - `week4/student_manage.py` 菜单系统
  - LeetCode 584 / 586 / 607 / 610 / 1148 / 1173 / 1729
- 卡点：都是环境和手误，已解决（PyCharm 环境变量的password、`return new_id` 未赋值、AUTO_INCREMENT 跳号）
- 下周最重要的一件事：**把这个项目整理成能展示的作品**
  （README 写清怎么跑、requirements.txt、目录结构、截图）

### 明天（2026-12-7 周一）
- 项目整理 1/3：`week4/requirements.txt`、README 补运行说明
- 检查 `.gitignore` 里 `.idea/`、`__pycache__/` 都生效
- LeetCode 1517（简单题）


## 2026-12-07（周一）· Week 4 第 4 天

### 今天完成
- `week4/requirements.txt`：`pymysql==1.2.4`（锁版本）
- `week4/README.md`：项目说明 + 技术栈 + 目录 + 建表 SQL + 运行步骤
  + 7 条设计说明（为什么封装连接、为什么参数化、为什么字典分发…）
- `week4/screenshot.png`：运行截图（菜单 + 查询结果，65 KB）
- `.gitignore` 验证通过：`.idea`、`week4/.idea` 都被挡住
- `week2/leetcode.sql`：追加 1517

### 今天学了
- **为什么锁版本**：`pymysql==1.2.4` 保证别人装到的一样，
  不写版本可能装到新版导致 API 变化、跑不起来
- **README 是作品的门面**：面试官只会花 30 秒看 README，
  没有"这个项目干什么 / 怎么跑"就直接关掉
- **README 要能复现**：建表 SQL、依赖、环境变量、启动命令，缺一样别人就跑不起来
- **`git check-ignore -v`** 验证忽略规则真的生效，
  而不是只看 `.gitignore` 里写了
- **REGEXP 正则**：`^[A-Za-z]` 开头字母、`[A-Za-z0-9_.-]*` 中间字符、
  `@leetcode\\.com$` 结尾；MySQL 字符串里反斜杠写两个--->转义字符转成真实的 .

### 踩的坑
- 截图只截到 3 行学生（共 5 条），"共 5 条"能看到，够用；
  以后想更完整就把窗口拉高再截
- `.idea` 在 `week4/` 里（在子目录建了项目导致），靠 `.gitignore` 兜住了

### 明天（2026-12-8 周二）
- 项目整理 2/3：代码整理
  - 删调试代码（`print("读到密码长度")` 之类）
  - 统一异常处理：数据库错误提示中文
  - 给每个函数补 docstring
- LeetCode 1527（简单题）


## 2026-12-08（周二）· Week 4 第 5 天

### 今天完成
- `week4/student_manage.py` 代码整理：
  - 删掉多余的 `_float_error()`，逻辑内联进 `input_float`
  - 新增 `friendly_db_error()`：把错误码翻译成中文提示
    （1045 密码错 / 1049 库不存在 / 1146 表不存在 / 2003 连不上 / 1062 重复）
  - `main()` 异常捕获三层：`pymysql.Error` → 中文提示；`KeyboardInterrupt` → 回菜单；
    `Exception` → 未知错误提示
  - 修改时"什么都没填"给出提示并取消，不再输出"修改完成 0 行"
  - **9 个函数全部补 docstring**
  - `py_compile` 语法检查通过
- `week4/practice.py`：**闭卷默写的 25 行内核**（连接 → 查全部 → 插入 → commit → 关闭）
  运行成功：打印 5 行 + `新 id: 22`
- `week2/leetcode.sql`：追加 1527

### 今天学了
- **异常处理分三层**：可预期的数据库错误转中文、Ctrl+C 优雅退出、未知错误兜底
- **错误码映射**：`err.args[0]` 拿到错误码，用字典翻译成人话，
  比直接甩 `(1045, "Access denied...")` 友好得多
- **docstring 的作用**：别人读代码不用猜，PyCharm 悬停能显示，面试看工程习惯
- **"看懂" ≠ "会写"**：208 行全抄没用，**裸写 30 行内核**才算掌握
  （今天默写成功，说明连接/参数化/commit/关闭这四件事真的记住了）
- **环境变量是分环境的**：PyCharm 运行配置管 PyCharm，PowerShell 的 `$env:` 管那个窗口，
  `setx` 管整台电脑；代码只负责"读"，不负责"存"
- **REGEXP 词边界**：`(^| )DIABETES1( |$)` 匹配完整词，
  `LIKE '%DIABETES1%'` 会把 DIABETES10 也查出来

### 踩的坑
- `practice.py` 每次运行都会插入一条"测试"数据，记得清理
  （`DELETE FROM students WHERE name = '测试';`）
- PEP8 小规范：关键字参数不该有空格，`host="localhost"` 而不是 `host = "localhost"`

### 明天（2026-12-9 周三）
- 项目整理 3/3：加两个查询功能（按专业查、按成绩排序）
- 整理 `week4/` 目录，删掉临时文件
- LeetCode 1667（简单题）


## 2026-12-10（周四）· Week 4 收尾

### 今天完成
- `week4/student_manage.py` 增加两个查询功能，菜单扩到 6 项：
  - **5 按专业查询**：`WHERE major LIKE %s`，参数里拼 `%关键词%`，
    支持“计算”查到“计算机”
  - **6 按成绩查询**：上下限可留空，动态拼 SQL（`WHERE 1=1` + AND），
    结果按成绩降序
- 抽出 `print_students(rows)` 公共打印函数，三个查询功能复用，
  消除重复代码
- 菜单文本、`actions` 字典、无效选项提示（0–6）都同步更新
- `week4/README.md`：功能列表、菜单示例、设计说明（10 条）同步更新
- `week2/leetcode.sql`：追加 1667

### 今天学了
- **模糊查询的正确参数化写法**：
  ```python
  cursor.execute("... WHERE major LIKE %s", (f"%{keyword}%",))
  ```
  通配符拼在**参数里**，不是拼在 SQL 字符串里，所以不注入
- **动态 SQL 的两种做法**：
  - 拼接值 → 危险（注入）
  - 拼接**条件结构** + 参数列表 → 安全（`WHERE 1=1` + `AND xxx >= %s`）
- **`WHERE 1=1` 技巧**：后面统一用 `AND` 拼，不用判断“是不是第一个条件”
- **参数顺序必须和 `%s` 一一对应**，`params.append()` 的顺序决定绑定顺序
- **DRY 原则**：三个查询都要打印表格，抽成 `print_students()`，
  以后改表头只改一处
- **字符串函数**：`LEFT(name,1)`、`SUBSTRING(name,2)`、`UPPER`/`LOWER`、`CONCAT`

### 踩的坑
- 单参数元组的逗号：`(f"%{keyword}%",)`，少写逗号会报参数错误
- 加功能忘了改菜单文本和 `actions`，功能“写了但点不到”
- 动态 SQL 里 `WHERE 1=1` 不加也不报错，但后面拼 `AND` 就会语法错

### Week 4 收尾自测（10 项）
- [ ] `1` 查全部 → 5 条，表格对齐
- [ ] `2` 添加 → 新 id 出现，再查能看到
- [ ] `3` 修改 → 改成绩，再查生效
- [ ] `3` 修改不存在的 id → 提示“不存在”
- [ ] `4` 删除 → 确认后删掉
- [ ] `5` 按专业查“计算” → 2 条
- [ ] `6` 最低分 80 → 2 条，降序
- [ ] 年龄输 `abc` → 提示，不崩
- [ ] 菜单输 `9` → 提示 0–6
- [ ] 密码改错 → 提示中文，无 Traceback

### 明天（2026-12-11 周五）
- **Week 5 开始**：设计 `student-course-score` 5 张表
  （学生 / 课程 / 成绩 / 教师 / 班级）
- 建表 + 造测试数据 → `week5/schema.sql`
- LeetCode 1084（销售分析 III）


## 2026-12-11（周五）· Week 5 第 1 天

### 今天完成
- `week5/schema.sql`：5 表设计 + 建表 + 测试数据 + 4 条验证查询
  - `classes` 班级（id, name, grade）
  - `students` 学生（id, name, gender, class_id）
  - `teachers` 教师（id, name, subject）
  - `courses` 课程（id, name, credit, teacher_id）
  - `scores` 成绩（id, student_id, course_id, score, exam_date），中间表
  - 4 个外键 + 1 个唯一约束 `uk_student_course`
  - 测试数据：2 班级 / 4 学生 / 3 教师 / 3 课程 / 12 成绩
- 4 条验证查询：
  1. 各表行数（2/4/3/3/12）
  2. 学生 → 班级（2 表 JOIN）
  3. 课程 → 教师（2 表 JOIN）
  4. **5 表全连**（学生+班级+课程+教师+成绩，12 行）
- `week2/leetcode.sql`：追加 1084

### 今天学了
- **建表顺序 = 依赖顺序**：先建父表（classes/teachers/students/courses），
  最后建子表（scores），否则外键报 1215
- **删表顺序相反**：先删子表，再删父表，否则报 1451
- **脚本必须能重复执行**：开头加 `DROP TABLE IF EXISTS`，
  否则第二次跑 `CREATE TABLE` 报 1050，后面的 INSERT 全部中断
  （今天 scores 插不进去就是这个原因）
- **中间表设计**：`scores` 把学生和课程的**多对多**拆成两个一对多，
  并用 `UNIQUE (student_id, course_id)` 保证"一个学生一门课只有一条成绩"
- **实体 vs 属性**：教师名不能存进 `courses`（否则改名要改 N 行），
  要单独建 `teachers` 存 `teacher_id`
- **5 表 JOIN 的写法**：从中间表 `scores` 出发，分别向两边接，
  这样 4 条 JOIN 一次连完
- **`GROUP BY` + `MIN/MAX` 判断整组范围**：要判断"所有销售都在 Q1"，
  必须分组后用 `MIN >= 起` 且 `MAX <= 止`，不能用 `WHERE BETWEEN`

### 踩的坑
- **文件存错目录**：存成了 `week3/day26.sql`，应该是 `week5/schema.sql`
- **脚本没有 `DROP TABLE`**：重复执行时 `CREATE` 报 1050，
  SQLyog 中断后续语句，导致 `scores` 一条没插进去
- **注释里粘进了乱码**：`-- 教师`classes``classes``，不影响执行但要清理
- 手敲 SQL 时要防**中文全角逗号/括号**，会报 1064

### 明天（2026-12-12 周六）
- Week 5 第 2 天：写 10 条多表查询
  - 每个学生的总分/平均分/排名
  - 每门课的班级平均分、最高分、最低分
  - 哪个学生缺考（没有成绩记录的课程）
- 存 `week5/queries.sql`
- LeetCode 1141（用户活跃分钟数）


## 2026-12-12（周六）· Week 5 第 2 天

### 今天完成
- `week5/queries.sql`：10 条多表查询
  1. 每个学生总分 + 平均分（按总分降序）
  2. 总分排名（`ROW_NUMBER()` 窗口函数 + `LIMIT 4` 对比写法）
  3. 每门课平均分 / 最高 / 最低 / 参考人数
  4. 每个班级平均分
  5. 学生 + 班级 + 总分（3 表）
  6. 课程 + 教师 + 平均分（3 表）
  7. 总分高于全体平均总分的学生（子查询 + HAVING）
  8. 缺考记录（`CROSS JOIN` + `NOT EXISTS`）
  9. 每个班级每门课的平均分（两级分组）
  10. 90 分以上明细（5 表全连）
- `week2/leetcode.sql`：追加 1141

### 今天的预期结果（自己核对用）
| 查询 | 应有行数 | 关键数字 |
|---|---:|---|
| 1 总分平均分 | 4 | 李四 273.50 > 张三 259.50 > 赵六 251.50 > 王五 220.50 |
| 2 排名 | 4 | 名次 1–4 |
| 3 课程统计 | 3 | 数据库 85.13 / Python 84.50 / 网络 81.63 |
| 4 班级平均 | 2 | 计算机2101 88.83 / 软件2102 78.67 |
| 5 学生+班级+总分 | 4 | — |
| 6 课程+教师+均分 | 3 | — |
| 7 高于平均总分 | 2 | 全体均分 251.25 |
| 8 缺考 | 0 | 12 条成绩全覆盖 |
| 9 班级×课程 | 6 | 计算机2101 数据库 91.75 最高 |
| 10 ≥90 分 | 4 | 95 / 92 / 91 / 90 |

### 今天学了
- **窗口函数 `ROW_NUMBER() OVER (ORDER BY ...)`**：给分组结果排名，
  比 `LIMIT N` 精确（`LIMIT` 只是"取前 N 条"，不是"编号"）
- **`CROSS JOIN` 做全组合**：4 学生 × 3 课程 = 12 个组合，
  再 `NOT EXISTS` 反查缺考，这是"找缺失数据"的标准套路
- **子查询算全局平均**：`HAVING SUM(...) > (SELECT AVG(total) FROM (分组子查询) t)`
  —— 聚合结果不能直接嵌套，要套一层派生表
- **两级分组**：`GROUP BY c.id, co.id` 同时按班级和课程分组
- **日期区间左开右闭**：`> 起 AND <= 止`，用 `BETWEEN` 会多算一天

### 踩的坑
- **注释把 SQL 切断了**：第 9 条写成 `-- 每SELECT c.name ...`，
  注释文字和 SQL 混在一行，末尾还多了 `;个班级…`，会报 1064
  教训：注释单独一行，写完 SQL 再补注释
- 同一题写了两种写法（窗口函数 / LIMIT）时没有标注清楚，
  重看时容易搞混哪条是答案

### 明天（2026-12-13 周日）
- Week 5 第 3 天：把查询接进 Python
  - 用 pymysql 跑“班级成绩单”报表（每个学生 3 门课 + 总分 + 排名）
  - 存 `week5/report.py`
- 周日复盘
- LeetCode 1174（即时食物配送 II）


## 2026-12-13（周日）· 休息，计划顺延一天

### 情况
连续学了 30 天（11.13–12.12），今天状态不好，主动休息一天。

### 处理方式
不补课、不熬夜追进度，**只把今天的任务顺延到明天**，用掉原计划里的缓冲日：

| 日期 | 原计划 | 顺延后 |
|---|---|---|
| 12.13 日 | report.py + 复盘 | **休息** |
| 12.14 一 | 缓冲/补漏 | report.py + 周日复盘 |
| 12.15 二 | 限时测试 | 限时测试（不变） |
| 12.16 三 | 对答案 + README | 不变 |
| 12.17 四 | 整理 GitHub，第一阶段结束 | 不变 |
| 12.18 五 | 期末开始 | **不变** |

**期末考试日期没有动**，只吃掉缓冲日。这是排计划时留 12.14 当缓冲的意义。

### 明天（2026-12-14 周一）
- Week 5 第 3 天：把查询接进 Python
  - 用 pymysql 跑“班级成绩单”报表（每个学生 3 门课 + 总分 + 排名）
  - 存 `week5/report.py`
- 周日复盘（补）
- LeetCode 1174（即时食物配送 II）


## 2026-12-14（周一）· Week 5 第 3 天

### 今天完成
- `week5/report.py`：班级成绩单报表（106 行）
  - `fetch_scores()`：5 表 JOIN + **条件聚合行转列**，
    一条 SQL 把 12 行明细变成 4 行（一人一行、课程成列）
  - `add_rank()`：按总分排名，并列同分给同名次（`1,2,2,4` 标准排法）
  - `print_report()`：按班级分组打印，缺考显示"缺考"
- 用假数据干跑一遍，验证排名 `1/2/3/4` 和两班分组都正确
- `week2/leetcode.sql`：追加 1174

### 今天学了
- **行转列（透视）**：`MAX(CASE WHEN 课程 = 'xxx' THEN score END)`
  一个查询把"一个学生多行"变成"一个学生一行、课程成列"
  - 为什么用 `MAX`：不匹配的行返回 `NULL`，分组后 `MAX` 取出唯一非空值
- **并列同名次排法**：记录 `last_total`，只有总分变化时才更新名次，
  否则沿用上一个名次（`1,2,2,4`）
- **全局排名 vs 班内排名**：现在按全年级排；
  要班内排名用 `ROW_NUMBER() OVER (PARTITION BY class_id ORDER BY total DESC)`
- **元组 IN 子查询**：`(customer_id, order_date) IN (SELECT customer_id, MIN(order_date) ...)`
  一次匹配两个字段，用来找"每个客户的首单"
- **1173 vs 1174 的区别**：1173 算所有订单的即时率，1174 只算每个客户首单的即时率

### 踩的坑
- 中文对齐靠 `f"{'姓名':<6}"` 这种按字符数补空格，
  等宽字体下中文字符占两列，实际可能略偏——不影响数据正确性
- `SUM/AVG` 返回的是 `Decimal`，格式化要写 `f"{x:.2f}"`，不能用 `float()` 直接算（会丢精度）

### 周日复盘
- 档位：标准档（约 6–8 小时）
- 产出：全部完成（6 功能菜单、5 表 schema、10 条多表查询、report.py）
- 卡点：都是小问题，已解决
  （schema 缺 `DROP` 导致 scores 插不进、注释切断 SQL、文件存错目录）
- 下周最重要的一件事：**10 条查询闭卷写对**
  （12.17 前关掉答案从空白写，≥8 条算过关）

### 明天（2026-12-15 周二）
- Week 5 收尾：**60 分钟限时测试**
  - 从空白写 10 条多表查询（覆盖聚合、排名、缺考、两级分组）
  - 对照答案打分，错题记录
- 补 README（Week 5 部分）
- LeetCode 1211（查询结果的质量和占比）


## 2026-12-15（周二）· Week 5 结业测试

### 限时测试结果：9/10
闭卷 60 分钟，10 条多表查询，**对 9 条**。

| 题 | 内容 | 结果 |
|---|---|---|
| 1 | 每学生总分降序 | ✅ |
| 2 | 每课参考人数 + 均分 | ✅ |
| 3 | 每班最高分（班级+学生+分数） | ⚠️ 能跑出结果，但 `s.name` 不在 `GROUP BY` 里，属于取巧写法 |
| 4 | 学生 + 班级 + 均分（3 表） | ❌ 自评错（文件里看逻辑是对的，待确认具体错在哪） |
| 5 | 平均分 > 85 的课程 | ✅ |
| 6 | 没有成绩的学生 | ✅ |
| 7 | < 80 分明细 | ✅ |
| 8 | 每班每课最高分（两级分组） | ✅ |
| 9 | 总分前 2 | ✅ |
| 10 | 课程 + 教师 + 学分 + 均分 | ✅ |

### 从测试里暴露的问题
- **第 3 题的取巧**：`SELECT s.name ... GROUP BY c.id` 在 MySQL 里能跑，
  但它会"随便挑一个学生名"，结果刚好对。严格要用子查询或窗口函数。
  面试官一追问"你怎么保证拿到的是最高分那个学生"，取巧写法就露馅。
- **第 4 题待确认**：文件里的写法（`GROUP BY s.id, s.name, c.name` + `ORDER BY 均分 DESC`）
  逻辑上是正确的，需要核对当时报的错或实际输出。

### 今天学了
- **闭卷和开卷的差距**：开卷能写出来 ≠ 闭卷能写出来；
  9/10 说明套路记住了，但第 3 题那种"刚好对"的写法要警惕
- **`SELECT` 非聚合列不在 `GROUP BY` 里**：MySQL 默认允许（`ONLY_FULL_GROUP_BY` 关闭时），
  但标准 SQL 不允许，换数据库或开启严格模式就报错
- **`AVG(a/b) ≠ AVG(a)/AVG(b)`**：quality 这类"比值的平均"必须逐行算再平均

### 今天完成
- `week5/test.sql`：闭卷 10 条（9 对）
- `week2/leetcode.sql`：追加 1211

### 明天（2026-12-16 周三）
- Week 5 收尾 2/2：
  - 把第 3 题改成严格写法（子查询 / 窗口函数）
  - 更新 `week5/README.md`（或根 README 的 Week 5 部分）
  - 整理目录，检查 `.gitignore`
- LeetCode 1251（平均售价）


## 2026-12-16（周三）· Week 5 收尾

### 今天完成
- `week5/test.sql`：第 3 题补两种严格写法
  - A 子查询 + 元组匹配 `(class_id, score) IN (SELECT class_id, MAX(score) ...)`
  - B 窗口函数 `ROW_NUMBER() OVER (PARTITION BY c.id ORDER BY score DESC)` 取 `rn = 1`
- `week5/README.md`：5 表说明、关系图、约束、4 个文件说明、运行步骤、亮点
- `week2/leetcode.sql`：追加 1251

### 今天学了
- **`SELECT` 非聚合列不在 `GROUP BY` 里 = 取巧**：
  MySQL 默认模式能跑，但会给"任意一行"的值，
  结果碰巧对不代表逻辑对；开启 `ONLY_FULL_GROUP_BY` 直接报错
- **取每组最大值对应的整行，两种标准写法**：
  1. 子查询算 `MAX`，再用元组匹配回查（并列都能返回）
  2. 窗口函数 `ROW_NUMBER()` 分组编号取 1（并列要用 `RANK()`）
- **加权平均 ≠ 价格平均**：
  平均售价 = `SUM(units × price) / SUM(units)`，
  用 `AVG(price)` 会算成"单价平均"，差额可能很大
- **日期区间条件放 `ON` 还是 `WHERE`**：
  内连接时两者等价；外连接时必须放 `ON`

### 踩的坑
- 第 3 题原来"能跑出正确结果"，但写法不严谨——**这次是运气，不是能力**
- `AVG(price)` 这类"看起来对"的写法，需要拿具体数字验证才暴露

### 明天（2026-12-17 周四）
- **第一阶段收官**：
  - 整体自测：Week 1–5 关键 SQL 各写 1 条（5 条）
  - 盘点产出：文件清单、README、GitHub 提交记录
  - 写阶段性总结（做了什么、会了什么、还缺什么）
- LeetCode 1341（电影评分）


## 2026-12-18（周五）· 第一阶段收官

### 收官自测（5 条，闭卷）
| # | 题目 | 考点 |
|---|---|---|
| 1 | 每个用户订单数 + 总金额 | `LEFT JOIN` + `COUNT(o.id)` + `COALESCE` |
| 2 | `EXPLAIN` 判断走不走索引 | 索引 / `type` / `key` / `rows` |
| 3 | pymysql 参数化 INSERT + commit | 连接 / `%s` 占位 / 提交 |
| 4 | 每班每课最高分 | 4 表 JOIN + 两级分组 |
| 5 | 每个学生总分 + 排名 | 聚合 + `ROW_NUMBER()` |

参考结果：
- 用户订单：张三 4 / 1173.80、李四 3 / 777.90、王五 3 / 128.80
- 索引：`type=ref, key=idx_user_id, rows≈333`（无索引则 `ALL` / 1000）
- 班课最高分：计算机2101 95/92/91，软件2102 85/90/80
- 总分排名：李四 273.50(1)、张三 259.50(2)、赵六 251.50(3)、王五 220.50(4)

### 第一阶段总结（11.13–12.18，36 天）
- **会了**：
  - MySQL：建表/外键/约束、单表与多表查询、子查询、`EXISTS`、`UNION`、`CASE`
  - 索引：最左前缀、覆盖索引、回表、选择性、`EXPLAIN` 分析
  - 事务：ACID、隔离级别三种现象、`COMMIT`/`ROLLBACK`
  - Python：pymysql 连接、参数化查询、增删改查、异常处理、菜单程序
  - 工程：README 写法、依赖锁版本、`.gitignore`、配置走环境变量
  - 建模：5 表设计（一对多 / 多对多 / 中间表 / 唯一约束）
  - 分析：行转列、窗口函数排名、加权平均、反连接找缺失
- **产出**：5 个 week 目录、`notes.md` 累计 1200+ 行、LeetCode SQL 50 通过 21 题
- **还缺**：FastAPI、部署、RAG（寒假补）
- **数据**：`study_db` 里 5 表 12 条成绩（教务场景）+ 原订单 5 表

### 下一阶段：期末复习（12.18–1.15）
- 档位：保底档，每天 1 小时（30 分钟 SQL + 30 分钟专业课）
- 考试周（1.1–1.10）：每天 10–30 分钟，只复习旧 SQL
- 每周日：跑一遍 week1–5 的 sql，确认还能跑
- 原则：**期末优先保绩点，学习降级但不归零**
- 寒假（1.15 起）：每天 3 小时，FastAPI + RAG v1
