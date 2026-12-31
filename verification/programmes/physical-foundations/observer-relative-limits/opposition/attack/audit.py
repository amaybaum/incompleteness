"""Independent finite controls for the attack review. Python 3 standard library."""

from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
from math import factorial, gcd, prod


def partitions(n):
    """All set partitions in order of first appearance of each block."""
    if n == 1:
        yield (0,)
    else:
        for p in partitions(n - 1):
            for a in range(max(p) + 2):
                yield p + (a,)


def mistakes(code, mass, column):
    """Mass of errors for a requested bit after within-message majority."""
    value = 0
    for label in set(code):
        votes = [0, 0]
        for i, w in enumerate(mass):
            if label == code[i]:
                votes[column >> i & 1] += w
        value += min(votes)
    return value


def calibration():
    # All seven nonconstant splits of four preparations, up to complement.
    columns = range(1, 8)
    cases = positive = 0
    for mass, weights in [
        ((1, 1, 1, 1), (0, 1, 1, 1, 1, 1, 1, 1)),
        ((1, 3, 8, 13), (0, 9, 3, 7, 1, 1, 4, 12)),
    ]:
        total = sum(mass)
        errors = {
            code: {q: mistakes(code, mass, q) for q in columns}
            for code in partitions(4)
        }
        for k in range(1, 4):
            possible = [e for code, e in errors.items() if max(code) < k]
            stats = {}
            for draws in product(columns, repeat=k):
                rows = Counter()
                for i, w in enumerate(mass):
                    rows[tuple(q >> i & 1 for q in draws)] += w
                ordered = sorted(rows.values(), reverse=True)
                # Distinct draws use different row classes in any order.
                count = factorial(k + 1) * sum(
                    prod(t) for t in combinations(ordered, k + 1)
                )
                stats[draws] = count, sum(ordered[k:])
            for size in range(1, 8):
                for menu in combinations(columns, size):
                    den = sum(weights[q] for q in menu)
                    r = Fraction(
                        min(sum(e[q] * weights[q] for q in menu) for e in possible),
                        total * den,
                    )
                    worst = min(max(e[q] for q in menu) for e in possible)
                    count = missing = best = 0
                    for draws in product(menu, repeat=k):
                        weight = prod(weights[q] for q in draws)
                        distinct, outside = stats[draws]
                        count += weight * distinct
                        missing += weight * outside
                        best = max(best, outside)
                    d = Fraction(count, total ** (k + 1) * den ** k)
                    average = Fraction(missing, total * den ** k)
                    assert (d > 0) == (r > 0) == (best > 0) == (worst > 0)
                    assert r ** k <= d <= (k + 1) * average <= k * (k + 1) * r
                    assert 2 * best >= worst
                    cases += 1
                    positive += int(r > 0)
    print("four-preparation menus", cases, "positive floors", positive)


def tape():
    # Enumerate encoders, including every merging of the eight words.
    n = 3
    words = 1 << n
    columns = [sum((x >> j & 1) << x for x in range(words)) for j in range(n)]
    costs = []
    for code in partitions(words):
        wrong = [mistakes(code, (1,) * words, q) for q in columns]
        second = sum(v << j for j, v in enumerate(wrong))
        costs.append((1 + max(code), second, wrong[-1]))
    minima = []
    for k in range(1, words + 1):
        m = min(k.bit_length() - 1, n - 1)
        c = min(v for size, v, _ in costs if size <= k)
        assert 2 * 4 ** m * (2 * c + words) == (3 * 2 ** m - k) * words ** 2
        if k >= 2:
            assert any(size <= k and v == c and a == 0 for size, v, a in costs)
        minima.append(c)
    print("tape encoder partitions", len(costs), "minimum integer costs", *minima)


def channels(k, extra):
    # All nonzero drives on an eighth-grid. Count midpoint comparisons
    # directly, including the k threshold tests through a product count.
    m = 8
    common = 4 * m ** (k + 1)
    menu = []
    for drive in range(1, m + 1):
        trips = sum(2 * j + 1 < 2 * drive for j in range(m)) ** k
        damage = 4 * m * trips
        intact = Counter()
        for bit in (0, 1):
            sign = 2 * bit - 1
            for u in range(1 - 2 * m, 2 * m, 2):
                y = int(u + sign * 2 * drive > 0)
                for coin in (0, 1):
                    z = {"none": 0, "coin": coin, "residue": int(u > 0)}[extra]
                    intact[bit, y, z] += m ** k - trips
        outcomes = tuple(
            (intact[0, y, z], intact[1, y, z]) for y, z in product((0, 1), repeat=2)
        )
        for b in (0, 1):
            assert damage + sum(pair[b] for pair in outcomes) == common
        menu.append((damage, outcomes))
    return common, menu


def adaptive(k, extra, horizon):
    den, actions = channels(k, extra)

    @lru_cache(maxsize=None)
    def best(left, p, q):
        # Error plus custody loss. A break gets a perfect guess.
        value = min(p, q) * den ** left
        if left == 0:
            return value
        for damage, events in actions:
            loss = (p + q) * damage * den ** (left - 1)
            for a, b in events:
                x, y = sorted((p * a, q * b))
                if x:
                    g = gcd(x, y)
                    loss += g * best(left - 1, x // g, y // g)
                # A zero mass on one sign permits a perfect stop.
            value = min(loss, value)
        return value

    return Fraction(best(horizon, 1, 1), 2 * den ** horizon)


def probes():
    for k in (2, 3):
        values = [adaptive(k, scheme, 6) for scheme in ("none", "coin", "residue")]
        print("six contacts k", k, "no output, fair coin, clean residue", *values)
        assert values[0] == values[1] > values[2]
        if k == 2:
            assert values[0] >= Fraction(2, 5) > values[2]


if __name__ == "__main__":
    calibration()
    tape()
    probes()
