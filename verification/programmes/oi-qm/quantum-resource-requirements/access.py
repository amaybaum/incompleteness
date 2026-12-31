"""Exact check of loss and residual-memory controls for matching experiments."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

def basis(q):
    a=1 << ((q.bit_length()-1)//2)
    return sorted(set(range(a))|set(range(0,q,a)))

def signed(i):return 1-2*(i.bit_count()%2)
def memory(d,k):
    q=d//k
    B=basis(q)
    b=len(B)
    hits=0
    # Full sign twirl averages over x and undoes the reported edge parity.
    # In particular a single Fourier mask on Q does NOT suffice pointwise.
    sums=Counter()
    for x in product((1,-1),repeat=d):
        for s in range(1,d):
            h,u=divmod(s,q)
            i=next(i for i in B if i^u in B)
            score=mass=0
            for r,z in product(range(q),repeat=2):
                v=[sum(x[l*q+(a^r)]*signed(a&z) for a in B) for l in range(k)]
                corr=signed(u&z)
                mass+=sum(a*a for a in v)
                # Use ordered orientations. The two terms of an unordered
                # pair implement the two fair orientations summed together.
                for l in range(k):
                    real=x[l*q+(i^r)]*x[(l^h)*q+(i^u^r)]
                    score+=v[l]*v[l^h]*corr*real
            assert mass==d*q*b
            sums[s]+=F(score,mass)
            hits+=1
    assert all(sums[s]==(1<<d)*F(2 if s<q else 1,b) for s in range(1,d))
    print('d,k,b,sign-query pairs',d,k,b,hits)

def exact_4():
    # Maximal classical pre-choice POVM. Choose signed edges of a triangle.
    # Translation r and independent sign tag y specify a positive effect.
    # Each sign mask rephases, each translation moves the assigned edge.
    d=4
    A=[0,1,2]
    for x in product((1,-1),repeat=d):
        for s in range(1,d):
            i=next(i for i in A if i^s in A)
            c=Counter()
            for r in range(d):
                for y in product((1,-1),repeat=d):
                    p=F(sum(x[j^r]*y[j] for j in A)**2,d*len(A)*(1<<d))
                    a,b=sorted((i^r,i^r^s))
                    c[a,b,x[a]*x[b]*y[i]*y[i^s]]+=p
            assert sum(c.values())==1
            assert all(p==F(3+2*sign,12) for (a,b,sign),p in c.items())
    print('classical triangle mass and signed advantage 2/3 pass')

if __name__=='__main__':
    exact_4()
    for d in [2,4,8]:
        for j in range(d.bit_length()):memory(d,1<<j)
