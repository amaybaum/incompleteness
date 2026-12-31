"""Exact uniform two-site joint counts via the two intermediate slices.
No random draws. Counts use integer weights and arbitrary precision.
"""
from collections import Counter
from itertools import product
from fractions import Fraction as F
from math import ceil

X=(1,0,0)
Y=(0,1,0)
O=(0,0,0)
R=(1,1,0)
def ns(v):
    return {tuple(x + (i == j)*k for j,x in enumerate(v))
            for i in range(3) for k in [-1,1]}
assert ns(O)&ns(R)=={X,Y} and ns(X)&ns(Y)=={O,R}

def diagonal(q,law):
    # X_v is slice 1 and Y_v is slice 2. Each of the four sums below
    # uses four private inputs. At the receiver the private values at
    # slice 3 have fresh uniform masks on slice 1.
    F4=Counter(map(sum,product(range(q),repeat=4)))
    f=lambda s: ((s+1)//3 if law=='N1' else s)%q
    joint=[[0]*q for _ in range(q)]
    for y0,yr,xx,xy in product(range(q),repeat=4):
        old=Counter()
        new=Counter()
        for s,n in F4.items():
            old[(f(s+xx+xy)-y0)%q]+=n
        for (sx,m),(sy,n) in product(F4.items(),repeat=2):
            zx=(f(sx+y0+yr)-xx)%q
            zy=(f(sy+y0+yr)-xy)%q
            for s,r in F4.items():
                new[(f(s+zx+zy)-yr)%q]+=m*n*r
        for a,b in product(range(q),repeat=2):
            joint[a][b]+=old[a]*new[b]
    assert all(sum(row)==q**19 for row in joint)
    assert all(sum(col)==q**19 for col in zip(*joint))
    return joint

def channel(D):
    return [[F(n,sum(row)) for n in row] for row in D]

def pair(q,C,p):
    # Unif(a, a+p), including the even/odd binary control.
    out=Counter()
    for a,r,s in product(range(q),repeat=3):
        out[r,s]+=C[a][r]*C[(a+p)%q][s]/q
    assert sum(out.values())==1
    return out

def companion(A,B,q):
    j=Counter()
    for (a,b),p in A.items():
        for (c,d),s in B.items():
            j[(a+c)%q,(b+d)%q]+=p*s
    return j

def eq(P): return sum(w for (a,b),w in P.items() if a==b)

def test(q,law):
    D=diagonal(q,law)
    C=channel(D)
    print(q,law,'counts out of',q**20,D)
    print('conditional channel',C)
    P,Q=(pair(q,C,p) for p in (0,1))
    A,B=(companion(s,P,q) for s in (P,Q))
    U={i:F(1,q*q) for i in product(range(q),repeat=2)}
    assert companion(P,U,q)==companion(Q,U,q)
    print('external equality pair, one even companion',eq(P),eq(Q),eq(A),eq(B))
    if law=='L':
        assert P==Q==A==B==U
    if q==2 and law=='N1':
        values=list(product((0,1),repeat=6))
        sign=lambda w: (-1)**((sum(w)+1)//3)
        c0=F(sum(map(sign,values)),64)
        c2=F(sum(sign(w)*(-1)**sum(w[:2]) for w in values),64)
        d=2*c0*c2**3
        assert d==F(-243,32768)==2*C[0][0]-1
        assert eq(P)-eq(Q)==d**2 and eq(A)-eq(B)==d**4
        print('c0,c2,lag correlation',c0,c2,d)
        for gap in [abs(d),d**2,d**4]:
            print('gap, decimal, n Chebyshev 5 percent',gap,float(gap),ceil(20/gap**2))
    return C
if __name__=='__main__':
    for q in (2,3):
        for law in ('L','N1'):
            test(q,law)
