"""Bounded deterministic checks of the finite maps, with integer masses."""
from itertools import product
from math import prod
from collections import Counter
import json


def check(condition, name):
    if not condition:
        raise ValueError(name)


def tv_units(left, right):
    check(sum(left.values()) == sum(right.values()), "unequal totals")
    return sum((left - right).values())


def midpoint():
    # Scale positions by 4M and mixture weights by four.
    cases = 0
    for m in range(1, 17):
        n = 4*m
        centers = [4*j + 2 for j in range(m)]
        channels = [Counter(range(c, c+n)) for c in centers]
        worst = 0
        for i in range(n+1):
            t = min(4*m - 4, max(0, i-2))
            j, frac = divmod(t, 4)
            mix = sum([channels[j]]*(4-frac) + [channels[min(j+1, m-1)]]*frac,
                      Counter())
            gap = tv_units(mix, Counter({b: 4 for b in range(i, i+n)}))
            expected = max(4*abs(t+2-i), 2*frac*(4-frac))
            check(gap == expected, "finite approximation")
            worst = max(worst, gap)
            cases += 1
        check(worst == 8, "attainment at the endpoints")
    return cases


def envelopes():
    # Every subset of a 12-cut grid. Its consecutive changes are
    # the disjoint leaving and entering strips. Test the gap encoder.
    cases = 0
    n = 12
    for mask in range(1, 2**(n+1)):
        labels = [j for j in range(n+1) if mask >> j & 1]
        gaps = sorted(set([0, n] + labels))
        prior, previous = None, None
        for x in labels:
            p = Counter()
            y = Counter()
            for a, b in zip(gaps, gaps[1:]):
                shift = n if b <= x else 0
                p[a, shift] += b-a
                y.update(range(a+shift, b+shift))
            check(y == Counter(range(x, x+n)), "gap decoder")
            if prior is not None:
                check(tv_units(p, prior) == x-previous, "gap metric")
            prior, previous = p, x
            cases += 1
    return cases


def stopped(plan, weights, n):
    # Root always requests. After each ternary symbol one of nine
    # decisions either stops or chooses a 3-bit second-stage action.
    hist = Counter()
    for path in product(range(3), repeat=3):
        a, b, _ = path
        rule = plan[a]
        k = 1 if not rule else 2 + (((rule-1) >> b) & 1)
        hist[path[:k]] += prod(weights[c] for c in path)
    check(sum(hist.values()) == n**3, "stopped law")
    return hist


def draws():
    cases = 0
    trap = 0
    for n, step in [(2, 1), (3, 1), (3, 2), (4, 1), (8, 7)]:
        q, scale = n-step, n**3
        for plan in product(range(9), repeat=3):
            x = stopped(plan, (step, q, 0), n)
            y = stopped(plan, (0, q, step), n)
            gap = tv_units(x, y)
            escape = sum(w for path, w in x.items() if 0 in path)
            common = (1,)*next((len(p) for p in x if all(c == 1 for c in p)))
            check(gap == escape ==
                  scale - q**len(common)*n**(3-len(common)), "escape")
            stop = sum(w*(p.index(0)+1 if 0 in p else len(p)) for p, w in x.items())
            check(n*gap == step*stop, "predictable draws")
            for m in range(1, 4):
                tail = sum(w for p, w in x.items() if len(p) >= m)
                capped = sum(w*min(len(p), m) for p, w in x.items())
                check((n**m-q**m)*tail <= n**m*gap, "count tail")
                check(step*capped <= (n+(m-1)*step)*gap, "capped lower")
                check(gap*(n**m-q**m) <= step*capped*n**(m-1), "capped upper")
            if n == 2 and plan == (0, 1, 1):
                wrong = sum(w*(scale-q**len(p)*n**(3-len(p))) for p, w in x.items())
                check(gap == 6 and wrong == 5*scale, "adaptive negative control")
                trap += 1
            cases += 1
    check(trap == 1, "trap missing")
    return cases


if __name__ == "__main__":
    results = {"midpoint": midpoint(), "gaps": envelopes(), "policies": draws()}
    check(results == {"midpoint": 560, "gaps": 53248, "policies": 3645}, "coverage")
    print(json.dumps(results, sort_keys=True))
