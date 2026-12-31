"""Exact finite checks independent of the tree recurrence."""

from fractions import Fraction
from itertools import product


def menus():
    # Each subset of the 16 predictions is a code. For an n-bit menu,
    # the unscaled distance of x to y is the integer x XOR y.
    words = tuple(range(16))
    best = [10**9] * 17
    for mask in range(1, 1 << 16):
        code = [i for i in words if (mask >> i) & 1]
        risk = sum(min(x ^ y for y in code) for x in words)
        k = len(code)
        best[k] = min(best[k], risk)
    for k, risk in enumerate(best[1:], start=1):
        base = 1 << (k.bit_length() - 1)
        assert 2 * base**2 * (2 * risk + 16) == (3 * base - k) * 256
    print("Four-bit menu, 65535 prediction sets, risk for K from 1 to 16")
    print(*best[1:])


def timing():
    # One fair late bit r, an early bit e and a final bit y.
    # The table at (e,r,y) is a pair of binary scores.
    policies = [(4 * e + y0, 4 * e + 2 + y1)
                for e, y0, y1 in product(range(2), repeat=3)]
    hist = {}
    for table in product(range(4), repeat=8):
        sums = [v.bit_count() for v in table]
        brute = max(sums[i] + sums[j] for i, j in policies)
        causal = max(max(sums[i:i+2]) + max(sums[i+2:i+4]) for i in (0, 4))
        assert brute == causal
        if not all(any((table[i] & table[j] & bit) for i, j in policies)
                   for bit in (1, 2)):
            continue
        if not all(any(table[4 * e + 2 * r + y] == 3
                       for e, y in product(range(2), repeat=2)) for r in (0, 1)):
            continue
        gap = Fraction(4 - brute, 2)
        hist[gap] = hist.get(gap, 0) + 1
    assert set(hist) == {0, Fraction(1, 2)}
    print("Causal optimum checked on 65536 tables and 8 policies per table")
    for gap, count in sorted(hist.items()):
        print("Pathwise compatible with separate winners, gap", gap, "tables", count)


def supports():
    # Three possible transcript laws per channel, probabilities in quarters.
    # Each nonempty subset of pairs is one achievable joint interface.
    laws = [(3, 1, 0), (1, 3, 0), (0, 1, 3)]
    scores = list(product(range(3), repeat=3))  # values in halves
    pay = [[sum(p * v for p, v in zip(law, score)) for law in laws]
           for score in scores]
    outside = [[sum(p for p, q in zip(u, target) if q == 0)
                for u in laws] for target in laws]
    hist = {}
    for mask in range(1, 1 << 9):
        joint = [divmod(j, 3) for j in range(9) if (mask >> j) & 1]
        left = {i for i, _ in joint}
        right = {j for _, j in joint}
        perfect_a = [a for a in pay if any(a[i] == 8 for i in left)]
        perfect_b = [b for b in pay if any(b[j] == 8 for j in right)]
        raw = max(16 - max(a[i] + b[j] for i, j in joint)
                  for a in perfect_a for b in perfect_b)
        bound = max(min(outside[p][i] + outside[q][j] for i, j in joint)
                    for p in left for q in right)
        assert raw == 2 * bound
        gap = Fraction(raw, 8)
        hist[gap] = hist.get(gap, 0) + 1
    print("Worst normalized deficits across 511 interfaces, 27 scores per channel")
    for gap, count in sorted(hist.items()):
        print("Gap", gap, "interfaces", count)


def events():
    # Restricted growth strings enumerate the observation partitions.
    partitions = [(0,)]
    for _ in range(3):
        partitions = [a + (j,) for a in partitions for j in range(max(a) + 2)]
    weights = (1, 2, 3, 4)
    seen = 0
    for obs in partitions:
        arity = max(obs) + 1
        for fact in product((0, 1), repeat=4):
            error = min(sum(w * (plan[z] != b)
                            for z, b, w in zip(obs, fact, weights))
                        for plan in product((0, 1), repeat=arity))
            gap = min(sum(w * ((plan[z] == 2) + (plan[z] not in (b, 2)))
                          for z, b, w in zip(obs, fact, weights))
                      for plan in product(range(3), repeat=arity))
            assert gap == error
            seen += gap == 0
    assert len(partitions) == 15
    print("Audited trit, 15 observation partitions, 16 events per partition")
    print("Exactly observable event cases", seen, "of", len(partitions) * 16)


menus()
timing()
supports()
events()
