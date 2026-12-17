# Initial workflow

1. Start in the existing clone. Check `git status --short --branch` and preserve existing changes. Read [AGENTS.md](AGENTS.md) and the applicable project instructions.
2. Follow the setup and execution route the task calls for. For this template, [C++ build and validation](test/cpp/README.md) and the [optional Docker environment](docker/README.md) are available. In a derived repository, use its own entrypoint instead.
3. If the assigned task uses private Git dependencies in a container, use the [existing host agent](docker/README.md#git-over-ssh-in-a-container). Assume the host setup is ready; report errors from the intended operation without provisioning or probing credentials. Follow project-owned instructions for any data the task needs.
4. Continue the assigned work and verify its requested outcome. Setup does not add an independent check or stopping point.
