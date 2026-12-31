#!/usr/bin/env python3
"""Verify the probability flow without using a conditional formula for path mass.
Numerators before step t have denominator 257 m^t. Once an observed prefix
differs from A there is no special hazard at any later time.
"""
from fractions import Fraction as F
from splice_verify import actual,N
m=6400000
a=actual({104:49,217:16})
b=actual({434:43,547:15,666:52})
s=331
D=[j for j in range(s) if a[j]!=b[j]]
paths=[b]+[actual({104:49,217:16},t) for t in D[1:]]
mass=[1]+[2]*(len(paths)-1)
checked=0
for t in range(s):
    truth=[x[t] for x in paths]
    if t in D[1:]:
        j=D.index(t)
        assert [i for i,x in enumerate(truth) if x==b[t]]==[0,j]
        # Use actual current prefix masses to compute the balancing adjustment.
        flipped=mass.copy()
        flipped[0]=m*mass[0]
        flipped[j]=mass[j]-(m-1)*mass[0]
        assert 0<=flipped[j]<=m*mass[j]
        assert F(flipped[j],m*mass[j])==F(1,m)*(1-F(m,m-1)**(j-1)/2)
    else:
        flipped=mass.copy()
    for x in [0,1]:
        n=sum(w for w,z in zip(mass,truth) if z==x)
        f=sum(w for w,z in zip(flipped,truth) if z==x)
        if n:
            checked+=1
            assert n==f
    mass=[m*w-f if z==a[t] else f for w,f,z in zip(mass,flipped,truth)]
    assert min(mass)>=0
prefix=F(mass[0],257*m**s)
target=prefix*F(m-1,m)**(N-s)
assert target==F(1,257*m)*F(m-1,m)**(N-len(D))
assert len(set(a[:D[0]]))==2
print("positive triggered-prefix (time, current true bit) groups checked",checked)
print("true paths",len(paths),"probability supplied to fixed rejected record",float(target))
