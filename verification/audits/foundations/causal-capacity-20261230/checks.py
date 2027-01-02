"""Small exact controls. Run with python3 checks.py. No external packages."""
import itertools as it
from fractions import Fraction as Q
import json
from math import lcm


def require(p):
    if not p:
        raise AssertionError("control failed")


def paths(k, size):
    """Check every path of blocks seen from -k through L+k for each alphabet."""
    blocks = list(it.product((0, 1), repeat=k))
    lag = lcm(*range(1, k + 1))
    checked = viable = failed = 0
    for group in it.combinations(blocks, size):
        checked += 1
        edges = {v: [w for w in group if v[1:] == w[:-1]] for v in group}
        # Carry both marked symbols as the paths merge. Every edge adds one bit.
        pool = {(v, None, None) for v in group}
        for tick in range(1-k, lag+k+1):
            pool = {(w, w[0] if tick == 0 else a, w[0] if tick == lag else b)
                    for v, a, b in pool for w in edges[v]}
        viable += bool(pool)
        failed += any(a != b for _, a, b in pool)
    require(viable > 0)
    require((failed == 0) == (size == k))
    return dict(k=k, size=size, lag=lag, sets=checked, viable=viable,
                sets_with_nonreturn=failed)


def bern(x, p):
    return p if x else 1-p


def rows(p, q):
    # Enumerate the first two visible readings at fixed root x.
    for x in (0, 1):
        first, second = [Q(0)]*4, [Q(0)]*4
        for h, a, b in it.product((0, 1), repeat=3):
            mass = bern(h, q)*bern(a, p)/2
            first[2*a+(h^x)] += mass
            second[2*b+(x^a)] += mass
        require(sum(first) == sum(second) == 1)
        yield first, second


def bias():
    grid = [Q(i, 8) for i in range(9)]
    yes = no = 0
    def tv(r, s):
        return sum(abs(a-b) for a, b in zip(r, s))/2
    for p, q in it.product(grid, repeat=2):
        (r, s), (u, v) = rows(p, q)
        require(tv(r, u) == abs(1-2*q) and tv(s, v) == abs(1-2*p))
        if abs(1-2*p) > abs(1-2*q):
            require(tv(s, v) > tv(r, u))
            no += 1
            continue
        f = Q(1, 2) if q == Q(1, 2) else (1-(1-2*p)/(1-2*q))/2
        require(0 <= f <= 1)
        for src, dest in ((r, s), (u, v)):
            for j in range(4):
                require(dest[j] == sum(z * bern((i^j) % 2, f)/2
                                       for i, z in enumerate(src)))
        yes += 1
    return dict(grid_points=yes+no, channels=yes, obstructions=no)


if __name__ == "__main__":
    print(json.dumps(dict(bias=bias(), windows=[paths(k, s) for k in range(1, 5)
                    for s in (k, k+1)]), indent=2))
