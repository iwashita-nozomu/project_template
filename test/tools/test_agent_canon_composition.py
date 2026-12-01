import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
OUTPUT = ROOT / "AGENTS.md"
SPECIFIC = ROOT / "documents/agent-canon/consumer-root-instructions.md"


def _section(data: bytes, start: bytes, end: bytes) -> bytes:
    start_index = data.index(start) + len(start)
    end_index = data.index(end, start_index)
    return data[start_index:end_index]


class AgentCanonCompositionTests(unittest.TestCase):
    def test_consumer_agents_is_composed_regular_file_with_specific_tail(self) -> None:
        self.assertTrue(OUTPUT.is_file())
        self.assertFalse(OUTPUT.is_symlink())
        self.assertTrue(SPECIFIC.is_file())
        self.assertFalse(SPECIFIC.is_symlink())
        self.assertFalse((ROOT / "AGENT.md").exists())

        output = OUTPUT.read_bytes()
        specific = SPECIFIC.read_bytes()
        base_start = b"<!-- agent-canon:consumer-root-base:start -->\n"
        base_end = b"<!-- agent-canon:consumer-root-base:end -->\n"
        specific_start = b"<!-- agent-canon:consumer-root-specific:start -->\n"
        specific_end = b"<!-- agent-canon:consumer-root-specific:end -->\n"

        self.assertTrue(output.startswith(b"<!-- agent-canon:consumer-root-agents:v1 -->\n"))
        self.assertLess(output.index(base_start), output.index(specific_start))
        self.assertEqual(_section(output, specific_start, specific_end), specific + b"\n")
        self.assertTrue(_section(output, base_start, base_end))
        self.assertIn(b"source-commit=", output)

    def test_project_specific_clauses_are_not_lost_from_composition(self) -> None:
        output = OUTPUT.read_bytes()
        specific = SPECIFIC.read_bytes()
        unique_clauses = (
            b"generated project's source, Docker dependency example",
            b"The Dockerfile is an example input",
            b"dependency-template boundaries",
        )
        for clause in unique_clauses:
            self.assertIn(clause, specific)
            self.assertIn(clause, output)
