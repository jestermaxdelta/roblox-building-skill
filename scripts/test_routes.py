import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from scripts.check_routes import check, install


class RouteTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(self.enterContext(TemporaryDirectory()))
        for directory in ("references/genres", "templates", "skills/demo", "scripts", "kit/server", ".claude-plugin"):
            (self.root / directory).mkdir(parents=True)
        self.page = self.root / "skills/demo/SKILL.md"
        self.write(self.page, "## Method\nold text\n\n## Fast routes\n| Task | Read | Kit |\n|---|---|---|\n"
                   "| Build | guide.md §1, §Name of B; genres/<genre>.md §Review gate; plan.md | Saver |\n\n"
                   "<!-- index: guide.md 1-2 -->\n-\n")
        self.write(self.root / "scripts/skill-shared.md", "<!-- note -->\n\n## Method\nshared text\n")
        self.write(self.root / "references/guide.md", "## 1. A (long)\ntext\n\n## 2. Name of B\n```\n## not a heading\n```\n## 3. C")
        self.write(self.root / "templates/plan.md", "## Scope")
        self.write(self.root / "kit/server/Saver.luau", "")
        for genre in ("obby", "sports"):
            self.write(self.root / f"references/genres/{genre}.md", "## Review gate")
        check(self.root, write=True)

    def write(self, path, text):
        path.write_text(text, encoding="utf-8")

    def failure(self):
        with self.assertRaises(ValueError) as failure:
            check(self.root)
        return str(failure.exception)

    def test_write_fills_in_lines_costs_index_and_shared_text(self):
        text = self.page.read_text(encoding="utf-8")
        self.assertIn("guide.md §1 [1–2], §Name of B [4–7]; genres/<genre>.md §Review gate; plan.md ≈", text)
        self.assertIn("1. A [1–2] · 2. Name of B [4–7]", text)
        self.assertIn("## Method\nshared text\n\n## Fast routes", text)
        check(self.root)
        check(self.root, write=True)
        self.assertEqual(text, self.page.read_text(encoding="utf-8"))

    def test_moved_lines_are_reported_until_rewritten(self):
        guide = self.root / "references/guide.md"
        self.write(guide, "intro\n" + guide.read_text(encoding="utf-8"))
        self.assertIn("skills/demo/SKILL.md", self.failure())
        check(self.root, write=True)
        self.assertIn("§1 [2–3]", self.page.read_text(encoding="utf-8"))

    def test_missing_sections_files_and_modules(self):
        self.write(self.root / "references/genres/sports.md", "## Renamed")
        self.write(self.root / "references/guide.md", "## 1. A\n## 3. C")
        (self.root / "templates/plan.md").unlink()
        (self.root / "kit/server/Saver.luau").unlink()
        message = self.failure()
        for item in ("SKILL.md:7", "sports.md §Review gate", "guide.md §Name of B", "guide.md §2", "missing plan.md", "module Saver"):
            self.assertIn(item, message)

    def test_root_skill_routes_are_checked(self):
        page = self.root / "SKILL.md"
        table = "## Fast routes\n| Task | Read |\n|---|---|\n| Build | guide.md §{} |\n"
        self.write(page, table.format(1))
        check(self.root, write=True)
        self.write(page, table.format(9))
        self.assertIn("SKILL.md:4 -> references/guide.md §9", self.failure())

    def test_install_examples_follow_manifest(self):
        url = "https://github.com/team/project"
        folder = self.root / ".claude-plugin"
        (folder / "plugin.json").write_text(json.dumps(dict(name="new", repository=url, homepage=url)))
        (folder / "marketplace.json").write_text(json.dumps(dict(name="shop", plugins=[dict(name="new")])))
        readme = self.root / "README.md"
        readme.write_text("/plugin marketplace add old\n/plugin install old\n/plugin install old\ngit clone old\n")
        with self.assertRaises(ValueError):
            install(self.root)
        install(self.root, write=True)
        install(self.root)
        self.assertIn("new@shop", readme.read_text())
        self.assertIn(url + ".git", readme.read_text())
