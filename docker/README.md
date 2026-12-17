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

## Git over SSH in a container

Host Git, `gh`, and the SSH agent are assumed ready. After `make build`,
start the optional shell only when its work needs Git over SSH:

```bash
docker compose -f docker/compose.ssh.yml run --rm project
```

Run the intended Git command with an SSH remote. This socket does not
authenticate GitHub API or HTTPS commands. Compose forwards `SSH_AUTH_SOCK`
and the existing public host-key file at `$HOME/.ssh/known_hosts` (override
with `PROJECT_SSH_KNOWN_HOSTS` when needed). Both mounts are read-only. Missing
inputs or failed SSH authentication are errors from the selected route; it
does not initialize or inspect the host's authentication. The normal build
and ordinary container shell do not require SSH.

Do not attach the socket to untrusted code: it can ask the agent to sign.
Private keys, SSH configuration, and GitHub tokens are not mounted. The
Docker daemon must see both source paths; for a remote or Lima context,
run from the daemon host with its existing socket. The image's `project`
user needs access to that socket. With rootless Docker, if the socket owner
maps to container UID 0, set `PROJECT_SSH_USER=0:0` for that invocation only.
