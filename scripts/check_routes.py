"""Verify install commands and section references in every fast-route table (root and topic skills)."""
import argparse
from functools import lru_cache
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def install(root, write=False):
    plugin = json.loads((root / ".claude-plugin/plugin.json").read_text(encoding="utf-8"))
    marketplace = json.loads((root / ".claude-plugin/marketplace.json").read_text(encoding="utf-8"))
    slug = plugin["repository"].removeprefix("https://github.com/")
    name = plugin["name"]
    if (plugin["repository"] != plugin["homepage"] or not re.fullmatch(r"[\w.-]+/[\w.-]+", slug)
            or marketplace["plugins"][0]["name"] != name):
        raise ValueError("Mismatched marketplace or repository metadata")
    commands = [
        f"/plugin marketplace add {slug}",
        f"/plugin install {name}@{marketplace['name']}",
        f"/plugin install {name} --marketplace {slug}",
        f"git clone https://github.com/{slug}.git ~/.claude/skills/roblox-game-design",
    ]
    page = root / "README.md"
    original = page.read_text(encoding="utf-8")
    pattern = re.compile(r"^(?:/plugin (?:install|marketplace add)|git clone) .+$", re.M)
    if len(pattern.findall(original)) != len(commands):
        raise ValueError("Check README installation examples")
    next_command = iter(commands)
    expected = pattern.sub(lambda _: next(next_command), original)
    if write:
        page.write_text(expected, encoding="utf-8")
    elif expected != original:
        raise ValueError("Refresh README with python scripts/check_routes.py --write-install")


def normalize(value):
    return re.sub(r"[^\w]+", " ", value.casefold()).strip()


@lru_cache(maxsize=None)
def headings(path):
    text = path.read_text(encoding="utf-8")
    text = re.sub(r"^```.*?^```", "", text, flags=re.S | re.M)
    titles = re.findall(r"^#{1,6}\s+(.+)$", text, re.M)
    return {normalize(title) for title in titles} | {
        normalize(re.sub(r"^\d+(?:\.\d+)*[.)]?\s+", "", title)) for title in titles
    }


def requests(fragment):
    fragment = re.sub(r"(§\d+[–-])§", r"\1", fragment)
    for ref in re.findall(r"§([^§,;·]+)", fragment):
        number = re.match(r"(\d+(?:\.\d+)?)(?:[–-](\d+))?", ref)
        if number:
            a, b = number.groups()
            if b:
                yield from map(str, range(int(a), int(b) + 1))
            else:
                yield a
        elif ref.strip() != "N":  # chosen dynamically for the user's cookbook task
            yield re.split(r' \(| "| and the recipe', ref)[0].strip()


def check_rows(root, page):
    text = page.read_text(encoding="utf-8")
    aliases = dict(re.findall(r"`(\w+)` = `([\w-]+\.md)`", text))
    if "## Fast routes" not in text:
        yield f"{page.relative_to(root).as_posix()} missing Fast routes"
    active = False
    for row, line in enumerate(text.splitlines(), 1):
        if line.startswith("## "):
            active = line.startswith("## Fast routes")
        if not active:
            continue
        if not line.startswith("|") or len(line.split("|")) < 4:
            continue
        route = line.split("|")[2]
        # Two aliases can share a heading, e.g. "recipes and motion §Level-up".
        route = re.sub(r"(\w+) and (\w+) (§[^,;·]+)", r"\1 \3 · \2 \3", route)
        context = f"{page.relative_to(root).as_posix()}:{row}"
        for part in re.split(r"[;·]", route):
            part = part.strip().replace("`", "")
            name = part.split(" ")[0].rstrip(",")
            if not name.endswith(".md") and "§" not in part and name not in aliases:
                continue
            target = aliases.get(name, name)
            if target.startswith("scripts/"):
                paths = [root / target] if (root / target).is_file() else []
            elif target == "genres/<genre>.md":
                paths = sorted((root / "references/genres").glob("*.md"))
            else:
                paths = [base / target for base in (root / "references", root / "templates") if (base / target).is_file()]
            if not paths:
                yield f"{context} missing {target}"
            for path in paths:
                available = headings(path)
                for ref in requests(part):
                    key = normalize(ref)
                    if not any(title == key or title.startswith(key + " ") for title in available):
                        yield f"{context} -> {path.relative_to(root).as_posix()} §{ref}"


def check(root):
    headings.cache_clear()
    pages = [root / "SKILL.md", *sorted(root.glob("skills/*/SKILL.md"))]
    errors = [err for page in pages if page.is_file() for err in check_rows(root, page)]
    if errors:
        raise ValueError("\n".join(errors))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write-install", action="store_true")
    args = parser.parse_args()
    try:
        install(ROOT, args.write_install)
        check(ROOT)
    except ValueError as error:
        raise SystemExit(str(error))
    print("Installation examples and fast-route sections checked.")
