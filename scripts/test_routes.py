import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from scripts.check_routes import check, install


class RouteTests(unittest.TestCase):
    def setUp(self):
        self.root = Path(self.enterContext(TemporaryDirectory()))
        for directory in ("references/genres", "templates", "skills/demo", ".claude-plugin"):
            (self.root / directory).mkdir(parents=True)
        (self.root / "skills/demo/SKILL.md").write_text(
            "## Fast routes\n`demo` = `guide.md`\n"
            "| Task | demo §1–§3; genres/<genre>.md §Review gate; plan.md §Scope | 22 |\n",
            encoding="utf-8",
        )
        (self.root / "references/guide.md").write_text("## 1. A\n## 2. B\n## 3. C")
        (self.root / "templates/plan.md").write_text("## Scope and timeline")
        for genre in ("obby", "sports"):
            (self.root / f"references/genres/{genre}.md").write_text("## Review gate")

    def test_section_change_and_missing_template(self):
        check(self.root)
        (self.root / "references/genres/sports.md").write_text("## Renamed")
        (self.root / "references/guide.md").write_text("## 1. A\n## 3. C")
        (self.root / "templates/plan.md").unlink()
        with self.assertRaises(ValueError) as failure:
            check(self.root)
        for item in ("skills/demo/SKILL.md:3", "sports.md §Review gate", "guide.md §2", "missing plan.md"):
            self.assertIn(item, str(failure.exception))

    def test_root_skill_routes_are_checked(self):
        page = self.root / "SKILL.md"
        page.write_text("## Fast routes\n| Task | guide.md §1 | 5 |\n", encoding="utf-8")
        check(self.root)
        page.write_text("## Fast routes\n| Task | guide.md §9 | 5 |\n", encoding="utf-8")
        with self.assertRaises(ValueError) as failure:
            check(self.root)
        self.assertIn("SKILL.md:2", str(failure.exception))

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
