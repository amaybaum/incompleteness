"""Reviewer A's common-marginal counterexample, full cubic update."""
from itertools import product
from fractions import Fraction as F

def first(z,x,r,y):
    old={(1,3,0)} if x else set()
    now={(0,3+3*r,0)}
    if z: now.add((0,0,0))
    if y: now.add((-2,0,0))
    counts={}
    for p in now:
        for i,d in product(range(3),(-1,1)):
            site=list(p)
            site[i]+=d
            h=tuple(site)
            counts[h]=counts.get(h,0)+1
    result=old^{p for p,n in counts.items() if (n+1)//3%2}
    return int((-1,0,0) in result)

for name in ['parity','uniform','fixed']:
    rows=[]
    for z,x,r,w in product((0,1),repeat=4):
        if name=='parity' and z==x:continue
        y={'uniform':1-z,'parity':z,'fixed':w}[name]
        out=first(z,x,r,y)
        assert out==z*y
        rows.append([y,out])
    marg,obs=[F(sum(col),len(col)) for col in zip(*rows)]
    assert marg==F(1,2)
    assert obs=={'parity':F(1,2),'uniform':0,'fixed':F(1,4)}[name]
    print(name,'helper',marg,'output',obs)
