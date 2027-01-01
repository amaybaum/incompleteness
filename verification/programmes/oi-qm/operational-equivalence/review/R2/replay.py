"""Run in R2 with Python 3 and Lean 4.33.0. Usage: python3 -I -B replay.py PATH_TO_PACKET PATH_TO_LEAN"""
import os
from pathlib import Path
import subprocess
import sys
import tempfile

packet, lean = map(Path, sys.argv[1:3])
folder = tempfile.TemporaryDirectory(dir=Path.cwd())
build = Path(folder.name)
env = dict(os.environ, LEAN_PATH=str(build), LEAN_NUM_THREADS="1")
files = ["independent/A/first/Recorder.lean", "independent/B/first/Reachable.lean", "independent/D/first/Remote.lean",
         "depth/D/Link.lean", "depth/D/Exact.lean"]
for path in [packet / f for f in files] + [Path("Scope.lean"), Path("Overwrite.lean")]:
    subprocess.run([lean.resolve(), "-j1", "-o", build / (path.stem + ".olean"), path.name],
                   env=env, cwd=path.parent, check=True, timeout=33)
folder.cleanup()
