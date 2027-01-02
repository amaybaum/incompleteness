"""Small exact checks, using integer and rational arithmetic only."""
from itertools import combinations
from math import comb, ceil
from fractions import Fraction as Q


def hit(n):
    m = 2**n
    w = sorted([Q(3**i.bit_count()*17**(n-i.bit_count()), 20**n)
                for i in range(m)], reverse=True)
    K = ceil(m*m*w[0])
    lo, rem = divmod(K, m)
    den = comb(m, lo)
    prev = Q(1)
    T = Q(1)
    for j, t in enumerate(w):
        this = Q((m-rem)*comb(m-j-1, lo), m*den)
        if rem:
            this += Q(rem*comb(m-j-1, lo+1), m*comb(m, lo+1))
        assert t*prev <= (prev-this)*T
        T -= t
        assert 0 <= this <= T
        prev = this
    assert prev == T == 0
    return K


def uniform_small():
    # Any nonempty support of a two-frame mask. Check both an attainable
    # subset protocol and the smallest size of a book hitting all translates.
    G = range(4)
    for s in range(1, 5):
        for S in combinations(G, s):
            T = [set(x ^ m for m in S) for x in G]
            k = next(k for k in range(1, 5)
                     if any(all(t.intersection(b) for t in T) for b in combinations(G, k)))
            assert k == (4, 2, 2, 1)[s-1]
            for x in G:
                books = list(combinations(G, k))
                dist = [Q(0)]*4
                for book in books:
                    if s == 2:
                        # Two cosets. Choose a uniform transversal, excluding the other pairs.
                        if not all(t.intersection(book) for t in T):
                            continue
                    options = T[x].intersection(book)
                    assert options
                    for y in options:
                        dist[x ^ y] += Q(1, len(options))
                assert dist == [sum(dist)/s if j in S else 0 for j in G]
        print("support", s, "cases", comb(4, s), "peak ceiling", ceil(Q(16,s)), "exact K", 4*k)


def mixture(n):
    m = 2**n
    heavy = Q(7,10)+Q(3,10*m)
    tail = Q(3,10*m)
    assert heavy+(m-1)*tail == 1 and m//2*tail == Q(3,20)
    # Pairwise discrepancy on repeated known zero labels.
    assert Q(3,20) != 2*Q(3,20)*Q(17,20)
    return str(heavy)


print("iid exact K, n=0..9, all prefix/hazard checks", [hit(i) for i in range(10)])
uniform_small()
print("clean/fair mixture peak n=1..6", [mixture(i) for i in range(1,7)])
