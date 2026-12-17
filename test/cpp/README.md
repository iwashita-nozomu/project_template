# C++ の検証手順

`test/cpp/<case>/` ごとに独立した CMake プロジェクトとして構成します。ルートのライブラリは検証ケースを取り込みません。

[バージョンの検証ケース](version/CMakeLists.txt) は、`project::core` が未定義の場合だけ `add_subdirectory()` でルートを追加し、そのターゲットをリンクします。リポジトリ直下で実行します。

```bash
cmake -S test/cpp/version -B workspace/build/version -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build workspace/build/version --parallel
ctest --test-dir workspace/build/version --output-on-failure
```

[clangd の設定](../../.clangd) は `workspace/build/version` のコンパイルデータベースを読みます。依存の宣言とライブラリの利用方法は [C++ のビルド構成](../../documents/design/cpp-build-layout.md) を参照してください。
