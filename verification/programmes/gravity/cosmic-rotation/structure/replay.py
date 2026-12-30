"""Run all four experiments. Any failed control aborts before printing results."""
import json
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parent
data = {}
for script in ("intrinsic", "correlation", "em", "phase"):
    raw = subprocess.check_output([sys.executable, "-I", "-B", str(root / (script+".py"))])
    data[script] = json.loads(raw)
print(json.dumps(data, sort_keys=True, indent=2))
