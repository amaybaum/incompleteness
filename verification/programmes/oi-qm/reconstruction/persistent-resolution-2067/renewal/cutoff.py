"""Rational density checks for the bounded two-draw construction.
Evaluate the central placement at two values of its affine parameter,
and the first and third quarters of each fractional half. No floating point.
"""
from fractions import Fraction as F
from collections import Counter
import json


def check(p, name):
    if not p:
        raise AssertionError(name)


def same_interval(a, b, early, late):
    # Increment the coefficients of a contiguous range of cell densities.
    if a <= b:
        early[a] += late
        early[b+1] -= late


def central(m, B):
    n, h = m-1, F(1, m)
    rho = B/(2*h)
    # Accumulate each placement separately. A fixed alpha atom has
    # marginal density twice the allowed length of the beta fiber,
    # and vice versa for a beta atom. These lengths are w or h-w.
    by_w = Counter()
    by_complement = Counter()
    first = last = 0
    branches = 0
    for a in range(m):
        for b in range(a+1, m):
            e = int(a == 0)-int(b == n)
            late = F(1, 2)+(F(1, 4)-rho)*e
            early = F(1, 2)+rho*e
            check(0 <= late <= 1 and 0 <= early <= 1, "placement chances")
            # alpha < beta
            same_interval(a+1, b, by_complement, 2*(1-late))
            same_interval(a+1, b, by_w, 2*late)
            if a == 0:
                check(B/h <= late, "left transfer")
                first += 1
            if b == n:
                check(B/h <= 1-late, "right transfer")
                last += 1
            # alpha > beta
            same_interval(a+1, b-1, by_w, 2*early)
            same_interval(a+2, b, by_complement, 2*(1-early))
            branches += 4
    # Integrate special transfers over the opposite half at its midpoint.
    # The integrand is linear in that coordinate.
    def change(w):
        low, high, sign = (w, 3*h/4, 1) if w < h/2 else (h/4, w, -1)
        return sign*h*(4*B/h)*(low/h)*(1-high/h)

    # Direct placement of all atoms of one clipped output family.
    def clipped(j, w):
        terms = sum((2*(1-b*h-w) for b in range(j, m)), F(0))
        if j == 1 and w < h/2:
            check(n*B <= 2*(1-h-w), "allowed removal")
            terms -= n*B
        return terms

    cnt = 0
    lo = hi = F(0)
    for j in range(1, m):
        lo += by_w[j]
        hi += by_complement[j]
        for f in (1, 3, 5, 7):
            w = h*f/8
            density = lo*w+hi*(h-w)
            if j == 1:
                density += first*change(w)
            if j == n:
                density += last*change(h-w)
            density += clipped(j, w)+clipped(m-j, h-w)
            check(density == m-F(1, 2)-B, "central input density")
            cnt += 1
    return dict(central=cnt, placements=branches)


def boundary(m):
    h = F(1, m)
    q = m*(m-1)
    # B = m - 1/2 - sqrt(q). Test nonnegativity of a - b*sqrt(q)
    # with b nonnegative by squaring positive quantities.
    def test(a, b):
        check(b >= 0 and a >= 0 and a*a >= b*b*q, "signed comparison")

    c0 = m-F(1, 2)
    check((c0-h/4)**2 < q < c0**2, "transfer range")
    # Distribution of clipped v is 2(1-v) on [0,1].
    def mass(start, stop):
        return (stop-start)*(2-start-stop)

    for j in range(65):
        s = h*j/64
        base = sum(mass(i*h+s, (i+1)*h) for i in range(m))
        omitted = (m-1)*min(s, h/2)
        test(base+c0*omitted, omitted+h-s)
        # Integrated cover from integer window counts by direct summation.
        costs = sum(i*mass(i*h, i*h+s)+(i+1)*mass(i*h+s, (i+1)*h)
                    for i in range(m))
        interior = sum(i*mass(i*h, (i+1)*h) for i in range(m))
        z = 1+h-2*s
        check(2*h*(2*costs+interior) == 1-h+z*z, "trimmed capacity")
    # At the stationary point, equality of constant and root coefficients
    # of (sqrt(1-h)-(1-h))^2/(4h) and (m-1)*B*h/2.
    d = 1-h
    check((d+d*d)/(4*h) == (m-1)*c0*h/2, "stationary constant")
    check(2*h*d/(4*h) == (m-1)*h/2, "stationary radical")
    return dict(boundaries=65, stationary=1)


if __name__ == "__main__":
    totals = Counter()
    for k in range(1, 8):
        m = 1 << k
        for B in (F(0), F(1, 4*m)):
            totals.update(central(m, B))
        totals.update(boundary(m))
    print(json.dumps(totals, sort_keys=True))
