"""Fraction-valued finite controls, written separately from the JS simulations.
Run with python3 -I -B crosscheck.py. Use no external packages or sampled data.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb, floor
import json


def require(ok, claim):
    if not ok:
        raise AssertionError(claim)


def tv(p, q):
    require(sum(p.values()) == sum(q.values()), "mass mismatch")
    return F(sum(abs(p[key] - q[key]) for key in p.keys() | q.keys()), 2)


def marked(x, weight, n=32):
    # Uniform oriented microcells, mixed with a fair uninformative tag.
    law, lift = Counter(), Counter()
    for index in range(n):
        z = index + x  # units of the grid width, including half-unit offset
        for bit in [0, 1]:
            lift[z, bit] = F(1, 2*n)
            law[z, bit] = ((1-weight)/2 + weight*(bit == int(2*index >= n)))/n
    return law, lift


def cost():
    count = 0
    for mix in [F(0), F(1, 5), F(1, 2), F(1)]:
        law, lift = marked(0, mix)
        require(tv(law, lift) == mix/2, "marked lift")
        for i in range(33):
            target, _ = marked(i, mix)
            d = F(i, 32)
            require(tv(law, target) == d + mix*min(d, 1-d), "marked pair")
            count += 1
    return count


def shells(x, rows):
    # Piecewise threshold integration from binary sibling intervals.
    # Cap c has width 2^(1-c). Each ordinary row paints the OTHER child.
    n = 2**(len(rows)-1)
    lo, hi = 0, n
    out = Counter()
    def paint(a, b, row):
        for t in range(a, b):
            for r, p in enumerate(row):
                out[t, r] += p/n
    for row in rows[:-1]:
        mid = (hi+lo)//2
        if x < mid:
            paint(mid, hi, row)
            hi = mid
        else:
            paint(lo, mid, row)
            lo = mid
    paint(lo, hi, rows[-1])
    require(sum(out.values()) == 1, "complete shell law")
    return out


def clocks():
    count = 0
    laws = [(F(1),F(0),F(0)), (F(1,3),)*3, (F(0),F(1,4),F(3,4))]
    for rows in product(laws, repeat=4):
        last = shells(0, rows)
        for k in [1, 2, 3]:
            new = shells(2**(3-k), rows)
            # One copy of mass 2^(-n) on each side, cap combines the tail.
            expected = sum(F(2, 2**min(j,3))*tv(Counter(dict(enumerate(rows[k-1]))),
                                                   Counter(dict(enumerate(rows[j-1]))))
                           for j in range(k+1, 5))
            require(tv(new, last) == expected, "capped ternary jump")
            count += 1
    for m in range(1, 4):
        for p in [F(0), F(1, 4), F(1, 2), F(3, 4), F(1)]:
            rows = [(1-p,p)]*m + [(p,1-p)]
            require(tv(shells(0, rows), shells(1, rows))/2 == F(1,2**m)*abs(1-2*p),
                    "noisy two-target radius")
    # Joint observer gets all readings of the same flag.
    gaps = []
    for n in range(1, 10):
        p = F(1, 4)
        base = Counter({i: comb(n,i)*p**i*(1-p)**(n-i) for i in range(n+1)})
        inverse = Counter({n-i: v for i,v in base.items()})
        gaps.append(tv(base, inverse))
    require(gaps == sorted(gaps) and gaps[0] == F(1,2) and gaps[-1] > F(9,10),
            "repeated readings")
    return count, str(gaps[-1])


def selection():
    # Two independent possible slots. An initial exterior bit predicts
    # one fractional digit of the first slot. The other control uses
    # an independent bit to select the slot with the same probabilities.
    cases = 0
    for j in range(2, 7):
        n = 2**j
        for correlated in (False, True):
            observations = []
            for x in (0, 1):
                p = Counter()
                for v, w, key in product(range(n), range(n), range(2)):
                    s = (v % 2) if correlated else key
                    u = w if s else v
                    z = u + n*(u < x)
                    p[s,z] += 1
                observations.append(p)
            gap = tv(*observations) / (2*n*n)
            require(gap == (F(3,2*n) if correlated else F(1,n)), "selection")
            cases += 1
    return cases


def affine():
    # Scale by |a|^-1 in the target coordinate. Sum weighted densities
    # on exact rational intervals, including the region beyond target.
    count = 0
    for num, den in product(range(1, 13), repeat=2):
        length = F(num, den)
        m = floor(length)
        r = length-m
        law = Counter()
        if m == 0:
            law[(length-1)/2] = F(1)
        else:
            for j in range(m):
                law[F(j)] += F(m-j, m*(m+1))
                law[j+r] += F(j+1, m*(m+1))
        require(sum(law.values()) == 1, "weights")
        cuts = sorted({0,length} | set(law) | {a+1 for a in law})
        total = F(0)
        for a,b in zip(cuts,cuts[1:]):
            density = sum(p for v,p in law.items() if v <= a < v+1)
            total += (b-a)*abs(density - (1/length if 0 <= a < length else 0))
        require(total/2 == r*(1-r)/length, "affine channel")
        count += 1
    return count


def main():
    ternary, repeated = clocks()
    result = {"marked": cost(), "ternary": ternary, "symmetric": 15,
              "selection": selection(), "affine": affine(), "nine_read_TV": repeated}
    require(result["marked"] == 132 and ternary == 243, "case totals")
    print(json.dumps(result, sort_keys=True))


if __name__ == "__main__":
    main()
