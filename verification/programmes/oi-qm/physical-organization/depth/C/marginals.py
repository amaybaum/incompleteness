"""Uniform acquired stock, exact integer marginalization. No numerical integration."""
from collections import Counter
from itertools import product
from fractions import Fraction as F
from functools import lru_cache

Q=range(8)
f=lambda n:(n+1)//3

def summass(k):
    return Counter(map(sum,product(Q,repeat=k)))

def show(name,p,valid):
    n=sum(p.values())
    for a in Q:
        assert sum(p[a,b] for b in Q)==sum(p[b,a] for b in Q)==n//8
        print(name,'row',a,*(p[a,b] for b in Q))
    v={pair:p[pair] for pair in product(valid,repeat=2)}
    assert all(p[a,b]==p[b,a] for a,b in product(Q,repeat=2))
    beta=F(sum(v.values()),n)
    print(name,'N',n,'joint',v,'beta',beta,float(beta),'min-valid-pair',F(min(v.values()),n))
    print('one-shot profile arguments',beta/4,(1-beta)/4)
    return v

def a_law():
    # Previous centre independent. First average over four neutral neighbours.
    freq=summass(4)
    p=Counter()
    for g,h,prev in product(Q,repeat=3):
        for s,m in freq.items():
            ans0=(f((g+4)%8+h+s)-prev)%8
            ans1=(f(g+(h+4)%8+s)-prev)%8
            p[ans0,ans1]+=m
    assert sum(p.values())==8**7
    return p

def convolve(t,u):
    v=Counter()
    for (i,j),a in t.items():
        for (k,l),b in u.items():
            v[i+k,j+l]+=a*b
    return v

@lru_cache(None)
def neighbour_delta(delta):
    # Current under request 1 is uniform via its independent previous digit.
    return Counter(((v+delta)%8,v) for v in Q)

@lru_cache(None)
def sums(u,v,w):
    # Six neighbours of output at next time. Three have zero delta.
    p=Counter({(s,s):m for s,m in summass(3).items()})
    for d in u,v,w:
        p=convolve(p,neighbour_delta(d))
    return p

private=summass(3)

@lru_cache(None)
def differences(s0,s1):
    c=Counter()
    for d,m in private.items():
        c[f(s0+d)-f(s1+d)]+=m
    return c

def w_law():
    # g=(-1,0,-1) h=(0,-1,-1). o=origin. d=(-1,-1,0).
    # u=(-1,0,0) v=(0,-1,0) w=(0,0,-1) have three private inputs each.
    mixed=Counter()
    for o,d,g,h in product(Q,repeat=4):
        u=differences(o+d+(g+1)%8,o+d+g)
        v=differences(o+d+h,o+d+(h+1)%8)
        w=differences(o+(g+1)%8+h,o+g+(h+1)%8)
        for i,j,k in product(u,v,w):
            mixed[o,i,j,k]+=u[i]*v[j]*w[k]
    assert sum(mixed.values())==8**13
    out=Counter()
    for (o,i,j,k),m in mixed.items():
        for (s,t),a in sums(i,j,k).items():
            out[(f(s)-o)%8,(f(t)-o)%8]+=a*m
    assert sum(out.values())==8**19
    return out

if __name__=='__main__':
    a=show('A',a_law(),(4,2))
    assert a[4,2]==21846
    show('W',w_law(),(3,4))
