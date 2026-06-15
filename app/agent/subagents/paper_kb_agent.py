"""
学术知识库子智能体配置模块

将 prompts.yml 中的 paper_kb 配置与 RAGFlow 工具组装成 DeepAgents 可识别的字典式子智能体
"""

from app.agent.prompts import sub_agents_content
from app.tools.ragflow_tools import get_assistant_list, create_ask_delete

paper_kb_agent = {
    "name": sub_agents_content["paper_kb"]["name"],
    "description": sub_agents_content["paper_kb"]["description"],
    "system_prompt": sub_agents_content["paper_kb"]["system_prompt"],
    "tools": [get_assistant_list, create_ask_delete],
}
