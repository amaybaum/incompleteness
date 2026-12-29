#!/usr/bin/env python3
"""Independent Newton search followed by rational sign certificates.

The Newton step is only a source of rational candidates.  The interval tests
below check the signs without using any accuracy guarantee on Decimal.
"""
from dataclasses import dataclass
from datetime import datetime, timezone
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt
import resource
import time

getcontext().prec = 72
U = 10**90
STEP = F(1, 10**32)
ASTEP = F(1, 10**23)


@dataclass(frozen=True)
class I:
    lo: F
    hi: F

    def __post_init__(self):
        assert self.lo <= self.hi

    def __add__(self, other):
        other = interval(other)
        return I(self.lo + other.lo, self.hi + other.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-interval(other))

    def __rsub__(self, other):
        return interval(other) - self

    def __mul__(self, other):
        other = interval(other)
        vals = [x * y for x in (self.lo, self.hi) for y in (other.lo, other.hi)]
        return I(min(vals), max(vals))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = interval(other)
        assert other.lo > 0
        return self * I(F(1) / other.hi, F(1) / other.lo)

    def show(self, places=25):
        def fmt(x, upward):
            n = (x.numerator * 10**places) // x.denominator
            if upward:
                n = -((-x.numerator * 10**places) // x.denominator)
            a, b = divmod(abs(n), 10**places)
            return ("-" if n < 0 else "") + f"{a}.{b:0{places}d}"
        return "[" + fmt(self.lo, False) + ", " + fmt(self.hi, True) + "]"


def interval(x):
    return x if isinstance(x, I) else I(F(x), F(x))


def around(x, e):
    return I(x-e, x+e)


def ceil_div(x, y):
    return -((-x) // y)


def atan_inverse(n):
    p = F(0)
    for j in range(80):
        p += F((-1)**j, (2*j+1) * n**(2*j+1))
    return I(p, p + F(1, 161 * n**161))


def constants():
    pi = 16 * atan_inverse(5) - 4 * atan_inverse(239)
    r = interval(F(1, 2)) / pi
    lo, hi = [isqrt((x.numerator * U**2) // x.denominator) for x in (r.lo, r.hi)]
    norm = I(F(lo, U), F(hi+1, U))
    s = sum(F(2, (2*j+1)*3**(2*j+1)) for j in range(100))
    ln2 = I(s, s + F(18, 8*201 * 3**201))
    return norm, ln2


C0, LN2 = constants()


@lru_cache(None)
def gaussian(x):
    """Intervals for exp(-x^2/2) and its integral from 0 to x.

    Outward-rounded positive Taylor terms at scale U. For all nonnegative
    arguments Taylor's integral remainder for exp(-z) has the sign of the
    first omitted term. Integrate pointwise with z=t^2/2 for the primitive.
    """
    x = F(x)
    if x < 0:
        val, prim = gaussian(-x)
        return val, -prim
    assert x < 10
    z = x*x/2
    tl = th = U
    el = eh = pl = ph = 0
    for j in range(360):
        if j:
            tl = (tl*z.numerator) // (j*z.denominator)
            th = ceil_div(th*z.numerator, j*z.denominator)
        if j % 2 == 0:
            el += tl
            eh += th
            pl += tl // (2*j+1)
            ph += ceil_div(th, 2*j+1)
            if j == 358:
                upper_e, upper_p = eh, ph
        else:
            el -= th
            eh -= tl
            pl -= ceil_div(th, 2*j+1)
            ph -= tl // (2*j+1)
    ans_e = I(F(el, U), F(upper_e, U))
    ans_p = I(F(pl, U), F(upper_p, U))*x
    assert (ans_e.hi-ans_e.lo) < F(1, 10**58)
    assert (ans_p.hi-ans_p.lo) < F(1, 10**58)
    return ans_e, ans_p


def density_diff(x, a):
    return x*x*gaussian(x)[0] - (gaussian(x-a)[0] + gaussian(x+a)[0])/2


def boundary_deriv(x, a):
    return gaussian(x-a)[0] - gaussian(x+a)[0]


def raw_tv(l, u, a):
    def g(x):
        return gaussian(x)[1]

    def p(x):
        return g(x) - x*gaussian(x)[0]
    return C0 * (2*(p(u)-p(l)) - g(u-a) + g(l-a) - g(u+a) + g(l+a))


# Uncertified Decimal calculations for candidate search.
def dnumber(f):
    return D(f.numerator) / D(f.denominator)


def rat(x):
    return F(int(x*10**36), 10**36)


def lr(x, a):
    """Log crossing equation and its two first derivatives."""
    y = (a*x).exp()
    t = (y - 1/y)/(y + 1/y)
    return 2*x.ln() + a*a/2 - ((y + 1/y)/2).ln(), 2/x-a*t, a-x*t


def bd(x, a):
    b = (-(x-a)**2/2).exp()
    c = (-(x+a)**2/2).exp()
    return b-c, -(x-a)*b+(x+a)*c, (x-a)*b+(x+a)*c


def candidate():
    """Coupled three-variable Newton iteration with two eliminations."""
    l, u, a = D(".75"), D("2.36"), D("1.5")
    for _ in range(11):
        f, fx, fa = lr(l, a)
        g, gx, ga = lr(u, a)
        b, bx, ba = bd(l, a)
        c, cx, ca = bd(u, a)
        da = (c-b+bx*f/fx-cx*g/gx)/(ba-ca-bx*fa/fx+cx*ga/gx)
        l -= (f+fa*da)/fx
        u -= (g+ga*da)/gx
        a += da
    return l, u, a


def roots(a, l, u):
    for _ in range(10):
        f, fx, _ = lr(l, a)
        g, gx, _ = lr(u, a)
        l -= f/fx
        u -= g/gx
    return l, u


def third_candidate():
    a = D(".9")
    l, u = D(".85"), D("5.5")
    for _ in range(9):
        l, u = roots(a, l, u)
        tv = raw_tv(rat(l), rat(u), rat(a))
        derivative = dnumber(C0.lo)*(bd(u, a)[0]-bd(l, a)[0])
        a -= (dnumber(tv.lo)-D(1)/3)/derivative
    return l, u, a


def certified_evaluation(a, l0, u0):
    """Brackets in x for a fixed rational a.

    The elementary proof of exactly two positive crossings is in REVIEW.md.
    Each derivative term changes by at most 2*STEP at a perturbed crossing
    because |t| exp(-t^2/2) <= 1. The integral error allowance 8*STEP uses
    a bound 2 on each of the two unnormalized densities.
    """
    l, u = map(rat, roots(dnumber(a), l0, u0))
    assert 0 < l-STEP < l+STEP < 1 < u-STEP < u+STEP
    assert density_diff(l-STEP, a).hi < 0 < density_diff(l+STEP, a).lo
    assert density_diff(u-STEP, a).lo > 0 > density_diff(u+STEP, a).hi
    deriv = C0*(boundary_deriv(u, a)-boundary_deriv(l, a)+around(0, 4*STEP))
    tv = raw_tv(l, u, a)+around(0, 8*STEP)
    return deriv, tv, l, u


def certify(label, triple):
    l0, u0, a0 = triple
    a = around(rat(a0), ASTEP)
    left, tvl, ll, ul = certified_evaluation(a.lo, l0, u0)
    right, tvr, lr_, ur = certified_evaluation(a.hi, l0, u0)
    print(label, "shift", a.show())
    print("crossings at left endpoint", around(ll, STEP).show(), around(ul, STEP).show())
    print("crossings at right endpoint", around(lr_, STEP).show(), around(ur, STEP).show())
    print("TV derivatives at endpoints", left.show(30), right.show(30))
    print("endpoint errors", tvl.show(30), tvr.show(30))
    if label == "optimum":
        assert left.hi < 0 < right.lo
        # TV changes by at most absolute shift difference by integrating the
        # translation derivative of a normal and averaging the two translates.
        tvstar = I(tvl.lo-(a.hi-a.lo), tvl.hi)
        print("threshold TV", tvstar.show())
    else:
        assert right.hi < 0 and left.hi < 0
        assert tvl.lo > F(1, 3) > tvr.hi
    print("cost per d/ln d", (a*a/(4*LN2)).show())
    print("cost per d/n", (a*a/(4*LN2*LN2)).show())
    return a


if __name__ == "__main__":
    assert __debug__
    print("UTC", datetime.now(timezone.utc).isoformat())
    print("zero-information TV", (2*C0*gaussian(F(1))[0]).show())
    opt = certify("optimum", candidate())
    third = certify("TV one third", third_candidate())
    assert 0 < third.lo < third.hi < opt.lo
    print("Independent checks passed.")
    print("process CPU", time.process_time(), "s, peak RSS", resource.getrusage(resource.RUSAGE_SELF).ru_maxrss, "KiB")
    print("UTC", datetime.now(timezone.utc).isoformat())
