@~/agent-canon/ROOT_AGENTS.md

# リポジトリ固有の指示

共通指示は AgentCanon が導入する `~/agent-canon/ROOT_AGENTS.md` を参照する。このリポジトリには複製しない。

このファイルはひな形。派生リポジトリでは先頭の `@` 参照を残し、以下の固有指示を実際の構成・ビルド・検証手順に合わせて書き換える。該当しない案内は削除する。

- 作業の入口は [初期作業手順](InitialWorkflow.md)。ビルドと実行は [Docker 環境](docker/README.md) を参照する。
- C++ の設定と依存は [対象ディレクトリ](documents/design/cpp-build-layout.md) が持つ。実験を追加するときは [実験の作業手順](documents/design/experiment-workflow.md) に従う。
