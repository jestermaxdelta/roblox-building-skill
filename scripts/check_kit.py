"""Run every kit module that draws nothing against a mock server in the Luau CLI, and optionally type-check every module."""
import argparse
import json
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
KIT = ROOT / "kit"
MOCKED = ("game", "workspace", "task", "os", "Enum", "Random", "typeof", "warn")


def run_tests(luau):
    with tempfile.TemporaryDirectory() as folder:
        folder = Path(folder)
        for name in ("mock.luau", "run.luau"):
            (folder / name).write_text((KIT / "tests" / name).read_text(encoding="utf-8"), encoding="utf-8")
        header = 'local M = require("./mock") :: any local ' + ", ".join(MOCKED) + " = " + ", ".join(f"M.{n}" for n in MOCKED)
        for source in [*KIT.glob("server/*.luau"), *KIT.glob("shared/*.luau"), KIT / "client/Prices.luau", KIT / "client/ui/Format.luau"]:
            # The header shares the first line with --!strict, so reported line numbers stay right.
            body = source.read_text(encoding="utf-8").replace("--!strict", header, 1)
            (folder / source.name).write_text(body, encoding="utf-8")
        subprocess.run([str(Path(luau).resolve()), "run.luau"], cwd=folder, check=True, timeout=60)


def check_types(lsp, definitions):
    services = {"server": "ServerScriptService", "shared": "ReplicatedStorage", "client": "ReplicatedFirst"}

    def node(path):
        if path.is_dir():
            return {"name": path.name, "className": "Folder", "children": [node(p) for p in sorted(path.iterdir())]}
        return {"name": path.stem, "className": "ModuleScript", "filePaths": [path.as_posix()]}

    tree = {"name": "Kit", "className": "DataModel", "children": [
        {"name": service, "className": service, "children": [node(KIT / part)]} for part, service in services.items()]}
    with tempfile.TemporaryDirectory() as folder:
        sourcemap = Path(folder) / "sourcemap.json"
        sourcemap.write_text(json.dumps(tree), encoding="utf-8")
        result = subprocess.run(
            [lsp, "analyze", f"--definitions={definitions}", f"--sourcemap={sourcemap}", *(str(KIT / p) for p in services)],
            capture_output=True, text=True, encoding="utf-8", timeout=120)
    problems = [line for line in (result.stdout + result.stderr).splitlines() if not re.match(r"\[(INFO|WARN)\]", line)]
    if problems or result.returncode:
        raise SystemExit("\n".join(problems) or f"luau-lsp failed with code {result.returncode}")
    print("Kit types checked")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--luau", help="path to the Luau CLI: runs the tests")
    parser.add_argument("--lsp", help="path to luau-lsp: checks types (needs --definitions)")
    parser.add_argument("--definitions", help="path to luau-lsp's globalTypes.d.luau")
    args = parser.parse_args()
    if not args.luau and not args.lsp:
        parser.error("give --luau, --lsp or both")
    if args.luau:
        run_tests(args.luau)
    if args.lsp:
        check_types(args.lsp, args.definitions)
