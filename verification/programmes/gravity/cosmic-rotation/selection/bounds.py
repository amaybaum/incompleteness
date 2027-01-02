"""Exact six-direction certificates and numerical checks of regular grids."""
from fractions import Fraction as F
from itertools import product
import json
import math


def check(ok):
    if not ok:
        raise ArithmeticError("calibration test failed")


def active(d):
    return max(F(), F(1, 4)-2*d, F(1, 8)-3*d/4, F(3, 40)-3*d/10)


def vertex(den, counts, d, e):
    # Store probabilities of 11 and 01, then complete from the first marginal.
    p = [F(k, 4) for k in [4, 3, 1, 0, 1, 3]]
    laws = []
    for j, (a, b) in enumerate(counts):
        u, v = F(a, den), F(b, den)
        laws.append([1-p[j]-v, v, p[j]-u, u])
    laws.extend([laws[i][::-1] for i in range(3)])
    check(all(min(row) >= 0 and sum(row) == 1 for row in laws))
    check(all(row[2]+row[3] == p[i] for i, row in enumerate(laws)))
    dist = max(abs(row[1]+row[3]-p[i-2]) for i, row in enumerate(laws))
    tv = []
    for i in range(6):
        tv.append(sum(abs(2*col[i-1]+2*col[(i+1) % 6]-3*col[i]-col[(i+3) % 6])
                      for col in zip(*laws))/8)
    check(dist == d and max(tv) == e == active(d))
    return dict(d=str(d), tv=str(e), counts=[[int(den*x) for x in row] for row in laws],
                denominator=den)


def check_duals():
    # Verify the three affine identities on a basis including zero.
    for k in range(6):
        x, y, z, v, w = [F(j == k) for j in range(5)]
        u = 1-x
        g = F(1, 4)+(y-x-z)/2
        h = (u+w)/2-v
        l = (v+w)/2-u
        a, b = F(5, 4)-y-v, w-z+F(1, 4)
        check(h == y+(z-x)/2-F(7, 8)+a+b/2)
        check((h-g)/2 == y/4+z/2-F(9, 16)+a/2+b/4)
        check((h-l-3*g)/5 == 3*(z-F(3, 4)+a)/10)


def regular(n):
    t = math.tan(math.pi/n)
    worst = 0.
    for i in range(n):
        x = math.cos(2*math.pi*i/n)
        y = math.sin(2*math.pi*i/n)
        state = {(a, b): (1+a*x+b*t*y)/4 for a, b in product((-1, 1), repeat=2)}
        check(min(state.values()) >= -1e-12 and abs(sum(state.values())-1) < 1e-12)
        for j in range(n):
            c, s = math.cos(2*math.pi*j/n), math.sin(2*math.pi*j/n)
            mean = sum(w*(a*c+b*math.copysign(1-abs(c), s)) for (a, b), w in state.items())
            worst = max(worst, abs(mean-x*c-y*s)/2)
    bound = (1-(t if n % 4 == 0 else math.sin(math.pi/n)))/2
    check(abs(worst-bound) < 1e-12)
    return round(worst, 9)


if __name__ == "__main__":
    check_duals()
    vertices = [
        vertex(4, [(1, 0), (2, 1), (1, 3)], F(0), F(1, 4)),
        vertex(20, [(7, 0), (8, 5), (5, 13)], F(1, 10), F(1, 20)),
        vertex(36, [(12, 0), (14, 9), (9, 23)], F(1, 9), F(1, 24)),
        vertex(4, [(2, 0), (2, 1), (1, 2)], F(1, 4), F(0))]
    print(json.dumps(dict(vertices=vertices, regular={n: regular(n) for n in
          (4, 6, 8, 10, 12, 16, 24, 32, 64, 128)}), sort_keys=True))
