"""Majorization tests on exact assignments and illustrative robust bounds."""
from fractions import Fraction as F
from itertools import product, accumulate
from math import log2

assert __debug__


def entropy(values):
    return sum(-p*log2(p) for p in values if p>0)


def census(n,D):
    # Time 0 is hidden-error fallback, times 1,...,n-1 are inspectable.
    # Each later intersection of hits has weight (D-1)^(number of misses).
    masks = tuple(product((False,True),repeat=n-1))
    allowed = [tuple(i+1 for i,b in enumerate(m) if b) or (0,) for m in masks]
    counts = [(D-1)**m.count(False) for m in masks]
    numerator = [(D-1)**(n-1)]
    numerator += [(D-1)**i * D**(n-2-i) for i in range(n-1)]
    assert sum(numerator)==sum(counts)==D**(n-1)
    expected = sorted(numerator,reverse=True)
    top = list(accumulate(expected))
    tested = equal = 0
    for picks in product(*allowed):
        v = [0]*n
        for t,w in zip(picks,counts):
            v[t] += w
        v.sort(reverse=True)
        assert all(q<=u for q,u in zip(accumulate(v),top))
        equal += v==expected
        tested += 1
    assert equal>0
    h = 1/D
    H = entropy([p/sum(counts) for p in numerator])
    assert abs(H-entropy([h,1-h])*(1-(1-h)**(n-1))/h)<1e-12
    print("denominator",D,"attempts",n,"assignments",tested,"extremal",equal,"bits",f"{H:.9f}")


def full_census(n,D):
    # Even the first error can be examined, and any time may be chosen
    # when no trial succeeds.
    masks = tuple(product((False,True),repeat=n))
    allowed = [tuple(i for i,b in enumerate(m) if b) or tuple(range(n)) for m in masks]
    counts = [(D-1)**m.count(False) for m in masks]
    expected = [(D-1)**i * D**(n-1-i) for i in range(n)]
    expected[0] += (D-1)**n
    top = list(accumulate(expected))
    tested = equal = 0
    for picks in product(*allowed):
        v = [0]*n
        for t,w in zip(picks,counts):
            v[t] += w
        v.sort(reverse=True)
        assert all(q<=u for q,u in zip(accumulate(v),top))
        equal += v==expected
        tested += 1
    assert equal>0
    print("including first error, denominator",D,"attempts",n,"assignments",tested,
          "extremal",equal)


def tail(D):
    h = 1/D
    b = 1-h
    print("asymptotic limit, denominator",D,f"{entropy([h,b])/h:.9f}")
    for m in (3,6,10):
        # A numerical check of the closed entropy of a truncated distribution.
        g = [h*b**i for i in range(m)]+[b**m]
        assert abs(entropy(g)-entropy([h,b])*(1-b**m)/h)<1e-12
    # Upper bound for a declared set of L available times.
    for n in range(1,7):
        for m in range(1,n+1):
            p = sum((D-1)**bits.count(False) for bits in product((False,True),repeat=n)
                    if any(bits[:m]))
            assert F(p,D**n)==1-F(D-1,D)**m


if __name__=="__main__":
    for d in (2,4):
        for n in range(2,6):
            census(n,d)
        full_census(4,d)
        tail(d)
