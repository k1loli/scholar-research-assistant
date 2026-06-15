# ScholarResearch - 对话式多智能体学术文献综述系统

基于 DeepAgents 的多智能体学术文献综述助手。以"一主三从"架构组织学术网络搜索、
论文数据库查询和学术知识库检索三大信息渠道，支持自动生成文献综述 Markdown 和 PDF。

## 系统架构

```
用户任务
  → FastAPI 接口接收请求
  → run_deep_agent 创建会话目录并写入上下文
  → 主智能体分析任务
  → 分派给学术网络搜索助手 / 论文数据库查询助手 / 学术知识库助手
  → 主智能体汇总多来源信息
  → 调用文件工具生成 Markdown / PDF
  → monitor 通过 WebSocket 推送进度
  → 前端展示事件、答案和文件列表
```

## 智能体与工具

| 归属 | 能力 | 工具 |
|------|------|------|
| 主智能体 | 任务规划、助手调度、结果汇总、文件交付 | `read_file_content`、`generate_markdown`、`convert_md_to_pdf` |
| 学术网络搜索助手 | 检索互联网公开学术信息、最新论文、会议动态 | `internet_search` (Tavily) |
| 论文数据库查询助手 | 发现表名、预览表结构和样本数据、执行 SQL | `list_sql_tables`、`get_table_data`、`execute_sql_query` |
| 学术知识库助手 | 发现可用知识库助手，向内部知识库提问 | `get_assistant_list`、`create_ask_delete` (RAGFlow) |

## 技术栈

| 模块 | 技术 |
|------|------|
| 智能体框架 | DeepAgents + LangGraph |
| 大模型接入 | OpenAI 兼容接口 (通义千问 / DeepSeek / GPT 等) |
| 网络搜索 | Tavily |
| 结构化数据 | MySQL + mysql-connector-python |
| 私有知识库 | RAGFlow + ragflow-sdk |
| 文件处理 | pypdf / python-docx / pandas / ReportLab |
| 后端接口 | FastAPI + Uvicorn |
| 实时通信 | WebSocket |
| 前端 | React + Vite + Ant Design + Tailwind CSS |

## 快速开始

### 1. 准备环境

- Python 3.12+
- uv
- Docker & Docker Compose
- Node.js & pnpm
- 可用的大模型 API Key
- Tavily API Key (免费注册可用)

### 2. 安装后端依赖

```bash
uv sync
```

### 3. 配置环境变量

```bash
cp .env.example .env
# 按实际情况修改 .env 中的 API Key 和服务地址
```

### 4. 启动 MySQL 论文数据库

```bash
docker compose -f docker/docker-compose.yaml up -d
```

数据库包含 15 篇经典论文元数据和 10 位知名学者信息（涵盖 AI、生物学、物理学、环境科学）。

### 5. 启动后端

```bash
uv run uvicorn app.api.server:app --host 0.0.0.0 --port 8000 --reload
```

### 6. 启动前端

```bash
cd frontend
pnpm install
pnpm dev
```

### 7. 试试这些任务

```text
查询人工智能领域引用量最高的论文，生成一份 Markdown 报告。
```

```text
搜索 2024-2026 年大语言模型的研究趋势，结合论文数据库中的相关信息，
生成一份 PDF 文献综述。
```

```text
请先读取我上传的论文，再结合公开资料整理一份研究摘要。
```

## 项目结构

```
scholar-research-assistant/
├── app/
│   ├── agent/
│   │   ├── subagents/              # 学术搜索、论文数据库、知识库三个子智能体
│   │   ├── llm.py                  # OpenAI 兼容模型初始化
│   │   ├── main_agent.py           # 主智能体组装与 run_deep_agent 执行入口
│   │   └── prompts.py              # 读取 app/prompt/prompts.yml
│   ├── api/
│   │   ├── context.py              # ContextVar 保存 thread_id 和 session_dir
│   │   ├── monitor.py              # 工具调用、助手调用、结果和异常事件推送
│   │   └── server.py               # FastAPI 任务、上传、文件、下载、WebSocket 接口
│   ├── prompt/
│   │   └── prompts.yml             # 主智能体和子智能体提示词配置
│   ├── ragflow/                    # RAGFlow 配置和基础调用示例
│   ├── tools/                      # Tavily、MySQL、RAGFlow、文件读取、Markdown、PDF 工具
│   ├── utils/                      # 路径解析、Markdown/PDF 底层转换等普通 Python 工具
│   ├── output/                     # 运行时生成：每个会话的 Markdown、PDF 等产物
│   └── updated/                    # 运行时生成：用户上传文件的会话暂存目录
├── docker/
│   ├── docker-compose.yaml         # 本地 MySQL 环境
│   └── mysql/mysql.sql             # 论文、学者模拟数据
├── frontend/                       # React + Vite 前端项目
├── .env.example                    # 环境变量示例
├── pyproject.toml                  # Python 项目依赖声明
├── requirements.txt                # 依赖清单
└── uv.lock                         # uv 锁定文件
```
