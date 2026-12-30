"""Finite controls for the clock theorem, Python 3 standard library."""
from math import pi, exp, cos, sin, tan, log, atan, sqrt, ceil, floor
from random import Random

if not __debug__:
    raise RuntimeError("Keep assertions on")


def witness():
    for length in (2*pi, 3*pi, 10, 100):
        for power in (8, 10, 14, 19):
            eps = 2**(-power)
            n = ceil(pi/atan(eps/length))
            r = 2/sin(2*pi/n)
            x = pi*floor((length-1)/pi)
            y = x+3*sqrt(eps)
            z = y*y/x
            assert x >= length/4 and z <= length
            assert sin(y)**2-eps >= 7*eps
            assert sin(z)**2+eps <= 40*eps
            assert length*log(1.2)/(36*eps) <= r <= length/eps+1
            assert tan(pi/n)*length <= eps
            worst = max(abs((1-exp(-2*s*tan(pi/n)))*cos(2*s))/2
                        for s in (length*i/1024 for i in range(1025)))
            assert worst <= eps


def direct():
    # Forward recursion on the ring, no analytic phase averaging.
    cases = 0
    for n in (4, 5, 9, 16, 31):
        for step in range(21):
            x = step/10
            r = 2/sin(2*pi/n)
            prob, total = exp(-r*x), 0
            for k in range(200):
                total += prob*sin(pi*(k % n)/n)**2
                prob *= r*x/(k+1)
            assert abs(total-(1-exp(-2*x*tan(pi/n))*cos(2*x))/2) < 1e-12
            cases += 1
    return cases


def mixtures():
    rng = Random(2131)
    for _ in range(256):
        q = [rng.random() for i in range(80)]
        r = rng.uniform(0.25, 2)
        x, z = rng.uniform(.1, 1), rng.uniform(1, 4)
        y = sqrt(x*z)

        def p(s):
            a, b = exp(-r*s), 0
            for n, v in enumerate(q):
                b += a*v
                a *= s*r/(n+1)
            return b

        assert p(y)**2 <= p(x)*p(z)*exp(r*(x+z-2*y))+1e-12


witness()
mixtures()
print("ring comparisons", direct(), "window controls", 16, "mixtures", 256)
