"""Replay all tests and the Lean declarations explicitly audited in this package."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys

root = Path(__file__).resolve().parent
parser = argparse.ArgumentParser()
parser.add_argument("--lean", default="lean")
parser.add_argument("--only", choices=("all", "lean", "python"), default="all")
args = parser.parse_args()
runs = []


def digest(b):
    return hashlib.sha256(b).hexdigest()


def run(path, lean):
    source = path.read_bytes()
    rel = path.relative_to(root).as_posix()
    command = [args.lean, "-j1"] if lean else [sys.executable, "-I", "-B"]
    extra = [str(root), args.lean] if rel == "opposition/math/instances.py" else []
    child = subprocess.run([*command, path.name, *extra], cwd=path.parent, capture_output=True)
    if child.returncode or child.stderr:
        raise RuntimeError((rel, child.returncode, child.stderr.decode(), child.stdout.decode()))
    row = dict(source=rel, sha256=digest(source), exit=child.returncode,
               stdout_sha256=digest(child.stdout))
    if lean:
        lines = child.stdout.decode().splitlines()
        requests = re.findall(r"^#print axioms (.+)$", source.decode(), flags=re.M)
        if (not requests or any(x in child.stdout for x in
                [b"warning:", b"sorryAx", b"ofReduceBool", b"ofReduceNat"])):
            raise ValueError((rel, lines))
        row.update(printed=requests, inventory=lines)
    else:
        expected = path.with_suffix(".txt")
        if child.stdout != expected.read_bytes():
            raise ValueError((rel, child.stdout.decode(), expected.name))
        row.update(matched=expected.relative_to(root).as_posix())
        if extra:
            row.update(witness_inventory=child.stdout.decode().splitlines())
    runs.append(row)


for path in sorted(root.rglob("*")):
    if path == Path(__file__).resolve():
        continue
    if path.relative_to(root).as_posix() == "opposition/math/instances.py":
        if args.only != "python":
            run(path, False)
        continue
    if path.suffix == ".py" and args.only != "lean":
        run(path, False)
    if path.suffix == ".lean" and args.only != "python":
        run(path, True)
print(json.dumps(runs, indent=2))
