# Docker environment

[Dockerfile](Dockerfile) provides an Ubuntu 24.04 dependency environment.
It demonstrates OS packages, an image-local Python virtual environment, a
[Python dependency lock](../dependencies/python/requirements.txt),
and a non-root runtime user.

```bash
make build
```

The image contains the reviewed project source and runs as the non-root
`project` user. Derived projects may replace the dependency lock, add build
tools, and choose their own entrypoint and validation commands.

Keep Python dependency definitions under [dependencies/](../dependencies/README.md)
and OS packages in the Dockerfile. The Python lock is copied before the source
snapshot to preserve dependency layer caching. C++ library dependencies belong
in the root CMake project and are resolved when that project is configured;
experiments and validation cases consume its targets. See the
[C++ build layout](../documents/design/cpp-build-layout.md).

This template does not preinstall scientific Python, notebook, CUDA, GPU, or
general developer-tool profiles.

## Run a source file

The root [Makefile](../Makefile) provides `make build` to prepare the image and
`make run FILE=<path-or-unique-filename>` to execute a file.
The host needs GNU Make, Docker with a working local daemon, and standard Unix
shell utilities. The compiler, CMake, Ninja, and Python run inside Docker.

The runner uses the local image from `make build` and starts a temporary
container. It mounts the current repository at its host path so edits, ignored
source files, and CMake compilation paths are available in both environments.
Use the same `RUN_IMAGE=<tag>` for both commands when overriding
the default `project-template:dependencies`.
The process runs with the repository root as its working directory; relative
output paths persist in the host checkout. Place generated output in `workspace/`
or another project-owned ignored result directory.

- A path selects an existing `.py`, `.cpp`, `.cc`, or `.cxx` file inside the repository.
- A bare filename must be unique. Discovery excludes `.git`, virtual environments,
  `workspace`, `build`, `dist`, `.state`, `vendor`, and Python cache directories.
  Use an explicit path for a source under an excluded directory.
- Python runs directly using the image's virtual environment.
- C++ uses the nearest enclosing `CMakeLists.txt`, which must be a standalone
  configure entrypoint. The runner queries CMake's File API to find the executable
  target containing that source, builds that target and its dependencies, then
  runs the reported artifact. Target and source names need not match.
- Multiple matching files or executable targets are errors with matching names.
  Library-only sources cannot be run. The root library never reads experiment
  or validation projects; the selected consumer owns its configuration.

Pass arguments with `ARGS='"two words" --flag'`. The runner splits this text into
arguments without evaluating it as a shell command. Quote a `FILE` path that
contains spaces. Program failures fail the Docker command and Make recipe.

C++ build directories live under `workspace/file-build/<project-path>/` (the root
project uses `_root`). Rootless Docker runs with container UID 0, which maps to
the invoking host user; rootful Docker uses the host UID/GID. No privileged mode
is used. This keeps bind-mounted build and result files owned by the host user.
Experiment-specific source remains on its experiment branch; the runner does not
promote or merge it into `main`.

## C++ editor support

CMake writes `compile_commands.json` in each file-runner build directory.
`make run FILE=test/cpp/version/version_test.cpp` generates the database for
the sample and its library. The repository's [.clangd](../.clangd) selects that
database for the corresponding source and headers. Editors that need headers
installed in the image can launch the image's `clangd` with the same checkout
mount. Other CMake projects can select their own database using
[clangd's project configuration](https://clangd.llvm.org/config#compilationdatabase).
