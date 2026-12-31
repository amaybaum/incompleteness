"""Finite controls for the copy law and the weighted tape."""

from fractions import Fraction as F
from itertools import combinations, product


def nand(a, b):
    return 1 - a * b


def lookup(table, high, low):
    answer = 0
    for index in range(4):
        left = high if index & 2 else nand(high, high)
        right = low if index & 1 else nand(low, low)
        if (table >> index) & 1:
            answer = nand(nand(answer, answer), nand(left, right))
    return answer


def response(table, record, request):
    a = lookup(table, *record)
    b = nand(a, request)
    return nand(nand(a, b), nand(b, request))


def readout():
    count = 0
    for f, g in product(range(16), repeat=2):
        for i, q in product(range(4), range(2)):
            source = (i >> 1, i & 1)
            a, b = list(source), list(source)
            result = (response(f, a, q), response(g, b, q))
            assert result == tuple(((h >> i) & 1) ^ q for h in (f, g))
            a[:] = b[:] = [0, 0]
            assert source == (i >> 1, i & 1)
            count += 1
    print("NAND pairs 256, source and request cases", count, "joint losses 0")


def actuator():
    # A table is a pair of subsets of the three possible commands.
    tables = list(product(range(8), repeat=2))
    def works(t, q, c):
        return (t[q] >> c) & 1

    hist = {}
    for a, b in product(tables, repeat=2):
        if not all(t[0] & t[1] for t in (a, b)):
            continue
        if not all(a[q] & b[q] for q in (0, 1)):
            continue
        scores = {}
        for plan in product(range(3), repeat=2):
            scores[plan] = F(sum(works(t, q, plan[q])
                                 for q in (0, 1) for t in (a, b)), 2)
        assert max(scores.values()) == 2
        gap = 2 - max(scores[c, c] for c in range(3))
        hist[gap] = hist.get(gap, 0) + 1
        if (a, b) == ((3, 3), (5, 6)):
            assert scores[0, 1] == 2 and gap == F(1, 2)
    assert hist == {0: 721, F(1, 2): 216}
    print("Compatible trit tables with separate early winners, late gap 0")
    for gap, count in sorted(hist.items()):
        print("early gap", gap, "pairs", count)


def predicted(k):
    base = 1 << (k.bit_length() - 1)
    return F(1, 2 * base) - F(k - base, 4 * base * base)


def tape():
    # The first requested bit has weight 4, then 2, then 1.
    words = range(8)
    best = {}
    for k in range(1, 9):
        cost = min(sum(min(x ^ c for c in code) for x in words)
                   for code in combinations(words, k))
        loss = F(cost, 8 * 7)
        # Replace the omitted infinite tail by a fixed guess.
        assert loss * F(7, 8) + F(1, 16) == predicted(k)
        best[k] = loss
    print("Three-bit menu minima K=1..8", *(best.values()))

    costs = []
    for state in product((0, 1), repeat=8):
        # Each queried bit is best guessed by a conditional majority.
        costs.append(sum(min(sum((x ^ c) for x in words if state[x] == s)
                             for c in words) for s in (0, 1)))
    assert F(min(costs), 56) == best[2] == F(3, 14)
    print("One-bit encodings", len(costs), "minimum", best[2])

    for m in range(4):
        mask = (1 << (3 - m)) - 1
        lost = recovered = 0
        for x in words:
            retained = x & ~mask
            for weight in (4, 2, 1):
                target = x & weight
                lost += weight * ((retained & weight) != target)
                late = retained if not (weight & mask) else x
                recovered += weight * ((late & weight) != target)
        assert F(lost, 56) == best[2 ** m] and not recovered
        print("prefix", m, "cut", F(lost, 56), "reopened", F(recovered, 56))
    for k in range(2, 129):
        assert min(predicted(i) + predicted(k - i)
                   for i in range(1, k)) == 4 * predicted(k)
    print("Binary splits checked through K=128")


readout()
actuator()
tape()
for a, b in product((0, 1), repeat=2):
    assert (a != b) + (b != 1 - a) == 1
print("Opposed prediction settings, four output pairs, one error per pair")
