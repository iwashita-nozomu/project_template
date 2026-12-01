# Experiment workflow
<!--
@dependency-start
contract design
responsibility Defines experiment branch ownership, placement, and report boundaries.
downstream design ../../experiments/README.md experiment placement guide
@dependency-end
-->

The parent repository owns topic source, run configuration, result artifacts,
and reports below one root `experiments/` tree.

## Branch ownership

The experiment branch holds its topic's source, configuration, and README.
`main` carries shared experiment infrastructure and published summaries and
reports. Promote reusable product changes and their relevant tests through a
separate change based on `main`. Keep the experiment history available while
those changes are integrated. Before retiring an experiment branch, preserve
its manuscript and the references needed to find the source revision and
results.

## Topic layout and execution

```text
experiments/<topic>/
├── README.md
├── CMakeLists.txt  # for a C++ experiment
├── <entrypoint and configuration owned by the topic>
└── result/<run-name>/
```

Each concrete topic documents its exact command, source revision,
configuration, relevant environment identity, output paths, and cleanup. A
C++ topic owns its source and `experiments/<topic>/CMakeLists.txt`. That build
configuration may define an independent CMake project or be included through
`add_subdirectory()`; it can also consume product libraries or executables.
Independent projects document their own configure entrypoint and ignored build
directory. Generated run output belongs under `result/<run-name>/`. Durable
reader-facing reports belong in `experiments/report/<run-name>.md`. See
[experiment reports](../../experiments/report/README.md).

External analysis tools are not experiment-runner dependencies. Project
execution and results remain parent-owned.

A C++ experiment consumes `project::core` through `FetchContent` or
`add_subdirectory()`. Library dependencies are declared by the root library;
the experiment declares only experiment-specific dependencies in its own
`CMakeLists.txt`. Pin Git dependencies to full commit SHAs. Do not `include()`
the root library's `CMakeLists.txt`.
