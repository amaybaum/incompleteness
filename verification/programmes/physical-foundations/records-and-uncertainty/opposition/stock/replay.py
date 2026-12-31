"""Replay selected source checks against the trusted author packet."""
import hashlib
import json
import pathlib
import subprocess
import sys

if not __debug__:
    raise RuntimeError("Run without Python optimization")

packet = pathlib.Path(sys.argv[1])
lean = sys.argv[2]
records = {r["source"]: r for r in json.loads((packet / "CHECKS.json").read_text())["runs"]}

def digest(payload):
    return hashlib.sha256(payload).hexdigest()

print("CPython", sys.version.split()[0])
print(subprocess.check_output([lean, "--version"], text=True).strip())
print("CHECKS.json", digest((packet / "CHECKS.json").read_bytes()))
for name in ("depth/writer/Access.lean", "depth/C/Disclosure.lean", "depth/C/Survey.lean",
             "depth/writer/priors.py", "depth/C/selection.py"):
    rec = records[name]
    path = packet / name
    assert digest(path.read_bytes()) == rec["sha256"]
    cmd = [lean, "-j1"] if path.suffix == ".lean" else [sys.executable, "-I", "-B"]
    run = subprocess.run(cmd + [path.name], cwd=path.parent, capture_output=True, check=True)
    assert run.returncode == rec["exit"] == 0 and not run.stderr
    assert digest(run.stdout) == rec["stdout_sha256"]
    if path.suffix == ".lean":
        assert run.stdout.decode().splitlines() == rec["inventory"]
    else:
        assert run.stdout == (packet / rec["matched"]).read_bytes()
    print(name, "PASS")
    print("source", rec["sha256"])
    print("stdout", rec["stdout_sha256"])
