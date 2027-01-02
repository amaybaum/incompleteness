"""Exact, finite controls for the one-wire history bounds. No external packages."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb

if not __debug__:
    raise RuntimeError("Enable assertions")
U = range(4)
words = tuple(product(range(2), repeat=2))
keys = tuple(combinations(U, 2))
signs = tuple(((-1)**z, (-1)**x, (-1)**(z ^ x)) for z, x in words)
faces = [[i for i in U if signs[i][j] == s] for j in range(3) for s in (-1, 1)]
assert {tuple(e) for e in faces} == set(keys)


def tv(a, b):
    assert len(a) == len(b) and sum(a) == sum(b) == 1
    return sum(abs(x - y) for x, y in zip(a, b)) / 2


def noisy(mu, v):
    return tuple(v*x + (1-v)/4 for x in mu)


def common(mu, v):
    out = [F(0)] * 4
    a = min(3*v/2, F(1))
    for u, w in keys:
        t = F(1, 2) + a*(mu[u]-mu[w])
        assert 0 <= t <= 1
        out[u] += t/6
        out[w] += (1-t)/6
    return tuple(out)


# Simulate the whole binary lattice field. One timing lane encodes a word.
def advance(a, b):
    neighbors = {}
    for site in b:
        for i, step in product(range(3), (-1, 1)):
            target = list(site)
            target[i] += step
            t = tuple(target)
            neighbors[t] = neighbors.get(t, 0) + 1
    return b, a ^ {t for t, c in neighbors.items() if ((c+1)//3) % 2}


for z, x in words:
    init = ({(1, 0, 0)} if x else set(), {(2, 0, 0)} | ({(0, 0, 0)} if z else set()))
    state, outputs = init, []
    for t in range(1, 5):
        state = advance(*state)
        if t in (1, 3):
            outputs.append(int((1, 0, 0) in state[1]))
    assert outputs == [x ^ z, x] and init == state
print("Whole-field timing stream and return checked on all four words")

grid = [tuple(F(i, 8) for i in g) for g in product(range(5), repeat=4) if sum(g) == 8]
for v in (F(0), F(1, 2), F(2, 3), F(3, 4), F(1)):
    gap = max(F(0), v-F(2, 3))/2
    observed = []
    for mu in grid:
        p, q = noisy(mu, v), common(mu, v)
        assert q == noisy(mu, min(v, F(2, 3)))
        observed.append(tv(p, q))
        for i in U:
            # The signed-axis Fourier inverse also checks the tetrahedral read.
            r = [sum(mu[j]*signs[j][s] for j in U) for s in range(3)]
            assert sum(map(abs, r)) <= 1
            assert (1+v*sum(a*b for a, b in zip(r, signs[i])))/4 == p[i]
    assert max(observed) == gap
print(len(grid), "octahedron laws times five visibilities checked")

# Every deterministic two-letter decoder misses at least one entire face.
assert min(sum(set(k).isdisjoint(e) for e in faces) for k in product(U, repeat=2)) == 1
# Alternate no-public-seed lower bound control in algebraic arithmetic.
# Squared lengths of the tetrahedron measurement's unscaled directions.
assert all(sum(x*x for x in u) == 3 for u in signs)
assert all(sum(u[s] for u in signs) == 0 for s in range(3))


def distribution(n, p):
    return [comb(n, k)*p**k*(1-p)**(n-k) for k in range(n+1)]


for n in (1, 2, 5, 10, 26):
    for v in (F(0), F(1, 2), F(2, 3), F(3, 4), F(1)):
        p = (1+v)/2
        q = min(p, F(5, 6))
        a, b = distribution(n, p), distribution(n, q)
        dist = tv(a, b)
        assert dist == max(sum(a[i:])-sum(b[i:]) for i in range(n+1))
        if v == 1:
            assert dist == 1-F(5, 6)**n
        if n <= 10:
            tapes = list(product(range(2), repeat=n))
            def law(t):
                return [t**sum(w)*(1-t)**(n-sum(w)) for w in tapes]
            assert tv(law(p), law(q)) == dist
        if n == 26 and v >= F(3, 4):
            print("visibility", v, "trials", n, "history TV", dist, float(dist))
assert F(5, 6)**26 < F(1, 100) <= F(5, 6)**25

# The seven vertices of the shared-seed visibility polytope.
# A 2-axis vertex uses one fair shared sign for the remaining axis.
def vertex(mu, subset):
    if len(subset) == 0:
        return (F(1, 4),)*4
    r = [sum(mu[j]*signs[j][s] for j in U) for s in range(3)]
    if len(subset) == 1:
        i = subset[0]
        return tuple((1+signs[u][i]*r[i])/4 for u in U)
    i, j = subset
    k = 3-i-j
    out = [F(0)]*4
    for c in (-1, 1):
        a, b = [u for u in U if signs[u][k] == c]
        t = (1+signs[a][i]*r[i]+signs[a][j]*r[j])/2
        assert 0 <= t <= 1
        out[a] += t/2
        out[b] += (1-t)/2
    return tuple(out)


for mu in grid:
    for l in range(3):
        for subset in combinations(range(3), l):
            data = vertex(mu, subset)
            assert sum(data) == 1 and min(data) >= 0
            for i in range(3):
                assert sum(data[u]*signs[u][i] for u in U) == (
                    (i in subset)*sum(mu[u]*signs[u][i] for u in U))
print("7 shared-randomness vertices checked on all grid laws")
