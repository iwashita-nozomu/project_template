# プロジェクトテンプレート

Python・C++ の開発や実験に使う出発点です。既存のクローンでは [初期作業手順](InitialWorkflow.md) から始めてください。

## 基本コマンド

- コンテナの作成と利用：[Docker 環境](docker/README.md)
- GitHub の [CI](.github/workflows/ci.yml) は Compose 設定を確認します。

## ディレクトリ構成

| 場所 | 内容 |
| --- | --- |
| `AGENTS.md` | エージェント向けのリポジトリ指示 |
| `include/` | C++ の公開ヘッダー |
| `src/` | 実装 |
| `test/` | 検証コード |
| `experiments/` | 実験 |
| `documents/` | 設計・保守文書 |
| `docker/` | コンテナ設定例 |
| `workspace/` | Git の管理対象外の作業領域 |

これら4つは空の置き場です。C++ の実装・実験・検証を追加する場合は [C++ のビルド構成](documents/design/cpp-build-layout.md) を参照してください。設計・保守文書は [文書一覧](documents/README.md) にあります。

## ライセンス

テンプレートは [Apache License 2.0](LICENSE) に従います。外部依存にはそれぞれのライセンスが適用されます。
