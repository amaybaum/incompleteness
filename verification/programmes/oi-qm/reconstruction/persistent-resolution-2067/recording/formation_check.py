"""Finite checks for the past-digit experiment. All counts are integers."""
from collections import Counter
from itertools import product
from fractions import Fraction as Q


def pivot():
    # Compute linear forms by advancing sets of formal variables.
    cells = [(x, y, z) for x, y, z in product(range(-3, 4), repeat=3)
             if abs(x)+abs(y)+abs(z) <= 3]
    here, two, three = (0, 0, 0), (2, 0, 0), (3, 0, 0)
    prev = {v: 1 << i for i, v in enumerate(cells)}
    curr = {v: 1 << (len(cells)+i) for i, v in enumerate(cells)}
    pivots = [curr[v] for v in (two, three)]
    samples = [curr[here]]
    for radius in (2, 1, 0):
        nxt = {}
        for v in cells:
            if sum(map(abs, v)) > radius:
                continue
            nxt[v] = prev[v]
            for i, sign in product(range(3), (-1, 1)):
                w = tuple(k+sign*(j == i) for j, k in enumerate(v))
                nxt[v] ^= curr[w]
        prev, curr = curr, nxt
        samples.append(curr[here])
    d, _, a, b = samples
    assert [[int(bool(y & p)) for p in pivots] for y in (d, a, b)] == [
        [0, 0], [1, 0], [0, 1]]
    # Check the same mask on every formal coordinate of both starting balls.
    mask = sum(1 << (i+offset) for i, v in enumerate(cells)
               for t, offset in ((-3, 0), (-2, len(cells))) if v[0]-t == 2)
    assert [(mask & y).bit_count() % 2 for y in (d, a, b)] == [1, 0, 0]
    # Verify the two parities and both command values for every residual bit.
    trials = 0
    for h, old, ra, rb in product(range(2), repeat=4):
        outcomes = [(old, ra ^ l, rb ^ r) for l, r in product(range(2), repeat=2)]
        keep = [(f, g) for t, f, g in outcomes if f == g and t ^ g == h]
        assert keep == [(old ^ h, old ^ h)]
        trials += len(outcomes)
    print("pivot trials", trials)


def tv(left, right):
    return Q(sum(abs(left[k]-right[k]) for k in left.keys() | right.keys()), 2)


def ages():
    count = 0
    for m in range(1, 11):
        n = 1 << m
        marker = Counter()
        for marks in product(range(2), repeat=m):
            j = marks.index(1)+1 if 1 in marks else 0
            marker[j] += 1
        gap = Q(0)
        for j, multiplicity in marker.items():
            assert multiplicity == (1 << (m-j) if j else 1)
            def report(shift):
                return Counter((k+shift, (k >> (m-j)) & 1 if j else None)
                               for k in range(n))
            gap += multiplicity*tv(report(0), report(1))/(n*n)
            if j:
                for k in range(n):
                    # Index j, compare 0 with 2^-j on the fine mesh.
                    assert (k >> (m-j)) % 2 != ((k+(1 << (m-j))) >> (m-j)) % 2
                    count += 1
        assert gap == Q(m, n)+Q(1, n*n)
    print("matched age comparisons", count, "marker depths", 10)


def prefix():
    n = 128
    count = 0
    for level in range(8):
        def hist(shift):
            return Counter((k+shift, k >> (7-level)) for k in range(n))
        a = hist(0)
        for d in range(n+1):
            assert tv(a, hist(d)) == min(n, d << level)
            count += 1
    print("prefix histograms", count)


if __name__ == "__main__":
    pivot()
    ages()
    prefix()
