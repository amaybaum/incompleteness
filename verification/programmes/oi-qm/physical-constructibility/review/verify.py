"""Reproduce the adjudication checks from the reviewed subtree.
Run with Python 3.12 and Lean 4.33.0. No repository imports or installs.
The earlier 18 author checks have a separate replay.py."""
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile

assert __debug__
base = Path(__file__).resolve().parent
root = base.parent
directory = Path(tempfile.mkdtemp(prefix="pc-review-"))
lean = os.environ.get("LEAN", "lean")
env = dict(os.environ, LEAN_PATH=str(directory))
assert b"4.33.0" in subprocess.check_output([lean,"--version"],env=env,timeout=10)
checks = []
print(json.dumps({"directory":str(directory)}), flush=True)

def one(src, expected=None, keep=False, arg=False):
    source = base / src
    name = source.stem
    if source.suffix == ".lean":
        cmd = [lean,"-j1",source.name]
        if keep:
            cmd.extend(["-o",str(directory/(name+".olean"))])
    else:
        cmd = ["python3","-IB",source.name]
        if arg:
            cmd.append(str(root))
    out = subprocess.run(cmd,cwd=source.parent,env=env,timeout=45,capture_output=True)
    (directory/(name+".stdout")).write_bytes(out.stdout)
    (directory/(name+".stderr")).write_bytes(out.stderr)
    checked = out.stdout
    if source.suffix == ".py":
        result = json.loads(checked)
        if arg:
            # The independent compiler checker records full host tool version strings.
            # Only the major tool requirement and its scientific inventories are evidence.
            result.pop("lean")
            result.pop("python")
        checked = json.dumps(result,sort_keys=True,separators=(",",":")).encode()
    if expected:
        original = (source.parent/expected).read_bytes()
        if source.suffix == ".py":
            data = json.loads(original)
            if arg:
                data.pop("lean")
                data.pop("python")
            original = json.dumps(data,sort_keys=True,separators=(",",":")).encode()
        assert original == checked, (src,directory)
    assert out.returncode == 0 and not out.stderr, (src,directory)
    row = {"source":src, "exit":out.returncode, "sha256":hashlib.sha256(checked).hexdigest()}
    checks.append(row)
    print(json.dumps(row),flush=True)

one("../independent/C/first/Graph.lean","axioms.txt",True)
one("../receiver/Capacity.lean","Capacity.axioms",True)
one("Pairs.lean","Pairs.axioms")
one("Correlation.lean","Correlation.axioms")
one("R3/Boundary.lean","Boundary.axioms")
one("errors.py","errors.json")
one("R1/attack.py","results.json")
one("R1/support.py","support.json")
one("R1/actuator.py","actuator.json")
one("R2/return_check.py")
one("R2/routing.py")
one("R2/adjacent.py")
one("R3/attacks.py","attacks.json")
one("R3/networks.py","networks.json")
one("R3/proofs.py","proofs.json",arg=True)

receipt = {"checks":checks,"lean_inventory":"exact bytes","python_output":"sorted compact JSON"}
(directory/"review.json").write_text(json.dumps(receipt,indent=2)+"\n")
assert receipt==json.loads((base/"review.json").read_bytes()), directory
print(json.dumps({"checks":len(checks),"comparison":True}))
