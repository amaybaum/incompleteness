"""Independent small controls for the sharp envelope. Pure integer and rational arithmetic."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from itertools import product


def finite(t):
    # t = L+1, hazard d*, correct intact u^2 and wrong intact v^2.
    d = (t - 1) / (t * (t + 1))
    u2, v2 = t / (t + 1), 1 / (t * (t + 1))
    cross = 2 / (t + 1)
    assert cross**2 == 4*u2*v2 and 1-cross == t*d
    assert u2 + v2 + d == 1 and d + v2 == 1/(1+t)
    return d, u2, v2


def dp(catalog, steps):
    """Minimize unconditional errors plus damage, including adaptive stopping."""
    @lru_cache(None)
    def risk(x, y, left):
        best = min(x, y)
        if left:
            for h, u, v in catalog:
                test = (x+y)*h + risk(x*u, y*v, left-1) + risk(x*v, y*u, left-1)
                best = min(best, test)
        return best
    return risk(F(1, 2), F(1, 2), steps), risk.cache_info().currsize


ts = sorted({1 + F(i, j) for i, j in product(range(1, 31), repeat=2)})
for t in ts:
    finite(t)
print("sharp one-step witnesses, distinct rational t", len(ts))
for t in [F(3, 2), F(2), F(3)]:
    costs = [1+(t-1)*F(j, 3) for j in range(1, 4)]
    catalog = [finite(a) for a in costs] + [(F(1), F(0), F(0))]
    score, nodes = dp(catalog, 5)
    assert score == 1/(1+t)
    print("all deterministic decision trees via DP, t", t, "depth 5 loss", score, "states", nodes)

# Micro check. A noisy comparator and k independent thresholds use the same drive r/m.
# Count threshold strings by products. A base die has m values. A symmetric fast
# comparator has 2m values of which m+r give a correct readout.
cases = 0
for m in [2**b for b in range(1, 10)]:
    for r in range(m+1):
        s = F(r, m)
        for k in range(1, 4):
            h = s**k
            u = (1-h)*F(m+r, 2*m)
            v = (1-h)*F(m-r, 2*m)
            assert h+u+v == 1
            if k <= 2:
                assert 4*u*v >= max(F(0), 1-F(3, 2)*h)**2
            cases += 1
print("dyadic k=1,2,3 rows (not all drives)", cases)
for m in [2, 4, 8, 16, 32, 64]:
    s = F(1, m)
    # k=3 adversary. Disjoint groups of m² probes repeated floor(sqrt(m)) times.
    # Conditional variance bound for majority plus a union bound on damage.
    groups = int(m**0.5)
    n = m*m*groups
    cap = F(1, groups) + F(groups, m)
    print("k=3 m", m, "contacts", n, "elementary loss upper bound", min(1, cap))
# Additional exact majority check for one setting. Favor the controller on damage.
m, n = 8, 129
pc, stay = F(m+1, 2*m), 1-F(1, m**3)
wrong = sum(comb(n, j)*pc**j*(1-pc)**(n-j) for j in range((n+1)//2))
loss = 1-stay**n+stay**n*wrong
assert loss < F(2, 5)
print("k=3 m=8 n=129 exact loss between millionths", int(loss*10**6), int(loss*10**6)+1)
