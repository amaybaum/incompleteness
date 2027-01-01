"""Small finite checks of common records and reciprocal adaptive experiments."""

from functools import lru_cache
from itertools import combinations, product
from fractions import Fraction


def risk(columns):
    # Unnormalized bit-error sum and any-error count, minimizing separately.
    hamming = joint = 0
    for a, b, c, d in columns:
        hamming += min(a + b, c + d) + min(a + c, b + d)
        joint += a + b + c + d - max(a, b, c, d)
    return hamming, joint


def channel(rows):
    h, j = risk(zip(*rows))
    overlap = max(sum(map(min, u, v)) for u, v in combinations(rows, 2))
    assert overlap <= j <= h <= 8 * overlap
    assert j <= 6 * overlap and h <= 2 * j
    return h, j, overlap


def channels():
    rows = [r for r in product(range(4), repeat=3) if sum(r) == 3]
    count = 0
    for table in product(rows, repeat=4):
        channel(table)
        count += 1
    assert count == 10000
    assert channel(((1, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1))) == (1, 1, 1)
    pairs = tuple(combinations(range(4), 2))
    assert channel([tuple(int(i in e) for e in pairs) for i in range(4)]) == (8, 6, 1)
    print(count, "four-input ternary channels with row denominator 3 and two sharpness checks")


def parity(x):
    return x.bit_count() % 2


def groups(points, row):
    return tuple(tuple(x for x in points if parity(row & x) == b) for b in range(2))


def parallel(weights, points=None):
    # Minimum sum of minority weights in pairs sharing one direction.
    if points is None:
        points = tuple(range(len(weights)))
    return min(sum(min(weights[x], weights[x ^ d]) for x in points if x < (x ^ d))
               for d in (x ^ points[0] for x in points[1:]))


def tree(weights):
    @lru_cache(None)
    def cost(points):
        if len(points) == 2:
            return min(weights[x] for x in points)
        splits = set(groups(points, row) for row in range(1, len(weights)))
        return min(cost(u) + cost(v) for u, v in splits if u and v)
    return cost(tuple(range(len(weights))))


def laboratory():
    # Three paired carriers. Enumerate commuting linear tests on all six
    # coordinates, even ones unavailable to some gate libraries. No use of
    # the stock splitting recursion in either search over physical rows.
    states = tuple((a & 1) | ((a >> 1) << 3) for a in range(16))
    tests = range(1, 64)

    def paired(row):
        return ((row & 7) << 3) | (row >> 3)

    def reports(a, row):
        return parity(states[a] & row)

    @lru_cache(None)
    def extensions(span):
        # Rows in the same coset of known tests differ by a known bit.
        return [(r, tuple(sorted(span + tuple(r ^ s for s in span)))) for r in tests
                if all(r < (r ^ s) and not parity(paired(r) & s) for s in span[1:])]

    nodes = []
    fixed = {}

    @lru_cache(None)
    def build(span, atoms):
        children = []
        for r, larger in extensions(span):
            children.append(tuple(build(larger, tuple(a for a in atoms if reports(a, r) == b))
                                  for b in range(2)))
        if not children:
            assert len(span) == 8
            fixed.setdefault(span, set()).add(atoms)
        nodes.append((children, atoms))
        return len(nodes) - 1

    root = build((0,), tuple(range(16)))
    assert len(fixed) == 135
    for partition in fixed.values():
        assert sorted(a for block in partition for a in block) == list(range(16))

    def column(atoms, weights):
        return [sum(weights[a >> 2] for a in atoms if a % 4 == s) for s in range(4)]

    for weights in product(range(3), repeat=4):
        if not sum(weights):
            continue
        flat = [risk(column(block, weights) for block in partition) for partition in fixed.values()]
        expect = 4 * parallel(weights)
        assert tuple(map(min, zip(*flat))) == (expect, expect)
        costs = []
        for children, atoms in nodes:
            if not children:
                costs.append(risk([column(atoms, weights)]))
            else:
                costs.append(tuple(min(costs[i][k] + costs[j][k] for i, j in children)
                                   for k in range(2)))
        expect = 4 * tree(weights)
        assert costs[root] == (expect, expect)
    print(len(fixed), "maximal commuting row spaces on three carriers")
    print(len(nodes), "adaptive continuation states including empty branches")
    print("80 nonzero stock tables with weights in {0,1,2} checked for both losses")


def correlated():
    support = (0, 1, 2, 3, 8, 9, 12, 14)
    w = tuple(int(x in support) for x in range(16))
    assert (parallel(w), tree(w)) == (1, 0)
    assert all(not w[x ^ (4 if x < 8 else 3)] for x in support)
    # Apply a common independent flip and retain that flip as a fifth digit.
    augmented = tuple(w[(x & 15) ^ (15 if x >= 16 else 0)] for x in range(32))
    assert all(sum(a for x, a in enumerate(augmented) if x & (1 << j)) == 8 for j in range(5))
    assert (parallel(augmented), tree(augmented)) == (2, 0)
    print("Two correlated stocks, second with fair marginals, fixed loss 1/8 and adaptive loss 0")


def tape():
    costs = []
    for k in range(1, 9):
        best = min(sum(min(x ^ a for a in code) for x in range(8)) for code in combinations(range(8), k))
        m = 1 << (k.bit_length() - 1)
        value = Fraction(best, 64) + Fraction(1, 16)
        assert value == Fraction(3 * m - k, 4 * m * m)
        costs.append(str(value))
    print("255 nonempty codebooks on three bits with guessed tail", *costs)


def ring():
    # Binary nearest-neighbour rule on a ring of six. Only site zero has
    # variable initial current. Its previous value is the second truth bit.
    views = [dict() for _ in range(6)]
    starts = 0
    for x, old in product(range(2), product(range(2), repeat=6)):
        y = old[0]
        initial = (x, 0, 0, 0, 0, 0)
        q, p = initial, old
        for t in range(6):
            counts = views[t].setdefault((x, q[1:]), [0, 0])
            counts[y] += 1
            if t == 3:
                assert q[1] ^ q[3] == x
                assert q[2] ^ p[3] == y
            q, p = tuple(q[i - 1] ^ q[(i + 1) % 6] ^ p[i] for i in range(6)), q
        assert (q, p) == (initial, old)
        starts += 1
    assert all(a == b for view in views for a, b in view.values())
    print(starts, "six-site starts, six ticks, both decoders and current-only obstruction")


if __name__ == "__main__":
    channels()
    laboratory()
    correlated()
    tape()
    ring()
