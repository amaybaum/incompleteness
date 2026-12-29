"""Replay the six local studies and compare both signed Pauli maps."""
import contextlib
import io
import runpy
import subprocess
import sys
from pathlib import Path

root = Path(__file__).resolve().parent
studies = ("native/native", "nonlinear/nonlinear", "record/record",
           "comparison/joint", "comparison/pulse", "comparison/packet")
for study in studies:
    code = root / (study + ".py")
    out = subprocess.check_output([sys.executable, "-I", "-B", str(code)], cwd=code.parent)
    if out != code.with_suffix(".txt").read_bytes():
        raise SystemExit("Mismatch in " + study)
    print("PASS", study)

with contextlib.redirect_stdout(io.StringIO()):
    record = runpy.run_path(str(root / "record/record.py"))
packet = runpy.run_path(str(root / "comparison/packet.py"))
matches = 0
labels = ["".join("IXYZ"[a] for a in k) for k in packet["strings"]]
for i in range(3):
    for j in range(3):
        if i == j:
            continue
        for idx, label in enumerate(labels):
            column = [int(t == idx) for t in range(64)]
            out = packet["flip"](column, i, j)
            got = {key: v for key, v in zip(labels, out, strict=True) if v}
            expected = record["contact"]({label: 1}, i, j)
            if got != expected:
                raise SystemExit(f"Mismatch on {i},{j},{label}")
            matches += 1
print("PASS", matches, "signed Pauli basis comparisons")
