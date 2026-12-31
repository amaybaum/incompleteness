"""Separate exact finite witnesses and floating evaluations of both instruments."""
from itertools import product
from math import gcd, isqrt, sqrt


def mixtures():
    # Integer disk coordinates in fifths. A component denominator is 100.
    disk = [(a, x) for a in range(-5, 6) for x in range(-5, 6) if a*a+x*x == 25]
    rows = []
    for (a, x), (b, y) in product(disk, repeat=2):
        rows.append(((5+a)*(5+b), (5+a)*(5-b), (5-a)*(5+b), (5-a)*(5-b),
                     4*x*y, 20*x))
    tests = 0
    for a, b in product(rows, repeat=2):
        for m, n in ((1, 1), (1, 3), (3, 1)):
            p, q, r, s, t, x = (m*i+n*j for i, j in zip(a, b))
            assert t*t <= 16*min(p*s, q*r)
            assert abs(t) <= 2*min(p+s, q+r)
            # x^2/4 <= pr+qs+2 sqrt(prqs)
            assert max(0, x*x-4*(p*r+q*s))**2 <= 64*p*r*q*s
            tests += 1
    print("exact disk mixtures", tests)


def tables(n):
    for p in range(n+1):
        for q in range(n+1-p):
            for r in range(n+1-p-q):
                yield p, q, r, n-p-q-r


def roots(z):
    # Exchange columns when necessary so splitting the main diagonal works.
    p, q, r, s = z
    if p*s < q*r:
        return [(w, (d, c, f, e)) for w, (c, d, e, f) in roots((q, p, s, r))]
    disc = (p+s)**2-4*q*r
    assert disc >= (p-s)**2
    if disc == 0:
        return [(1., z)]
    d = sqrt(disc)
    lo, hi = (p+s-d)/2, (p+s+d)/2
    return [((p-lo)/d, (hi, q, r, lo)), ((hi-p)/d, (lo, q, r, hi))]


def exact_roots(z, n):
    # For rational roots use integer numerators for the full decomposition.
    p, q, r, s = z
    if p*s < q*r:
        p, q, r, s = q, p, s, r
    disc = (p+s)**2-4*q*r
    assert disc >= (p-s)**2
    d = isqrt(disc)
    if d*d != disc:
        return False
    assert (p+s-d) % 2 == 0
    l, h = (p+s-d)//2, (p+s+d)//2
    assert l <= p <= h and l*h == q*r
    if d:
        assert (p-l)*h+(h-p)*l == p*d
        assert (p-l)*l+(h-p)*h == s*d
    for a, b in [(l, h), (h, l)]:
        # Marginal product spin radius squared, in units of n^-4.
        assert (a+q)*(r+b)*(a+r)*(q+b) == n*n*q*r
    return True


def independent_count(n):
    # Group rank-one integer tables by their primitive common row direction.
    # A sorted main diagonal a<=d contributes d-a+1 tables on one side
    # of determinant zero. Double that total by column exchange, then
    # subtract all rank-one tables. For each a!=d the reversed pair also
    # occurs, leaving |a-d| per ordered table, or one for a=d.
    total = 0
    for m in range(1, n+1):
        if n % m:
            continue
        for b in range(m+1):
            if gcd(m-b, b) != 1:
                continue
            for k in range(n//m+1):
                gap = abs(k*(m-b) - (n//m-k)*b)
                total += max(1, gap)
    return total


def channels():
    n = 24
    count = exact = floating = 0
    tol = 1e-10
    for z in tables(n):
        count += 1
        exact += exact_roots(z, n)
        p, q, r, s = z
        if min(p+q, r+s) == 0:
            assert min(p*s, q*r) == 0 and p*r+q*s == 0
            continue
        u, v = (p+q)/n, (r+s)/n
        for which in ("T", "G"):
            if which == "T":
                ensemble = roots(z)
                target = 4*sqrt(min(p*s, q*r))/n
            else:
                ensemble = [((p+r)/n, (p, 0, r, 0)), ((q+s)/n, (0, q, 0, s))]
                target = 2*(sqrt(p*r)+sqrt(q*s))/n
            ops = []
            for w, (a, b, c, d) in ensemble:
                assert w >= -tol
                if w <= 0:
                    continue
                f = a+b+c+d
                l = sqrt(w*(a+b)/(f*u)), sqrt(w*(c+d)/(f*v))
                y = sqrt((a+c)/f), sqrt((b+d)/f)
                ops.append((l, y))
            for i in range(2):
                assert abs(sum(l[i]**2 for l, _ in ops)-1) < tol
            for sign in (1, -1):
                inputs = (sqrt(u), sign*sqrt(v))
                score = 0.
                table = [0.]*4
                for l, y in ops:
                    # Amplitudes after the filter and conditional preparation.
                    t = [inputs[i]*l[i]*y[j] for i, j in product(range(2), repeat=2)]
                    for k in range(4):
                        table[k] += t[k]**2
                    # X on the left and, for T, X on the right as well.
                    flip = 3 if which == "T" else 2
                    score += sum(t[k]*t[k ^ flip] for k in range(4))
                assert all(abs(x-i/n) < tol for x, i in zip(table, z))
                assert abs(score-sign*target) < tol
                floating += 1
    assert exact == independent_count(n)
    print("tables", count, "exact rational splits", exact,
          "floating signed outputs", floating)


if __name__ == "__main__":
    mixtures()
    channels()
