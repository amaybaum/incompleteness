"""Non-Lean single-process controls shared by local and hosted pilot."""
import json
from pathlib import Path
import resource
import signal
import sys
import tempfile
from guard import Meter, require, hard


def controls(meter, work):
    checks = """
import os, socket, resource
assert resource.getrlimit(resource.RLIMIT_CPU) == (1, 1)
for op in (os.fork, socket.socket):
    try: op()
    except PermissionError: pass
    else: raise RuntimeError("child or socket policy failed")
print('checked')
"""
    def run(name, text, cancel=False):
        return meter.run(name, "other", 1, [sys.executable, "-I", "-S", "-c", text],
                         work, {}, ["/usr", "/lib", "/lib64", "/etc/ld.so.cache"], cancel)
    a, note = run("deny", checks)
    require(a["exit"] == 0 and note.strip() == "checked", str(a) + note[:150])
    # One single-process ticket. A refused fork, then multiple live threads
    # must still exhaust one shared user+system allowance.
    stress = """
import os, threading
try: os.fork()
except PermissionError: pass
else: raise RuntimeError("forked")
def busy():
    while True: pass
threading.Thread(target=busy, daemon=True).start()
print("thread live", flush=True)
busy()
"""
    b, trace = run("overflow", stress)
    require(trace.strip() == "thread live", "thread control")
    require(b["exit"] in (-signal.SIGPROF, -signal.SIGKILL) and 0.5 < b["cpu_s"] <= 1.9 and not b["reason"],
            "hard CPU overrun did not stop")
    c, _ = run("cancel", "import time;time.sleep(90)", True)
    require(c["exit"] == -signal.SIGKILL and c["reason"] == "cancel", "cancel control")
    for key, expected in [("deny", "duplicate ticket"), ("unfunded", "no allocation")]:
        try:
            run(key, "pass")
        except RuntimeError as err:
            require(str(err) == expected, "incorrect refusal")
        else:
            raise RuntimeError("unexpected admission")


if __name__ == "__main__":
    hard(resource.RLIMIT_CPU, 1)
    ledger = Meter({"other": 6})
    with tempfile.TemporaryDirectory() as root:
        tmp = Path(root) / "fresh"
        tmp.mkdir()
        controls(ledger, tmp)
    print(json.dumps(ledger.rows, indent=2))
