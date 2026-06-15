"""
论文数据库工具模块

封装 MySQL 查询工具，供论文数据库查询子智能体使用：
- list_sql_tables：列出所有可用的数据库表
- get_table_data：读取指定表的前 100 行数据
- execute_sql_query：执行任意自定义 SQL 查询
"""

import os

import mysql.connector
from dotenv import load_dotenv
from langchain_core.tools import tool

from app.api.monitor import monitor

load_dotenv()

MYSQL_CONFIG = {
    "host": os.getenv("MYSQL_HOST", "localhost"),
    "port": int(os.getenv("MYSQL_PORT", "3307")),
    "user": os.getenv("MYSQL_USER", "root"),
    "password": os.getenv("MYSQL_PASSWORD", "root"),
    "database": os.getenv("MYSQL_DATABASE", "scholar_db"),
    "charset": os.getenv("MYSQL_CHARSET", "utf8mb4"),
    "collation": os.getenv("MYSQL_COLLATION", "utf8mb4_unicode_ci"),
    "sql_mode": os.getenv("MYSQL_SQL_MODE", "TRADITIONAL"),
    "autocommit": True,
}


def _get_connection():
    """获取 MySQL 数据库连接"""
    return mysql.connector.connect(**MYSQL_CONFIG)


@tool
def list_sql_tables() -> str:
    """
    列出当前数据库中所有可用的表

    这是使用数据库查询助手的第一步：了解数据库中有哪些表可以用来回答用户问题
    :return: 表名列表及每张表的简要信息
    """
    monitor.report_tool(
        tool_name="论文数据库工具",
        args={"action": "list_sql_tables"},
    )

    conn = _get_connection()
    try:
        cursor = conn.cursor()
        cursor.execute("SHOW TABLES")
        tables = [row[0] for row in cursor.fetchall()]

        result_lines = [f"数据库 {MYSQL_CONFIG['database']} 中共有 {len(tables)} 张表:\n"]
        for t in tables:
            cursor.execute(f"DESCRIBE `{t}`")
            columns = cursor.fetchall()
            col_info = ", ".join([f"{col[0]}({col[1]})" for col in columns])
            result_lines.append(f"  - {t}: {col_info}")

        return "\n".join(result_lines)
    finally:
        cursor.close()
        conn.close()


@tool
def get_table_data(table_name: str) -> str:
    """
    读取指定表的前 100 行数据，用于快速预览数据内容和字段信息

    在编写复杂 SQL 查询之前，先通过此工具了解表中实际包含什么数据
    :param table_name: 要预览的表名
    :return: 表中前 100 行数据（JSON 格式）
    """
    monitor.report_tool(
        tool_name="论文数据库工具",
        args={"action": "get_table_data", "table_name": table_name},
    )

    conn = _get_connection()
    try:
        cursor = conn.cursor(dictionary=True)
        cursor.execute(f"SELECT * FROM `{table_name}` LIMIT 100")
        rows = cursor.fetchall()

        import json
        return json.dumps(rows, ensure_ascii=False, default=str, indent=2)
    except Exception as e:
        return f"读取表 {table_name} 数据时出错: {str(e)}"
    finally:
        cursor.close()
        conn.close()


@tool
def execute_sql_query(query: str) -> str:
    """
    执行自定义 SQL 查询，用于需要复杂筛选、联结或聚合的论文数据检索

    注意：此工具只执行 SELECT 查询，不允许执行 INSERT/UPDATE/DELETE/DROP 等修改操作
    :param query: 要执行的 SELECT SQL 查询语句
    :return: 查询结果（JSON 格式）
    """
    monitor.report_tool(
        tool_name="论文数据库工具",
        args={"action": "execute_sql_query", "query": query[:200]},
    )

    query_upper = query.strip().upper()
    if not query_upper.startswith("SELECT") and not query_upper.startswith("SHOW"):
        return "错误：只允许执行 SELECT 和 SHOW 查询，不允许修改数据"

    conn = _get_connection()
    try:
        cursor = conn.cursor(dictionary=True)
        cursor.execute(query)
        rows = cursor.fetchall()

        import json
        return json.dumps(rows, ensure_ascii=False, default=str, indent=2)
    except Exception as e:
        return f"执行 SQL 查询时出错: {str(e)}"
    finally:
        cursor.close()
        conn.close()
