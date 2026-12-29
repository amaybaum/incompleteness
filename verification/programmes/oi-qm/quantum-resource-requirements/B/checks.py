#!/usr/bin/env python3
"""Finite controls for B. Only standard library and exact arithmetic."""
from fractions import Fraction as F
from math import gcd


def angle_pairs():
    for n in range(1, 14):
        for m in range(n + 1):
            if gcd(m, n) == 1:
                yield F(n*n - m*m, n*n + m*m), F(2*n*m, n*n + m*m)


def contraction(x, y, c, z):
    # v = e_0, w = (x,y). A = rotation * diag(a,1).
    if x >= c:
        h, k = x, y
        a = 2*c/x - 1
        dual = x
        val = 2*x*c - 1
        kind = "tilt"
    else:
        h, k = c, z
        a = F(1)
        dual = (x + c*y/z)/2 if z else None
        val = c*x - y*z
        kind = "phase"
    # Defect matrix diag(1-a^2,0) has rank at most one.
    assert -1 <= a <= 1 and h*h + k*k == 1
    a00, a01, a10, a11 = h*a, -k, k*a, h
    assert a00*a01 + a10*a11 == 0
    assert a00*a00 + a10*a10 == a*a and a01*a01 + a11*a11 == 1
    assert a00 + a11 == 2*c
    assert a00*x + a01*y == val
    if dual is not None:
        t = dual
        assert t >= x
        # tI - |w><v| has 2x2 entries (t-x,0,-y,t).
        nuc_squared = (t-x)**2 + y*y + t*t + 2*abs(t*(t-x))
        assert 2*t*c - val >= 0
        assert (2*t*c - val)**2 == nuc_squared
    else:
        assert c == 1 and val == x
    return kind, val


def sharp_step():
    counts = dict(tilt=0, phase=0, clipping=0, join=0)
    pairs = list(angle_pairs())
    for x, y in pairs:
        for c, z in pairs:
            if 2*c < 1:
                continue
            kind, val = contraction(x, y, c, z)
            counts[kind] += 1
            if x == c:
                counts["join"] += 1
                assert c*x - z*y == val
            if val < 0:
                counts["clipping"] += 1
                cc, zz = (1/(2*x), None) if 2*x*x >= 1 else (y, x)
                assert c <= cc <= 1
                assert contraction(x, y, cc, zz)[1] == 0
    print("Rational contraction, trace, overlap and dual controls:", counts)


def uniform():
    # a + b sqrt(3) for the cosine, e + f sqrt(3) for the sine.
    a, b = F(11, 13), F(0)
    e, f = F(0), F(4, 13)
    c, z = F(12, 13), F(5, 13)
    expected = [(a,b), (F(132,169), F(-20,169)), (F(1309,2197), F(-480,2197))]
    for i in range(1, 5):
        assert a*a + 3*b*b + e*e + 3*f*f == 1 and a*b + e*f == 0
        if i <= 3:
            assert (a,b) == expected[i-1] and a > 0 and b <= 0 and a*a > 3*b*b
            print("Round", i, "overlap =", a, "+", b, "sqrt(3)")
        else:
            assert a < 0 or (b < 0 and a*a < 3*b*b)
            print("Round 4 clipped to zero")
        a,b,e,f = c*a-z*e, c*b-z*f, z*a+c*e, z*b+c*f


def bases():
    c, z = F(12,13), F(5,13)
    for d in (2,4,8):
        # H is an unnormalized Hadamard. Columns in the second basis have
        # constant square modulus 1/d.
        H = [[(-1)**((i & j).bit_count()) for j in range(d)] for i in range(d)]
        assert all(sum(H[i][k]*H[j][k] for k in range(d)) == (i==j)*d
                   for i in range(d) for j in range(d))
        for tilt in (True, False):
            diag = ([(c,0)] + [(1,0)]*(d-1) if tilt
                    else [(c,z),(c,-z)] + [(1,0)]*(d-2))
            loss = z*z/d if tilt else F(0)
            def score(probabilities):
                return sum(p*x for p,(x,y) in zip(probabilities,diag))**2 + \
                       sum(p*y for p,(x,y) in zip(probabilities,diag))**2
            qz = 1 - sum(score([F(i==j) for j in range(d)]) for i in range(d))/d
            qx = 1 - sum(score([F(h*h,d) for h in row]) for row in H)/d
            r = 1 - score([F(1,d)]*d)
            assert r == 1 - (1-F(1 if tilt else 2,13*d))**2
            assert qz == loss and qz + qx - loss == r
            print("d",d,"tilt" if tilt else "phase","failures",qz,qx,"leak",loss,"r",r)


def weak_tests():
    for d in (2, 3, 4, 8, 31):
        # Choi matrices of the symmetric and antisymmetric channels.
        # Compute their overlap via Kronecker deltas by counting,
        # then directly check their basis-action orthogonality for small d.
        for sign in (1,-1):
            rank = d*(d+sign)//2
            assert rank * F(2, d*(d+sign)) == 1
        if d <= 4:
            def entry(i, j, k, l, sign):
                return F((i==k and j==l) + sign*(i==l and j==k), d*(d+sign))
            indices = [(i,j) for i in range(d) for j in range(d)]
            for i,j in indices:
                for k,l in indices:
                    assert sum(entry(i,j,p,q,1)*entry(p,q,k,l,-1)
                               for p,q in indices) == 0
        unassisted = (F(2,d+1)+(d-1)*abs(F(1,d+1)-F(1,d-1)))/2
        assert unassisted == F(2,d+1)
        # Maximal correlation benchmark. W = positive + negative coefficient mass.
        pos, neg = d, d-1
        assert pos-neg == 1 and pos+neg == 2*d-1 and F(pos,d) == 1
        # Flip an output at a heralded success with probability 1/d.
        tau = F(1,d)
        assert d*tau == 1
    print("Signed-frame coefficient totals, symmetric/antisymmetric separation, heralding OK")


def memory():
    half = F(1,2)
    equal = {(a,b):half*int(a==b) for a in range(2) for b in range(2)}
    opposite = {(a,b):half*int(a!=b) for a in range(2) for b in range(2)}
    for p in equal, opposite:
        assert [sum(p[i,j] for i in range(2)) for j in range(2)] == [half,half]
        assert [sum(p[i,j] for j in range(2)) for i in range(2)] == [half,half]
    assert sum(abs(equal[key]-opposite[key]) for key in equal)/2 == 1
    print("Equal marginal records and orthogonal joint distributions OK")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    sharp_step()
    uniform()
    bases()
    weak_tests()
    memory()
