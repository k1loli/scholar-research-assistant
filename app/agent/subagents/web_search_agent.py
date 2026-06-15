"""
学术网络搜索子智能体配置模块

将 prompts.yml 中的 web_search 配置与 internet_search 工具组装成 DeepAgents 可识别的字典式子智能体
"""

from app.agent.prompts import sub_agents_content
from app.tools.tavily_tool import internet_search

web_search_agent = {
    "name": sub_agents_content["web_search"]["name"],
    "description": sub_agents_content["web_search"]["description"],
    "system_prompt": sub_agents_content["web_search"]["system_prompt"],
    "tools": [internet_search],
}
