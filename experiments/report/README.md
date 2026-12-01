# Experiment reports
<!--
@dependency-start
contract design
responsibility Documents durable reader-facing reports for concrete experiment runs.
upstream design ../README.md experiment placement guidance
upstream design ../../documents/design/experiment-workflow.md report boundary
@dependency-end
-->

Store one report per concrete run and link it to
`experiments/<topic>/result/<run-name>/`.

Each report records:

- the question and comparison target;
- the exact command, experiment branch, full source commit, and configuration;
- where to retrieve the results and the relevant environment identity;
- the principal generated files and their digests;
- limitations and the next action.

Do not cite generic manifest or log names unless the topic runner actually
creates and owns them.

Publish the report on `main` as a documentation change. Its source revision
and result location let readers trace the evidence to the experiment branch.
