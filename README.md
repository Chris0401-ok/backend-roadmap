# backend-roadmap

2026.11.13 开始，目标：Python 后端 + AI 应用。

先拿 8-10k 入行，12k 是冲刺目标。计划见本地《后端上岸作战地图 v2》。

## 进度

- [x] **Week 1**（11.13–11.19）：建库建表、CRUD、单表查询、聚合、JOIN 入门
- [x] **Week 2**（11.20–11.26）：5 表体系、多表 JOIN、子查询、EXISTS、UNION / CASE、外键
- [x] **Week 3**（11.27–12.3）：索引（最左前缀 / 覆盖索引 / 选择性）、事务（ACID / 隔离级别 / 回滚）
- [x] **Week 4**（12.4–12.10）：Python + pymysql（连接、增删改、6 功能菜单系统、README + 截图）
- [x] **Week 5**（12.11–12.17）：5 表设计 + 10 条多表查询 + 报表 + 闭卷测试（9/10）

> **第一阶段（11.13–12.18）已完成**：MySQL 基础 → 进阶查询 → 索引/事务 → Python 操作数据库 → 5 表整合。
> 下一阶段：期末复习（12.18–1.15，保底档），寒假（1.15 起）进入 FastAPI + RAG。

## 目录结构

```
backend-roadmap/
├── notes.md                  # 每日笔记 + 每周复盘
├── week1/
│   ├── day01.sql             # 建库建表、基础查询
│   ├── day02.sql             # UPDATE/DELETE/NULL/IN/DISTINCT、聚合
│   ├── day03.sql             # 限时测试 10 条
│   ├── day04.sql             # 聚合加练 + JOIN 预习
│   ├── day05.sql             # JOIN + LEFT JOIN 练习
│   └── day06.sql             # ON vs WHERE + 混合查询
└── week2/
    ├── day07.sql             # 5 张表 + 6 条多表 JOIN
    ├── day08.sql             # 9 条 JOIN 加练 + 4 个外键
    ├── day09.sql             # 5 条子查询
    ├── day10.sql             # 5 条 EXISTS / NOT EXISTS
    ├── day11.sql             # UNION / CASE
    ├── day12.sql             # Week 2 限时测试（8 条，7 对）
    ├── er.png                # 5 表 ER 图
    └── leetcode.sql          # LeetCode SQL 50 题解（175–620）
```

## Week 3 产出

```
week3/
├── day13.sql            # 索引基础 + 最左前缀实验
├── day14.sql            # orders 加索引 + EXPLAIN 前后对比
├── day15.sql            # 事务：COMMIT / ROLLBACK 转账演示
├── day16.sql            # 隔离级别：脏读 / 不可重复读 / 幻读 实验
├── day17.sql            # 覆盖索引 / 回表 / filesort / 选择性
├── day18.sql            # 事务交付物：建表 + COMMIT + ROLLBACK + 余额不足
├── day19.sql            # Week 3 结业测试（5 条，4 对）
├── explain.md           # EXPLAIN 对比报告（截图 + 字段解释 + 结论）
├── explain_before.png   # 加索引前：type=ALL, key=NULL, rows=1000
└── explain_after.png    # 加索引后：type=ref, key=idx_user_id, rows=333
```

## Week 4 产出

```
week4/
├── day20.py             # pymysql 连接 MySQL，查全部学生
├── day21.py             # pymysql 增删改 + 参数化查询
├── student_manage.py    # 学生管理系统（菜单：查/增/改/删）
├── requirements.txt     # 依赖：pymysql==1.2.4
├── README.md            # 项目说明 + 运行步骤
└── screenshot.png       # 运行截图
```

项目详细说明见 [week4/README.md](week4/README.md)。

## Week 5 产出

```
week5/
├── schema.sql           # 5 表设计（classes/students/teachers/courses/scores）+ 测试数据 + 验证查询
├── queries.sql          # 10 条多表查询（聚合 / 排名 / 缺考 / 两级分组 / 5 表全连）
├── report.py            # pymysql 班级成绩单（5 表 JOIN + 行转列 + 排名）
├── test.sql             # Week 5 结业测试：闭卷 10 条（9 对）
└── README.md            # 项目说明（5 表、约束、运行方式、亮点）
```

表关系：

```
classes 1 ──< students
teachers 1 ──< courses
students >──< courses   通过 scores 中间表（含唯一约束 uk_student_course）
```

运行方式：

```powershell
$env:MYSQL_PASSWORD="你的密码"
python week4/day20.py
```

## 数据库

库名 `study_db`，5 张表：

| 表 | 说明 | 关键字段 |
|---|---|---|
| `users` | 用户 | id, name, age, city |
| `orders` | 订单 | id, user_id, product, amount, quantity, order_date, status |
| `order_items` | 订单明细 | id, order_id, product_id, quantity |
| `products` | 商品 | id, name, price, category_id |
| `categories` | 分类 | id, name |

表关系：

```
users 1 ──< orders 1 ──< order_items >── products >── categories
```

外键 4 个：`orders.user_id`、`order_items.order_id`、`order_items.product_id`、`products.category_id`。

## LeetCode SQL 50 进度

| 题号 | 题名 | 考点 |
|---:|---|---|
| 175 | 组合两个表 | LEFT JOIN |
| 181 | 超过经理收入的员工 | 自连接 |
| 182 | 查找重复的电子邮箱 | GROUP BY + HAVING |
| 183 | 从不订购的客户 | LEFT JOIN + IS NULL |
| 196 | 删除重复的电子邮箱 | DELETE + JOIN |
| 197 | 上升的温度 | 自连接 + DATEDIFF |
| 595 | 大的国家 | OR 两个条件 |
| 620 | 有趣的电影 | 取模 + ORDER BY |
| 627 | 变更性别 | UPDATE + CASE |
| 596 | 超过 5 名学生的课 | GROUP BY + HAVING |
| 584 | 寻找用户推荐人 | NULL 参与比较 |
| 586 | 订单最多的客户 | GROUP BY + ORDER BY COUNT |
| 607 | 销售员 | NOT IN / NOT EXISTS |
| 610 | 判断三角形 | CASE + 三条件 AND |
| 1148 | 文章浏览 I | DISTINCT + 列别名 |
| 1173 | 即时食物配送 I | IF 计数 + ROUND |
| 1729 | 求关注者的数量 | GROUP BY + COUNT |
| 1517 | 查找拥有有效邮箱的用户 | REGEXP |
| 1527 | 患某种疾病的患者 | REGEXP 词边界 |
| 1667 | 修复表中的名字 | 字符串函数拼接 |
| 1084 | 销售分析 III | GROUP BY + MIN/MAX |
| 1141 | 查询近 30 天活跃用户数 | COUNT DISTINCT + 日期区间 |
| 1174 | 即时食物配送 II | 元组 IN + 首单 |
| 1211 | 查询结果的质量和占比 | 比值的平均 + 条件计数 |
| 1251 | 平均售价 | 加权平均 |

## 学到的东西

- `ON` 决定“两张表怎么连”，`WHERE` 决定“连完留哪些行”；`LEFT JOIN` 的右表条件写进 `WHERE` 会退化成 `INNER JOIN`
- `LEFT JOIN` 统计数量用 `COUNT(右表.id)`，不能用 `COUNT(*)`
- 子查询三种：标量、`IN`、相关子查询（内层引用外层字段）
- `NOT IN` 遇到 `NULL` 返回空 → 优先 `NOT EXISTS`
- `UNION` 去重且慢，`UNION ALL` 不去重且快
- `SUM(CASE WHEN 条件 THEN 1 ELSE 0 END)` 做条件计数，`ELSE 0` 不能省
- 查询不出结果时，先 `SELECT COUNT(*)` 确认数据，再怀疑 SQL