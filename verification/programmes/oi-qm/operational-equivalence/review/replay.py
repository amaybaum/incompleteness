"""Reproduce the changes and independent attacks after the author checkpoint."""
from hashlib import sha256
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

folder = Path(__file__).resolve().parent
root = folder.parent
lean = shutil.which(os.environ.get("LEAN", "lean"))
if not lean or not __debug__:
    raise RuntimeError("Supply Lean 4.33.0 and run with Python assertions enabled.")
lean = str(Path(lean).absolute())
version = subprocess.check_output([lean, "--version"], timeout=12, text=True).strip()
if "version 4.33.0," not in version:
    raise ValueError(version)
checks = []


def replay(work, rel):
    src = root / rel
    if src.suffix == ".lean":
        args = [lean, "-j1", "-o", str(Path(work) / (src.stem + ".olean")), src.name]
    else:
        args = [sys.executable, "-I", "-B", src.name]
    result = subprocess.run(args, cwd=src.parent, env=dict(os.environ, LEAN_PATH=work),
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=35)
    out = result.stdout
    if result.returncode or b"sorryAx" in out or b"warning:" in out:
        raise RuntimeError((rel, result.returncode, out[:500]))
    checks.append(dict(source=rel, exit=result.returncode, sha256=sha256(src.read_bytes()).hexdigest(),
                       stdout=sha256(out).hexdigest()))
    return out


def require(rel, output):
    if (folder / rel).read_bytes() != output:
        raise ValueError("output mismatch " + rel)


with TemporaryDirectory(prefix="oecheck-") as work:
    for name, expected in (("R1/check", "R1/CHECK.txt"), ("R2/check", "R2/checked.txt"),
                           ("amendments/presets", "amendments/presets.json")):
        require(expected, replay(work, "review/" + name + ".py"))
    # R2 and the writer each have their own Overwrite module. Separate outputs.
    sequence = ["independent/A/first/Recorder", "independent/B/first/Reachable",
                "independent/D/first/Remote", "depth/D/Link", "depth/D/Exact",
                "review/R2/Scope", "review/R2/Overwrite"]
    require("R2/lean.txt", b"".join(replay(work, x + ".lean") for x in sequence))
    more = str(Path(work) / "amended")
    Path(more).mkdir()
    for name in ["Reachable", "Remote", "Link", "Exact"]:
        shutil.copyfile(Path(work) / (name+".olean"), Path(more) / (name+".olean"))
    for src in ["depth/D/Filter", "depth/D/Timeout", "field/Native"]:
        replay(more, src+".lean")
    for name in ["Flank", "Adjacent", "Overwrite", "Mass"]:
        require("amendments/"+name+".out", replay(more, "review/amendments/"+name+".lean"))
print(json.dumps(dict(lean=version, python=platform.python_version(), checks=checks,
                      all_expected_outputs_match=True), indent=2, sort_keys=True))
