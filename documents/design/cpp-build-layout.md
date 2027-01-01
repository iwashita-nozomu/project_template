# C++ のビルド構成

テンプレート直下には `CMakeLists.txt` を置きません。ライブラリ、実験、検証など、C++ のビルドが必要なディレクトリがそれぞれ `CMakeLists.txt` を持ち、自分のターゲットと依存を定義します。

- 共通ライブラリを使う側は、必要な場合だけ `add_subdirectory()` や `FetchContent` でそのライブラリを取り込み、ターゲットをリンクします。
- 実行対象の `CMakeLists.txt` に `run` ターゲットを定義します。ビルド・実行コマンドは [Docker 環境](../../docker/README.md) を参照してください。
