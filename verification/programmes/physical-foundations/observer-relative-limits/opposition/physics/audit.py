"""Finite adversarial controls for the causal front and two-threshold sensor."""

from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb, isqrt

BITS = (0, 1)
SIGNS = (-1, 1)
SILENCE = -1


def reachability():
    """Propagate every causal path, including waits, before sampling the fronts."""
    checked = 0
    for d in range(1, 5):
        for c in range(1, 4):
            for v in range(c + 1):
                reachable = {-d}
                arrived = False
                for t in range(11):
                    arrived |= d + v*t in reachable
                    assert arrived == ((c-v)*t >= 2*d)
                    checked += 1
                    reachable = {i + j for i in reachable for j in range(-c, c+1)}
    print("front samples", checked)


def local_scores(name, hidden, labels, expected):
    """Maximize over every table with a silent option at every local input."""
    rows = []
    for x, y, r in product(BITS, BITS, hidden):
        left, right = labels(x, y, r)
        rows.append(((x, left), (y, right), x*y))
    left_inputs = sorted({a for a, _, _ in rows})
    right_inputs = sorted({b for _, b, _ in rows})
    n = len(left_inputs)
    best_wins = best_perfect_yield = 0
    for rule in product((SILENCE, 0, 1), repeat=n+len(right_inputs)):
        a = dict(zip(left_inputs, rule[:n]))
        b = dict(zip(right_inputs, rule[n:]))
        won = admitted = 0
        for i, j, target in rows:
            if SILENCE not in (a[i], b[j]):
                admitted += 1
                won += (a[i] ^ b[j]) == target
        best_wins = max(best_wins, won)
        if admitted == won:
            best_perfect_yield = max(best_perfect_yield, admitted)
    loss = 2 * (1 - Q(best_wins, len(rows)))
    assert loss == expected
    print(name, "least summed loss", loss, "best perfect yield",
          Q(best_perfect_yield, len(rows)))


def front():
    reachability()
    local_scores("shared coin", BITS, lambda x, y, r: (r, r), Q(1, 2))
    local_scores("right keeps Y", BITS, lambda x, y, r: (r, y), Q(1, 2))
    local_scores("shared noisy Y", (0, 0, 1), lambda x, y, r: (y ^ r, y ^ r), Q(1, 3))
    local_scores("masked target", BITS, lambda x, y, r: (r, r ^ (x*y)), 0)


def pair_counts(m, x, reuse):
    # All coordinates are multiplied by 2m. Compare midpoints without rounding.
    grid = range(1 - 2*m, 2*m, 2)
    pairs = zip(grid, grid) if reuse else product(grid, repeat=2)
    labels = Counter()
    for u, w in pairs:
        y1 = 1 if u + 2*x > 0 else -1
        y2 = 1 if w + 4*x > 0 else -1
        labels[y1, y2] += 1
    count = sum(labels.values())
    for index, drive in enumerate((1, 2)):
        same = sum(n for ys, n in labels.items() if ys[index] == x)
        assert Q(same, count) == Q(m + drive, 2*m)
    return Q(labels[-x, x], count), Q(labels[x, -x], count)


def pulse_survival(m, drive):
    ticks = range(1, 2*m, 2)
    tripped = sum(i < 2*drive and j < 2*drive for i, j in product(ticks, repeat=2))
    return 1 - Q(tripped, m*m)


def interval(number):
    # Exact six-place enclosing interval. No floating point is used.
    unit = 10**6
    lo = int(number*unit)
    return f"[{lo}, {lo+1}) / {unit}"


def majority():
    """Count the three-threshold sampler outcomes at drive 1/8."""
    m, n = 8, 129
    one = Counter()
    for u in range(1 - 2*m, 2*m, 2):
        for t in product(range(1, 2*m, 2), repeat=3):
            one["broken" if max(t) < 2 else "correct" if u + 2 > 0 else "wrong"] += 1
    good, bad = one["correct"], one["wrong"]
    all_runs = sum(one.values())**n
    broken = all_runs - (good+bad)**n
    errors = sum(comb(n, i) * good**i * bad**(n-i) for i in range(n//2+1))
    loss = Q(broken + errors, all_runs)
    assert Q(282461, 10**6) < loss < Q(282462, 10**6)
    print("three thresholds, 129 votes, summed loss", interval(loss))


def sensor():
    for m in (8, 16, 32, 64):
        n = m * isqrt(m)
        survival = pulse_survival(m, 1) * pulse_survival(m, 2)
        for reuse in (False, True):
            minus, plus = (pair_counts(m, x, reuse) for x in SIGNS)
            assert plus == minus
            correct, wrong = plus
            if reuse:
                assert (correct, wrong) == (Q(1, 2*m), 0)
            # Surviving disagreement declares the second sign. On damage use
            # the sign from assay. On an undecided timeout make a fair guess.
            cont = survival*(1 - correct - wrong)
            timeout = cont**n
            expected_pairs = (1-timeout)/(1-cont)
            damage = (1-survival)*expected_pairs
            error = survival*wrong*expected_pairs + timeout/2
            if not reuse:
                assert damage + error >= Q(2, 5)
            elif m == 64:
                assert damage + error < Q(3, 20)
            print("grid", m, "pair cap", n, "reuse", reuse,
                  "summed loss", interval(damage + error))


if __name__ == "__main__":
    front()
    majority()
    sensor()
