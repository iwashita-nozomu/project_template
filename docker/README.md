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

Host Git, `gh`, and the SSH agent are assumed ready. Run `make build`
to prepare the image before using this optional route. For a container command
that needs private Git access, forward the existing agent socket only for that
run, with a host-key file whose entries you have verified:

```bash
test -S "$SSH_AUTH_SOCK" &&
  PROJECT_SSH_KNOWN_HOSTS="$HOME/.ssh/known_hosts" \
  docker compose -f docker/compose.ssh.yml run --rm project \
  git ls-remote git@github.com:OWNER/PRIVATE-REPO.git HEAD
```

Use an SSH remote; the socket does not authenticate GitHub API or HTTPS commands.
Neither the normal build nor the ordinary container shell requires SSH.
Missing inputs or failed SSH authentication are errors; there is no credential
provisioning or fallback inside the container. The
optional Compose command mounts the socket and public host keys read-only; it
does not pass SSH private keys, the SSH configuration, or the host's GitHub
token. Only run trusted code with the socket attached: a mounted socket can
still ask the agent to sign.

The Docker daemon must see both source paths. In a remote/VM context (including
Lima), run from the Docker host with an existing socket accessible there. The
image's `project` user must be able to connect to that socket. For rootless Docker
where the daemon user owns the socket and maps to container UID 0, set
`PROJECT_SSH_USER=0:0` for this command only; the normal image remains non-root.
