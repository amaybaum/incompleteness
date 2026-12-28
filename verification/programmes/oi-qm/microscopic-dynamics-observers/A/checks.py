"""Independent finite arithmetic checks, CHECKS.md. Run python3 -I -B checks.py."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations_with_replacement as cwr
from math import comb, factorial, prod


def require(ok, *detail):
    if not ok:
        raise RuntimeError(detail)


def weighted_add(*items):
    result = Counter()
    for scalar, poly in items:
        for k, v in poly.items():
            result[k] += scalar * v
    return {k: v for k, v in result.items() if v}


def multiply(left, right):
    result = Counter()
    for x, vx in left.items():
        for y, vy in right.items():
            result[tuple(a+b for a,b in zip(x,y))] += vx*vy
    return {k: v for k, v in result.items() if v}


def one_axis(d, j):
    return {tuple(a*(i==j) for i in range(d)): 1 for a in (-1,1)}


def adjacency(d):
    return weighted_add(*[(1,one_axis(d,j)) for j in range(d)])


def walks(n):
    hist = Counter()
    for steps in cwr(range(6), n):
        s = [steps.count(j) for j in range(6)]
        x = tuple(s[2*j]-s[2*j+1] for j in range(3))
        hist[x] += factorial(n)//prod(factorial(m) for m in s)
    require(sum(hist.values()) == 6**n, "walk counts", n)
    return hist


def impulses():
    A, T, ell, q = 304, 14, 8, 65536
    B = {-1:F(0)}
    a, b, W = {}, {(0,0,0):1}, []
    for n in range(T):
        W.append(walks(n))
        explicit = weighted_add(*[((-9)**j*comb(n-j,j), W[n-2*j])
                                  for j in range(1+n//2)])
        require(b == explicit, "two expansions", n)
        require(sum(b.values()) == (n+1)*3**n, "mass", n)
        require(sum(sum(u*u for u in x)*v for x,v in b.items())
                == 3**n*n*(n+1)*(n+2)//3, "second moment", n)
        require(all((n-sum(x))%2 == 0 for x in b), "parity", n)
        require(b[n,0,0] == 1, "edge", n)
        if n == 2:
            require(b[0,0,0] == -3, "origin cancellation")
        B[n] = F(sum(map(abs,b.values())),3**n)
        a, b = b, weighted_add((1, multiply(adjacency(3), b)),(-9,a))
    def bound(amplitude, t):
        return amplitude*(B[t-1]+B[t-2]) + sum((B[i]/3 for i in range(t-1)),F(0))
    worst, step = max((bound(A,t), t) for t in range(1,T+1))
    require(max(bound(3000,t) for t in range(1,T+1)) >= q//2, "large-box control")
    eta, tau = F(ell*ell,3*A), F(T*(T-1),6*A)
    ok = (worst < q//2 and eta <= F(1,10) and tau <= F(1,10))
    return [f"Scaled absolute impulse sums {tuple(int(B[i]*3**i) for i in range(T))}",
            f"Max bound {worst} at t={step} against {q//2}, ratios {eta} and {tau}",
            f"Sufficient box certificate {ok}"]


def divide(poly, monic):
    poly = poly[:]
    quotient = [0]*(len(poly)-len(monic)+1)
    require(monic[-1] == 1, "monic")
    for i in reversed(range(len(quotient))):
        quotient[i] = c = poly[i+len(monic)-1]
        for j,a in enumerate(monic):
            poly[i+j] -= c*a
    require(not any(poly), "exact division")
    return quotient


def reduce_mod(poly, monic):
    reduced = poly[:]
    D = len(monic)-1
    for i in reversed(range(D,len(poly))):
        c = reduced[i]
        for j,a in enumerate(monic):
            reduced[i-D+j] -= c*a
    return tuple(reduced[:D])


def dispersion():
    cyc, diagonal, special, tested = {}, 0, Counter(), 0
    for n in range(1,49):
        start = [-1]+[0]*(n-1)+[1]
        p = start
        for k in range(1,n):
            if n%k == 0:
                p = divide(p,cyc[k])
        cyc[n] = p
        require(not any(reduce_mod(start,p)), "cyclic roots", n)
        def trace(k):
            row = [0]*n
            row[k%n] += 1
            row[-k%n] += 1
            return reduce_mod(row,p)
        C = [trace(k) for k in range(n//2+1)]
        z = {tuple(3*v for v in r):j for j,r in enumerate(C)}
        require(len(z)==len(C), "distinct cosines", n)
        for i,j,k in cwr(range(len(C)),3):
            tested += 1
            match = z.get(tuple(a+b+c for a,b,c in zip(C[i],C[j],C[k])))
            if i==k:
                require(match == i, "diagonal", n, i)
                diagonal += 1
            elif match is not None:
                special[F(match,n)] += 1
        if n == 4:
            require(z.get(tuple(a+b+c for a,b,c in zip(*C))) == 1, "exception")
    require(set(special)=={F(1,6), F(1,4), F(1,3)}, "exceptional angles", special)
    require(F(2*(-1+1+1),3).denominator > 1, "real non-torsion control")
    return [f"Orders 1..48, unordered spatial triples {tested}, diagonal {diagonal}",
            "Non-diagonal matches by turns "+str({str(k):special[k] for k in sorted(special)})]


def ranks():
    def pullbacks(d, side, t):
        points = list(product(range(side),repeat=d))
        index = {}
        def bit(x,r):
            return 1 << index.setdefault((x,r),len(index))
        from functools import lru_cache
        @lru_cache(None)
        def row(x,r):
            if r <= 0:
                return bit(x,r)
            val = row(x,r-2)
            for e in adjacency(d):
                val ^= row(tuple(a+b for a,b in zip(x,e)),r-1)
            return val
        def rank(offset, lag):
            pivots = {}
            for y,time in (((0,)*d,0), (offset,lag)):
                for x,r in product(points,(time-1,time)):
                    bits = row(tuple(a+b for a,b in zip(x,y)),r)
                    while bits:
                        pivot = bits.bit_length()
                        if pivot not in pivots:
                            pivots[pivot] = bits
                            break
                        bits ^= pivots[pivot]
            return len(pivots)
        return rank
    d, side, t = 2,2,8
    rank = pullbacks(d,side,t)
    require(rank((0,0),1)<16, "overlap control")
    oneD = pullbacks(1,2,t)
    require(oneD((t,),t)<8, "moving d=1 control")
    offsets = [r for r in product(range(1-side-t,t+side), repeat=d)
               if sum(max(0, abs(u)-side+1) for u in r)<=t]
    hist = Counter(rank(r,t) for r in offsets)
    require(set(hist)=={16},"two-box rank", hist)
    return [f"Binary d=2 two 2 by 2 boxes, t=8, rank histogram {dict(hist)}"]


def slab():
    for d in (2,3,4):
        A = adjacency(d)
        H = {(0,)*d:1}
        D = weighted_add((1,one_axis(d,0)),(-1,one_axis(d,1)))
        Q = multiply(multiply(D,A), weighted_add((1,multiply(A,A)),(-d*d,H)))
        require(sum(Q.values()) == 0, "constant control")
        require({x:v for x,v in Q.items() if abs(x[0])>=4}
                == {(4,)+(0,)*(d-1):1,(-4,)+(0,)*(d-1):1}, "slab extreme")
        probe = sum(v*F(2)**x[0] for x,v in Q.items())
        a = F(4*d+1,2)
        require(probe == (a*(a*a-d*d))/2 != 0, "response")
    # d = 3, k=(0,pi,pi/2), omega=pi/2, real integer field.
    f = lambda x,y,z,t: (1,0,-1,0)[(2*y+z+t)%4]
    obs = [sum(f(*e,0) for e in one_axis(3,j)) for j in range(3)]
    require(obs==[2,-2,0], "exceptional failure of axis equality")
    for y,z,t in product(range(4),repeat=3):
        require(sum(f(u,y+v,z+w,t) for u,v,w in adjacency(3))
                == 3*(f(0,y,z,t-1)+f(0,y,z,t+1)), "exceptional wave")
    return ["Slab polynomials d=2,3,4 and exact exceptional mode pass"]


if __name__ == '__main__':
    rows = impulses()+dispersion()+ranks()+slab()
    print("All finite controls passed")
    print(*rows,sep="\n")
