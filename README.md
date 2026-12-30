# プロジェクトテンプレート

Python・C++ の開発や実験に使う出発点です。派生レポではタイトルと次の説明を、実際のプロジェクトの内容に書き換えます。

## 目的と基本アイデア

- 目的：何を実現・検証するレポか。背景、解くべき問題、対象と範囲。
- 基本アイデア：目的を達成するための核となる考え方。

この README は恒久的な説明の正本です。初回の具体的な作業は [InitialWorkflow.md](InitialWorkflow.md) に記載し、ここに作業リストや途中結果を重ねません。

## 基本コマンド

- コンテナの作成と利用：[Docker 環境](docker/README.md)
- GitHub の [CI](.github/workflows/ci.yml) は Compose 設定を確認します。

## ファイルとディレクトリの役割

| 場所 | 内容 |
| --- | --- |
| `include/` | C++ の公開ヘッダー |
| `src/` | 実装 |
| `test/` | 検証コード |
| `README.md` | プロジェクトの恒久的な説明・目的・基本アイデア |
| `InitialWorkflow.md` | 初回の具体的な作業内容・順序・成果物 |
| `AGENTS.md`（必要時） | プロジェクト固有のエージェント指示（共通指示は複製しない） |
| `experiments/` | [実験の作業手順](experiments/README.md)、個別実験の README・設定・コード・報告 |
| `data/` | [外部データへの固定リンクと配置手順](data/README.md) |
| `documents/design/` | 現行のモデル・設計・実装境界 |
| `docker/` | コンテナ設定例 |
| `workspace/` | Git の管理対象外の作業領域 |

C++ の実装・実験・検証を追加する場合は
[C++ のビルド構成](documents/design/cpp-build-layout.md) を参照してください。
設計・保守文書は [文書一覧](documents/README.md) にあります。

## ライセンス

テンプレートは [Apache License 2.0](LICENSE) に従います。外部依存にはそれぞれのライセンスが適用されます。
