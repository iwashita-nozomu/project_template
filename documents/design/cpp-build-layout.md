# C++ のビルド構成

<!--
@dependency-start
contract design
responsibility Defines reusable library, dependency, experiment, and validation CMake ownership.
downstream implementation ../../CMakeLists.txt library entrypoint
downstream implementation ../../include/project/version.hpp public interface
downstream implementation ../../src/version.cpp production implementation
downstream implementation ../../test/cpp/version/CMakeLists.txt standalone validation project
@dependency-end
-->

ルートの CMake プロジェクトはライブラリとその依存関係だけを構成します。ルートを単独で構成した場合も、実験や検証のプロジェクトは読み込みません。

| 場所 | 役割 |
| --- | --- |
| `CMakeLists.txt` | ライブラリのターゲット、依存関係、インストール規則 |
| `experiments/<topic>/CMakeLists.txt` | 実験用の実行ファイルと固有の依存関係 |
| `test/cpp/<case>/CMakeLists.txt` | 検証用の実行ファイルと固有の依存関係 |

## 依存関係とライブラリの利用

ライブラリの依存はルートで `FetchContent_Declare()` と `FetchContent_MakeAvailable()` を使って宣言します。Git の依存先は完全なコミット SHA で固定し、依存ターゲットは公開範囲に応じて `PUBLIC` または `PRIVATE` で `project-core` にリンクします。

利用側は `FetchContent_MakeAvailable()` または `add_subdirectory()` でライブラリを追加し、`project::core` にリンクします。利用側のソースツリー外から `add_subdirectory()` で取り込む場合は、ビルド先を別途指定します。ルートの `CMakeLists.txt` を `include()` で読み込まないでください。実験・検証ケースは独自の依存だけを宣言します。

C++20 の要件はターゲットを通じて利用側に伝わります。組み込み時に利用側の言語標準の既定値、出力先、コンパイルデータベース設定を上書きしません。単独で構成した場合の設定は `PROJECT_IS_TOP_LEVEL` で分けています。インストール規則は組み込み時にも利用でき、CTest の設定は検証側が持ちます。

## ビルドと検証

リポジトリ直下からライブラリをビルド・インストールします。

```bash
cmake -S . -B workspace/build/project
cmake --build workspace/build/project --parallel
cmake --install workspace/build/project --prefix "$PWD/workspace/install"
```

検証には [C++ の検証手順](../../test/cpp/README.md) を使います。公開ヘッダーは `include/`、実装は `src/` に置き、生成物は Git の管理対象外の `workspace/` などに置きます。実験の構成は [実験の作業手順](experiment-workflow.md) を参照してください。
