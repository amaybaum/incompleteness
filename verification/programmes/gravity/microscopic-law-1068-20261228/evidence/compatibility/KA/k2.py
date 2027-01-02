import numpy as np
r = np.random.default_rng(991)
def run(d, L, n, lin):
    o = []
    for _ in range(n):
        s = (L,) * d; u = r.random(s).astype(np.float32) * 2 * np.float32(np.pi); v = r.random(s).astype(np.float32) * 2 * np.float32(np.pi)
        if lin: u, v = (r.integers(0, 4096, s) for _ in range(2))
        h = [u, v]
        for t in range(3):
            if lin: h.append((sum(np.roll(h[-1], k, j) for j in range(d) for k in (1, -1)) - h[-2]) % 4096)
            else: c, q = np.cos(h[-1]), np.sin(h[-1]); h.append(2 * np.arctan2(*(sum(np.roll(w, k, j) for j in range(d) for k in (1, -1)) for w in (q, c))) - h[-2])
        o.append(np.cos((2 * np.pi / 4096 if lin else 1) * (h[4] - 2 * h[2] + h[0])).mean())
    o = np.array(o); return o.mean(), 1 / np.sqrt(2 * n * L ** d), o.std(ddof=1) / np.sqrt(n)
for d, L, n in ((2, 1024, 6), (3, 96, 4)): print(d, "angle", run(d, L, n, 0), "linear", run(d, L, n, 1), flush=True)
