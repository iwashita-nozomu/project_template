# 実験の作業手順

<!--
@dependency-start
contract design
responsibility Defines experiment branch ownership, placement, and report boundaries.
downstream design ../../experiments/README.md experiment placement guide
@dependency-end
-->

実験のソース・設定・結果・報告は、親リポジトリの `experiments/` 配下に置きます。外部の分析ツールを実験ランナーの依存にしません。

## ブランチと成果物

実験ブランチにその実験のソース、設定、README を置きます。`main` には共通の実験基盤と公開する要約・報告を置きます。再利用できるプロダクト側の変更とテストは、`main` を起点とする別の変更として取り込みます。統合中は実験ブランチの履歴を残し、実験ブランチを整理する前に原稿と、実行したソース・結果を参照できる情報を保存します。

```text
experiments/<topic>/
├── README.md
├── CMakeLists.txt  # C++ 実験の場合
├── <実行コードと設定>
└── result/<run-name>/
```

各実験の README には、実行コマンド、ソースの版、設定、実行環境、出力先と後片づけの手順を書きます。C++ の実験は独自の `CMakeLists.txt` を持ち、独立したプロジェクトとしても `add_subdirectory()` から取り込む形でも構成できます。独立した場合は構成コマンドと Git 管理外のビルド先を明記します。ライブラリの利用と依存の宣言は [C++ のビルド構成](cpp-build-layout.md) を参照してください。

実行時の出力は `result/<run-name>/` に置き、読者向けの報告は [報告書の書き方](../../experiments/report/README.md) に沿って `experiments/report/<run-name>.md` にまとめます。
