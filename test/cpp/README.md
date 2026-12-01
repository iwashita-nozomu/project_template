# C++ validation projects

Each case under `test/cpp/<case>/` owns its executable and `CMakeLists.txt`.
Configure each case independently. The root library never includes validation
projects; each case consumes the library in one direction.

The [version case](version/CMakeLists.txt) is a standalone project. It
adds the root library with `add_subdirectory()` only if `project::core` is not
already available, then links that target. From the repository root:

```bash
cmake -S test/cpp/version -B workspace/build/version
cmake --build workspace/build/version --parallel
ctest --test-dir workspace/build/version --output-on-failure
```

See the [C++ build layout](../../documents/design/cpp-build-layout.md) for
dependency and consumer configuration.
