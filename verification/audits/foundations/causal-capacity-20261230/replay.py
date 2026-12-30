"""Run from any directory with Python 3 and Lean 4.37.1 on PATH."""
from pathlib import Path
from tempfile import TemporaryDirectory
from time import monotonic
from hashlib import sha256
import json
import os
import subprocess
import sys

root = Path(__file__).resolve().parent
report = {"files": {}, "checks": []}
sources = ["Capacity", "Closure", "Dynamics", "Physical", "Return"]
for path in sorted(root.iterdir()):
    if path.suffix in {".lean", ".md", ".py"}:
        report["files"][path.name] = sha256(path.read_bytes()).hexdigest()

with TemporaryDirectory() as dest:
    env = dict(os.environ, LEAN_PATH=dest)
    def run(args):
        start = monotonic()
        p = subprocess.run(args, env=env, cwd=root, capture_output=True, text=True)
        report["checks"].append(dict(command=args[:2], exit=p.returncode,
                                     seconds=round(monotonic()-start, 3)))
        if p.returncode:
            print(p.stdout, p.stderr, file=sys.stderr)
            print(json.dumps(report, indent=2))
            sys.exit(p.returncode)
        return p.stdout

    report["version"] = run(["lean", "--version"]).strip()
    for name in sources:
        source = name + ".lean"
        run(["lean", source, "-DwarningAsError=true", "-o", str(Path(dest)/(name+".olean"))])
    report["controls"] = json.loads(run([sys.executable, "-I", "-B", "checks.py"]))
print(json.dumps(report, indent=2, sort_keys=True))
