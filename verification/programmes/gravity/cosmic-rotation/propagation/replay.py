"""Single entry point. No downloads, data files or network services needed."""
import json
from pathlib import Path
import subprocess
import sys

if not __debug__:
    raise RuntimeError("Run without -O")
root = Path(__file__).resolve().parent


def run(name):
    return subprocess.check_output(
        [sys.executable, "-I", "-B", str(root / (name + ".py"))], text=True
    ).strip()


def check():
    run("axial")
    dipole = run("dipole")
    return {
        "axial": "passed",
        "diagonal": json.loads(run("diagonal")),
        "stream": json.loads(run("stream")),
        "transport": json.loads(run("transport")),
        "dipole": json.loads(dipole),
    }


if __name__ == "__main__":
    data = check()
    print(json.dumps(data, sort_keys=True, indent=2))
    assert data == json.loads((root / "expected.json").read_text())
