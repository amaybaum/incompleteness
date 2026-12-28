"""Independent additive image test on two-slice plane observations mod prime powers."""
from collections import Counter
from functools import cache
from itertools import product
from math import gcd
import json


def combine(dst, src, multiplier, modulus):
    for k, v in src.items():
        w = (dst.get(k, 0) + multiplier*v) % modulus
        if w:
            dst[k] = w
        else:
            dst.pop(k, None)


def image_log(rows, p, r):
    # log_p of the cardinality of the generated row module over Z/(p^r).
    # A unit pivot splits off one full coordinate. When all entries are in pR,
    # divide out p and compute the isomorphic subgroup in the smaller ring.
    q = p**r
    pivots, residual = {}, []
    for row in rows:
        v = row.copy()
        for k, basis in pivots.items():
            if k in v:
                combine(v, basis, -v[k], q)
        unit = next((k for k, a in v.items() if a % p), None)
        if unit is None:
            if v:
                residual.append(v)
            continue
        scale = pow(v[unit], -1, q)
        pivots[unit] = {k: a*scale % q for k, a in v.items()}
        for w in residual:
            if unit in w:
                combine(w, pivots[unit], -w[unit], q)
    assert all(x % p == 0 for row in residual for x in row.values())
    smaller = [{k: x//p for k, x in row.items()} for row in residual if row]
    return len(pivots)*r + (image_log(smaller, p, r-1) if smaller else 0)


def ball(r):
    return [(x, y) for x, y in product(range(-r, r+1), repeat=2)
            if abs(x)+abs(y) <= r]


def trial(p, r, alpha):
    q = p**r
    @cache
    def site(x, y, t):
        if t in (-1, 0):
            return {(x,y,t): 1}
        ans = {}
        for i, j in ((-1,0), (1,0), (0,-1), (0,1)):
            combine(ans, site(x+i, y+j, t-1), alpha, q)
        combine(ans, site(x, y, t-2), -1, q)
        return ans

    def deficit(a, b, z, t):
        left = [site(x, y, t0) for x, y in a for t0 in (0,-1)]
        right = [site(x+z[0], y+z[1], t+t0) for x, y in b for t0 in (0,-1)]
        all_rows = left + right
        return len(all_rows)*r - image_log(all_rows,p,r)

    ctr = Counter()
    if gcd(alpha,q) != 1:
        for t in range(2,8):
            assert deficit(ball(0),ball(0),(0,0),t) > 0
            ctr['nonunit_obstruction'] += 1
    else:
        for R,S in product(range(3), repeat=2):
            t = R+S+1
            assert deficit(ball(R), ball(S), (0,0), t) >= r
            ctr['boundary'] += 1
            for z in ((0,0), (1,-1), (t,t), (t+1,0)):
                assert deficit(ball(R), ball(S), z, t+1) == 0
                ctr['after'] += 1
        for t in (2,3,4):
            # Width sum 2t-3, just below 2(t-1), but long vertical spans.
            a = list(product(range(t-1), range(-3,4)))
            b = list(product(range(t), range(-2,3)))
            for z in ((0,0),(t-1,0),(-t,1),(0,t)):
                assert deficit(a,b,z,t) == 0
                ctr['anisotropic'] += 1
    return dict(q=q,alpha=alpha,counts=dict(ctr))


if __name__ == '__main__':
    for p,r in ((2,2),(2,3),(3,2)):
        q = p**r
        for x,y in product(range(q), repeat=2):
            rows = [{0:x,1:y}, {0:y,1:x}]
            rows = [{k:a for k,a in v.items() if a} for v in rows]
            exact = {((x*i+y*j)%q,(x*j+y*i)%q) for i,j in product(range(q), repeat=2)}
            assert len(exact) == p**image_log(rows,p,r)
    print(json.dumps([trial(*parameters) for parameters in
                      ((2,3,3),(3,2,2),(5,2,7),(2,3,2),(3,2,3))],indent=2))
