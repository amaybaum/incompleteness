"""Area law, exact check on small systems (not a simulation: the full joint law of observer and outside is computed).
Observer: n cells in a row, two slices, second-order law u' = u + F(neighbours) mod 2. Outside: b = 2 border cells and a few hidden cells, moves by any map
(also irreversible, also reacting to the observer), no errors. Every value written in the observer is replaced by a random one with probability d."""
import numpy as np, itertools, sys
rng = np.random.default_rng(5); ln = np.log
def J(p, size): p = p[p > 0]; return ln(size) + (p * ln(p)).sum()
def flips(n, d):                      # noise on n bits as repeated single-bit mixing
    def go(a, axis_bits):             # a: array with axis 0 = value of new slice
        for i in range(n):
            idx = np.arange(1 << n) ^ (1 << i)
            a = (1 - d / 2) * a + d / 2 * a[idx]
        return a
    return go
def run(n, k, d, T, law, outside, start, noise=True):
    V, E = 1 << n, 1 << k; add = flips(n, d); f = start(V, E); out = []
    for t in range(T):
        g = np.zeros((V, V, E))       # g[newer v][new value u'][e']
        for e in range(E):
            c = e & 3                 # what the outside shows: its two border cells
            for v in range(V):
                w = f[:, v, e]        # law of older slice u
                a = np.empty(V); a[np.arange(V) ^ law(t, v, c)] = w
                if noise: a = add(a, n)
                g[v, :, outside(t, v, e)] += a
        f = g                         # now f[older = v][newer = u'][e]
        out.append(J(f.sum(2).ravel(), V * V))
    return out
def tables(n, k):
    V, E = 1 << n, 1 << k
    kind = rng.integers(3)
    tab = rng.integers(0, 2, (4, 8))  # local rule of each cell from left neighbour, itself, right neighbour
    def law(t, v, c):
        x = [c & 1] + [v >> i & 1 for i in range(n)] + [c >> 1]
        return sum(int(tab[i % 4, x[i] * 4 + x[i + 1] * 2 + x[i + 2]]) << i for i in range(n))
    m = rng.integers(0, E, (3, V, E)); 
    if kind == 0: m[:] = m[:, :, :1]                                     # outside forgets itself, answers to the observer
    if kind == 1: m = np.argsort(rng.random((3, V, E)), axis=2)          # reversible outside, steered by the observer
    L = np.array([[law(0, v, c) for c in range(4)] for v in range(V)])
    return (lambda t, v, c: L[v, c]), (lambda t, v, e: m[t % 3, v, e])
def bound(n, b, d, t): r = (1 - d) ** 2; return r ** (t // 2) * 2 * n * ln(2) + r / (1 - r) * 2 * b * ln(2)
def pure(V, E): f = np.zeros((V, V, E)); f[rng.integers(V), rng.integers(V), rng.integers(E)] = 1; return f
def tied(V, E):                       # outside starts with a copy of part of the observer
    f = np.zeros((V, V, E))
    for u in range(V):
        for v in range(V): f[u, v, (u + V * v) % E] = 1 / V / V
    return f
worst = 0; bad = 0; N = 0
for trial in range(60):
    n, k = [(3, 3), (3, 4), (4, 3)][trial % 3]; d = [.3, .5, .7][trial // 3 % 3]
    law, outs = tables(n, k); st = [pure, tied][trial % 2]
    o = run(n, k, d, 12, law, outs, st)
    for t in range(2, 13, 2): r = o[t - 1] / bound(n, 2, d, t); worst = max(worst, r); bad += r > 1 + 1e-9; N += 1
print(f"random laws and outsides: {N} comparisons, above the bound: {bad}, largest share of the bound {worst:.2f}")
law, outs = tables(4, 3); o = run(4, 3, .5, 12, law, outs, pure, noise=False)
B = bound(4, 2, .5, 12)
print(f"control without errors: knowledge can stay at {max(o):.2f}, bound for d = 0.5 would be {B:.2f}: control fails as it should: {max(o) > B}")
# how much can really be kept: a pipe. Ordered values enter at one end and move one cell per tick; depth L cells per lane
print("pipe (one lane, one border cell, L cells deep): kept knowledge / (border cells * ln2 / d)")
for d in (.1, .03, .01, .003):
    h = lambda k: (lambda x: ln(2) + (1 + x) / 2 * ln((1 + x) / 2) + ((1 - x) / 2 * ln((1 - x) / 2) if x < 1 else 0))((1 - d) ** k)
    print("  d", d, *(f"L={L}: {sum(h(k) for k in range(1, L + 1)) * d / ln(2):.3f}" for L in (10, 100, 1000, 3000)))
print("all as expected" if bad == 0 and max(o) > B else "UNEXPECTED")
