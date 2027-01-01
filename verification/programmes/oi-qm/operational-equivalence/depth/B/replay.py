"""Clean replay. Give the path to the operational-equivalence directory."""
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

if len(sys.argv) != 2:
    raise SystemExit("usage: python3 replay.py OPERATIONAL_EQUIVALENCE_DIR")
root = Path(sys.argv[1]).resolve(strict=True)
here = Path(__file__).resolve().parent
lean = shutil.which(os.environ.get("LEAN", "lean"))
if not lean:
    raise SystemExit("set LEAN to Lean 4.33.0")
lean = str(Path(lean).absolute())
pinned = {
    "Recorder": ("A", "e350d7207ce763a2b14ee798a0deef98728d1744ae7354730cd009276010efdc"),
    "Reachable": ("B", "302aefb215be847cdcb7c6778d095765fe05c9adf10bf4037a94071960e2749d"),
}
outputs = []
with tempfile.TemporaryDirectory(prefix="moving-") as tmp:
    work = Path(tmp)
    env = dict(os.environ, LEAN_PATH=str(work))
    for name in [*pinned, "Connected", "Selection", "Stock"]:
        if name in pinned:
            author, digest = pinned[name]
            source = root / "independent" / author / "first" / (name + ".lean")
            if hashlib.sha256(source.read_bytes()).hexdigest() != digest:
                raise SystemExit("unexpected digest for " + name)
        else:
            source = here / (name + ".lean")
        shutil.copyfile(source, work / source.name)
        command = [lean, "-j1", "-o", name + ".olean", source.name]
        result = subprocess.run(command, cwd=work, env=env, timeout=32,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True)
        if result.returncode or "sorryAx" in result.stdout or "warning:" in result.stdout:
            raise SystemExit(result.stdout or "Lean failure in " + name)
        outputs.append(result.stdout)
print("".join(outputs), end="")
