"""Independent finite comparison by optimizing over actual face normals."""
from math import pi, sin, cos, sqrt
import json

if not __debug__:
    raise RuntimeError("Use Python without -O")


def unit(a):
    return (cos(a), sin(a))


def add(v, w, sign=1):
    return tuple(a + sign*b for a, b in zip(v, w))


def check(n):
    step = 2*pi/n
    normals = [unit((i+0.5)*step) for i in range(n)]

    def v(s):
        i = int(s)
        frac = s-i
        return tuple((1-frac)*a + frac*b for a, b in
                     zip(unit(i*step), unit((i+1)*step)))

    def norm(z):
        return max(z[0]*x+z[1]*y for x, y in normals)/cos(pi/n)

    best = 0
    for j in range(4*(n//2)+1):  # include non-vertex separations
        sep = j/4
        g = [(v(i/4), v(i/4+sep)) for i in range(4*n)]
        a = max(norm(add(z, w)) for z, w in g)
        b = max(norm(add(z, w, -1)) for z, w in g)
        best = max(best, (a+b)/8+0.5)
    q = 0.5+sqrt(2)/4
    if n % 8 == 0:
        assert abs(best-q) < 1.e-12
    else:
        assert best > q+1.e-8
    assert best <= 1+1.e-12
    a = v(1)
    gap = 0.5*sum(z*(z-(x+y)/2) for z, x, y in zip(a, v(0.5), v(1.5)))
    assert abs(gap-sin(pi/n)**2/2) < 1.e-12
    return [n, round(best, 9), round(gap, 9)]


print(json.dumps([check(n) for n in range(4, 49, 2)]))
