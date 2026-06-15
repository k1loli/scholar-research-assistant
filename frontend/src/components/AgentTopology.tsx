import { CloudServerOutlined, DatabaseOutlined, FileSearchOutlined } from "@ant-design/icons";

const agents = [
  {
    icon: <CloudServerOutlined aria-hidden />,
    name: "网络搜索助手",
    detail: "公开互联网检索，适合最新学术动态、会议信息、学者研究与公开论文",
  },
  {
    icon: <DatabaseOutlined aria-hidden />,
    name: "数据库查询助手",
    detail: "MySQL 论文元数据、学者信息、引用统计与研究领域分析",
  },
  {
    icon: <FileSearchOutlined aria-hidden />,
    name: "RAGFlow 助手",
    detail: "内部学术论文 PDF 全文、研究报告、课题文档与私有知识库问答",
  }
];

export function AgentTopology() {
  return (
    <section className="console-panel topology-panel" aria-labelledby="topology-title">
      <div className="panel-heading">
        <div>
          <span className="panel-kicker">ROUTING MAP</span>
          <h2 id="topology-title">多智能体路由</h2>
        </div>
      </div>
      <div className="agent-hub">
        <div className="main-agent-node">
          <span>MAIN</span>
          <strong>调度主智能体</strong>
        </div>
        <div className="agent-links" aria-hidden>
          <span />
          <span />
          <span />
        </div>
        <div className="agent-node-list">
          {agents.map((agent) => (
            <div className="agent-node" key={agent.name}>
              <div className="agent-node-icon">{agent.icon}</div>
              <div>
                <strong>{agent.name}</strong>
                <p>{agent.detail}</p>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
