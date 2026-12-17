# 実験報告

<!--
@dependency-start
contract design
responsibility Documents durable reader-facing reports for concrete experiment runs.
upstream design ../README.md experiment placement guidance
upstream design ../../documents/design/experiment-workflow.md report boundary
@dependency-end
-->

実行ごとに報告書を1本作り、`experiments/<topic>/result/<run-name>/` の結果に結び付けます。

- 検証した問いと比較対象
- 実行コマンド、ブランチ、コミットの完全な SHA、設定
- 結果の取得方法と、再現に必要な実行環境
- 主な生成ファイルとチェックサム
- 結果の限界と次の対応

実行コードが生成しないマニフェストやログを、あるかのように記載しません。報告書は文書の変更として `main` に置きます。
