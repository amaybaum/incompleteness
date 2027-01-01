"""Repeat original opposition probes plus two writer checks, separately from replay.py."""
from pathlib import Path
import json
import subprocess as sp
import sys

probes = [
    ("1/cone.py",), ("1/samecone.py",), ("1/faults.py",), ("1/private.py",),
    ("1/alternatives.py", "--allow-other-records"), ("1/alternatives.py",),
    ("2/relay.py",), ("2/reuse.py",), ("2/omissions.py",), ("2/short.py",),
    ("2/hybrid_check.py","../independent/B"),
    ("3/audit.py",), ("3/tables.py",),
    ("alternative.py",), ("hybrid_windows.py",)
]
if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    root = Path(__file__).resolve().parent
    outcome = {}
    for probe in probes:
        label = " ".join(probe)
        print("Checking",label,flush=True)
        status = sp.run([sys.executable,"-B",*probe], cwd=root,check=True)
        outcome[label] = status.returncode
    print(json.dumps({"completed":len(outcome),"exit_status":outcome},sort_keys=True))
