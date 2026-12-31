"""Integer and rational controls. These are finite checks of selected examples."""
from collections import Counter
from fractions import Fraction as F
from itertools import product


def trprod(a, b):
    return sum(v*b[j][i] for i, row in enumerate(a) for j, v in enumerate(row))


def tensor(a, b):
    return [[x*y for x in r for y in s] for r in a for s in b]


def outer(v):
    return [[x*y for y in v] for x in v]


def add(a, b, scale=1):
    return [[x+scale*y for x, y in zip(r, s)] for r, s in zip(a, b)]


def controls():
    trials = mimic_cells = tag_trials = 0
    for h in range(2):
        z = Counter()
        with_old = Counter()
        with_new = Counter()
        for a, pad in product(range(2), repeat=2):
            z[a, a] += 1
            with_old[a, a ^ h] += 1
            with_new[a, pad] += 1
            assert a ^ (a ^ h) == h
            trials += 1
        assert z == Counter({(0, 0): 2, (1, 1): 2})
        assert len(with_new) == 4 and len(with_old) == 2
        # A distinct model with a tag XOR available only to joint tests.
        tags = Counter()
        for answer in range(2):
            left, right = (answer, h), (answer, 0)
            tags[left[0], right[0]] += 1
            assert left[1] ^ right[1] == h
            tag_trials += 1
        assert tags == Counter({(0, 0): 1, (1, 1): 1})
    for k in range(2):
        for u, v in product(range(2), repeat=2):
            mimic = Counter()
            for a, b in product(range(2), repeat=2):
                mimic[(a, b)[u], (a, b ^ k)[v]] += 1
            for i, j in product(range(2), repeat=2):
                predicted = 1 if u != v else 2*int(i ^ j == u*k)
                assert mimic[i, j] == predicted
                mimic_cells += 1
    print("meter trials", trials, "joint tag trials", tag_trials, "two-question cells", mimic_cells)


def real():
    ident = [[1, 0], [0, 1]]
    i4 = tensor(ident, ident)
    j = [[0, -1], [1, 0]]
    k = tensor(j, j)
    basis = [[[1, 0], [0, 0]], [[0, 1], [1, 0]], [[0, 0], [0, 1]]]
    tests = 0
    for s in (-1, 1):
        rho4 = add(i4, k, s)
        assert rho4 == add(outer([1, 0, 0, s]), outer([0, 1, -s, 0]))
        assert trprod(rho4, k) == 4*s
        for a, b in product(basis, repeat=2):
            assert trprod(rho4, tensor(a, b)) == trprod(a, ident)*trprod(b, ident)
            tests += 1
        # Specimen on factors 0,1. Independent reference on 2,3.
        joint16 = tensor(rho4, add(i4, k))
        signs = Counter()
        for x, y in product((-1, 1), repeat=2):
            left, right = add(i4, k, x), add(i4, k, y)
            def idx(t):
                return (t//8*2+t//2 % 2, t//4 % 2*2+t % 2)
            def local(a, b):
                l, r = idx(a)
                u, v = idx(b)
                return left[l][u]*right[r][v]
            n = sum(joint16[a][b]*local(b, a) for a, b in product(range(16), repeat=2))
            signs[x*y] += n
            assert n == (32 if x*y == s else 0)
        assert signs == Counter({s: 64})
    print("real product basis checks", tests, "shared reference cells", 8)


def quantum():
    x = [[0, 1], [1, 0]]
    xx = tensor(x, x)
    i4 = tensor([[1, 0], [0, 1]], [[1, 0], [0, 1]])
    for s in (-1, 1):
        v = [1, 0, 0, s]
        assert trprod(outer(v), xx) == 2*s
        assert [v[0], v[1], v[3], v[2]] == [1, 0, s, 0]
        # Three qubits at zero overlap. X-eigenvector Born counts out of 16.
        tot = Counter()
        for a, b, t in product((-1, 1), repeat=3):
            weight = (1+s*a*b*t)**2
            assert weight == (4 if a*b*t == s else 0)
            tot[t] += weight
        assert tot == {-1: 8, 1: 8}
    cells = 0
    for n in range(65):
        c = F(n, 64)
        for s in (-1, 1):
            rho2 = add(outer([1, 0, 0, 0]), outer([0, 0, 0, 1]))
            rho2[0][3] = rho2[3][0] = s*c
            assert trprod(rho2, i4) == 2
            for a, b in product((-1, 1), repeat=2):
                p = trprod(rho2, tensor(outer([1, a]), outer([1, b])))/8
                assert p == (1+s*a*b*c)/4
                if c == F(1, 32):
                    assert round(8*p) == 2
                cells += 1
    print("complementary cells", cells, "meter branches", 4)


if __name__ == "__main__":
    controls()
    real()
    quantum()
