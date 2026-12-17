# プロジェクトテンプレート

Python・C++ の開発や実験に使う出発点です。既存のクローンでは [初期作業手順](InitialWorkflow.md) から始めてください。

## 基本コマンド

- C++ のビルドとテスト：[検証手順](test/cpp/README.md)
- コンテナの作成と利用：[Docker 環境](docker/README.md)
- GitHub の [CI](.github/workflows/ci.yml) はライブラリと独立した C++ 検証ケースをビルドし、テストと AgentCanon 指示の構成チェックを実行します。

## ディレクトリ構成

| 場所 | 内容 |
| --- | --- |
| `AGENTS.md` | エージェント向けのリポジトリ指示 |
| `CMakeLists.txt`、`include/`、`src/` | C++ ライブラリの設定、公開ヘッダー、実装 |
| `experiments/` | 実験 |
| `documents/` | 設計・保守文書 |
| `docker/` | コンテナ設定例 |
| `test/` | C++ の検証ケースとテンプレートのチェック |
| `workspace/` | Git の管理対象外の作業領域 |

ライブラリ・実験・検証ケースの依存関係は [C++ のビルド構成](documents/design/cpp-build-layout.md) を参照してください。設計・保守文書は [文書一覧](documents/README.md) にあります。

## ライセンス

テンプレートは [Apache License 2.0](LICENSE) に従います。外部依存にはそれぞれのライセンスが適用されます。
