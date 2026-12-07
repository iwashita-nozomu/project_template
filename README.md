# Project Template

A starting point for Python, C++, documents, experiments, and containerized
project development. It owns product code, a Docker dependency example,
documents, and local project policy.

## Start a project

```bash
git clone https://github.com/iwashita-nozomu/project_template.git my-project
cd my-project
git status --short
```

The clone is ready to edit. Derived projects choose their own identity, build,
execution, and validation workflow.

To publish a derived project, create its destination repository, point
`origin` to it, and push the committed tree:

```bash
git remote set-url origin <destination-url>
git push -u origin main
```

The checked-in [GitHub CI example](.github/workflows/ci.yml) builds the library,
runs the standalone C++ validation case, and tests the source runner and the
composed project instructions.
It uses CMake, CTest, and the Python standard library.

## Docker dependency example

```bash
make build
```

For a single source file, the optional [Make and Docker runner](docker/README.md#run-a-source-file)
can run Python or build and run a C++ executable:

```bash
make run FILE=test/cpp/version/version_test.cpp
make run FILE=path/to/script.py ARGS='"two words" --verbose'
```

The runner starts a temporary container from the image prepared by `make build`.
Direct Python and CMake commands remain available.

## Repository layout

```text
.
├── AGENTS.md                     # project instructions
├── CMakeLists.txt                # product C++ build entrypoint
├── include/                      # public C++ headers
├── src/                          # production C++ sources
├── experiments/                  # project experiments
├── documents/                    # design and maintainer documentation
├── requirements.txt              # Python dependencies for the image
├── docker/                       # container definition and usage example
├── test/                         # C++ validation and runner tests
├── tools/                        # Make file runner implementation
└── workspace/                    # ignored project scratch space
```

The root CMake project builds only the library and its C++ dependencies; it
never reads test or experiment projects. Individual
C++ experiments and validation cases own their executables and additional
dependencies, consuming the library through `FetchContent` or `add_subdirectory()`.
See the [C++ build layout](documents/design/cpp-build-layout.md) and the runnable
[version validation case](test/cpp/README.md).

See the [document index](documents/README.md) and
[Docker guide](docker/README.md) for maintainer and environment information.

## License

The template uses the [Apache License 2.0](LICENSE). External dependencies
retain their own licenses.
