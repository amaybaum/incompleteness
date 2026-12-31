"""Own check of W1: stripes with independent wrong cells of density rho in the two start slices, raw rounded rule, no noise. Rate of hits per cell, melting time."""
import numpy as np, sys
def run(rho, L, H, T, seed):
    g = np.random.default_rng(seed); x, y, z = np.indices((L, L, H), sparse=True); bg = lambda t: ((t // 2 + x + y) % 2).astype(np.uint8)
    P, C = [bg(t) ^ (g.random((L, L, H)) < rho).astype(np.uint8) for t in (0, 1)]; f = []
    for t in range(2, T):
        s = sum(np.roll(C, d, a) for a in range(3) for d in (1, -1)); P, C = C, P ^ ((s >= 2) & (s <= 4)); f.append((C ^ bg(t)).mean())
    return np.array(f)
def when(f, lev): i = np.argmax(f > lev); return i + 2 if f[i] > lev else None
rows = []
for rho, L, T in ((.008, 64, 130), (.004, 64, 300), (.002, 80, 640)):
    F = [run(rho, L, 2 * T + 8 if T < 200 else T + 60, T, s) for s in range(2)]; a = int(.03 / rho); 
    r = np.mean([f[max(a - 6, 2):a + 6].mean() for f in F]) / rho; w = [when(f, .1) for f in F]; rows.append((rho, r, np.mean(w)))
    print("density", rho, ": wrong cells / density at tick", a, "=", round(r, 2), "; tick at which 10 % are wrong", w, flush=True)
e = [np.log(rows[i + 1][2] / rows[i][2]) / np.log(2) for i in range(2)]; print("exponent between neighbours", [round(float(v), 2) for v in e])
print("all as expected" if all(3.5 < r[1] < 5 for r in rows) and all(1.1 < v < 1.5 for v in e) else "UNEXPECTED")
