"""Exact finite checks for the access models.

The first solver branches over packet actions on microscopic rows.
The second only chooses a stopping time from the announced cues and
classifies the first disturbance. The final checks use rational response
trees. No finite check certifies a missing port or an infinite limit.
"""

from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import isqrt


def words(n):
    return product((0, 1), repeat=n)


def groups(rows, key):
    table = defaultdict(list)
    for row in rows:
        table[key(row)].append(row)
    return tuple(tuple(v) for v in table.values())


# A world is (kicks, public cues, marks after active contacts,
#              delayed reading of the latch at each possible first contact).
# The finite check discloses the latch at the end only.
def microscopic(worlds, weights):
    n = len(worlds[0][0])
    initial = tuple((i, xy, xy, -1) for i in range(len(worlds)) for xy in words(2))

    def loss(group):
        return sum(min(sum(weights[i] for i, old, _, _ in group if old[j] == b)
                       for b in range(2)) for j in range(2))

    def last(row):
        i, _, _, t = row
        return None if t == -1 else worlds[i][3][t]

    @lru_cache(maxsize=None)
    def before(k, rows):
        if k == n:
            return sum(loss(g) for g in groups(rows, last))
        total = 0
        for now in groups(rows, lambda row: worlds[row[0]][1][k]):
            best = before(k + 1, now)  # idle
            for address, incoming in words(2):
                replies = defaultdict(list)
                for i, old, state, t in now:
                    r, _, marks, _ = worlds[i]
                    reply = incoming ^ state[address], marks[k]
                    updated = list(state)
                    updated[address] ^= 1
                    updated[1 - address] ^= incoming ^ r[k]
                    first = k if t == -1 else t
                    replies[reply].append((i, old, tuple(updated), first))
                value = sum(before(k + 1, tuple(g)) for g in replies.values())
                best = min(best, value)
            total += best
        return total

    value = F(before(0, initial), 4 * sum(weights))
    before.cache_clear()
    return value


def stopping(worlds, weights):
    n = len(worlds[0][0])

    def choose(t, ids):
        total = 0
        for same in groups(ids, lambda i: worlds[i][1][t]):
            posterior = defaultdict(lambda: [0, 0])
            for i in same:
                r, c, marks, latch = worlds[i]
                side = c, r[t + 1:n - 1], marks[t:], latch[t]
                posterior[side][r[t]] += weights[i]
            use = sum(min(c) for c in posterior.values())
            total += use if t == n - 2 else min(use, choose(t + 1, same))
        return total

    return F(choose(0, tuple(range(len(worlds)))), sum(weights))


def compare(worlds, weights=None, expected=None):
    if weights is None:
        weights = [1] * len(worlds)
    value = microscopic(worlds, weights)
    other = stopping(worlds, weights)
    assert value == other, (value, other)
    if expected is not None:
        assert expected == value, (expected, value)
    return value


def small_supports():
    # Six possible worlds, arbitrary atomic weights 0, 1 or 2.
    base = [
        ("000", "001", "101", "010"),
        ("100", "001", "101", "010"),
        ("010", "001", "101", "010"),
        ("010", "101", "011", "101"),
        ("110", "101", "011", "101"),
        ("101", "101", "011", "101"),
    ]
    sample = [tuple(tuple(map(int, s)) for s in row) for row in base]
    values = set()
    count = 0
    for masses in product(range(3), repeat=len(base)):
        if not sum(masses):
            continue
        ids = [i for i, w in enumerate(masses) if w]
        worlds = [sample[i] for i in ids]
        values.add(compare(worlds, [masses[i] for i in ids]))
        count += 1
    assert count == 728 and len(values) == 12
    print(f"Two solvers agree on {count} weighted starts over six worlds, "
          f"{len(values)} distinct losses.")


def passive():
    for n in (2, 3, 4):
        blank = (None,) * n
        pre, post, fixed, latches, parity = [], [], [], [], []
        for r, flags in product(words(n), repeat=2):
            marked = tuple(x if f else None for x, f in zip(r, flags))
            pre.append((r, marked, blank, blank))
            post.append((r, blank, marked, blank))
            latches.append((r, blank, blank, marked))
            if len(set(flags)) == 1:
                fixed.append((r, marked, blank, blank))
        for rst in words(n + 1):
            marks = tuple(a ^ b for a, b in zip(rst, rst[1:]))
            parity.append((rst[1:], blank, marks, blank))
        found = [
            compare(pre, expected=F(1, 2 ** n)),
            compare(post, expected=F(1, 4)),
            compare(fixed, expected=F(1, 4)),
            compare(latches, expected=F(1, 4)),
            compare(parity, expected=F(n == 2, 2)),
        ]
        print(f"{n} slots. Pre, post, fixed, latch and parity losses = "
              + ", ".join(map(str, found)))


def three_switches():
    # Three contact slots and three reads of a retained first latch.
    results = []
    for shared, announce, renew in words(3):
        worlds, masses = [], []
        for r in words(3):
            if shared and len(set(r)) > 1:
                continue
            for flags in words(3):
                marks = tuple(x if f else None for x, f in zip(r, flags))
                cues = flags if announce else (None,) * 3
                for e in words(3 if renew else 1):
                    noise = e if renew else e * 3
                    latch = tuple(tuple(x ^ a for a in noise) for x in r)
                    worlds.append((r, cues, marks, latch))
                    masses.append(3 ** e.count(0))
        blocked = F(1, 4) if announce else F(1, 2)
        risk = F(5, 32) if renew else F(1, 4)
        expected = F(0) if shared else blocked * risk
        results.append(compare(worlds, masses, expected))
    print("Shared, announce and renew in binary order 000 to 111. Three slots, "
          "three reads = " + ", ".join(map(str, results)))


def improving_latch(n):
    # A finite prefix of the stationary run example. Only the chosen
    # first latch is disclosed, so the unused errors may share one draw.
    def crossover(c):
        k = 0
        for bit in reversed(c):
            if not bit:
                return F(1, 2 ** (k + 1))
            k += 1
        return F(1, 3 * 2 ** k)  # average over the unobserved earlier run

    def plan(c):
        if len(c) == n - 1:
            return crossover(c)
        return min(crossover(c), (plan(c + (0,)) + plan(c + (1,))) / 2)

    worlds, masses = [], []
    scale = 3 * 2 ** (n + 1)
    for c in words(n):
        cuts = [scale * crossover(c[:t + 1]) for t in range(n)]
        borders = sorted(set(cuts + [0, scale]))
        for a, b in zip(borders, borders[1:]):
            assert F(b - a).denominator == 1
            for r in words(n):
                side = tuple(x ^ (a < cut) for x, cut in zip(r, cuts))
                worlds.append((r, c, (None,) * n, side))
                masses.append(int(b - a))
    result = compare(worlds, masses, (plan((0,)) + plan((1,))) / 2)
    print(f"{n} slots. Improving latch loss {result}.")


def joint_use():
    # Reading either output alone destroys the opportunity to read the
    # other in the restricted variant. The bigger machine can retain both.
    risks = []
    for selector in (lambda x, y: x, lambda x, y: y, lambda x, y: (x, y)):
        counts = defaultdict(lambda: [0, 0])
        for r, z in words(2):
            counts[selector(z, z ^ r)][r] += 1
        risks.append(F(sum(min(cell) for cell in counts.values()), 4))
    assert risks == [F(1, 2), F(1, 2), 0]
    print("Two latch ports separately and together = " + ", ".join(map(str, risks)))


def root(x):
    q = F(isqrt(x.numerator), isqrt(x.denominator))
    assert q * q == x
    return q


def tree(rule, cap):
    # p and q are the actual submasses under the two possible first kicks.
    # tilted multiplies normalized local overlaps. prod_b accumulates the
    # local affinity product. Compare it to the direct two-law calculation.
    paths = []

    def walk(h, p, q, tilted, prod_b):
        row = None if len(h) == cap else rule(h)
        if row is None:
            paths.append((p, q, tilted, prod_b))
            return
        assert sum(a for a, _ in row) == sum(b for _, b in row) == 1
        beta = sum(root(a * b) for a, b in row)
        for i, (a, b) in enumerate(row):
            tilt = root(a * b) / beta if beta else F(i == 0)
            walk(h + (i,), p * a, q * b, tilted * tilt, prod_b * beta)

    walk((), F(1), F(1), F(1), F(1))
    assert all(sum(row[i] for row in paths) == 1 for i in range(3))
    assert all(root(p * q) == tilted * b for p, q, tilted, b in paths)
    affinity = sum(root(p * q) for p, q, _, _ in paths)
    risk = sum(min(p, q) for p, q, _, _ in paths) / 2
    assert affinity ** 2 <= 4 * risk * (1 - risk)
    assert 2 * risk <= affinity
    return risk, affinity


def active():
    weak = [(F(4, 5), F(1, 5)), (F(1, 5), F(4, 5))]
    mode = [(F(1, 3), F(1, 3)), (F(2, 3), F(2, 3))]
    exact = [(F(1), F(0)), (F(0), F(1))]
    dead = [(F(1), F(1))]
    erase = [(F(3, 4), F(3, 4)), (F(1, 4), F(0)), (F(0), F(1, 4))]
    assert tree(lambda h: exact if not h else None, 1) == (0, 0)

    def gated(h):
        if not h:
            return mode
        return weak if h[0] else dead

    for n in (1, 3, 5, 7):
        fresh, coef = tree(lambda h: weak, n)
        blocked, val = tree(gated, n + 1)
        assert coef == F(4, 5) ** n
        assert val == (1 + 2 * coef) / 3
        assert blocked == F(1, 6) + F(2, 3) * fresh
        print(f"Weak readings {n}. All fresh {fresh}, gated {blocked}, "
              f"gated affinity {val}.")

    def responsive(h):
        if len(h) >= 2 and h[-1] == h[-2] == 0:
            return None
        if not h or h[-1] == 0:
            return weak
        return erase if h[-1] == 1 else exact

    for n in range(1, 7):
        risk, coef = tree(responsive, n)
    assert (risk, coef) == (F(1787, 16000), F(2099, 5000))
    print(f"History-dependent tree through six slots. Loss {risk}, affinity {coef}.")


def nonarrival():
    # Under 0 there is never a pulse. Under 1 there is a first pulse
    # at each j with probability 2^(-j). Include the unobserved tail.
    for n in (1, 2, 4, 8):
        silent = [(F(1), F(1, 2 ** n))]
        heard = [(F(0), F(1, 2 ** j)) for j in range(1, n + 1)]
        risk = sum(min(p, q) for p, q in silent + heard) / 2
        assert risk == F(1, 2 ** (n + 1))
    print(f"Eight pulse slots counting nonarrival. Loss {risk}.")


if __name__ == "__main__":
    small_supports()
    passive()
    three_switches()
    improving_latch(3)
    improving_latch(4)
    joint_use()
    active()
    nonarrival()
