# 学生管理系统（Python + MySQL）

Week 4 练习项目：用 Python 操作 MySQL，实现学生信息的增删改查。

## 功能

- 查看全部学生（表格对齐显示）
- 添加学生（姓名非空、年龄 1–120、成绩 0–100 校验）
- 修改学生（可只改成绩或只改专业）
- 删除学生（二次确认，防误删）
- 按专业模糊查询（如输入“计算”能查到“计算机”）
- 按成绩区间查询（上下限可留空），结果按成绩降序
- 输入非法时不崩溃，提示后回到菜单

## 技术栈

| 组件 | 版本 | 用途 |
|---|---|---|
| Python | 3.14 | 运行环境 |
| PyMySQL | 1.2.4 | MySQL 驱动 |
| MySQL | 8.x | 数据库 |

## 目录

```
week4/
├── day20.py              # 第一步：连接 + 查询
├── day21.py              # 第二步：增删改 + 参数化查询
├── student_manage.py     # 最终版：菜单式管理
├── requirements.txt      # 依赖
└── README.md
```

## 数据库准备

在 MySQL（SQLyog / 命令行均可）中执行：

```sql
CREATE DATABASE IF NOT EXISTS study_db DEFAULT CHARSET utf8mb4;
USE study_db;

CREATE TABLE IF NOT EXISTS students (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  age INT,
  major VARCHAR(50),
  score DECIMAL(5,2)
);

INSERT INTO students (name, age, major, score) VALUES
('张三', 19, '计算机', 85.50),
('李四', 20, '软件工程', 92.00),
('王五', 19, '计算机', 78.00),
('赵六', 21, '网络工程', 66.50),
('孙七', 20, '软件工程', 88.00);
```

## 运行

```powershell
# 1. 安装依赖
python -m pip install -r requirements.txt

# 2. 设置数据库密码（不要写进代码--->不安全）
#    Windows PowerShell
$env:MYSQL_PASSWORD="你的MySQL密码"
#    macOS / Linux
#    export MYSQL_PASSWORD="你的MySQL密码"

# 3. 启动
python student_manage.py
```

运行后会看到菜单：

```
========== 学生管理系统 ==========
  1. 查看全部学生
  2. 添加学生
  3. 修改学生
  4. 删除学生
  5. 按专业查询
  6. 按成绩查询
  0. 退出
==================================
请选择:
```

## 设计说明

| 设计 | 为什么这么做 |
|---|---|
| `get_conn()` 封装连接 | 连接参数只写一次，改密码只改一处 |
| 全部使用 `%s` 参数化 | 防 SQL 注入；拼接字符串会被注入 |
| `actions` 字典分发菜单 | 加功能只改字典，不用改一长串 if/elif |
| `print_students()` 复用 | 三个查询功能共用一套表格打印，避免复制粘贴 |
| 动态 SQL 用 `WHERE 1=1` + 参数列表 | 只拼条件结构，值仍走 `%s`，既不注入也不用判断"第一个条件" |
| 输入统一走校验函数 | 非法输入返回 `None`，主流程判断后中止，不写脏数据 |
| 修改前先 `SELECT` | 确认记录存在，避免"改了 0 行还以为成功" |
| 删除二次确认 | 输入 `y` 才执行，防误删 |
| `commit()` 显式提交 | 不提交事务，数据不会落库 |
| 错误码转中文 | `1045`/`1049`/`1146`/`2003` 转成可读提示，不甩英文堆栈 |

## 已测试的场景

- 正常流程：查 → 增 → 改 → 删 → 再查
- 非法输入：菜单选 `9`、姓名为空、年龄 `abc`、年龄 `200`、成绩 `150`、修改不存在的 id
- 结果：均给出提示并回到菜单，无异常退出

## 截图

查看全部学生：

![查看全部](screenshot.png)

按专业查询（输入「计算」）：

![按专业查询](screenshot_major.png)

按成绩查询（最低分 80，不限最高分，按成绩降序）：

![按成绩查询](screenshot_score.png)