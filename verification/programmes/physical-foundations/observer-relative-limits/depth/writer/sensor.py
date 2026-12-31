"""Finite controls for PROBES.md. All reported intervals use exact integer roots."""
from fractions import Fraction as F
from itertools import product
from math import isqrt

SCALE = 10**24


def root(a):
    y = isqrt(a.numerator * SCALE**2 // a.denominator)
    bounds = F(y, SCALE), F(y+1, SCALE)
    assert bounds[0]**2 <= a < bounds[1]**2
    return bounds


def sensor(m, drive, x, nu):
    # Condition on survival. Count every random grid point separately.
    law = {(i, j): F(0) for i, j in product((-1, 1), repeat=2)}
    for d in range(-2*m+1, 2*m, 2):
        actual = 1 if d > 0 else -1
        report = 1 if d+2*x*drive > 0 else -1
        law[report, actual] += (1-nu)/(2*m)
        law[report, -actual] += nu/(2*m)
    return law


def check(m, l, p):
    s = F(l, m)
    u, v = (sensor(m, l, x, p) for x in (1, -1))
    assert sum(u.values()) == sum(v.values()) == 1
    for sign, a in [(1, 1-p), (-1, p)]:
        assert u[1, sign] == (a*(1-s)+s)/2
        assert v[1, sign] == a*(1-s)/2
        assert u[1, sign] == v[-1, -sign]
        assert v[1, sign] == u[-1, -sign]
        assert u[1, sign]+u[-1, sign] == F(1, 2)
    assert u[-1, -1]+u[-1, 1] == (1-s)/2
    if p == 0:
        assert u[1, -1] == v[-1, 1] == s/2
        assert v[1, -1] == u[-1, 1] == 0
    loss = 1 - sum(root(u[i]*v[i])[0] for i in u)
    err = 4*F(1, SCALE)
    if 0 < s <= F(1, 2):
        assert loss-err >= s*s/(8*(p+s))
        assert loss <= 2*s*s/(p+s)
    if p == F(1, 2) and s:
        assert 1+(1-s*s)*loss/(s*s) <= F(3, 2)


count = 0
for m in [1, 2, 4, 8, 16, 32, 64]:
    for l, p in product(range(m+1), [F(0), F(1, 16), F(1, 4), F(1, 2)]):
        check(m, l, p)
        count += 1
print("safe microscopic drive/crossover tables at both signs", count)

# Competing risks under the early-stop rule with exact comparator-sign leakage.
# On the no-evidence path sign symmetry permits guessing, with loss 1/2.
for m in (4, 16, 64, 256):
    n = m * isqrt(m)
    alpha = F(1, 2)
    hazard = F(1, m*m)
    confirm = (1-hazard)*alpha/(2*m)
    wait = 1-hazard-confirm
    geom = (1-wait**n)/(1-wait)
    damage = geom*hazard
    assert damage+confirm*geom+wait**n == 1
    total = damage + wait**n/2
    micro = int(total*10**6)
    assert micro < 400000 or m < 16
    print("half of sign records disclosed, drive 1/%i, cap %i, floor(loss x 10^6) %i" %
          (m, n, micro))

# Check the asymmetric one-step decrease over all two-label rows with
# probabilities in eighths, and ten different nonzero normalized priors.
def harmonic(x, y):
    return x*y/(x+y) if x+y else F(0)


rows = [(F(i, 8), F(j, 8), 1-F(i+j, 8))
        for i in range(9) for j in range(9-i)]
tested = 0
for (a, b, h), (u, v, k) in product(rows, repeat=2):
    r = 1-root(a*u)[0]-root(b*v)[0]
    for j in range(1, 11):
        x, y = F(j, 11), 1-F(j, 11)
        g = harmonic(x, y)
        after = harmonic(x*a, y*u)+harmonic(x*b, y*v)
        assert g-after <= 2*g*r
        if max(h, k) > 0:
            assert g-after <= 2*r*(x*h+y*k)/max(h, k)
        tested += 1
print("unequal-hazard local controls using upper enclosures of loss of affinity", tested)

# Fixed-call version of the sign-residue attack. For these dyadic test
# parameters choose the upper endpoint of the initial interval exactly.
def staged(alpha, tau):
    drive = alpha*tau/8
    left = F(1)
    mean = damage = F(0)
    cap = 0
    residual = F(1)
    while residual > tau:
        count = 3/(alpha*drive)
        assert count.denominator == 1 and drive <= 1
        n = int(count)
        cap += n
        dark = (1-drive**2) * (1-alpha*drive/2)
        reach = dark**n
        assert reach < F(1, 4)
        calls = left*(1-reach)/(1-dark)
        mean += calls
        damage += calls * drive**2
        left *= reach
        residual /= 4
        drive *= 2
    loss = damage+left/2
    assert loss <= tau
    assert 1 <= 36*tau*alpha**2*mean
    assert mean <= cap < 128/(alpha**2*tau)
    return int(10**6*loss), int(mean), cap


for tau in (F(1, 8), F(1, 16)):
    for alpha in (F(1), F(1, 2), F(1, 4), F(1, 8)):
        print("staged", tau, alpha, "floor(loss x 10^6), floor(mean), cap",
              *staged(alpha, tau))
