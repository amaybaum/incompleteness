"""Run with Python 3.11+ and Lean 4.37.1 core. No checkout writes or downloads."""
from pathlib import Path
from tempfile import TemporaryDirectory
import hashlib
import json
import os
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
LEAN = os.environ.get("LEAN", "lean")
MODULES = {"Detector": 4, "Lifetime": 9, "Equivalent": 5, "Contact": 6, "Access": 8}


def main():
    version = subprocess.check_output([LEAN, "--version"], text=True).strip()
    if "version 4.37.1," not in version:
        raise SystemExit("Expected Lean 4.37.1; got " + version)
    files = sorted([*ROOT.glob("*.lean"), *ROOT.glob("*.py"), *ROOT.glob("*.md")])
    result = {"toolchain": version, "modules": {}, "controls": {},
              "sha256": {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in files}}
    with TemporaryDirectory() as tmp:
        for src in files:
            shutil.copyfile(src, Path(tmp) / src.name)
        for name, expected in MODULES.items():
            args = [LEAN, "-DwarningAsError=true", "-o", name+".olean", name+".lean"]
            check = subprocess.run(args, cwd=tmp, env={**os.environ, "LEAN_PATH": tmp},
                                   capture_output=True, text=True, timeout=90)
            if check.returncode:
                raise SystemExit(check.stdout + check.stderr)
            inventories = check.stdout.strip().splitlines()
            if check.stderr or len(inventories) != expected:
                raise SystemExit("Unexpected compiler output: " + check.stdout + check.stderr)
            for line in inventories:
                if line.endswith("does not depend on any axioms"):
                    continue
                if "depends on axioms: [" not in line or not line.endswith("]"):
                    raise SystemExit(line)
                axioms = set(line.split("[")[-1][:-1].split(", "))
                if axioms - {"propext", "Classical.choice", "Quot.sound"}:
                    raise SystemExit(line)
            result["modules"][name] = inventories
            if name == "Access":  # contact.py exercises the composed reader
                continue
            py = name.lower() + ".py"
            out = subprocess.check_output([sys.executable, "-I", "-B", py],
                                          cwd=tmp, text=True, timeout=90)
            result["controls"][py] = out.strip().splitlines()
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
