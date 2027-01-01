"""Exact comparisons of the same stationary stock with two different uses."""
from fractions import Fraction as F
from math import comb
from functools import lru_cache


def changes(v, n):
    return ((v ^ (v >> 1)) & ((1 << (n-1))-1)).bit_count()


def markov(n, p):
    a, b = p.numerator, p.denominator
    return [a**changes(v, n) * (b-a)**(n-1-changes(v, n)) for v in range(1 << n)]


def shift_loss(w, d):
    total = 0
    for i, wi in enumerate(w):
        total += min(wi, w[i ^ d])
    return F(total, 2*sum(w))


def first_bit(w):
    # The lowest digit is first. Grant every later digit.
    return F(sum(min(w[k], w[k+1]) for k in range(0, len(w), 2)), sum(w))


def minority(n, p):
    return sum(comb(n,k) * p**k * (1-p)**(n-k)
               * (1 if 2*k > n else F(1,2) if 2*k == n else 0) for k in range(n+1))


def test_markov():
    count = 0
    for n in range(2, 10):
        d = sum(1 << i for i in range(0, n, 2))
        for p in [F(0), F(1,8), F(1,4), F(1,3), F(1,2)]:
            w = markov(n, p)
            assert first_bit(w) == p
            full = min(shift_loss(w, k) for k in range(1, 1 << n))
            assert full == shift_loss(w, d) == minority(n-1, p)
            assert full == F(sum(sorted(w)[:len(w)//2]), sum(w))
            count += (1 << n)-1
    print("Markov displacement tests", count)
    for n in [2, 4, 6, 8, 10, 20, 40]:
        print("n, paired loss, track loss", n, minority(n-1, F(1,4)), F(1,4))


def adaptive():
    # A second implementation of the four-digit stock split.
    # Index within the affine cube using the original coordinates.
    n = 4
    selected = frozenset([0,1,2,3,8,9,12,14])
    w = [int(i in selected) for i in range(16)]

    @lru_cache(None)
    def f(domain):
        if len(domain) == 2:
            return min(w[i] for i in domain)
        cuts = set()
        for mask in range(1, 1 << n):
            a = tuple(i for i in domain if (mask & i).bit_count() % 2)
            if a and len(a) != len(domain):
                b = tuple(i for i in domain if i not in a)
                cuts.add((a,b) if a[0] < b[0] else (b,a))
        return min(f(a)+f(b) for a,b in sorted(cuts))

    fixed = min(shift_loss(w,d) for d in range(1, 16))
    alt = F(f(tuple(range(16))), len(selected))
    assert (fixed, alt) == (F(1,8), 0)
    assert all(i ^ (4 if i < 8 else 3) not in selected for i in selected)
    print("Support split, fixed and adaptive", fixed, alt, "states", f.cache_info().currsize)


def two_components():
    count = 0
    for n in range(1, 9):
        for p in [F(0), F(1,8), F(2,5)]:
            for c in [F(0), F(1,3), F(1)]:
                w = [c / (1 << n) + (1-c)*p**i.bit_count()*(1-p)**(n-i.bit_count())
                     for i in range(1 << n)]
                assert first_bit(w) == c/2 + (1-c)*p
                assert shift_loss(w, (1<<n)-1) == c/2 + (1-c)*minority(n,p)
                count += 1
    print("Mixture finite identities", count)


if __name__ == '__main__':
    test_markov()
    adaptive()
    two_components()
