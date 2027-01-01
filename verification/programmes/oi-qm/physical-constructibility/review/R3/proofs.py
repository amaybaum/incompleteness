"""Check related theorem files in-memory against the packet inventories."""
from pathlib import Path
import hashlib
import json
import os
import re
import subprocess
import sys

assert __debug__
top = Path(sys.argv[1])
lean = os.environ.get("LEAN", "lean")
def run(text):
    return subprocess.run(["timeout", "40s", lean, "-j1", "--stdin"],
                          input=text, capture_output=True, check=True).stdout
def version():
    return subprocess.check_output(["timeout", "40s", lean, "--version"]).decode().strip()

checks = {"lean":version(),"python":sys.version.split()[0]}
assert "4.33.0" in checks["lean"]
for group in (("independent/C/first/Graph","synthesis/Partner"),
              ("synthesis/Reachable","synthesis/Delivered"),
              ("independent/B/first/Access",),
              ("independent/C/first/Graph","Boundary")):
    files = [Path("Boundary.lean") if s=="Boundary" else top / (s + ".lean") for s in group]
    parts = [f.read_bytes() for f in files]
    inventory = []
    for f, data in zip(files, parts):
        assert not re.search(rb'\b(admit|sorry|native_decide|unsafe|axiom)\b',data)
        inv = {"Graph":"axioms.txt","Access":"AXIOMS.txt"}.get(f.stem,f.stem + ".axioms")
        inventory.append((f.parent / inv).read_bytes())
    assert parts[0].startswith(b"import Std\n")
    if len(parts) == 2:
        lead = ("import " + files[0].stem + "\n").encode()
        assert parts[1].startswith(lead)
        parts[1] = parts[1][len(lead):]
    compiled = run(b"\n".join(parts))
    assert compiled == b"".join(inventory), compiled
    checks[" + ".join(f.stem for f in files)] = {
        "printed":len(compiled.splitlines()),"inventory_sha256":hashlib.sha256(compiled).hexdigest()}
print(json.dumps(checks,indent=2,sort_keys=True))
