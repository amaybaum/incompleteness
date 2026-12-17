import math, numpy as np, sys
sys.path.insert(0, sys.argv[1])
from excl import run
for q, L, T in [(7, 5, 16), (11, 4, 20), (17, 4, 20), (31, 3, 24)]:
    lq = math.log(q)
    A = [run("additive", q, L, s, T)[0] / lq for s in ("c0", "p0")]
    B = run("additive", q, L, "pairhalf", T)[0] / lq
    ok = all(a <= 1 + 1e-9 for a in A) and B > 1 + 1e-9
    print(f"q={q} L={L} T<={T}: control A {[round(a,6) for a in A]}, counter B {B:.6f} ->", "GREEN" if ok else "NOT GREEN")
    if not ok: continue
    for name in ("roundsum", "roundsum3"):
        b = run(name, q, L, "c0", T)
        print(f"   {name:10s}: max sum / log q = {b[0]/lq:.6f}", "EXCEEDS" if b[0] > lq + 1e-9 else "no violation in range", b[1])
