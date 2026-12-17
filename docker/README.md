# Docker environment

[Dockerfile](Dockerfile) is an optional Ubuntu 24.04 dependency example. It
copies the source into the image and runs as the non-root `project` user. From
the repository root:

```bash
make build
docker run --rm -it project-template:dependencies
```

Run the project's normal commands in that shell, such as the
[C++ validation commands](../test/cpp/README.md) or `python path/to/script.py`.
This uses the source snapshot from image build time. Derived projects choose
their own container configuration and mount behavior.

The image uses the standard library by default. To add Python dependencies,
list packages and distribution hashes in [requirements.txt](../requirements.txt).
Declare C++ dependencies in the owning [CMake project](../documents/design/cpp-build-layout.md).
