"""Verify install commands, fast-route sections, their line numbers and the text the focused skills share."""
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
def outline(path):
    """The lines of a guide and its headings as (line, level, title), code blocks skipped."""
    lines, found, code = path.read_text(encoding="utf-8").splitlines(), [], False
    for number, line in enumerate(lines, 1):
        if line.lstrip().startswith("```"):
            code = not code
        elif not code and (match := re.match(r"(#{1,6})\s+(.+)$", line)):
            found.append((number, len(match[1]), match[2].strip()))
    return lines, found


def section(path, ref):
    """First and last line of the section a route names, or None."""
    lines, found = outline(path)
    key = normalize(ref)
    for index, (start, level, title) in enumerate(found):
        names = {normalize(title), normalize(re.sub(r"^\d+(?:\.\d+)*[.)]?\s+", "", title))}
        if any(name == key or name.startswith(key + " ") for name in names):
            end = next((line - 1 for line, other, _ in found[index + 1:] if other <= level), len(lines))
            while end > start and not lines[end - 1].strip():
                end -= 1
            return start, end


def tokens(path, start=1, end=None):
    return len("\n".join(outline(path)[0][start - 1:end])) / 4


def guides(root, name):
    if name == "genres/<genre>.md":
        return sorted((root / "references/genres").glob("*.md"))
    return [base / name for base in (root / "references", root / "templates") if (base / name).is_file()][:1]


def route(root, cell, context, errors):
    """Rewrite one "Read" cell with current line numbers and its reading cost."""
    cell = re.sub(r" \[\d+–\d+\]|\s*≈[\d.]+K", "", cell.strip())
    parts, cost = [], 0
    for part in filter(None, (part.strip() for part in cell.split(";"))):
        name = part.split(" ")[0].rstrip(",")
        paths = guides(root, name)
        if not paths:
            errors.append(f"{context} missing {name}")
            continue
        if "§" not in part:
            cost += sum(map(tokens, paths)) / len(paths)

        def number(match):
            nonlocal cost
            ref = match[1].strip()
            spans = [(path, section(path, ref)) for path in paths]
            for path, span in spans:
                if not span:
                    errors.append(f"{context} -> {path.relative_to(root).as_posix()} §{ref}")
            known = [(path, *span) for path, span in spans if span]
            cost += sum(tokens(*item) for item in known) / max(1, len(known))
            return f"§{ref} [{known[0][1]}–{known[0][2]}]" if len(paths) == 1 and known else f"§{ref}"

        parts.append(re.sub(r"§([^§,;]+)", number, part))
    return "; ".join(parts) + f" ≈{cost / 1000:.1f}K"


def index(root, name, first, last, context, errors):
    """One line that lists the numbered sections of a guide with their line numbers."""
    items = []
    for number in range(first, last + 1):
        path = root / "references" / name
        span = path.is_file() and section(path, str(number))
        if not span:
            errors.append(f"{context} -> {name} §{number}")
            continue
        title = re.sub(r"\s*[(:].*$", "", outline(path)[0][span[0] - 1].lstrip("# "))
        items.append(f"{title} [{span[0]}–{span[1]}]")
    return " · ".join(items)


def sections(text):
    return {part.split("\n", 1)[0]: "## " + part.strip() for part in re.split(r"(?m)^## ", text)[1:]}


def refresh(root, page, errors):
    """The page as it should be: shared sections, route line numbers, reading costs and indexes."""
    text = page.read_text(encoding="utf-8")
    label = page.relative_to(root).as_posix()
    source = root / "scripts/skill-shared.md"
    if source.is_file() and page.parent != root:
        mine = sections(text)
        for title, body in sections(source.read_text(encoding="utf-8")).items():
            if title in mine:
                text = text.replace(mine[title], body)
            elif title != "Look before you design":  # only the visual skills carry this one
                errors.append(f"{label} missing section {title}")
    if "## Fast routes" not in text:
        errors.append(f"{label} missing Fast routes")
    lines, active, header = text.split("\n"), False, []
    for row, line in enumerate(lines):
        context = f"{label}:{row + 1}"
        if line.startswith("## "):
            active, header = line.startswith("## Fast routes"), []
        if match := re.fullmatch(r"<!-- index: (\S+) (\d+)-(\d+) -->", line.strip()):
            lines[row + 1] = index(root, match[1], int(match[2]), int(match[3]), context, errors)
        if not active or not line.startswith("|") or line.startswith("|---"):
            continue
        cells = line.split("|")
        if not header:
            header = [cell.strip() for cell in cells]
            continue
        cells[2] = f" {route(root, cells[2], context, errors)} "
        for name, cell in zip(header, cells):
            if name == "Kit":
                for module in re.findall(r"\b[A-Z][a-z]+[A-Z]?\w*", re.sub(r"\(.*?\)", "", cell)):
                    if not any((root / "kit").rglob(f"{module}.luau")) and module not in ("ProfileStore",):
                        errors.append(f"{context} unknown kit module {module}")
            if name == "Look at":
                for file in re.findall(r"`([\w-]+\.md)`", cell):
                    if not (root / "references/visual-library" / file).is_file():
                        errors.append(f"{context} missing visual-library/{file}")
        lines[row] = "|".join(cells)
    return "\n".join(lines)


def check(root, write=False):
    outline.cache_clear()
    errors, stale = [], []
    for page in [root / "SKILL.md", *sorted(root.glob("skills/*/SKILL.md"))]:
        if not page.is_file():
            continue
        expected = refresh(root, page, errors)
        if expected != page.read_text(encoding="utf-8"):
            if write:
                newline = "\r\n" if b"\r\n" in page.read_bytes() else "\n"
                page.write_text(expected, encoding="utf-8", newline=newline)
            else:
                stale.append(page.relative_to(root).as_posix())
    if errors:
        raise ValueError("\n".join(errors))
    if stale:
        raise ValueError("Out of date, run python scripts/check_routes.py --write-routes: " + ", ".join(stale))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write-install", action="store_true", help="rewrite the README install lines")
    parser.add_argument("--write-routes", action="store_true",
                        help="refresh line numbers, reading costs, indexes and shared sections in the skills")
    args = parser.parse_args()
    try:
        install(ROOT, args.write_install)
        check(ROOT, args.write_routes)
    except ValueError as error:
        raise SystemExit(str(error))
    print("Installation examples and fast-route sections checked.")
