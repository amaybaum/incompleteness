"""#2092. Exact finite comparisons of conditional ambiguity and simulation."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
import json


def gaps(f, g, eps):
    # C is the convex hull of these nine signed differences. The clipped
    # optimum occurs at a vertex or a crossing of a pair with a vertical side.
    d = set((f[i]-f[j], g[i]-g[j]) for i,j in product(range(3), repeat=2))
    primal = max(y for x,y in d if abs(x) <= eps)
    for (x,y), (u,v) in combinations(d,2):
        if x != u:
            for edge in (-eps,eps):
                h = (edge-x)/(u-x)
                if 0 <= h <= 1:
                    primal = max(primal, y+h*(v-y))
    # Independently minimize the piecewise linear objective. Breakpoints
    # are at zero or a tie between two residuals.
    knots = {F(0)}
    for i,j in combinations(range(3),2):
        knots.add((g[i]-g[j])/(f[i]-f[j]))
    def obj(b):
        r = [v-b*u for u,v in zip(f,g)]
        return max(r)-min(r)+abs(b)*eps
    assert primal == min(map(obj,knots))
    return primal


def passage(p, length):
    # Solve difference equations by shooting from position zero. Each
    # solution is expressed as a constant plus a coefficient times value(1).
    u = 1-p
    def solve(reward, boundary):
        a,b,c,d = F(0),F(0),F(0),F(1)
        for _ in range(1,length):
            a,b,c,d = c,d,(c-reward-p*a)/u,(d-p*b)/u
        return (boundary-c)/d
    hit = u*solve(0,1)
    steps = 1+u*solve(1,0)
    assert hit == u/sum((p/u)**j for j in range(length))
    assert 0 <= hit/2-(F(1,2)-p) <= F(1,4*length)
    assert steps <= length
    if p==F(1,2):
        assert steps==F(length+1,2)
        assert hit/2==F(1,4*length)


def hard(p,n):
    w = [comb(n,k)*p**k*(1-p)**(n-k) for k in range(n+1)]
    h = sum(q*max(0,F(1,2)-F(k,n)) for k,q in enumerate(w))
    bias = h-(F(1,2)-p)
    assert sum(w)==1 and bias>=0 and bias**2 <= F(1,16*n)
    a = F(1,2)-p
    p2 = F(1,2)-2*a/(1+4*a*a)
    for k,v in enumerate(w):
        fair = F(comb(n,k),2**n)
        test = comb(n,k)*p2**k*(1-p2)**(n-k)
        assert v*v == fair*test*(1+4*a*a)**n


def main():
    vals = tuple(F(i,4) for i in range(5))
    lp = bank = 0
    for b in vals[1:4]:
        for g in product(vals,repeat=3):
            previous=F(0)
            for eps in (F(0),F(1,10),F(1,4),F(1,2),F(1)):
                new = gaps((F(0),b,F(1)),g,eps)
                assert previous <= new <= max(g)-min(g)
                previous = new
                lp+=1
    for p,n in product((F(i,32) for i in range(17)), range(1,33)):
        passage(p,n)
        hard(p,n)
        bank+=1
    print(json.dumps(dict(passed=True,primal_dual=lp,walks=bank,hard_caps=bank),
                     sort_keys=True))


if __name__=="__main__":
    main()
