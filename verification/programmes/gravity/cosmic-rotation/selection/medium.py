"""Full three-dimensional rounded lattice with a tilted binary-valued front."""
from fractions import Fraction
from math import comb
import itertools
import json
import numpy as np


def check(condition):
    if not np.all(condition):
        raise ArithmeticError("front check failed")


def force(x):
    return (sum(np.roll(x, k, a) for a in (0, 1, 2) for k in (-1, 1))+1)//3


def prep(n, q):
    half = n+2
    x, y, z = np.indices([2*half]*3, dtype=np.int16)-half
    r = abs(x)+abs(y)+abs(z)
    interior = (x != 0) & (y != 0) & (z != 0)
    color = (((x < 0) ^ (y < 0) ^ (z < 0)) & interior)
    color |= (x > 0) & (y > 0) & (z == 0)
    color |= (x < 0) & (z > 0) & (y == 0)
    color |= (y < 0) & (z < 0) & (x == 0)
    height = np.where(r <= n, r, n-((r-n) % 2))
    g = ((r == n+1) & color).astype(np.int16)
    for level in range(n, -1, -1):
        if level == 0:
            later = g.copy()
        change = height == level
        g[change] = (force(g)[change]-g[change]) % q
        if level > 0:
            check(g[r == level] == color[r == level])
        height[change] -= 2
    return g, later, r


def launch(u, v, r, n, q, first, second):
    u, v = u.copy(), v.copy()
    center = (n+2,)*3
    u[center] = (u[center]-second) % q
    v[center] = (v[center]+first) % q
    trace = np.zeros((2, *r.shape), np.int16)
    for t in range(n+2):
        for j in (0, 1):
            if 0 <= t-j <= n:
                mask = r == t-j
                trace[j, mask] = v[mask]
        u, v = v, (force(v)-u) % q
    return trace


def all_messages(n, q):
    u, v, r = prep(n, q)
    total = 0
    for first, second in itertools.product((0, 1), repeat=2):
        out = launch(u, v, r, n, q, first, second)
        active = out[:, r <= n]
        check(active == np.array([first, second])[:, None])
        total += active.size
    return total


def perturb(n):
    u, v, r = prep(n, 2)
    half = n+2
    def compare(a, b):
        delta = launch(a, b, r, n, 2, 1, 0) ^ launch(a, b, r, n, 2, 0, 0)
        check(not delta[1].any())
        return delta[0]

    # Corrupt a non-source bit identically in both trials.
    damaged = v.copy()
    damaged[half+1, half+1, half] ^= 1
    response = compare(u, damaged)
    for axis in (0, 1):
        ray = np.moveaxis(response, axis, 0)[half+1:half+n+1, half, half]
        check(not ray.any())
    fractions = {"one_error": int(response[r == n].sum())}
    shifted = compare(np.roll(u, 1, axis=0), np.roll(v, 1, axis=0))
    fractions["translation"] = int(shifted[r == n].sum())
    fractions["ideal"] = int((r == n).sum())
    flat = compare(0*u, 0*v)
    check(not flat[r == n].any())
    fractions["flat"] = 0
    check(fractions["translation"] < fractions["ideal"])
    return fractions


def binary_bound():
    # For every six-bit input count individually effective neighbours.
    def f(total):
        return ((total+1)//3) % 2
    hist = [0]*7
    for values in itertools.product((0, 1), repeat=6):
        s = sum(values)
        effective = [f(s+1-2*x) != f(s) for x in values]
        hist[sum(effective)] += 1
        for i in range(6):
            if effective[i]:
                for j in range(6):
                    if j != i:
                        damaged = s+1-2*values[j]
                        check(f(damaged+1-2*values[i]) == f(damaged))
    check(hist[6] == 0)
    return hist


def edge():
    # Tenth difference of r times the angular mean at the outer shell.
    def profile(x):
        if abs(x) >= 1:
            return Fraction(0)
        return -(21*x*x-1)*(1-x*x)**9/3
    result = {}
    for n in (16, 64, 256, 1024):
        step = Fraction(1, n)
        val = sum((-1)**i*comb(10, i)*profile(1+(i-1)*step) for i in range(11))
        ratio = abs(val)/step**9
        check(ratio == (21*(1-step)**2-1)*(2-step)**9/3)
        result[str(n)] = round(float(ratio), 5)
    return result


if __name__ == "__main__":
    counts = {str((n, q)): all_messages(n, q) for n in (8, 16, 24, 32) for q in (2, 8)}
    tests = {str(n): perturb(n) for n in (8, 16, 24, 32)}
    print(json.dumps(dict(raw=counts, total=sum(counts.values()), controls=tests,
                          sensitivity=binary_bound(), edge=edge()), sort_keys=True))
