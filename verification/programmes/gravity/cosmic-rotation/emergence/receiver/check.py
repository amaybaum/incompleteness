"""Re-verifies every computational claim of REPORT.md.  Pure Python + numpy, a few seconds."""
from fractions import Fraction as Fr
from itertools import product
from math import comb, sin, pi
import sys
import numpy as np

ok = True
def say(name, cond, info=''):
    global ok
    ok &= bool(cond)
    print(('ok   ' if cond else 'FAIL ') + name, info, flush=True)

R = lambda m: (m + 1) // 3

# ---------------------------------------------------------------- 1. launch time
C = (2, 1, 1, 0)
raw = lambda s, i: (8 * (i // 8 + C[i % 4] - s) + 4 * ((i % 8) // 4)) % 48
A = {0: Fr(1, 2), 2: Fr(1, 2)}; B = {1: Fr(3, 4), 4: Fr(1, 4)}; SRC = (0, 1, 2, 4)
def canon(w, idle):
    w = list(w)
    while w and w[0] == idle: w.pop(0)
    while w and w[-1] == idle: w.pop()
    return tuple(w)
def best(kind, mark, m, pooled):
    idle = 0 if kind == 'raw' else 1
    cells = {}
    for T in range(48):
        for s in SRC:
            h = {i: raw(s, i) if kind == 'raw' else int(raw(s, i) < 24) for i in range(48)}
            if mark: h[-1] = 24 if kind == 'raw' else 0
            ev = sorted((T + i, v) for i, v in h.items() if v != idle and (pooled or (T + i) % 2 == 0))
            k = ev[0][0] // m * m
            w = cells.setdefault((T % m, tuple((i - k, v) for i, v in ev)), [Fr(0), Fr(0)])
            w[0] += A.get(s, 0); w[1] += B.get(s, 0)
    return sum(max(w) for w in cells.values()) / 96
want = {('raw', 0): '3/4 1 1 1 1 1', ('raw', 1): '1 1 1 1 1 1',
        ('click', 0): '5/8 13/16 13/16 13/16 15/16 1', ('click', 1): '7/8 7/8 7/8 7/8 1 1'}
for (kind, mark), w in want.items():
    got = [best(kind, mark, m, 0) for m in (1, 2, 4, 8, 16, 48)]
    say(f'one colour, {kind}, marker={mark}, clock mod 1,2,4,8,16,48', got == [Fr(x) for x in w.split()], ' '.join(map(str, got)))
    say('   both colours pooled by an outsider: 1', best(kind, mark, 1, 1) == 1)
for kind in ('raw', 'click'):                      # "any event fires" with separate fire sets
    idle = 0 if kind == 'raw' else 1
    f = lambda s, i: raw(s, i) if kind == 'raw' else int(raw(s, i) < 24)
    half = {s: [canon([f(s, i) for i in range(p, 48, 2)], idle) for p in (0, 1)] for s in SRC}
    orb = sorted({h for v in half.values() for h in v}); ix = {h: k for k, h in enumerate(orb)}
    top = Fr(0)
    for F0, F1 in product(range(1 << len(orb)), repeat=2):
        tot = Fr(0)
        for par in (0, 1):
            fire = lambda s: (F0 >> ix[half[s][par]] | F1 >> ix[half[s][1 - par]]) & 1
            tot += sum(p for s, p in B.items() if fire(s)) + sum(p for s, p in A.items() if not fire(s))
        top = max(top, tot / 4)
    say(f'one reader in each colour, external OR, {kind}', top == Fr(3, 4), str(top))

def twice(s, p, gap=97):                           # clicks only, same block sent again an odd number of ticks later
    w = [1] * (gap + 48)
    for i in range(48): w[i] = int(raw(s, i) < 24); w[gap + i] = w[i]
    return canon(w[p::2], 1)
say('block repeated 97 ticks later: one colour, clicks only, always right', all(twice(a, p) != twice(b, r)
    for a in A for b in B for p in (0, 1) for r in (0, 1)))

# ---------------------------------------------------------------- 2. balancing pulses carry nothing away
f = {0: 1, 2: -2, 4: 2, 6: -1}
def P(c, w, t): return -(-1) ** (t % 2) * f.get(3 * w - t + c - 2, 0)
def run(bits, T=1628, H=1500):
    n = len(bits); L = [310 if b else 514 for b in bits]
    r = lambda t: (1, 0, -1, 0)[t % 4]
    def slab(t):
        d = np.zeros(2 * H + 1, int)
        for w in (-72, 72): d[w + H] += r(t)
        for c, sg in [(0, 1)] + [(j * T + L[j], 1) for j in range(n)] + [(j * T + 310, -1) for j in range(n)]:
            c0 = t - c + 2                          # 3x = i + c0, x = sg*w
            for i, v in f.items():
                if (i + c0) % 3 == 0:
                    d[sg * ((i + c0) // 3) + H] += -(-1) ** (t % 2) * v
        return d
    a, b = slab(-1), slab(0)
    for t in range(1, n * T + 1):
        s = np.zeros_like(b); s[1:] += b[:-1]; s[:-1] += b[1:]
        a, b = b, (s + 1) // 3 - a
    return a, b, H
out = {w: run(w) for w in product((0, 1), repeat=2)}
a0, b0, H = out[0, 0]
left = all((o[0][:H + 80] == a0[:H + 80]).all() and (o[1][:H + 80] == b0[:H + 80]).all() for o in out.values())
right = len({o[1][H + 80:].tobytes() + o[0][H + 80:].tobytes() for o in out.values()})
say('earlier receiver, 2 rounds: device and left exits identical for all 4 words, right exits all different', left and right == 4)

# ---------------------------------------------------------------- 3. typical surroundings
# 3a. one neighbour moves the rounded force by exactly one: every context for q>=4, fails for q=2,3
say('one free neighbour suffices for q=4..30, not for q=2,3',
    all(any(R(s + u + 1) == R(s + u) + 1 for u in range(q - 1)) for q in range(4, 31) for s in range(3)) and
    all(any(all(R(s + u + 1) != R(s + u) + 1 for u in range(q - 1)) for s in range(3)) for q in (2, 3)))
say('three free neighbours suffice for q=2,3', all(any(R(s + v + w + 1) == R(s + v + w) + 1
    for v in range(q) for w in range(q)) for q in (2, 3) for s in range(3)))
# 3b. a 2x2x2 cube can be driven from any content to any content in two ticks
rng = np.random.default_rng(1)
def step(a, b, q):
    s = sum(np.roll(b, d, k) for k in range(3) for d in (1, -1)); return (s + 1) // 3 % q * 1 - a
def drive(q):
    n = 10; V = [tuple(4 + np.array(v)) for v in product((0, 1), repeat=3)]
    a = rng.integers(0, q, (n,) * 3); b = rng.integers(0, q, (n,) * 3); want2, want3 = rng.integers(0, q, 8), rng.integers(0, q, 8)
    def outer(v): return [tuple(np.array(v) + e) for e in np.vstack([np.eye(3, dtype=int), -np.eye(3, dtype=int)]) if tuple(np.array(v) + e) not in V]
    def choose(field, v, target):
        nb = outer(v); inn = sum(int(field[tuple(np.array(v) + e)]) for e in np.vstack([np.eye(3, dtype=int), -np.eye(3, dtype=int)]) if tuple(np.array(v) + e) in V)
        for u in product(range(q), repeat=3):
            if (R(inn + sum(u)) - target) % q == 0: return dict(zip(nb, u))
        return None
    ini = [(a[v], b[v]) for v in V]
    for v, w in zip(V, want2):
        for y, u in choose(b, v, int(w + a[v])).items(): b[y] = u
    x2 = step(a, b, q) % q
    for v, w in zip(V, want3):
        for y, u in choose(x2, v, int(w + b[v])).items():
            a[y] = (a[y] + x2[y] - u) % q
    assert ini == [(a[v], b[v]) for v in V]
    x2 = step(a, b, q) % q; x3 = step(b, x2, q) % q
    return all(x2[v] == w for v, w in zip(V, want2)) and all(x3[v] == w for v, w in zip(V, want3))
say('2x2x2 cube driven to a random target in two ticks', all(drive(q) for q in (2, 3, 4, 5, 8, 12) for _ in range(20)))
# 3c. the rounded rule has memory in uniform surroundings already at two ticks
def law(q):
    c = [1]
    for _ in range(6): c = [sum(c[j] for j in range(max(0, i - q + 1), min(len(c), i + 1))) for i in range(len(c) + q - 1)]
    p = [0] * q
    for m, x in enumerate(c): p[R(m) % q] += x
    return p
D = lambda q: law(q)[q - 1] - law(q)[0]
vals = [D(q) for q in range(2, 40)]; diff = vals[:]
heads = []
for _ in range(7): heads.append(diff[0]); diff = [y - x for x, y in zip(diff, diff[1:])]
say('N(F=q-1)-N(F=0) for q=2+n is 36+189 n+243 C(n,2)+81 C(n,3)', heads == [36, 189, 243, 81, 0, 0, 0] and
    all(D(q) == 36 + 189*(q-2) + 243*comb(q-2, 2) + 81*comb(q-2, 3) for q in range(2, 80)))
lam = lambda q: abs(sum(x * np.exp(2j * pi * k / q) for k, x in enumerate(law(q)))) / q ** 6
say('first correlation at two ticks', np.allclose([lam(2), lam(8), lam(48)], [.5625, .3181, .3199], atol=1e-3),
    f'q=2 {lam(2):.4f}, q=8 {lam(8):.4f}, q=48 {lam(48):.4f}, limit {(sin(pi/3)/(pi/3))**6:.4f}')
# 3d. numerical: decay of the one-site correlation
def corr(q, T, L=64):
    a, b = rng.integers(0, q, (2, L, L, L)); x0 = b; ph = np.exp(2j * pi * np.arange(q) / q); o = []
    for t in range(T):
        a, b = b, step(a, b, q) % q
        o.append(max(abs(ph[(b - x0) % q].mean()), abs(ph[(b + x0) % q].mean())))
    return o
c8, c2 = corr(8, 20), corr(2, 40)
say('[numerical] q=8: correlation below 0.02 from tick 5 on', max(c8[4:]) < .02, f'tick2 {c8[1]:.3f} tick4 {c8[3]:.3f}')
say('[numerical] q=2: slow decay, 0.39 at 8, 0.20 at 20, 0.08 at 40', abs(c2[7] - .39) < .02 and abs(c2[19] - .203) < .02 and abs(c2[39] - .079) < .02,
    f'{c2[7]:.3f} {c2[19]:.3f} {c2[39]:.3f}')
# 3e. numerical: a constant cube melts at a steady speed
def melt(q, c, Rr):
    L = 4 * Rr + 12; a, b = rng.integers(0, q, (2, L, L, L)); s = slice(L // 2 - Rr, L // 2 + Rr + 1)
    a[s, s, s] = c; b[s, s, s] = c; t = 0
    while b[(L // 2,) * 3] == c: a, b = b, step(a, b, q) % q; t += 1
    return t
m = {r: [melt(8, 3, r) for _ in range(5)] for r in (4, 8, 16)}
say('[numerical] q=8 cube of half-width R in random surroundings: centre changes after about 2.4 R', all(2 * r < np.mean(v) < 2.9 * r for r, v in m.items()), str({k: [int(x) for x in v] for k, v in m.items()}))
m = {(q, c): [melt(q, c, 8) for _ in range(5)] for q, c in ((2, 0), (3, 1), (48, 23))}
say('[numerical] same, R=8, for q=2, 3, 48', all(13 < np.mean(v) < 80 for v in m.values()), str({k[0]: [int(x) for x in v] for k, v in m.items()}))
def modes(L=12, B=300, T=24):                      # q=2, Fourier modes of (-1)^x
    a, b = rng.integers(0, 2, (2, B, L, L, L)); g = lambda x: np.fft.fftn(1. - 2 * x, axes=(1, 2, 3)); g0 = g(b).conj(); o = {}
    for t in range(1, T + 1):
        s = sum(np.roll(b, d, k) for k in (1, 2, 3) for d in (1, -1)); a, b = b, ((s + 1) // 3 - a) % 2
        if t in (8, 24):
            c = (g(b) * g0).real.mean(0) / L ** 3
            o[t] = [c[:2, :2, :2].mean(), c.mean()]
    return o
o = modes()
say('[numerical] q=2: long waves do not remember longer than one site', all(v[0] < v[1] + .03 for v in o.values()), str({k: [round(float(x), 2) for x in v] for k, v in o.items()}))
print('all as expected' if ok else 'SOMETHING FAILED'); sys.exit(not ok)
