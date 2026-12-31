"""Exact controls for the recurrence witnesses and returning transverse stream."""
from collections import defaultdict
from itertools import product


def bits(n):
    return product((0, 1), repeat=n)


def pulse_clock(period, inputs, permanent=False):
    """Three columns minus, center and plus. All other shutters are closed."""
    a, u, v, z, left, center, right, lm, rm, lp, rp = inputs
    x = [[a, u], [0, v]]
    out = [0, z]
    # Index by starting height. Inactive pulses never reach an open contact.
    rows = [[[0, 0, 0] for _ in range(3)] for _ in range(period)]
    rows[-2 % period] = [[lm, rm, left], [1, 1, center], [lp, rp, right]]
    for tick in range(period + 6):
        if tick in (0, period + 4):
            x[0].reverse()
        if tick in (1, period + 3):
            x[1][0] ^= x[0][0]
            x[0][1] ^= x[1][1]
        if tick == period + 5:
            x[1][0] ^= out[0]
            out[1] ^= x[1][1]
        active = tick in (2, period + 2)
        surface = rows[-tick % period]
        if active:
            for k in range(2):
                surface[k + 1][1] ^= x[k][0]
                x[k][1] ^= surface[k + 1][2]
        for row in rows:
            for p in row:
                p[0] ^= p[1]
        if active:
            for k in range(2):
                surface[k][1] ^= x[k][0]
                x[k][1] ^= surface[k][2]
        if (permanent or tick == 2) and surface[1][0]:
            out[0] ^= surface[1][1]
            surface[1][2] ^= out[1]
        if tick == period + 4:
            assert x == [[a, u], [0, v ^ (u & z)]] and out == [u, z]
    assert x[0] == [a, u] and x[1][0] == out[0] == u


def contact(s, pair):
    i, j = pair
    if i == j:
        s[i].reverse()
    else:
        s[j][0] ^= s[i][0]
        s[i][1] ^= s[j][1]


def inspect(width, v, u, mask, offset):
    # Straight T and D followed by the auxiliaries. Hidden p of D and
    # supplied q of T are immaterial. The auxiliary tests are undone.
    s = [[0, u], [1, 0]] + [[0, v >> i & 1] for i in range(width)]
    initial = [w.copy() for w in s]
    word = [(i + 2, 0) for i in range(width) if mask >> i & 1]
    word += [(i + 2, i + 2) for i in range(width)]
    word += [(1, i + 2) for i in range(width) if offset >> i & 1]
    for pair in word:
        contact(s, pair)
    result = sum(w[0] << i for i, w in enumerate(s[2:]))
    assert result == v ^ (mask * u) ^ offset and s[:2] == initial[:2]
    for pair in reversed(word):
        contact(s, pair)
    assert s == initial
    return result


def reach(m, r):
    # Size including the root, given at most r additional visits per row.
    seq = []
    for _ in range(m):
        seq.append(1 + sum(seq[max(0, len(seq) - r):]))
    return seq[-1]


def branching(m, r):
    checks = [(0, 0, {0})]
    born = {0: 0}
    for t in range(1, m):
        axis = 1 << (t - 1)
        old = {v for v in born if t - born[v] <= r}
        child = {v ^ axis for v in old}
        assert child.isdisjoint(born)
        checks.append((axis, axis, old | child))
        born.update({v: t for v in child})
    assert len(born) == reach(m, r)
    return m - 1, checks


def compact(m):
    checks = [(0, 0, {0})]
    for t in range(1, m):
        mask = t ^ (t - 1)
        offset = (mask & -mask) & t
        checks.append((mask, offset, {t ^ offset, (t - 1) ^ offset}))
    return (m - 1).bit_length(), checks


def evaluate(width, checks, r):
    fresh, wrong = 0, 0
    partitions = [defaultdict(list) for _ in checks]
    for v, u in product(range(1 << width), range(2)):
        hits = 0
        for idx, (mask, offset, event) in enumerate(checks):
            view = inspect(width, v, u, mask, offset)
            guess = int(bool(view & (mask & -mask))) if mask else 1
            partitions[idx][view].append(guess == u)
            if view in event:
                if hits == 0:
                    fresh += 1
                    wrong += guess != u
                hits += 1
        assert hits <= r + 1
    for groups in partitions:
        for results in groups.values():
            assert sorted(results) == [False, True]
    assert wrong == 1 and fresh == 2 * reach(len(checks), r)
    return fresh // 2


if __name__ == "__main__":
    assert __debug__
    for p in range(1, 7):
        for data in bits(11):
            pulse_clock(p, data)
    print("cyclic height 1..6, rows per period", 1 << 11)
    for p in (4, 6, 8):
        for data in bits(11):
            pulse_clock(p, data, permanent=True)
    print("permanent receiver, periods 4, 6, 8, rows per period", 1 << 11)
    for m in range(1, 9):
        sizes = [evaluate(*branching(m, r), r) for r in range(m)]
        print("m", m, "first pairs in order of increasing reentries", *sizes)
    for m in range(1, 34):
        assert evaluate(*compact(m), 1) == m
    print("at most one reentry, compact codes checked at m=1..33")
