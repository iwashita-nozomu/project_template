# 文書一覧

使った外部資料は、参照した設計書や報告書にリンクまたは DOI と、その資料が裏づける内容を記録します。

- [Docker 環境](../docker/README.md)
- [C++ のビルド構成](design/cpp-build-layout.md)
- [実験の作業手順](design/experiment-workflow.md)

## エージェント向け指示の更新

[AGENTS.md](../AGENTS.md) は AgentCanon の共通指示と [テンプレート固有の指示](agent-canon/consumer-root-instructions.md) を合成したファイルです。更新時は AgentCanon のソースを用意し、テンプレートのルートで次を実行します。

```bash
agent-canon compose-consumer-entrypoint \
  --source-root /path/to/agent-canon \
  --base /path/to/agent-canon/ROOT_AGENTS.md \
  --specific documents/agent-canon/consumer-root-instructions.md \
  --output ./AGENTS.md
```
