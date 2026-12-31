"""Controls on the two-plane proof. No randomness. Standard library."""
from itertools import product
from collections import Counter
from functools import cache
from math import sin, cos, pi
import json


def step(p,l,r):
    # In Z/4 the dependence on either neighbor is a permutation, with
    # a mixed term. Four is small enough to retain every central history.
    return (l+r+2*l*r-p) % 4


def permutive():
    for n in range(4):
        assert sorted(step(0,a,n) for a in range(4)) == list(range(4))
    assert (step(0,1,1)-step(0,1,0)-step(0,0,1))%4 != 0
    for q in [2,4]:
        # Use multiplicities with irrelevant outer variables summed out.
        ctr=Counter()
        steps = 4 if q==2 else 2
        for v in product(range(q), repeat=4*steps+2):
            L=v[:2*steps]
            x=v[2*steps:]
            centers=L[steps-1:steps+1]+x[steps:steps+2]
            for j in range(steps):
                out=tuple(step(p,a,b)%q for p,a,b in zip(L,x,x[2:]))
                L,x=x[2:-2],out
                i=len(x)//2
                centers+=x[i-1:i+1]
            ctr[centers]+=1
        assert len(ctr)==q**(2*(steps+2)) and len(set(ctr.values()))==1
        yield q,steps,len(ctr),max(ctr.values())


def basis(rows):
    piv={}
    for v in rows:
        while v:
            bit=v.bit_length()
            if bit not in piv:
                piv[bit]=v
                break
            v^=piv[bit]
    return list(piv.values())


@cache
def site(x,y,t):
    if t in (0,-1):
        assert -24<x<24 and -24<y<24
        return 1 << (2*((x+24)*49+(y+24))+t+1)
    return (site(x-1,y,t-1)^site(x+1,y,t-1)^site(x,y-1,t-1)
            ^site(x,y+1,t-1)^site(x,y,t-2))


def block(x,y,r,t):
    return [site(x+i,y+j,t-s) for i in range(-r,r+1)
            for j in range(-r,r+1) if abs(i)+abs(j)<=r for s in (0,1)]


def motion():
    counts=[0,0,0]
    for r,s in product(range(3),repeat=2):
        a=block(0,0,r,0)
        for t in range(1,9):
            m=t+r+s
            for x,y in product(range(-m,m+1),repeat=2):
                if abs(x)+abs(y)>m: continue
                b=block(x,y,s,t)
                common=len(a)+len(b)-len(basis(a+b))
                counts[0]+=1
                if t>r+s+1:
                    assert common==0
                    counts[1]+=1
                if x==y==0 and t==r+s+1:
                    assert common>0
                    counts[2]+=1
    return counts


def overlap():
    # Use a single spatial dimension and independent central time rows,
    # grow outward, then compare ranks of *complete* slab records.
    @cache
    def x(i,t):
        if i in (0,1):
            assert -48<t<48
            return 1 << (2*(t+48)+i)
        j=i+1 if i<0 else i-1
        return x(j,t+1)^x(j,t-1)^x(2*j-i,t)
    def slab(a,b,times):
        return basis(x(i,t) for i in range(-a,2+b) for t in times)
    tests=0
    for w in range(2,16):
        a,b=(w-1)//2,(w-2)//2
        past=slab(a,b,range(-12,1))
        for h in range(1,19):
            fut=slab(a,b,range(h,h+13))
            intersection=len(past)+len(fut)-len(basis(past+fut))
            assert intersection==max(0,2*a+1-h)+max(0,2*b+1-h)
            tests+=1
    return tests


def drift():
    gap=0.
    for r in range(30):
        c=[0]+[sin(pi*j/(2*r+3)) for j in range(1,2*r+3)]+[0]
        g=sum((u-v)**2 for u,v in zip(c,c[1:]))/sum(u*u for u in c)
        gap=max(gap,abs(g-2*(1-cos(pi/(2*r+3)))))
    assert gap<1e-13
    return 30


if __name__=='__main__':
    print(json.dumps(dict(central=list(permutive()),joint_rank=motion(),
                          intersections=overlap(),sine_numerical=drift()),sort_keys=True))
