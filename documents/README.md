# Repository documents

`documents/` contains the template's design and maintainer guidance.
Record external sources beside the design or report that uses them, with a
link or DOI and the claim they support.

## Agent instructions

[AGENTS.md](../AGENTS.md) is a self-contained tracked file combining the
AgentCanon common instructions and the
[project-specific fragment](agent-canon/consumer-root-instructions.md).
Maintainers regenerate it from the template root with the AgentCanon CLI
and a current source checkout.

```bash
agent-canon compose-consumer-entrypoint \
  --source-root /path/to/agent-canon \
  --base /path/to/agent-canon/ROOT_AGENTS.md \
  --specific documents/agent-canon/consumer-root-instructions.md \
  --output ./AGENTS.md
```

## Design documents

- [Docker environment](../docker/README.md)
- [C++ build layout](design/cpp-build-layout.md)
- [Experiment workflow](design/experiment-workflow.md)
