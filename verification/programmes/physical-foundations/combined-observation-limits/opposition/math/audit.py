"""Independent exact finite opposition for the math review. Standard library only."""

from collections import Counter, defaultdict
from fractions import Fraction
from functools import cache, reduce
from itertools import combinations, product
from math import comb
from operator import xor


def parity(x):
    return x.bit_count() & 1


def rank(rows):
    basis = {}
    for r in rows:
        while r:
            i = r.bit_length()
            if i not in basis:
                basis[i] = r
                break
            r ^= basis[i]
    return len(basis)


def dual6(x):
    return ((x & 21) << 1) ^ ((x & 42) >> 1)


def bracket(x, y):
    return parity(dual6(x) & y)


def forms():
    # All nonsingular alternating matrices in six coordinates.
    positions = list(combinations(range(6), 2))
    count = safe = 0
    for index in range(1 << len(positions)):
        rows = [0] * 6
        cross_site = False
        for j, (a, b) in enumerate(positions):
            if (index >> j) & 1:
                rows[a] |= 1 << b
                rows[b] |= 1 << a
                cross_site |= a // 2 != b // 2
        if rank(rows) == 6:
            count += 1
            safe += not cross_site
            assert cross_site or rows == [2, 1, 8, 4, 32, 16]
    assert (count, safe) == (13888, 1)
    print("Nonsingular alternating matrices on six coordinates", count,
          "with no cross-site witness", safe)


def availability(starts, view):
    flags = []
    for bit in (1, 2):
        buckets = defaultdict(lambda: [0, 0])
        for z in starts:
            buckets[view[z]][int(bool(bit & z))] += 1
        certain = all(min(c) == 0 for c in buckets.values())
        fair = all(a == b for a, b in buckets.values())
        assert certain != fair
        flags.append(int(certain))
    return flags


def blocks():
    # All hyperbolic planes, their four-dimensional orthogonal complements,
    # and all compatible affine starts for an input at site zero.
    planes = {tuple(sorted((a, b, a ^ b)))
              for a, b in combinations(range(1, 64), 2) if bracket(a, b)}
    aux = range(4, 64, 4)
    fixed = {tuple(sorted((a, b, a ^ b)))
             for a, b in combinations(aux, 2) if not bracket(a, b)}
    fixed.update((x,) for x in aux)
    fixed.add(())
    cosets = []
    for rows in fixed:
        fibres = defaultdict(list)
        for z in range(64):
            fibres[tuple(parity(r & z) for r in rows)].append(z)
        cosets.extend(fibres.values())
    assert (len(planes), len(fixed), len(cosets)) == (336, 31, 91)
    hist = Counter()
    for plane in planes:
        other = [x for x in range(1, 64) if all(not bracket(x, a) for a in plane)]
        assert rank(other) == 4
        views = [[tuple(parity(r & z) for r in rows) for z in range(64)]
                 for rows in (plane, other)]
        for ensemble in cosets:
            (x, y), (u, v) = [availability(ensemble, view) for view in views]
            assert x + v <= 1 and u + y <= 1
            hist[x + y + u + v] += 1
    assert max(hist) == 2
    print("Full recipients and affine starts", sum(hist.values()),
          "histogram of certain arms", sorted(hist.items()))


def ring():
    # Propagate coefficient masks for X, Y and all six auxiliary digits.
    hist = Counter()
    for layout in range(64):
        q = [1] + [(layout >> j & 1) << (j + 2) for j in range(6)]
        p = [2] + [((layout >> j & 1) ^ 1) << (j + 2) for j in range(6)]
        for _ in range(2):
            q, p = [p[i] ^ q[i - 1] ^ q[(i + 1) % 7] for i in range(7)], q
        signature = tuple(int(bit in {q[i], p[i], q[i] ^ p[i]})
                          for bit in (1, 2) for i in (1, -1))
        assert sum(signature) <= 2
        hist[signature] += 1
    assert hist[1, 1, 0, 0] == 4 and hist[0, 0, 1, 1] == 1
    print("Seven-site availability", sorted(hist.items()))


def small_sets():
    # A six-point set of zero sum may always be translated to contain zero.
    counts = Counter()
    for points in combinations(range(1, 32), 5):
        if reduce(xor, points):
            continue
        gram = [reduce(xor, (x for x in points if x & (1 << i)), 0)
                for i in range(5)]
        counts[rank(points), rank(gram)] += 1
    assert set(counts) == {(4, 4)}
    print("Six-point zero-sum sets through zero in five dimensions",
          sorted(counts.items()))


def fixed_cost(w):
    return min((sum(min(v, w[z ^ d]) for z, v in enumerate(w)) // 2, d)
               for d in range(1, len(w)))


def survey(w, *, source=False, witness=False):
    # Subsets are bit vectors. Canonicalize every hyperplane at the
    # smallest label of the parent. No use of the six-dimensional lemma.
    n = len(w) * (4 if source else 1)
    full = (1 << n) - 1
    masks = tuple(sum(parity(i & r) << i for i in range(n)) for r in range(n))
    tests = [tuple(m if (m >> i) & 1 else full ^ m for m in masks[1:])
             for i in range(n)]
    impossible = (4 * sum(w) + 1,) * 2
    splits = 0

    @cache
    def solve(d):
        nonlocal splits
        if source and all((d & masks[r]) in (0, d) for r in (1, 2)):
            return impossible
        i = (d & -d).bit_length() - 1
        if d.bit_count() == 2:
            j = d.bit_length() - 1
            if source:
                small = min(w[i // 4], w[j // 4])
                return small, small * ((i ^ j) & 3).bit_count()
            return int(w[i] * w[j] > 0), min(w[i], w[j])
        lefts = {d & m for m in tests[i]}
        lefts.discard(d)
        assert len(lefts) == d.bit_count() - 1
        splits += len(lefts)
        best1, best2 = impossible
        for left in lefts:
            a, b = solve(left)
            c, e = solve(d ^ left)
            best1 = min(best1, a + c)
            best2 = min(best2, b + e)
        return best1, best2

    def program(d, live):
        if live.bit_count() == 1:
            lo = (d & -d).bit_length() - 1
            hi = d.bit_length() - 1
            assert (lo ^ hi) & live
            return live, int(bool((lo if w[lo] >= w[hi] else hi) & live))
        r = live
        while r:
            right = d & masks[r]
            left = d ^ right
            if left and right and solve(left)[1] + solve(right)[1] == solve(d)[1]:
                pivot = r & -r
                return (r, program(left, live ^ pivot), program(right, live ^ pivot))
            r = (r - 1) & live
        raise AssertionError

    result = solve(full)
    if witness:
        assert not source
        print("Complete stock recursion", solve.cache_info().currsize,
              "affine domains and", splits, "distinct bisections")
        replay(w, program(full, len(w) - 1), result[1])
    solve.cache_clear()
    return result


def replay(w, tree, cost):
    # The source lives in bit n of each of q and p.
    target = len(w)
    losses = Counter()
    for z, x, y in product(range(target), range(2), range(2)):
        q, p = x * target, z | y * target
        live = target - 1
        node = tree
        while len(node) == 3:
            row = node[0]
            i = row & -row
            assert row & live == row
            # Coupling i to j adds q_i to q_j and p_j to p_i.
            for j in (1 << k for k in range(target.bit_length() - 1)):
                if i != j and row & j:
                    q ^= j * bool(q & i)
                    p ^= i * bool(p & j)
            assert not (q & live)
            # Exchange at i, retire, and branch only on the released lamp.
            q ^= i * bool(p & i)
            p &= ~i
            live ^= i
            node = node[1 + bool(q & i)]
        last, guess = node
        assert live == last
        q ^= last * bool(q & target)
        p ^= target * bool(p & last)
        # Exchange at the source, retire and decode with q lamps only.
        delta = (q ^ p) & target
        q ^= delta
        p ^= delta
        a, b = int(bool(q & last)), int(bool(q & target)) ^ guess
        assert a == x
        if b != y:
            losses[z] += w[z]
    assert sum(losses.values()) == 4 * cost
    print("Independent retirement program across", 4 * len(w), "starts",
          "positive weighted mistakes by stock label", sorted((+losses).items()))


def stock():
    tables = [{0: 1, 1: 2, 4: 1, 6: 1, 10: 1, 11: 1, 12: 1, 15: 2},
              dict.fromkeys((0, 1, 2, 3, 8, 9, 12, 14), 1)]
    for table in tables:
        w = [table.get(x, 0) for x in range(16)]
        assert fixed_cost(w)[0] == 1
        assert survey(w) == survey(w, source=True) == (0, 0)
    # A relaxation allowing every affine measurement whose complete
    # unrestricted fibre still permits a change of old source label.
    # Compare optimum joint and sum loss independently.
    for support in range(1, 256):
        w = [(support >> j) & 1 for j in range(8)]
        assert survey(w, source=True) == (4 * max(0, sum(w) - 4),) * 2
    w = [1 + (i * 7 ^ i * i) % 13 for i in range(16)]
    assert survey(w, source=True) == (4 * sum(sorted(w)[:8]),) * 2
    print("Affine adaptive relaxation with the source", 258, "laws")

    # Cross-check the decimal labels with the proposed construction.
    support = {0, 7, 11, 13, 14, 15, 19, 21, 22, 23, 25, 26, 27, 28, 29, 30,
               35, 37, 38, 39, 41, 42, 43, 44, 45, 46, 49, 50, 51, 52, 53, 54,
               56, 57, 58, 60, 63, 75, 77, 78, 83, 85, 86, 89, 90, 91, 92, 93,
               94, 99, 101, 102, 105, 106, 107, 108, 109, 110, 113, 114, 115,
               116, 117, 118}
    g = ((0, -1, -1, 0), (-1, -1, 1, 0), (-1, 1, 1, -1), (0, 0, -1, 0))
    generated = {x for x in range(128) if
                 g[(x & 7).bit_count()][(x >> 3 & 7).bit_count()] >= x // 64}
    assert support == generated
    raw = [int(x in support) for x in range(128)]
    assert len(support) == 64
    # Verify the sign convention of both displayed character matrices.
    grids = [[[None] * 4 for _ in range(4)] for _ in range(2)]
    for r in range(1, 128):
        s = sum((-1) ** parity(x & r) for x in support)
        assert s and (r != 65 or abs(s) == 2)
        a, b = (r & 7).bit_count(), (r >> 3 & 7).bit_count()
        assert grids[r // 64][a][b] in (None, s)
        grids[r // 64][a][b] = s
    print("Character tables excluding the zero character", grids)
    w = [v * (1 + 8 * (x == 0) + (x >= 64 and x.bit_count() == 4))
         for x, v in enumerate(raw)]
    assert sum(w) == 90
    assert all(sum(w[i] for i in range(128) if i >> j & 1) == 45 for j in range(7))
    assert fixed_cost(raw) == (15, 9) and fixed_cost(w) == (15, 11)
    result = survey(w, witness=True)
    assert result == (1, 1)
    print("Raw and fair seven-digit adaptive costs", result, "fixed costs",
          fixed_cost(raw)[0], fixed_cost(w)[0])


def stationary():
    # Fair first pair. Thereafter each bit is the parity of the last two
    # with a fresh independent error of probability 1/4. Mix with 1/3 fair.
    for n in range(3, 10):
        m = n - 2
        weights = []
        for s in range(1 << n):
            errors = ((s ^ (s >> 1) ^ (s >> 2)) & ((1 << m) - 1)).bit_count()
            weights.append((1 << m) + 2 * 3 ** (m - errors))
        total = sum(weights)
        future = sum(min(weights[i], weights[i + 1]) for i in range(0, len(weights), 2))
        assert Fraction(future, total) == Fraction(1, 3)
        a = fixed_cost(weights)[0]
        assert a == sum(sorted(weights)[:len(weights) // 2])
        tail = Fraction(sum(comb(m, k) * (1 + (2 * k > m)) * 3 ** (m - k)
                            for k in range((m + 1) // 2, m + 1)), 2 * 4 ** m)
        assert Fraction(a, total) == Fraction(1, 6) + Fraction(2, 3) * tail
    print("Order-two stationary mixture at nine digits",
          "paired loss", Fraction(a, total), "future loss", Fraction(future, total))


def pulses():
    # Direct convolution of one cubic launch. Keep current and past separately.
    tmax = 23
    q = {(0, 0, 0)}
    p = set()
    fields = [q]
    steps = [(i, j, k) for i, j, k in product(range(-1, 2), repeat=3)
             if abs(i) + abs(j) + abs(k) == 1]
    for _ in range(tmax):
        u = p.copy()
        for x, y, z in q:
            for i, j, k in steps:
                d = (x + i, y + j, z + k)
                if d in u:
                    u.remove(d)
                else:
                    u.add(d)
        p, q = q, u
        fields.append(q)
    launches = [(0, 0, 0), (0, 8, 0), (0, 4, 8)]
    for t in (8, 16):
        length = t + 6
        ports = [(length + 1, 0, 0), (length, 0, 0), (length, 8, 0),
                 (length - 4, 4, 0), (length, 4, 8), (t, 0, 6),
                 (t, 8, 6), (t, 4, 2)]
        for row, (x, y, z) in enumerate(ports):
            for b, sign, hop in product(range(2), (-1, 1), range(2)):
                constant = ((2 * b - 1) * x, y, z + length)
                tick = length + hop
                got = 0
                for j, (a, c, d) in enumerate(launches + [constant]):
                    delta = (sign * (x + hop) - a, y - c, z - d)
                    assert all(delta not in fields[i] for i in range(tick))
                    got |= (delta in fields[tick]) << j
                assert got == row + 8 * (b ^ (sign < 0))
    print("All sixteen affine actions, both rails and relays at T = 8 and 16")


if __name__ == "__main__":
    forms()
    blocks()
    ring()
    small_sets()
    stock()
    stationary()
    pulses()
