"""Exact controls for the k-message theorem and its independent trial audit."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial, prod


def partitions(n, k):
    """All encoders up to renaming the messages."""
    if n == 1:
        yield (0,)
        return
    for prefix in partitions(n - 1, k):
        for nxt in range(min(k, max(prefix) + 2)):
            yield prefix + (nxt,)


def optimum(rows, weights, k):
    n = len(rows)
    m = len(weights)
    mean, worst = F(1), F(1)
    for enc in partitions(n, k):
        cells = [[r for r, a in zip(rows, enc) if a == j] for j in set(enc)]
        errors = [sum(min(ones, len(c) - ones)
                      for c in cells
                      for ones in [sum(r[q] for r in c)]) for q in range(m)]
        mean = min(mean, sum(w * e for w, e in zip(weights, errors)) / n)
        worst = min(worst, F(max(errors), n))
    return mean, worst


def audit(rows, weights, k):
    """Integrate over independent k-tuples, retaining repeated requests."""
    n = len(rows)
    mass, distinct, largest, shortest = F(0), F(0), F(0), k + 1
    for qs in product(range(len(weights)), repeat=k):
        prob = prod(weights[q] for q in qs)
        counts = Counter(tuple(r[q] for q in qs) for r in rows)
        tail = 1 - F(sum(sorted(counts.values(), reverse=True)[:k]), n)
        # Ordered draws of k+1 distinct patterns.
        ways = sum(prod(c) for c in combinations(counts.values(), k + 1))
        d = F(factorial(k + 1) * ways, n**(k + 1))
        assert (d > 0) == (tail > 0)
        assert d <= (k + 1) * tail
        if tail:
            shortest = min(shortest, len(set(qs)))
        largest = max(largest, tail)
        distinct += prob * d
        mass += prob * tail
    return mass, distinct, largest, shortest


def verify(rows, weights, k):
    assert sum(weights) == 1
    mean, worst = optimum(rows, weights, k)
    tail, d, largest, shortest = audit(rows, weights, k)
    assert mean**k <= d <= (k + 1) * tail <= k * (k + 1) * mean
    assert (mean > 0) == (d > 0) == (largest > 0)
    assert worst <= 2 * largest
    return mean, d, shortest


# Three requests. The first two share one mode, the last occupies the other.
universe = list(product((0, 1), repeat=3))
for k in (2, 3):
    cases = positive = separate = 0
    for n in range(1, 9):
        for rows in combinations(universe, n):
            mean, d, size = verify(rows, (F(1, 4), F(1, 4), F(1, 2)), k)
            cases += 1
            if mean:
                positive += 1
                if len({r[:2] for r in rows}) <= k:
                    separate += 1
                    assert size >= 2
    print("messages", k, "laws", cases, "positive", positive,
          "positive with separate perfection", separate)

# A constant request can be split between modes without changing the law
# of the truth columns. Each mode owns a proper subset of the thresholds.
for k in (2, 3, 4):
    rows = [tuple(int(x >= q) for q in range(k + 1)) for x in range(k + 1)]
    for eps in (F(1, 16), F(1, 32)):
        weights = (1 - k * eps,) + (eps,) * k
        mean, d, size = verify(rows, weights, k)
        assert mean == eps / (k + 1)
        assert d == factorial(k)**2 * mean**k
        assert size == k
        print("thresholds", k, "weight", eps, "risk", mean, "audit", d, "minimum", size)
