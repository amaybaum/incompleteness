"""Exact tests for the two-tick experiment. No random draws or external packages."""
from itertools import product
from collections import Counter
from fractions import Fraction as F

O = (0, 0, 0)
L, R = (-1, 0, 0), (1, 0, 0)
sides = (L, R)


def near(s):
    for i, sign in product(range(3), (-1, 1)):
        yield tuple(a + sign * (i == j) for j, a in enumerate(s))


def parity(sites, u):
    return sum(u[v] for v in sites) % 2


def ball(r):
    return [s for s in product(range(-r, r+1), repeat=3) if sum(map(abs, s)) <= r]


def step(p, u, sites):
    return {s: p[s] ^ parity(near(s), u) for s in sites}


def mechanism():
    # U at date zero, V at date one. Only the displayed coordinates affect
    # the test. Exhaust them all. Other U bits are irrelevant by cancellation.
    a = ball(1)
    b = ball(2)
    relevant = sorted(set(sides).union(*[set(near(s)) for s in sides]))
    assert len(relevant) == 13
    f = Counter()
    trials = 0
    for j, left, right in product(range(2), repeat=3):
        u = dict.fromkeys(ball(3), 0)
        u.update({O: j, L: left, R: right})
        for bits in product(range(2), repeat=len(relevant)):
            v = dict.fromkeys(b, 0)
            v.update(zip(relevant, bits))
            trials += 1
            # No selection on h or j. Check the six layout constraints.
            if any(u[s] or v[s] != j for s in sides):
                continue
            if any(parity(set(near(s)) - {O}, v) for s in sides):
                continue
            h = v[O]
            # Reconstruct the previous slice. Evolve the actual recurrence.
            prev = {s: v[s] ^ parity(near(s), u) for s in b}
            vv = step(prev, u, b)
            assert vv == v
            assert [(u[s], vv[s]) for s in sides] == [(0, j)] * 2
            for r in (0, 1):
                w = step(u, {**vv, O: r}, a)
                assert [(vv[s], w[s]) for s in sides] == [(j, r)] * 2
            f[j, h] += 1
    assert trials == 65536 and f == dict.fromkeys(product(range(2), repeat=2), 256)
    print("native layout", trials, "accepted", sum(f.values()), "per (j,h)", f[0, 0])


def distance(p, q):
    return sum(abs(p[k]-q[k]) for k in p.keys() | q.keys()) / 2


def noisy():
    tests = 0
    for a, b in product(range(17), repeat=2):
        e, missing = F(a, 16), F(b, 16)
        rec, extended = [Counter(), Counter()], [Counter(), Counter()]
        for h, j, flip in product(range(2), repeat=3):
            pr = (1-missing)*(e if flip else 1-e)/2
            rec[h][j, h ^ flip] += pr
            extended[h][j, h ^ flip, flip] += pr
        for h in range(2):
            rec[h][None] += missing
            extended[h][None] += missing
        assert distance(*rec) == (1-missing)*abs(1-2*e)
        assert distance(*extended) == 1-missing
        tests += 1
    print("replacement and erasure", tests)


if __name__ == "__main__":
    mechanism()
    noisy()
