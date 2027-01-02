"""Run all controls, printing the joint result only on complete success."""
import json
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parent
result = {}
for name in ("choice", "bounds", "echo", "medium", "renew"):
    raw = subprocess.check_output([sys.executable, "-I", "-B", str(root / (name+".py"))])
    result[name] = json.loads(raw)
print(json.dumps(result, sort_keys=True, indent=2))
