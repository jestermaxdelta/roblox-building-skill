"""Check packaged references and optionally execute selected standalone Luau examples."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
ROUTE = re.compile(r"`((?:references|templates|scripts|assets)/[\w./-]+)`")
LINK = re.compile(r'\[[^\]\n]*\]\(([^\s)]+)\)|<(?:a|img)\b[^>]*?(?:src|href)="([^"]+)"')


def check_paths():
    missing = []
    checked = 0
    for page in ROOT.rglob("*.md"):
        body = re.sub(r"^```.*?^```", "", page.read_text(encoding="utf-8"), flags=re.M | re.S)
        targets = [(page.parent, a or b) for a, b in LINK.findall(body)]
        # Other pages also quote filenames in external libraries and example projects.
        if page.name == "SKILL.md" or page == ROOT / "references/INDEX.md":
            targets += [(ROOT, path) for path in ROUTE.findall(body)]
        for base, target in targets:
            url = urlsplit(target)
            if url.scheme or url.netloc or not url.path:
                continue
            path = (base / unquote(url.path)).resolve()
            checked += 1
            if not path.is_relative_to(ROOT) or not path.exists():
                missing.append(f"{page.relative_to(ROOT)} -> {target}")
    if missing:
        raise SystemExit("\n".join(sorted(set(missing))))
    print(f"Checked {checked} local references")


def check_examples(luau):
    body = (ROOT / "references/luau-mastery.md").read_text(encoding="utf-8")
    blocks = re.findall(r"^```lua\n(.*?)^```", body, re.M | re.S)
    cases = {
        "readAmount": """
assert(readAmount("5") == nil and readAmount(0/0) == nil and readAmount(math.huge) == nil)
assert(readAmount(-2) == 0 and readAmount(4) == 4 and readAmount(1234) == 1000)
assert(describe({kind="heal", amount=10}) == "+10 HP")
""",
        "stepSpring": """
local x, v = 0, 0
for i=1,120 do x,v = stepSpring(x,v,10,2,1,1/60) end
assert(math.abs(x-10) < 0.001)
local fallback, speed = stepSpring(0/0,0,10,2,1,1/60)
assert(fallback == 10 and speed == 0)
""",
    }
    with tempfile.TemporaryDirectory() as directory:
        for name, assertions in cases.items():
            block, = [b for b in blocks if f"local function {name}(" in b]
            source = Path(directory) / f"{name}.luau"
            source.write_text(block + assertions, encoding="utf-8")
            subprocess.run([luau, str(source)], check=True, timeout=10)
            print("Passed", name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--luau", help="path to the Luau CLI")
    args = parser.parse_args()
    check_paths()
    if args.luau:
        check_examples(args.luau)
