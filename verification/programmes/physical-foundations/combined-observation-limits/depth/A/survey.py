"""Exact finite controls. No inference from a failed search."""

from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import prod


def parity(x):
    return x.bit_count() % 2


def identity(weights):
    return tuple(range(len(weights)))


def lower_half(weights):
    return sum(sorted(weights)[:len(weights) // 2])


def fixed(weights):
    n = len(weights)
    return min((sum(min(weights[x], weights[x ^ d])
                    for x in range(n) if x < (x ^ d)), d)
               for d in range(1, n))


def split(points, row):
    return tuple(tuple(x for x in points if parity(x & row) == bit) for bit in range(2))


def adaptive(weights):
    """All distinct nontrivial affine cuts, used through five digits only."""
    @lru_cache(None)
    def best(points):
        if len(points) == 2:
            return min(weights[x] for x in points)
        candidates = {split(points, row) for row in range(1, len(weights))}
        return min(best(a) + best(b) for a, b in candidates if a and b)
    return best(identity(weights))


def fair_marginals(weights):
    for j in range(len(weights).bit_length() - 1):
        assert 2 * sum(v for x, v in enumerate(weights) if x >> j & 1) == sum(weights)


def four():
    table = {0: 1, 1: 2, 4: 1, 6: 1, 10: 1, 11: 1, 12: 1, 15: 2}
    w = tuple(table.get(x, 0) for x in range(16))
    fair_marginals(w)
    assert (sum(w), lower_half(w), adaptive(w), fixed(w)) == (10, 0, 0, (1, 2))
    assert all(not w[x ^ (3 if x < 8 else 2)] for x in table)
    assert (adaptive(w + w), fixed(w + w)[0]) == (0, 2)
    print("Four fair marginals, lower half 0, adaptive 0, fixed 1/10")
    print("A fifth independent fair digit leaves both optimal fractions unchanged")


def small_arithmetic():
    # Only the arithmetic in the small-dimension proof. The character
    # identities and rank restrictions are proved separately in the text.
    for n in (3, 4, 5):
        assert 4 * (1 << (n - 1)) + 16 * ((1 << (n - 1)) - 1) > 1 << (2 * n - 2)
    assert 0 < 1024 - 63 * 16 < 64 - 16
    possible = []
    for a, rank in product(range(17), (0, 2, 4)):
        h = (32 + (1 << (5 - rank // 2))) // 2
        if a == 16 or a == 15 or h > 31:
            continue
        excess = 4 * a - (h + 4 * (31 - h))
        if excess == 0 or excess >= 8:
            possible.append((a, rank, h))
    assert possible == [(13, 2, 24)]
    # The off-diagonal ones matrix on the four independent directions
    # has trivial kernel, contradicting the remaining candidate rank.
    assert all((x ^ (15 if parity(x) else 0)) != 0 for x in range(1, 16))
    print("Through six digits, final arithmetic candidate (13,2,24) requires rank 2, exhibits 4")


# Index by Hamming weights of the lower two triples of a seven-bit vector.
G = ((0, -1, -1, 0), (-1, -1, 1, 0), (-1, 1, 1, -1), (0, 0, -1, 0))
K = ((1, 3, 3, 1), (1, 1, -1, -1), (1, -1, -1, 1), (1, -3, 3, -1))


def inside(x):
    g = G[(x & 7).bit_count()][(x >> 3 & 7).bit_count()]
    return int(g == 1 or (g == 0 and x < 64))


def transform(matrix):
    return tuple(tuple(sum(K[a][i] * K[b][j] * matrix[i][j]
                           for i, j in product(range(4), repeat=2))
                       for b in range(4)) for a in range(4))


def direct_witness(w):
    # Rebuild the command table by splitting the support as evenly as
    # possible among equally large affine halves. Optimality in this
    # case follows by a separate root test, not a greedy principle.
    rows = [0] * 64
    pairs = []

    def grow(points, node):
        if len(points) == 2:
            assert node >= 64
            pairs.append(points)
            return
        def score(row):
            a, b = split(points, row)
            return (abs(len(a) - len(b)),
                    abs(sum(w[x] for x in a) - sum(w[x] for x in b)), row)
        row = min(range(1, 128), key=score)
        rows[node] = row
        a, b = split(points, row)
        assert len(a) == len(b)
        grow(a, node * 2)
        grow(b, node * 2 + 1)

    grow(identity(w), 1)
    assert len(pairs) == 64 and sorted(x for pair in pairs for x in pair) == list(range(128))
    return rows, pairs


def seven():
    w = tuple(inside(x) for x in range(128))
    assert sum(w) == 64
    assert sum(t << x for x, t in enumerate(w)) == 0x7e7e687e686800977e7ee87ee8e881
    g = transform(G)
    c = transform(tuple(tuple(int(x == 0) for x in row) for row in G))
    imbalances = []
    for row in range(1, 128):
        hi = sum(v * parity(x & row) for x, v in enumerate(w))
        table = g if row < 64 else c
        assert 64 - 2 * hi == table[(row & 7).bit_count()][(row >> 3 & 7).bit_count()]
        imbalances.append(abs(hi - 32))
    assert min(imbalances) == 1
    rows, pairs = direct_witness(w)
    assert rows[1] == 65
    assert [p for p in pairs if all(w[x] for x in p)] == [(78, 110)]
    balanced = tuple(t * (1 + 8 * (x == 0) + (x >= 64 and (x & 63).bit_count() == 3))
                     for x, t in enumerate(w))
    fair_marginals(balanced)
    assert sum(balanced) == 90
    for weights, direction in ((w, 9), (balanced, 11)):
        assert lower_half(weights) == 0
        assert sum(min(weights[a], weights[b]) for a, b in pairs) == 1
        assert fixed(weights) == (15, direction)
    print("Seven digits, all 127 first tests fail to split support evenly")
    print("Uniform support, lower half 0, adaptive 1/64, fixed 15/64")
    print("Fair marginals, lower half 0, adaptive 1/90, fixed 15/90")
    print("Command rows with unused index zero")
    for i in range(0, 64, 16):
        print(*rows[i:i + 16])


def independent_digits():
    for n in range(1, 10):
        w = tuple(prod(i if x >> (i - 1) & 1 else i + 2 for i in range(1, n + 1))
                  for x in range(1 << n))
        mass = sum(w)
        assert Fraction((1 << n) * min(w), mass) == Fraction(1, n + 1)
        rho_squared = prod(1 - Fraction(1, (i + 1) ** 2) for i in range(1, n + 1))
        assert rho_squared == Fraction(n + 2, 2 * (n + 1))
        complement = (1 << n) - 1
        assert sum(min(w[x], w[x ^ complement]) for x in identity(w)) == 2 * lower_half(w)
        assert fixed(w)[0] == lower_half(w)
    print("Position-dependent independent bias, prefix formulas checked at lengths 1 to 9")


def controllers():
    for n in range(1, 6):
        shared = tuple(1 + (x == 0) * (1 << n) for x in range(1 << n))
        independent = tuple(3 ** (n - x.bit_count()) for x in range(1 << n))
        assert Fraction(adaptive(shared), sum(shared)) == Fraction(1, 4)
        assert adaptive(independent) == lower_half(independent)
        assert all(4 * sum(w[x] for x in identity(w) if x & 1) == sum(w)
                   for w in (shared, independent))
    print("Five controllers with shared or independent supply regimes",
          Fraction(adaptive(shared), sum(shared)),
          Fraction(adaptive(independent), sum(independent)))


if __name__ == "__main__":
    four()
    small_arithmetic()
    seven()
    independent_digits()
    controllers()
