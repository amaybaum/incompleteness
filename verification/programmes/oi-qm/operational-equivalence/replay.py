"""Replay only this round's standalone results. No network or external packages."""
from pathlib import Path
import hashlib
import json
import os
import platform
import shutil
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parent
def digest(data):
    return hashlib.sha256(data).hexdigest()

def verify(manifest):
    for line in (root / manifest).read_text().splitlines():
        sha, name = line.split("  ", 1)
        if digest((root / name).read_bytes()) != sha:
            raise ValueError("changed input " + name)

verify("FIRST-RETURNS.sha256")
verify("STUDY.sha256")
lean = shutil.which(os.environ.get("LEAN", "lean"))
if not lean or not __debug__:
    raise RuntimeError("Use Lean 4.33.0 and enable Python assertions")
lean = str(Path(lean).absolute())
version = subprocess.check_output([lean, "--version"], timeout=12, text=True).strip()
if "version 4.33.0," not in version:
    raise ValueError(version)
results = []

def run(source, cmd, env):
    p = subprocess.run(cmd, cwd=source.parent, env=env, timeout=35,
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if p.returncode or b"sorryAx" in p.stdout or b"warning:" in p.stdout:
        raise RuntimeError((source, p.returncode, p.stdout[:800]))
    results.append(dict(source=str(source.relative_to(root)), exit=p.returncode,
                        sha256=digest(source.read_bytes()), stdout=digest(p.stdout)))
    return p.stdout

def match(filename, output):
    expected = (root / filename).read_bytes()
    if output != expected:
        raise ValueError((filename, len(output), len(expected), output[:320]))

A, B, C, D = ["independent/" + key + "/first/" for key in "ABCD"]
for stem, out in [
    (A+"rows", A+"rows.txt"), (A+"repairs", A+"repairs.txt"),
    (A+"trials", A+"trials.json"), (B+"check", B+"check.json"),
    (C+"check", C+"results.json"), (D+"controls", D+"controls.json"),
    ("depth/A/activation", "depth/A/activation.json"),
    *[("field/"+k, "field/"+k+".json") for k in ("ports", "location", "join", "coherence")]
]:
    source = root / (stem + ".py")
    match(out, run(source, [sys.executable, "-E", "-s", "-B", source.name], os.environ))

with tempfile.TemporaryDirectory(prefix="oe2162-") as tmp:
    env = dict(os.environ, LEAN_PATH=tmp)
    def check(folder, name):
        source = root / folder / (name + ".lean")
        return run(source, [lean, "-j1", "-o", str(Path(tmp) / (name+".olean")),
                            source.name], env)

    recorder = check(A, "Recorder")
    match(A+"Recorder.txt", recorder)
    match(A+"Return.txt", check(A, "Return"))
    reachable = check(B, "Reachable")
    match(B+"axioms.txt", reachable)
    match(D+"axioms.txt", check(D, "Remote"))
    for k in ["Native", "Flag"]:
        match("field/"+k+".out", check("field", k))
    match("depth/B/axioms.txt", recorder + reachable + b"".join(
        check("depth/B", k) for k in ("Connected", "Selection", "Stock")))
    match("depth/D/axioms.txt", b"".join(
        check("depth/D", k) for k in ("Link", "Filter", "Exact", "Timeout")))
print(json.dumps({"lean": version, "python": platform.python_version(), "checks": results,
                  "all_expected_outputs_match": True}, indent=2, sort_keys=True))
