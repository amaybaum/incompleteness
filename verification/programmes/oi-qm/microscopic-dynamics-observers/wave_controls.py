"""Independent local checks of the comments in REVIEW.md, using exact arithmetic."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import ceil, isqrt


def wrap_boundary():
    for q in (16, 65536):
        h = q // 2
        y = [-3*q//8, 3*q//8]
        for _ in range(8):
            nxt = ((6*(y[-1]+h)+1)//3 - (y[-2]+h)) % q - h
            y.append(nxt)
        assert all(abs(v) < h for v in y)
        assert y[0:2] == y[4:6] == y[8:10]
        assert 2*y[1]-y[0] == y[2]+q
        print("Representative-only no-wrap control",q,y[:4],"integer extrapolation",2*y[1]-y[0])


def integer_window():
    # Compute scaled impulse coefficients on one octant modulo coordinate permutations.
    old = {}
    current = {(0,0,0):1}
    def fold(x):
        return tuple(sorted(map(abs,x)))
    def adjacent(x):
        for i in range(3):
            for s in (-1,1):
                yield fold(x[:i]+(x[i]+s,)+x[i+1:])
    def population(x):
        a,b,c = x
        perms = 1 if a==c else (3 if a==b or b==c else 6)
        return perms * (1 << sum(z!=0 for z in x))
    norms = [Q(0)]
    for n in range(14):
        norms.append(Q(sum(population(x)*abs(c) for x,c in current.items()),3**n))
        assert sum(population(x)*c for x,c in current.items()) == 3**n*(n+1)
        candidates = {z for x in current for z in adjacent(x)} | set(old)
        nxt = {x:sum(current.get(y,0) for y in adjacent(x))-9*old.get(x,0) for x in candidates}
        old,current = current,nxt
    ceilings = list(map(ceil,norms[1:]))
    assert sum(ceilings[:-1]) == 156
    assert max(a+b for a,b in zip(ceilings,ceilings[1:])) == 54
    print("Rounded-up impulse masses",ceilings)
    for a in (304,560,3000):
        peak,t = max((a*(norms[t]+norms[t-1])+sum(norms[:t])/3,t) for t in range(1,15))
        print("Unwrapped mass bound",a,"peak",peak,"tick",t)
        assert (peak<32768) == (a<3000)
        if a==304:
            assert peak == Q(2848477975,177147)


def derivative_check(R,p):
    # Discard independent odd coordinates, then enumerate the actual derivative values.
    I = list(range(-(R+1)//2*2, R+1, 2))
    I = [i for i in I if i >= -R-1]
    assert len(I) == R+1
    bins = defaultdict(lambda:[Q(0), Q(0)])
    for b in product((0,1),repeat=len(I)):
        w = sum(b)
        obs = tuple(sum(b[j:j+4])%2 for j in range(len(I)-3))
        bins[obs][b[I.index(0)]] += p**w*(1-p)**(len(I)-w)
    return sum(min(y) for y in bins.values())


def first_improvement():
    rates = [Q(i,48) for i in range(1,48)] + [Q(257,1000),Q(258,1000)]
    for p in rates:
        b = min(p,1-p)
        s = 1-2*b
        c = b*b+(1-b)**2
        pred = [b]*6+[b-max(Q(0),s*(s*s-c**3))/2,b-b*(1-b)*s**3]
        assert pred == [derivative_check(r,p) for r in range(8)]
        if p in (Q(1,4), Q(1,3)):
            print("Derivative bit error R=0..7",str(p),list(map(str,pred)))
    print("Small-radius error formulas passed",len(rates)*8,"exact cases")


def periodic_response():
    # Laurent identity in X,T with T^12=1. P=(C-X-X^-1).
    lhs = Counter({(12,0):1,(0,0):-1})
    for r in range(1,12):
        for t in range(r-11,12-r,2):
            for dx,dt,w in ((0,1,1),(0,-1,1),(1,0,-1),(-1,0,-1)):
                lhs[r+dx,(t+dt)%12] += w
    rhs = Counter({(t%2,t):(2 if t%2 else -2) for t in range(12)})
    assert lhs == rhs
    print("Periodic remainder recurrence passed in Z[X^+-1, T]/(T^12-1)")


def irrational_example():
    def floor_root(n):
        return isqrt(2*n*n) if n>=0 else -1-isqrt(2*n*n)
    def y(t,x,z):
        return -sum(i*j*floor_root(t+i*x+j*z) for i,j in product((-1,1),repeat=2))
    values=set()
    for t,x,z in product(range(-5,6),repeat=3):
        values.add(y(t,x,z))
        assert 2*(y(t-1,x,z)+y(t+1,x,z)) == y(t,x+1,z)+y(t,x-1,z)+y(t,x,z+1)+y(t,x,z-1)
    assert values == {-1,0,1}
    print("Irrational profile example values",sorted(values),"on 11^3 centers")


def remote_scale():
    # d=2. Infinite orthonormal translates and tensor product C^2 weights.
    for n in (4,8,16,32,64,128):
        def w(a):
            return max(0,n*n-a*a)**3
        k = [sum(w(a)*w(a+l) for a in range(-n,n+1)) for l in range(3)]
        ratio = Q(3,2)*(2+2*Q(k[2],k[0])-4*Q(k[1],k[0])**2)
        scaled = n**4*ratio
        assert 1 < scaled < 100
        print("REMOTE tensor weight n",n,"n^4 relative squared defect",format(float(scaled),'.8f'))


def geometry():
    # Separate coordinate and oblique cuts. Z^3, two initial slots.
    # A half-space with sum(x)>1 cannot contain profile index zero here.
    for t in (0,-1):
        for v in product(range(-4,5),repeat=3):
            if sum(v)>1:
                assert t+sum(v)>0
        for a in range(3):
            for r in (-41,41):
                v=[0,0,0]
                v[a]=r
                v[(a+1)%3]=-r-t
                assert t+sum(v)==0
    # Complete even planes alone do not determine an exact slice in d=2.
    def Y(t,x,y):
        return (0,1,0,-1)[x%4]*(1,0,-1,0)[(t+y)%4]
    for t,x,y in product(range(4),repeat=3):
        assert 2*(Y(t+1,x,y)+Y(t-1,x,y)) == (
            Y(t,x+1,y)+Y(t,x-1,y)+Y(t,x,y+1)+Y(t,x,y-1))
        assert x%2 or not Y(t,x,y)
    assert Y(0,1,0)==1
    print("Geometry controls: axial versus oblique cuts and 64 periodic stencil values")


if __name__ == '__main__':
    geometry()
    wrap_boundary()
    integer_window()
    first_improvement()
    periodic_response()
    irrational_example()
    remote_scale()
