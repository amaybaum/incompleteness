"""Run all controls, printing the joint result only on complete success."""
import json
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parent
result = {}
for name in ("interact", "comparison", "finite", "decision"):
    raw = subprocess.check_output([sys.executable, "-I", "-B", str(root / (name+".py"))])
    result[name] = json.loads(raw)
print(json.dumps(result, sort_keys=True, indent=2))
