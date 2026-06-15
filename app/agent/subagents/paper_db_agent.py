"""
论文数据库查询子智能体配置模块

将 prompts.yml 中的 paper_db 配置与 MySQL 数据库工具组装成 DeepAgents 可识别的字典式子智能体
"""

from app.agent.prompts import sub_agents_content
from app.tools.paper_db_tools import list_sql_tables, get_table_data, execute_sql_query

paper_db_agent = {
    "name": sub_agents_content["paper_db"]["name"],
    "description": sub_agents_content["paper_db"]["description"],
    "system_prompt": sub_agents_content["paper_db"]["system_prompt"],
    "tools": [list_sql_tables, get_table_data, execute_sql_query],
}
