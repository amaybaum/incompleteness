"""Driver for the exhaustive M-lin enumeration of unit HMT (#1794).

Usage: python3 hmt_enum.py L q [workers]; with HMT_EXC set in the environment, only the exceptional
configurations of hmt_cover.py (T = {0, 1}, R = {2, 3} or {L - 2, L - 1}, s = 2) and the NC-C counters.
Writes the factor submodule lists, compiles hmt_enum.c with the system C compiler, runs the
workers and prints the per-worker lines and the aggregate in a deterministic order."""
import os
import re
import subprocess
import sys
import tempfile

import hmtlib as h

HERE = os.path.dirname(os.path.abspath(__file__))


def main():
    L, q = int(sys.argv[1]), int(sys.argv[2])
    nw = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    facs = h.invariant_submodules_factors(L, q)
    lines = [f"{L} {q} {len(facs)}"]
    for _, _, subs in facs:
        lines.append(str(len(subs)))
        for B in subs:
            lines.append(" ".join([str(len(B))] + [str(x) for v in B for x in v]))
    data = "\n".join(lines) + "\n"
    with tempfile.TemporaryDirectory() as td:
        exe = os.path.join(td, "hmt_enum")
        subprocess.run(["cc", "-O2", "-o", exe, os.path.join(HERE, "hmt_enum.c")], check=True)
        procs = [subprocess.Popen([exe, str(w), str(nw)], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)
                 for w in range(nw)]
        outs = [p.communicate(data)[0] for p in procs]
        if any(p.returncode for p in procs):
            sys.exit("worker failed")
    print(f"factors of y^{L}-1 over F_{q}: " + "; ".join(f"{f} ^{e}: {len(s)} submodules" for f, e, s in facs))
    agg = {}
    examples = []
    for o in outs:
        for line in o.splitlines():
            if line.startswith("SUMMARY"):
                for k, v in re.findall(r"(\w+)=(-?\d+)", line):
                    if k in ("L", "q", "worker", "media"):
                        agg[k] = int(v)
                    elif k.startswith("min"):
                        v = int(v)
                        if v >= 0:
                            agg[k] = v if k not in agg or agg[k] < 0 else min(agg[k], v)
                        else:
                            agg.setdefault(k, -1)
                    elif k == "maxexcess":
                        agg[k] = max(agg.get(k, -99), int(v))
                    else:
                        agg[k] = agg.get(k, 0) + int(v)
            else:
                examples.append(line)
    examples.sort(key=lambda s: (int(re.search(r"idx=(\d+)", s).group(1)), s))
    for e in examples[:20]:
        print(e)
    agg.pop("worker", None)
    print("TOTAL " + " ".join(f"{k}={v}" for k, v in agg.items()))


if __name__ == "__main__":
    main()
