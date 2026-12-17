# C++ のビルド構成

テンプレート直下には `CMakeLists.txt` を置きません。ライブラリ、実験、検証など、C++ のビルドが必要なディレクトリがそれぞれ `CMakeLists.txt` を持ち、自分のターゲットと依存を定義します。

- 共通ライブラリを使う側は、必要な場合だけ `add_subdirectory()` や `FetchContent` でそのライブラリを取り込み、ターゲットをリンクします。
- 実験・検証の実行はホストの `cmake` ではなく `make run FILE=<対象ディレクトリ>` を使います。Compose がコンテナ内で対象を構成し、CMake の `run` ターゲットを呼ぶため、実行対象の `CMakeLists.txt` に `run` を定義してください。実行コマンドは対象の README に記録し、生成物は Git 管理外の `workspace/` などに置きます。
