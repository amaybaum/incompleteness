"""Sparse forward simulation for the binary cubic rule with and without a boundary."""
from itertools import product


def add(v, k, s, n):
    a = list(v)
    a[k] = (a[k] + s) % n if n else a[k] + s
    return tuple(a)


def axis(i, n):
    return (i % n if n else i, 0, 0)


def evolve(p, u, n):
    v = p.copy()
    for z in u:
        for k in range(3):
            for s in (-1, 1):
                v.symmetric_difference_update([add(z, k, s, n)])
    return v


def formula(t, j, h, n):
    pts = set()
    if h:
        for i in (t+1, -t-1):
            pts.symmetric_difference_update([axis(i, n)])
    if j:
        for i in range(1-t, t, 2):
            pts.symmetric_difference_update([axis(i, n)])
    return pts


def check():
    cases = interventions = 0
    matched = {}
    for n in (0, 5, 7, 9, 11, 13, 15, 17):
        pair = {axis(1, n), axis(-1, n)}
        posts = {axis(2, n), axis(-2, n)}
        for h, j in product((0, 1), repeat=2):
            u = pair.copy() if h else set()
            p = {axis(0, n)} if j else set()
            for t in range(max(n-1, 6) if n else 16):
                assert {v for v in u if v[1:] == (0, 0)} == formula(t, j, h, n)
                if not n and t in (3, 5):
                    assert ((1, 1, 0) in u) == bool(h and t == 5)
                if n in (5, 7) and 2 <= t <= 5:
                    matched[n, j, t, h] = (p & pair, u & pair)
                if n == 5 and t <= 3:
                    before, now, outer = [(0, h, 0), (h, 0, h), (0, j, h), (j, h, j)][t]
                    assert p & pair == (pair if before else set())
                    assert u & pair == (pair if now else set())
                    assert u & posts == (posts if outer else set())
                if t == 2:
                    assert not pair & p and pair & u == (pair if j else set())
                    assert posts & p == (posts if h else set())
                    if n == 5:
                        assert posts & u == (posts if h else set())
                        for r in (0, 1):
                            changed = (u-posts) | (posts if r else set())
                            assert evolve(p, changed, n) & pair == (pair if r else set())
                            interventions += 1
                if n and t == n-2:
                    assert pair & p == (pair if j else set())
                    assert pair & u == (pair if h else set())
                p, u = u, evolve(p, u, n)
                cases += 1
    for n, j in product((5, 7), (0, 1)):
        first = next(t for t in range(2, 6) if matched[n,j,t,0] != matched[n,j,t,1])
        assert first == n-2
    print("loop frames", cases, "two-post interventions", interventions)
    print("deadline 5, matched frames", len(matched))


if __name__ == "__main__":
    check()
