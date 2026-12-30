"""Checks the skill's structure, links and that nothing private slipped in."""
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DOCS = [ROOT / "SKILL.md", ROOT / "README.md", *sorted((ROOT / "references").glob("*.md"))]


class SkillTest(unittest.TestCase):
    def test_frontmatter(self):
        text = (ROOT / "SKILL.md").read_text()
        match = re.match(r"---\n(.*?)\n---\n", text, re.S)
        self.assertIsNotNone(match)
        fields = dict(line.split(": ", 1) for line in match.group(1).splitlines())
        self.assertEqual(fields["name"], "ig-edits-claude")
        self.assertLessEqual(len(fields["description"]), 1024)
        self.assertNotIn(": ", fields["description"])
        self.assertLess(len(text.splitlines()), 500)

    def test_relative_links_resolve(self):
        for doc in DOCS:
            for target in re.findall(r"\]\(([^)]+)\)", doc.read_text()):
                if target.startswith(("http", "#")):
                    continue
                path = (doc.parent / target.split("#")[0]).resolve()
                self.assertTrue(path.exists(), f"{doc.name}: {target}")

    def test_every_reference_is_linked_from_the_skill(self):
        skill = (ROOT / "SKILL.md").read_text()
        for ref in (ROOT / "references").glob("*.md"):
            self.assertIn(f"references/{ref.name}", skill)

    def test_no_secrets_or_personal_paths(self):
        patterns = [
            r"Bearer (?!<token>)\S+",
            r"/Users/[a-z]",
            r"[\w.]+@[\w-]+\.[a-z]{2,}",
            r"\b[A-Fa-f0-9]{32,}\b",
        ]
        for path in ROOT.rglob("*"):
            if ".git" in path.relative_to(ROOT).parts or path.suffix not in {".md", ".sh", ".yml"}:
                continue
            for pattern in patterns:
                self.assertIsNone(re.search(pattern, path.read_text()), f"{path.name}: {pattern}")


if __name__ == "__main__":
    unittest.main()
