"""V3 check. numpy only; raw rounded rule in 3-D: X(t+1) = floor((S+1)/3) - X(t-1) mod 2.  Second program to catch.cpp, info.cpp and to the Lean formulas."""
import numpy as np, itertools
from math import log2
def ok(n, c): print(("ok   " if c else "FAIL ") + n); assert c, n
K = 12; o = 4                                           # 12 x 12 columns, periodic (stripes fit)
def bg(t, Z): x, y, z = np.indices((K, K, Z)); return ((t // 2 + x + y) % 2).astype(np.int8)
def nxt(a, b):
    s = sum(np.roll(b, d, i) for i in (0, 1) for d in (1, -1)); s[:, :, 1:] += b[:, :, :-1]; s[:, :, :-1] += b[:, :, 1:]
    return ((s + 1) // 3 - a) % 2
P = lambda n, z: (z < 0 and z + n >= 0 and (z + n) % 4 == 0) or (z > 0 and z + 2 <= n and (n - z) % 4 == 2) or (z == 0 and n % 2 == 0 and n >= 2)
def world(a, q, T, act=(), p=1, H=None):                # list of wrong-cell arrays, slices 0..T; act = (slice, x, y, z): flip after that slice is formed
    H = H or T + 6; Z = 2 * H + 1; S = []
    for n in (0, 1):
        D = np.zeros((K, K, Z), np.int8)
        if n == 0: D[o, o, H] = 1
        for z in range(-3, 4):
            if P(n, z): D[o, o + 2, H + z] ^= 1
            if P(n, -z): D[o + 1, o + 1, H + z] ^= 1
        for j, b in enumerate(a):
            z = n - 2 * (p + j * q)
            if b and -H < z: D[o + 2, o + 2, H + z] ^= 1
        S.append(D ^ bg(n, Z))
    for n in range(2, T + 1):
        S.append(nxt(S[-2], S[-1]))
        for s, x, y, z in act:
            if s == n: S[n][o + x, o + y, H + z] ^= 1
    return [s ^ bg(n, Z) for n, s in enumerate(S)], H
E = lambda a, J, q, p=1: p + q * J + sum(a[:J])
rng = np.random.default_rng(3)
# 1 amnesia: equal qJ + ones -> the same window for ever; unequal -> different
R = 3; good = True; diff = 0; n0 = 0
for q, u, v in ((2, [0, 0, 0], [1, 1]), (2, [0, 1, 1, 0], [1, 0, 0, 1]), (3, [1, 1, 1], [0, 0, 0, 0]), (2, [1, 1, 0, 0, 0], [0, 1, 1, 1, 1][:4] + [])):
    r = list(rng.integers(0, 2, 30)); a, b = u + r, v + r; e, f = E(a, len(u), q), E(b, len(v), q); T = 2 * e + 3 * R + 45
    A, H = world(a, q, T); B, _ = world(b, q, T); s0 = 2 * e + 3 * R - 1
    eq = all((A[n][:, :, H - R:H + R + 1] == B[n][:, :, H - R:H + R + 1]).all() for n in range(s0, T + 1))
    if e == f: good &= eq; n0 += 1; diff += any((A[n] != B[n]).any() for n in range(s0, T + 1))
    else: good &= not eq
ok("two pasts with equal qJ + ones: window |z| <= 3 identical from slice 2E+3R-1 on (%d pairs, all still different outside: %s); unequal: different" % (n0, diff == n0), good and n0 == 3 and diff == 3)
# 2 archive above: every bit read stands at height n - 2E(j), upper half-space is a train
a = list(rng.integers(0, 2, 14)); q = 2; T = 90; A, H = world(a, q, T, H=2 * T + 6); z = np.arange(1, T + 2)
ok("above the device: every bit read, at height n - 2E(j), nothing else in the lane", all(set(z[A[n][o + 2, o + 2, H + 1:H + T + 2] == 1]) == {n - 2 * E(a, j, q) for j in range(14) if a[j] and n - 2 * E(a, j, q) >= 1} for n in range(T)))
# 3 the clock: aligned on the next arrival, the window tells E mod 2 (parity of the ones, if q is even) and no more
def aligned(u, r, q): a = u + r; A, H = world(a, q, 130); e = 2 * E(a, len(u), q); return np.array([A[e + s][:, :, H - 2:H + 3] for s in range(12, 40)])
r = [1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 1, 0]; w = [[0] * 8 + [1] * k for k in range(5)]; X = [aligned(u, r, 2) for u in w]
ok("source phase against arrival: pasts with 0,2,4 ones look alike, with 1,3 ones alike, the two classes differ", all(((X[i] == X[j]).all()) == ((i - j) % 2 == 0) for i in range(5) for j in range(5)))
# 4 one extra cell brings a past bit back (dense stream); two controls
def back(rest, act, T=175, q=2):
    A, H = world([0, 1] + rest, q, T, act); B, _ = world([1, 0] + rest, q, T, act)
    h = [n for n in range(T + 1) if (A[n][:, :, H - 2:H + 3] != B[n][:, :, H - 2:H + 3]).any()]
    return [n for n in h if n <= 75], [n for n in h if n > 75]
act = [(75, -1, 2, -2)]
l, h = back([1] * 100, act); l0, h0 = back([1] * 100, []); l1, h1 = back([0] * 100, act)
print("     pasts 01 and 10, then ones: last seen at slice %d; one cell changed at slice 75: seen again from slice %d (%d slices up to 175)" % (max(l), h[0], len(h)))
ok("fetched back by one cell; not without it; not if the stream is silent afterwards", max(l) < 14 and h and not h0 and not h1)
# 5 information that returns from one wrong cell at an unknown place (second program for info.cpp)
N = 144; Z = 101; c = 50; D = [np.zeros((2, N, 5, 5, Z), np.int8) for _ in range(2)]
D[0][1, :, 2, 2, c] = 1; D[1][1, :, 2, 2, c + 1] = 1
for i in range(N): D[i % 2][:, i, i // 2 % 3 + 1, i // 6 % 3 + 1, c + i // 18 + 1] ^= 1
W = []
for t in range(2, 41):
    m = D[1]; p = np.zeros_like(m); k = np.zeros_like(m); p[..., 1:-1] = m[..., :-2] + m[..., 2:]
    k[:, :, 1:-1, 1:-1] = m[:, :, 2:, 1:-1] + m[:, :, :-2, 1:-1] + m[:, :, 1:-1, 2:] + m[:, :, 1:-1, :-2]
    D = [m, D[0] ^ ((p > k) | (k >= p + 3))]
    if t >= 12: W.append(D[1][:, :, 1:4, 1:4, c - 2:c + 1].reshape(2, N, -1))
W = np.concatenate(W, 2); f = [{}, {}]
for b in (0, 1):
    for i in range(N): f[b][W[b, i].tobytes()] = f[b].get(W[b, i].tobytes(), 0) + 1 / N
known = np.mean([(W[0, i] != W[1, i]).any() for i in range(N)]); unk = sum(.5 * x * log2(2 * x / (x + f[1 - b].get(k, 0))) for b in (0, 1) for k, x in f[b].items())
print("     returned to the window: %.5f bit if the wrong cell's place is known, %.5f bit if not" % (known, unk)); ok("same numbers as info.cpp", abs(known - .10417) < 1e-5 and abs(unk - .04069) < 1e-5)
# 6 what the outside tells about the observer's own past: what is reversibility, what is counting
H_ = lambda d: -sum(x * log2(x) for x in d.values() if x > 0)
def case(inputs, rev=True, pad=False, T=6):             # observer = one bit; tick: takes u, hands out its old value
    hist, V, both, half, bh = {}, {}, {}, {}, {}
    def add(d, k, w): d[k] = d.get(k, 0) + w
    for u in inputs:
        for key in (itertools.product((0, 1), repeat=T) if pad else [(0,) * T]):
            w = 1 / len(inputs) / (2 ** T if pad else 1); s = 0; h = [0]; v = []
            for x in u: v.append(s if rev else 0); s = x; h.append(s)
            v = tuple(x ^ k for x, k in zip(v, key)); h = tuple(h)
            add(hist, h, w); add(V, (v, key), w); add(both, (h, v, key), w); add(half, v, w); add(bh, (h, v), w)
    return H_(hist), H_(hist) + H_(V) - H_(both), H_(hist) + H_(half) - H_(bh)
allw = list(itertools.product((0, 1), repeat=6)); per = [tuple((i + s) % 2 for i in range(6)) for s in (0, 1)]
C = {"new bits, reversible": case(allw), "new bits, overwriting": case(allw, False), "periodic input": case(per), "known input": case([allw[21]]), "new bits, outside holds a pad": case(allw, True, True)}
for k, v in C.items(): print("     %-30s own history %.0f bit, whole outside tells %.0f, outside without the pad tells %.0f" % ((k,) + v))
ok("table", [tuple(round(x) for x in v) for v in C.values()] == [(6, 5, 5), (6, 0, 0), (1, 1, 1), (0, 0, 0), (6, 5, 0)])
# 7 free neighbours can do more than any real outside: face cell with quiet surroundings
fire = lambda s: 2 <= s <= 4
ok("cell on a face, its four neighbours in the layer and the region's cell at 0: the one outer neighbour cannot make it change", not fire(0) and not fire(1))
print("all as expected")
