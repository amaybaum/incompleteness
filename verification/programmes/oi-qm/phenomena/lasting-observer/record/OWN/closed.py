"""Own check of U5 (separate program). 1: own history leaves: exact joint laws of random reversible interactions, arrivals may be correlated.
2: endless return from one signal and one wrong cell, clean end without it, and no return at all on a clean outside: raw 3-D rounded rule."""
import numpy as np
from math import log
rng = np.random.default_rng(21)
H = lambda q: -sum(w * log(w) for w in q.values() if w > 0)
def add(d, k, w): d[k] = d.get(k, 0) + w
def hist(nO, nI, T, corr, reversible=True):
    p = {}
    if corr: ws = rng.dirichlet(np.ones(nO * nI**T) * .3); it = iter(ws)
    for o in range(nO):
        for a in np.ndindex(*(nI,) * T):
            w = next(it) if corr else 1 / nI**T * (o == 0); f = w and add(p, (o, a), w)
    maps = [rng.permutation(nO * nI) if reversible else rng.integers(0, nO * nI, nO * nI) for _ in range(T)]
    own, out, both = {}, {}, {}
    for (o, a), w in p.items():
        h, v = [o], []
        for t in range(T): y = maps[t][o * nI + a[t]]; o = y // nI; h.append(o); v.append(y % nI)
        add(own, tuple(h), w); add(out, tuple(v), w); add(both, (tuple(h), tuple(v)), w)
    return H(own) + H(out) - H(both), H(own) - log(nO), H(own)
L = [hist(nO, nI, T, c) for nO, nI, T in ((2, 2, 6), (2, 4, 4), (3, 3, 5), (4, 2, 7)) for c in (0, 1) for _ in range(6)]
bad = sum(a < b - 1e-9 for a, b, _ in L); pos = sum(b > 0.1 for _, b, _ in L)
print("own history:", len(L), "worlds; bound clearly positive in", pos, "; violated in", bad, "; smallest slack", round(min(a - b for a, b, _ in L), 3))
C = [hist(2, 4, 4, 0, False) for _ in range(40)]; cb = sum(a < b - 1e-9 for a, b, _ in C); print("control, irreversible steps: violated in", cb, "of 40")
def raw(marks1, marks2, T, h):                      # slices 1 and 2 of wrong cells on stripes; returns ticks at which (0,0,-h) is wrong, and counts
    K, Z = 14, 2 * T + 8; x, y, z = np.indices((K, K, Z)); X, Y = x - 6, y - 6; bg = lambda t: ((t // 2 + X + Y) % 2).astype(np.int8)
    def S(t, M):
        a = bg(t).copy()
        for c in M: a[c[0] + 6, c[1] + 6, c[2] + Z // 2] ^= 1
        return a
    A, B = S(1, marks1), S(2, marks2); hit = []; near = []
    for t in range(3, T + 1):
        s = sum(np.roll(B, d, a) for a in range(3) for d in (1, -1)); A, B = B, (((s + 1) // 3 - A) % 2).astype(np.int8); W = B ^ bg(t)
        if W[6, 6, Z // 2 - h]: hit.append(t)
        near.append(int(W[:, :, Z // 2 - 3:Z // 2 + 4].sum()))
    return hit, near
sig = ([(0, 0, 0)], [(0, 0, 1)])
two = raw(sig[0], sig[1] + [(0, 1, 0)], 120, 7); one = raw([], [(0, 1, 0)], 120, 7); cl = raw(*sig, 120, 7)
w = [t for t in range(3, 121) if t >= 12 and (t - 12) % 6 == 0]
A = two[0] == w; print("signal + one wrong cell: height -7 is hit at 12, 18, 24, ... up to tick 120:", A)
print("wrong cell alone, last tick with anything within 3 cells:", max([t + 3 for t, n in enumerate(one[1]) if n], default=0), "; signal alone:", max([t + 3 for t, n in enumerate(cl[1]) if n], default=0))
ok = bad == 0 and pos > 5 and cb > 0 and A and not any(one[1][20:]) and not any(cl[1][20:])
print("all as expected" if ok else "UNEXPECTED")
