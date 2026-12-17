import math, sys
sys.path.insert(0, sys.argv[1])
from excl import run
for q, L, T in [(11, 5, 12), (13, 5, 12), (11, 6, 8), (23, 4, 16)]:
    lq = math.log(q)
    A = run("additive", q, L, "c0", T)[0] / lq
    B = run("additive", q, L, "pairhalf", T)[0] / lq
    ok = A <= 1 + 1e-9 and B > 1 + 1e-9
    print(f"q={q} L={L} T<={T}: control A {A:.6f}, counter B {B:.6f} ->", "GREEN" if ok else "NOT GREEN", flush=True)
    if not ok: continue
    b = run("roundsum", q, L, "c0", T)
    print(f"   roundsum: max sum / log q = {b[0]/lq:.6f}", "EXCEEDS" if b[0] > lq + 1e-9 else "no violation in range", b[1], flush=True)
