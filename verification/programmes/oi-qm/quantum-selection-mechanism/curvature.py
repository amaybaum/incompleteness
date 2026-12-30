"""Exact test of ordered signed axes by two applications of the generator."""
from fractions import Fraction as Q
from itertools import combinations, permutations

if not __debug__:
    raise RuntimeError("Checks require assertions")


def check(d, terms):
    # terms are (coefficient, oriented triple of 0-based indices)
    f = {}
    for c, tri in terms:
        i, j, k = tri
        for a, b, e in [(i, j, k), (j, k, i), (k, i, j)]:
            f[a, b, e] = c
            f[a, e, b] = -c

    def gen(left, right, corr):
        dl, dt = [0]*d, [[0]*d for _ in range(d)]
        for (i, j, k), w in f.items():
            dl[i] += w*corr[j][k]
            dt[j][k] += w*(right[i]-left[i])
        return dl, [-x for x in dl], dt

    out = []
    for i, j in permutations(range(d), 2):
        for sign in (1, -1):
            a = [int(k == i) for k in range(d)]
            b = [sign*int(k == j) for k in range(d)]
            u = [Q(-4*x+3*y, 5) for x, y in zip(a, b)]
            prod = a, b, [[x*y for y in b] for x in a]

            def event(da, db, dt):
                return (-da[i]+sum(z*(x-y) for z, x, y in zip(u, db, dt[i])))/4

            first = gen(*prod)
            assert event(*prod) == Q(-1, 4) and event(*first) == 0
            out.append(event(*gen(*first)))
    r = sum(w*w for w in f.values())
    assert sum(out)/len(out) == Q((4-d)*r, 10*d*(d-1))
    if d >= 5:
        assert min(out) <= -Q(r, 40*d) < 0
    return [str(x) for x in (d, len(out), r, min(out), sum(out)/len(out))]


for dimension in range(3, 10):
    tensor = [(i % 5 - 2, t) for i, t in enumerate(combinations(range(dimension), 3))]
    print(*check(dimension, tensor))
print(*check(7, [(1, tuple(int(x)-1 for x in tri))
                 for tri in "123 145 176 246 257 347 365".split()]))
