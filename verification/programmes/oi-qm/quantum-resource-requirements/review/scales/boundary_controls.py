#!/usr/bin/env python3
"""Exact small examples, rational constants, and a worst-label control."""
from datetime import datetime, timezone
from fractions import Fraction as F
from math import comb, lcm, isqrt
import resource
import time


def characters(d):
    return [sum(((i & z).bit_count() % 2) << i for i in range(d)) for z in range(d)]


def symmetric_likelihood(d, k, h):
    """H_(1/h) for k plus signs."""
    return F((h+1)**k*(h-1)**(d-k) + (h-1)**k*(h+1)**(d-k), 2*h**d)


def moment_control(d):
    assert d in (2, 4, 8)
    size = 1 << d
    chi = characters(d)
    w = F(1, 4)
    rho = F(1, 2)
    u = w*rho
    # Integer decoder weights A_z/(2*4^d) and noise probabilities P/4^d.
    A = [(5**(d-k) * 3**k + 5**k * 3**(d-k)) for k in range(d+1)]
    rows = [[A[(r ^ c).bit_count()] for c in chi] for r in range(size)]
    totals = [sum(row) for row in rows]
    common = lcm(*totals)
    normalized = [[a*(common//b) for a in row] for row, b in zip(rows, totals)]
    assert all(sum(row) == common for row in normalized)
    noise = [3**(d-v.bit_count()) for v in range(size)]
    norm = 4**d
    assert sum(noise) == norm
    hscale = 2*4**d
    assert F(sum(totals), size*d*hscale) == 1
    second = ((1+w*w)**d + (1-w*w)**d)/2
    cross = (1-w**4)**(d//2)
    for z in range(d):
        for zp in range(d):
            got = F(sum(row[z]*row[zp] for row in rows), size*hscale**2)
            assert got == (second if z == zp else cross)
    variance = sum((F(total, d*hscale)-1)**2 for total in totals)/size
    assert variance == second/d+(d-1)*cross/d-1
    assert variance <= second/d

    normalization_cost = sum(abs(F(total, d*hscale)-1) for total in totals)/(2*size)
    scalar = F(0)
    fourth = F(0)
    mixed = F(0)
    sq = F(0)
    tvs = []
    for x in range(size):
        k = d-x.bit_count()
        v2 = F((2*k-d)**2, d)
        h = symmetric_likelihood(d, k, 8)
        scalar += abs(v2-h)
        fourth += v2**2
        mixed += v2*h
        sq += h*h
        # x represents the product of the two labels. Average the conditional
        # decoder over noise BEFORE comparing normalized probabilities.
        accum = [0]*d
        raw = [0]*d
        for v, mass in enumerate(noise):
            q = normalized[v ^ x]
            g = rows[v ^ x]
            for z in range(d):
                accum[z] += mass*q[z]
                raw[z] += mass*g[z]
        assert sum(accum) == norm*common
        tv = F(0)
        for z in range(d):
            m = d-(x ^ chi[z]).bit_count()
            target = F((2*m-d)**2, d*d)
            assert F(raw[z], norm*hscale) == symmetric_likelihood(d, m, 8)
            tv += abs(F(accum[z], norm*common)-target)/2
        tvs.append(tv)
    assert fourth/size == 3-F(2,d)
    assert mixed/size == 1+(d-1)*u**2
    assert sq/size == ((1+u*u)**d + (1-u*u)**d)/2
    tv = sum(tvs)/size
    assert tv <= normalization_cost+scalar/(2*size)
    assert normalization_cost**2 <= variance/4
    assert (scalar/size)**2 <= (sq+fourth-2*mixed)/size
    print("d", d, "mean TV", float(tv), "worst TV", float(max(tvs)),
          "triangle upper", float(normalization_cost+scalar/(2*size)),
          "normalization cost", float(normalization_cost))


def gamma(j):
    s = bin(j)[2:]
    return "0"*(len(s)-1)+s


def shell_control(d):
    hb = [F(comb(d, k), 2**d) for k in range(d+1)]
    hk = [F(comb(d, k)*3**k, 4**d) for k in range(d+1)]
    assert sum(hb) == sum(hk) == 1
    for x in range(1 << d):
        total = F(0)
        for w in range(1 << d):
            k = d-(x ^ w).bit_count()
            selected = hk[k]/(hb[k]*(1 << d))
            assert selected == F(3**k, 4**d)
            total += selected
        assert total == 1
    words = [gamma(j) for j in range(1, 257)]
    assert all(not w.startswith(v) for w in words for v in words if w != v)
    assert all(len(w) == 1+2*(j.bit_length()-1) for j, w in enumerate(words, 1))
    for B in (1, 2, 3, 5, 7, 11):
        stop = 2**((B+1)//2)-1
        assert len(gamma(stop)) <= B < len(gamma(stop+1))
        over = sum(q*(1-p)**stop for p, q in zip(hb, hk))
        accepted = F(0)
        clipped_expectation = F(0)
        for k in range(d+1):
            prob = F(0)
            for j in range(1, stop+1):
                mass = (1-hb[k])**(j-1)*hb[k]
                prob += mass
                clipped_expectation += hk[k]*mass*len(gamma(j))
            assert prob == 1-(1-hb[k])**stop
            accepted += hk[k]*prob
        assert accepted + over == 1
        assert hk[d]*(1-(1-hb[d])**stop)/accepted < hk[d]
        clipped_expectation += (B+1)*over
        assert (B+1)*over <= clipped_expectation
        if B == 7:
            print("d", d, "cap", B, "last candidate", stop, "overflow", float(over))


def ceil_sqrt(x, digits):
    q = 10**digits
    return F(1+isqrt((x.numerator*q*q)//x.denominator), q)


def constants():
    t = F(1)
    s = F(0)
    for j in range(20):
        s += t
        t *= F(9, 4*(2*j+1)*(2*j+2))
    assert F(9, 4*41*42) < F(1, 2)
    c = s+2*t
    assert c < F(2353,1000)
    # Uniform worst case over n >= 32 via monotonicity of error terms.
    tight = (F(1,4096) + ceil_sqrt(c-2+F(1,1 << 32), 15))/2
    loose = (F(1,4096) + ceil_sqrt(F(353,1000)+F(1,1 << 32), 15))/2
    assert tight <= loose < F(3,10)
    assert loose+F(1,32) < F(1,3)
    print("n>=32 upper TV, rational", tight, "decimal", float(tight))
    print("using 2.353 only", float(loose), "with cap", float(loose+F(1,32)))
    # Counterexample to extending the stated mean error to worst labels.
    d = 1 << 32
    assert F(12,32) > F(3,5)**2
    assert F(3,5)*256-48 > 100
    # t=12 gives per-family union bound 2d exp(-72) < 2^-39
    target = F((256+12)**2, d)
    worst_lower = 1-F(1, 1 << 39)-F(2*d, 1 << 200)-target
    assert worst_lower > F(99998, 100000)
    print("worst-label TV n=32, existence lower", float(worst_lower),
          "after cap", float(worst_lower-F(1,32)))


if __name__ == "__main__":
    assert __debug__
    print("UTC", datetime.now(timezone.utc).isoformat())
    for dimension in (2, 4, 8):
        moment_control(dimension)
        shell_control(dimension)
    constants()
    print("Exact controls passed, decimal displays rounded.")
    print("process CPU", time.process_time(), "s, peak RSS", resource.getrusage(resource.RUSAGE_SELF).ru_maxrss, "KiB")
    print("UTC", datetime.now(timezone.utc).isoformat())
