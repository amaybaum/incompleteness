"""Replay the scoped scientific checks. Invoke with Python 3.11+, no third parties.
Writes nothing. Plain Lean 4.33.0 with Std, on PATH or explicit --lean.
"""
import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

root = Path(__file__).resolve().parent
ap = argparse.ArgumentParser()
ap.add_argument("--lean",default="lean")
ap.add_argument("--only",default="all",choices=["all","lean","python"])
args = ap.parse_args()
runs=[]

def digest(data):
    return hashlib.sha256(data).hexdigest()

def invoke(rel,command,expected=None):
    source=root/rel
    p=subprocess.run([*command,source.name],cwd=source.parent,capture_output=True)
    if p.returncode or p.stderr:
        raise RuntimeError((rel,p.returncode,p.stderr.decode(),p.stdout.decode()))
    rec=dict(source=rel,sha256=digest(source.read_bytes()),exit=p.returncode,
             stdout_sha256=digest(p.stdout))
    if expected:
        reference=(root/expected).read_bytes()
        value=p.stdout
        if rel=="exploration/first/C/check.py":
            def untimed(buf):
                buf,num=re.subn(rb"CPU seconds \d+\.\d{3}\n\Z",b"CPU seconds omitted\n",buf)
                if num!=1:
                    raise ValueError("Missing runtime")
                return buf
            reference,value=untimed(reference),untimed(value)
            rec.pop("stdout_sha256")
            rec["excluding_cpu_sha256"]=digest(value)
        if reference!=value:
            raise AssertionError((rel,expected,digest(reference),digest(value)))
        rec["matched"]=expected
    else:
        if rel=="opposition/plus/Controls.lean" and p.stdout!=(root/"opposition/plus/axioms.txt").read_bytes():
            raise AssertionError(rel)
        rec["inventory"]=p.stdout.decode().splitlines()
    runs.append(rec)

base="exploration/first/"
if args.only!="lean":
    tests={base+s+"/check.py":base+s+"/check."+("txt" if s=="A" else "log")
           for s in "ABC"}
    tests.update({"depth/A/audit.py":"depth/A/audit.txt",
                  "depth/B/audit.py":"depth/B/audit.log",
                  "depth/C/selection.py":"depth/C/selection.log"})
    for f in ("explore","planes"):
        tests["exploration/writer/"+f+".py"]="depth/writer/"+f+".txt"
    for f in ("priors","tables"):
        tests["depth/writer/"+f+".py"]="depth/writer/"+f+".json"
    tests.update({"opposition/plus/controls.py":"opposition/plus/controls.txt",
                  "opposition/minus/exclusion.py":"opposition/minus/exclusion.txt",
                  "opposition/stock/countercheck.py":"opposition/stock/RESULTS.txt"})
    for s,out in tests.items():
        invoke(s,[sys.executable,"-E","-s","-B"],out)

if args.only!="python":
    for path in sorted([*root.glob("depth/*/*.lean"),*root.glob("opposition/*/*.lean")]):
        invoke(path.relative_to(root).as_posix(),[args.lean,"-j1"])

print(json.dumps({"runs":runs},indent=2,sort_keys=True))
