#!/usr/bin/env python3
"""Checks for the results on the rounded rule in papers/SM.md, section 4.2.  About one minute.

x(t+1) = floor((sum of six neighbours of x(t) + 1) / 3) - x(t-1)  (mod q)

Exact: records, two signals, observation cycle, single errors in the striped background.  Sampling or measurement: mean wave law, wave in thin noise.
Each check has a control that must fail.  Exit code 0 only if everything is as expected.
"""
import sys
import numpy as np

bad = 0


def report(name, ok, *more):
    global bad
    bad += not ok
    print('ok  ' if ok else 'FAIL', name, *more, flush=True)


def nb(a):
    return sum(np.roll(a, k, ax) for ax in (-1, -2, -3) for k in (1, -1))


def R(m):
    return (m + 1) // 3


# 1. particular contents can outlast the bound for records of all contents (q = 8, half-width 4)
def cone(c, q=8, H=4, T=7):
    n = 2 * (H + T + 2) + 1
    m, s = n // 2, slice(n // 2 - H, n // 2 + H + 1)
    lo, hi = np.zeros((2, n, n, n), int), np.full((2, n, n, n), q - 1)
    lo[:, s, s, s] = hi[:, s, s, s] = c
    for _ in range(T):
        a, b = R(nb(lo[1])) - hi[0], R(nb(hi[1])) - lo[0]
        w = a // q != b // q
        lo, hi = np.stack([lo[1], np.where(w, 0, a % q)]), np.stack([hi[1], np.where(w, q - 1, b % q)])
    return int(lo[1][m, m, m]), int(hi[1][m, m, m])


report('constant cube 3 or 4: centre fixed after 7 updates in all surroundings', cone(3) == (3, 3) and cone(4) == (4, 4))
report('  control: half-width 2 does not fix it', cone(3, H=2) != (3, 3))


# 2. mean wave law, sampled on a torus of side 12, N = 4
def mean_law(width, runs=600, N=4, L=12):
    rng = np.random.default_rng(5)
    x0 = rng.integers(-5, 6, (1, L, L, L))
    e0, e1 = np.zeros((L,) * 3, int), np.zeros((L,) * 3, int)
    e0[3:6, 4, 4], e1[4, 4, 3:7] = [4, -7, 2], [5, 1, -3, 8]
    wave = [e0.astype(float), e1.astype(float)]
    tot, sq, n = [0] * (N + 2), [0] * (N + 2), 0
    for _ in range(runs // 60):
        b = rng.integers(0, width, (60, L, L, L))
        a = np.broadcast_to(x0, b.shape)
        a2, b2 = a + e0, b + e1
        for t in range(2, N + 2):
            a, b = b, R(nb(b)) - a
            a2, b2 = b2, R(nb(b2)) - a2
            d = (b2 - b).astype(float)
            tot[t], sq[t] = tot[t] + d.sum(0), sq[t] + (d * d).sum(0)
        n += 60
    z = []
    for t in range(2, N + 2):
        wave.append(nb(wave[-1]) / 3 - wave[-2])
        m = tot[t] / n
        se = np.sqrt(np.maximum(sq[t] / n - m * m, 0) / n) + 1e-9
        u = np.abs(m - wave[t]) > 1e-9
        z.append(float(np.sqrt(np.mean(((m - wave[t])[u] / se[u]) ** 2))))
    return z


z = mean_law(81)
report('mean wave law, 81 levels: rms error in units of the sampling error (sites are correlated)', max(z) < 2, np.round(z, 2))
z = mean_law(1)
report('  control: constant slice violates it', max(z) > 100)

# 3. one evolution in thin noise
L = 64
arg = 2 * np.pi * 3 * np.indices((L,) * 3)[0] / L
om = np.arccos((np.cos(2 * np.pi * 3 / L) + 2) / 3)


def wave(q, dens, T, settle, A=3):
    rng = np.random.default_rng(1 if q == 0 else 2)
    base = q // 2
    x = [base + (2 * rng.integers(0, 2, (L,) * 3) - 1) * (rng.random((L,) * 3) < dens) for _ in 'ab']

    def go(x):
        s = R(nb(x[1])) - x[0]
        return [x[1], s % q if q else s]
    for _ in range(settle):
        x = go(x)
    x = [x[0] + np.rint(A * np.cos(arg)).astype(int), x[1] + np.rint(A * np.cos(om) * np.cos(arg)).astype(int)]
    out = []
    for t in range(1, T + 1):
        if t % 3 == 0:
            out.append((t, 2 * np.mean((x[1] - x[1].mean()) * np.cos(arg)) / A))
        x = go(x)
    return np.array(out)


def fit(o, lo, hi):
    o = o[(o[:, 0] >= lo) & (o[:, 0] < hi)]
    M = np.stack([np.cos(om * o[:, 0]), np.sin(om * o[:, 0])], 1)
    c = np.linalg.lstsq(M, o[:, 1], rcond=None)[0]
    return float(np.hypot(*c)), float(np.arctan2(c[1], c[0]))


rng0 = np.random.default_rng(6)
o = wave(0, .01, 300, 200)
f = np.array([fit(o, a, a + 50) for a in range(0, 300, 50)])
report('noise on 1% of the sites: amplitude within 4%, phase lag 0.10 to 0.12 rad, varying by less than 0.03 over 300 steps',
       np.all(abs(f[:, 0] - 1) < .04) and np.all((f[:, 1] > .1) & (f[:, 1] < .12)) and np.ptp(f[:, 1]) < .03, np.round(f, 3).tolist())
o = wave(0, .01, 300, 0)
g = fit(o, 0, 301)
report('  control: wave added without the 200 updates: amplitude and phase lag', abs(g[0] - .8) < .03 and abs(g[1] - 1.3) < .05, np.round(g, 3).tolist())


x = 1000 + (2 * rng0.integers(0, 2, (2, L, L, L)) - 1) * (rng0.random((2, L, L, L)) < .01)
for _ in range(200):
    x = np.stack([x[1], R(nb(x[1])) - x[0]])
report('  standard deviation of the noise after 200 updates about 3', 2.7 < x[1].std() < 3.3, round(float(x[1].std()), 2))
e = np.zeros((2, 16, 16, 16), int)
e[1][8, 8, 8] = 1
for _ in range(50):
    e = np.stack([e[1], R(nb(e[1])) - e[0]])
report('  control: without noise a change of one unit at one site stays', np.abs(e).sum() == 1)
o = wave(48, .01, 600, 200)
g = np.array([fit(o, a, a + 60) for a in range(0, 600, 60)])
report('q = 48: amplitude within 4% and phase within 0.1 rad of the first fit up to 260 steps, lost at 540-600 steps',
       np.all(abs(g[:4, 0] - 1) < .04) and np.all(abs(g[:4, 1] - g[0, 1]) < .1) and abs(fit(o, 200, 261)[1] - g[0, 1]) < .1 and g[-1, 0] < .1, np.round(g[[0, 3, -1]], 3).tolist())
report('  amplitude 480 to 510 and 570 to 600 steps after the wave was added (200 updates later than the noise)', .5 < fit(o, 480, 510)[0] < .8 and fit(o, 570, 600)[0] < .03,
       round(fit(o, 480, 510)[0], 3), round(fit(o, 570, 600)[0], 3))


# 4. two transverse signals, q = 20
def h(s, w, j):
    return max(0, min(s, w - abs(j)))


def pair_ok(q, SW={2: (2, 6), 3: (3, 12), 5: (5, 14)}):
    def U(x, y, n):
        if n % 2:
            return 0
        return (-1) ** (y % 2) * (-1) ** ((n // 2) % 2) * h(*SW[(2, 3, 2, 5)[(x + y) % 4]], n // 2)

    def V(x, y, n):
        return U(y, 1 - x, n)

    G = {(x, y, n): (U(x, y, n), V(x, y, n)) for x in range(4) for y in range(4) for n in range(-40, 41)}
    for a in (-1, 0, 1):
        for b in (-1, 0, 1):
            P = {k: a * u + b * v for k, (u, v) in G.items()}
            if not all(0 <= q // 2 + v < q and 0 <= q // 2 - v < q for v in P.values()):
                return False
            for x in range(4):
                for y in range(4):
                    for n in range(-36, 37):
                        for sg in (1, -1):
                            S = sg * (P[(x + 1) % 4, y, n] + P[(x - 1) % 4, y, n] + P[x, (y + 1) % 4, n] + P[x, (y - 1) % 4, n]
                                      + P[x, y, n + 3] + P[x, y, n - 3]) + 6 * (q // 2)
                            if (R(S) - q // 2 + sg * P[x, y, n + 1]) % q != (q // 2 - sg * P[x, y, n - 1]) % q:
                                return False
    return all(len({a * U(x, y, 0) + b * V(x, y, 0) for a in (-1, 0, 1) for b in (-1, 0, 1)}) == 9 for x in range(4) for y in range(4))


report('two transverse signals: nine choices exact, one value determines both', pair_ok(20))
report('  control: other widths, and q = 14, fail', not pair_ok(20, {2: (2, 6), 3: (3, 12), 5: (5, 12)}) and not pair_ok(14))

# 5. observation cycle, q = 8, full rule on a 4 x 4 x N torus
q8 = 8
F = {0: 1, 2: -2, 4: 2, 6: -1}


def r(n):
    return (1, 0, -1, 0)[n % 4]


def P(c, w, t):
    return -(-1) ** (t % 2) * F.get(3 * w - t + c - 2, 0)


def dev(w, t, parts=((0, 1), (30, 1), (31, -1), (35, 1))):
    return sum(s * (r(t - w0) + r(t - w0 - 1)) for w0, s in parts if w0 == w)


LO, HI = -380, 330


def lift(row):
    X = np.full((4, 4, len(row)), 3)
    for x in range(4):
        X[x, -x % 4] += (-1) ** (-x % 4) * row
    return X


def row(g, t):
    return np.array([g(w, t) for w in range(LO, HI)])


def step(a, b):
    return b, (R(nb(b)) - a) % q8


LAGS = {(0, 0): (-12, 348, 488), (0, 1): (-12, 468, 590), (1, 0): (280, 374, 518), (1, 1): (280, 494, 620)}


def cycle(T, G, **k):
    g = lambda w, t: dev(w, t, **k) + sum(P(c, w, t - T) for c in (0, G, 500))
    t0 = 4 * (T // 4)
    a, b = lift(row(g, t0 - 41)), lift(row(g, t0 - 40))
    ans = False
    for t in range(t0 - 39, t0 + 742):
        a, b = step(a, b)
        ans |= t - T in (430, 431) and b[0, 0, -4 - LO] != 3
    out = lambda w, t: dev(w, t) + sum(P(c, -w, t - T) for c in LAGS[(T % 4) // 2, int(G == 366)])
    return bool(ans), np.array_equal(b, lift(row(out, t0 + 741))) and np.array_equal(a, lift(row(out, t0 + 740)))


rng = np.random.default_rng(3)
ok = all(cycle(int(T), G) == (G == 366, True) for T in [0, 1, 2, 3, *rng.integers(-10**6, 10**6, 4)] for G in (360, 366))
report('observation cycle: answer, reset and outgoing pulses for all launch classes', ok)
report('  control: gap 362 gives an answer that depends on the launch time', len({cycle(T, 362)[0] for T in range(4)}) == 2)

def spoiled(at, v, T=0, G=360):
    g = lambda w, t: dev(w, t) + sum(P(c, w, t - T) for c in (0, G, 500))
    a, b = (np.tile(lift(row(g, t)), (2, 2, 1)) for t in (-41, -40))
    b[at[0], at[1], at[2] - LO] = (b[at[0], at[1], at[2] - LO] + v) % q8
    for t in range(781):
        a, b = step(a, b)
    out = lambda w, t: dev(w, t) + sum(P(c, -w, t - T) for c in LAGS[0, 0])
    return int((b != np.tile(lift(row(out, 741)), (2, 2, 1))).sum())


m = [spoiled((0, 0, -20), 0), spoiled((0, 0, -20), 1), spoiled((2, 0, 15), 3), spoiled((2, 0, 60), 1)]
report('one wrong value: none / one unit on the line / three units beside it / one unit beside it: wrong cells at the end', m[0] == 0 and m[1] > 1000 and m[2] > 1000 and m[3] <= 1, m)


# 6. repetition with a sender at layer -100
LO, HI = -420, 60


def rounds(gaps, msgs):
    t, T = -1, 400
    a, b = lift(row(dev, -1)), lift(row(dev, 0))
    todo, asks = [], []
    for g, m in zip(gaps, msgs):
        for c in (0, 366 if m else 360, 500):
            todo.append((T + c - 300, T, c))
        asks.append((T, m))
        T += g
    todo.sort()
    seen = {}
    t = 0
    while t < T:
        for u, T0, c in [e for e in todo if e[0] == t]:
            a = (a + lift(row(lambda w, s: P(c, w, s - T0), t - 1)) - 3) % q8
            b = (b + lift(row(lambda w, s: P(c, w, s - T0), t)) - 3) % q8
        for T0, m in asks:
            if t - T0 in (430, 431):
                seen[T0] = seen.get(T0, False) or b[0, 0, -4 - LO] != 3
        # outgoing pulses leave through an absorbing end: nothing is there to reflect them
        a[..., :12], b[..., :12] = 3, 3
        a, b = step(a, b)
        t += 1
    return [bool(seen[T0]) for T0, _ in asks]


msgs = [bool(v) for v in rng.integers(0, 2, 5)]
gaps = [int(v) for v in rng.integers(1260, 1400, 5)]
got = rounds(gaps, msgs)
report('five successive rounds with random messages and distances', got == msgs, gaps)



# 7. erased information returns: q = 6, every finite region; correlation of two parities, exact count over 19 sites
def returned(q=6):
    c = [sum((-1) ** ((R(w - s) + R(s)) % 2) for s in range(6)) for w in range(6)]      # times 6
    g = np.array([[sum(R(m + o) % 6 == w for o in range(6)) for w in range(6)] for m in range(40)])  # own site summed
    tot = np.zeros(6, dtype=np.int64)
    for p in range(6):
        for e0 in range(6):
            # four neighbours on a circle; state: link value, partial sums towards the two poles, W mod 6
            st = np.zeros((6, 21, 21, 6), dtype=np.int64)
            st[e0, 0, 0, 0] = 1
            for i in range(4):
                new = np.zeros_like(st)
                for e1 in range(6):
                    if i == 3 and e1 != e0:
                        continue
                    for a in range(6):
                        for b in range(6):
                            for e in range(6):
                                for w in range(6):
                                    k = int(g[p + a + b + e + e1, w])
                                    if k:
                                        new[e1, a:, b:] += k * np.roll(st[e, :21 - a, :21 - b], w, -1)
                st = new
            for A in range(21):
                for B in range(21):
                    for w1 in range(6):
                        for w2 in range(6):
                            k = int(g[p + A, w1] * g[p + B, w2])
                            if k:
                                tot += k * np.roll(st[e0, A, B], w1 + w2)
    return sum(tot), sum(int(t) * v for t, v in zip(tot, c))


n, num = returned()
report('q = 6: erased parity returns after the third update', n == 6 ** 19 and num == -2 * 330530544, num, '/ (6 * 6^19)')
bal = all(sum((-1) ** (R(i + s) % 2) for s in range(6)) == 0 for i in range(6))
report('  the parity of R(i + s) is balanced over s, so the first two updates show nothing', bal)

# 8. q = 2, cube of side 2: two contents, laws of the content after 1, 2, 3 updates (sampling)
def cube(linear=False, runs=400000):
    rng = np.random.default_rng(9)
    laws = []
    for marks in ([(0, 0, 0)], [(0, 1, 1), (1, 0, 1), (1, 1, 0)]):
        a, b = rng.integers(0, 2, (2, runs, 8, 8, 8), dtype=np.int8)
        a[:, 3:5, 3:5, 3:5] = b[:, 3:5, 3:5, 3:5] = 0
        for m in marks:
            a[:, 3 + m[0], 3 + m[1], 3 + m[2]] = 1
        law = []
        for _ in range(3):
            s = nb(b)
            a, b = b, ((s if linear else R(s)) - a) % 2
            odd = np.indices((2, 2, 2)).sum(0) % 2 == (0 if len(law) != 1 else 1)
            bits = np.concatenate([a[:, 3:5, 3:5, 3:5][:, ~odd], b[:, 3:5, 3:5, 3:5][:, odd]], 1)
            law.append(np.bincount(bits.astype(int) @ (1 << np.arange(8)), minlength=256) / runs)
        laws.append(law)
    return [float(abs(x - y).sum() / 2) for x, y in zip(*laws)]


d = cube()
report('q = 2, cube: distance of the two laws after 1, 2, 3 updates', d[0] < .02 and d[1] < .02 and abs(d[2] - 18336854655 / 2 ** 35) < .02, np.round(d, 3))
d = cube(True)
report('  control: linear rule', max(d) < .02, np.round(d, 3))

# 9. growth of small errors in the flat background
def melt(q, b0, seeds, times, n):
    a, b = np.full((n,) * 3, b0, np.int32), np.full((n,) * 3, b0, np.int32)
    for s in seeds:
        b[tuple(n // 2 + v for v in s)] += 1
    out, t = [], 0
    for T in times:
        while t < T:
            a, b = b, (R(nb(b)) - a) % q
            t += 1
        m = np.argwhere(b != b0) - n // 2
        out.append((len(m), int(abs(m).max()) if len(m) else 0))
    return out


m = melt(8, 3, [(0, 0, 0), (2, 0, 0)], (20, 80, 120), 81)
report('two unit errors, q = 8: changed sites and reach after 20, 80, 120 updates', [c for c, _ in m] == [42, 9410, 44006] and m[-1][1] == 34, m)
m = melt(1000, 500, [(0, 0, 0), (2, 0, 0)], (80,), 61)
report('  the same at q = 1000 after 80 updates', 4000 < m[0][0] < 20000, m)
pairs = [(s, o, v) for o in ((i, j, k) for i in range(5) for j in range(i + 1) for k in range(j + 1)) for s in (0, 1) for v in (1, -1) if (s, o) != (1, (0, 0, 0))]
x = np.full((2, len(pairs), 29, 29, 29), 3, np.int16)
for i, (s, o, v) in enumerate(pairs):
    x[1, i, 14, 14, 14] += 1
    x[(s, i) + tuple(14 + c for c in o)] += v
a, b = x
seen = (a != 3) | (b != 3)
for _ in range(12):
    a, b = b, (R(nb(b)) - a) % 8
    seen |= b != 3
spread = seen.sum((1, 2, 3))
back = (a == x[0]).all((1, 2, 3)) & (b == x[1]).all((1, 2, 3))
report('all pairs of unit errors up to four steps apart: one kind grows, the others have a period dividing 12',
       [p for p, r in zip(pairs, back) if not r] == [(1, (2, 0, 0), 1)] and [p for p, r, w in zip(pairs, back, spread) if r and w > 2] == [(1, (1, 1, 0), 1)], len(pairs), 'pairs')
m = [[melt(q, b0, [(0, 0, 0)], (40,), 2 * 40 + 3 if b0 in (0, q - 1) else 11)[0][0] for b0 in (0, 1, q // 2, q - 2, q - 1)] for q in (5, 8)]
report('one unit error stays for backgrounds 1 to q-2 and spreads at 0 and q-1', all(min(r[0], r[-1]) > 50 and max(r[1:-1]) <= 1 for r in m), m)
m = melt(8, 3, [(0, 0, 0)] * 3, (40,), 83)
report('one error of three units spreads', m[0][0] > 100, m)
m = melt(8, 3, [(0, 0, 0)], (1, 2, 81, 120), 21)
report('  control: one unit error stays at its site', all(c <= 1 for c, _ in m), m)
rng = np.random.default_rng(4)
a = np.full((64,) * 3, 3)
b = a + (2 * rng.integers(0, 2, a.shape) - 1) * (rng.random(a.shape) < .01)
fr = []
for t in range(1, 301):
    a, b = b, (R(nb(b)) - a) % 8
    if t in (50, 100, 150, 200, 300):
        d = (b - 3) % 8
        fr.append(round(float(np.mean(np.minimum(d, 8 - d) >= 2)), 3))
report('unit errors on 1% of the sites: fraction two or more units off after 50, 100, 150, 200, 300 updates', abs(fr[-2] - .625) < .02 and abs(fr[-1] - .625) < .01, fr)

# 10. q = 2: a change behind a coordinate plane never crosses it
b2 = rng.integers(0, 2, (2, 24, 24, 24))
b2[:, 12:] = 0
a, b = b2
ok = True
for _ in range(200):
    a, b = b, (R(sum(np.roll(b, k, ax) for ax in (1, 2) for k in (1, -1)) + np.pad(b, ((1, 1), (0, 0), (0, 0)))[2:] + np.pad(b, ((1, 1), (0, 0), (0, 0)))[:-2]) - a) % 2
    ok &= not b[12:].any()
report('q = 2, flat background 0: disorder behind a plane stays behind it', ok and b.any())

# 11. q = 2, striped background floor(t/2) + x + y mod 2: single errors leave, some groups of errors grow
def stripes(err, n, size=(12, 12, 460)):
    """wrong cells after 1..n updates; err: list of (slice 0 or 1, x, y, z), positions counted from the centre"""
    x, y, z = np.indices(size)
    bg = [((s // 2 + x + y) % 2).astype(np.int8) for s in range(4)]
    a, b = bg[0].copy(), bg[1].copy()
    for s, i, j, k in err:
        (b if s else a)[size[0] // 2 + i, size[1] // 2 + j, size[2] // 2 + k] ^= 1
    out = []
    for t in range(2, n + 2):
        a, b = b, ((R(nb(b)) - a) % 2).astype(np.int8)
        out.append(b != bg[t % 4])
    return out


ok = True
for i in (0, 1):
    w = stripes([(1, i, 0, 0)], 60, (12, 12, 140))
    ok &= all(d.sum() == 2 and d[6 + i, 6, 70 + n] and d[6 + i, 6, 70 - n] for n, d in enumerate(w, 1))
w = stripes([(s, 0, 0, z + s) for z in (0, 1, 4, 5, 12) for s in (0, 1)], 60, (12, 12, 160))
ok &= all(set(np.argwhere(d)[:, 2] - 80 - n - 1) == {0, 1, 4, 5, 12} and d.sum() == 5 for n, d in enumerate(w, 1))
report('q = 2, stripes: one wrong cell becomes two that run apart; a pattern of bits runs unchanged', ok)
at = lambda w: [int(w[n - 1].sum()) for n in (50, 100, 200)]
near = at(stripes([(0, 0, 0, 0), (1, 0, 0, 1), (0, 0, 1, 1)], 200))
far = at(stripes([(0, 0, 0, 0), (1, 0, 0, 1), (0, 0, 1, 9)], 200))
report('control: one wrong cell beside a signal, one step ahead of it, starts growing damage; nine steps ahead it does not',
       near[0] < near[1] < near[2] and max(far) <= 6, (near, far))

print('all as expected' if not bad else f'{bad} FAILED')
sys.exit(bool(bad))
