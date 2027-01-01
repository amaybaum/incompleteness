"""Exact lower and upper certificates on A's uniform F1 fraction."""
from itertools import product
from fractions import Fraction as F
from functools import lru_cache
from collections import Counter

D=range(8)
def f(a):
    return (a+1)//3

def lower():
    zcount=sum(sum(c)%3==2 for c in product(D,repeat=4))
    patterns=set()
    for s,v in product(range(36),D):
        counts=Counter(((f(s+w)-v)%8)%3 for w in D)
        patterns.add(tuple(counts[i] for i in range(3)))
        assert sum((f(s+w)-v)%8!=0 for w in D)>=5
    def add(a,b):
        return tuple(sum(a[j]*b[(i-j)%3] for j in range(3)) for i in range(3))
    pairs=set(add(a,b) for a,b in product(patterns,repeat=2))
    amin=min(min(add(a,b)) for a,b in product(pairs,repeat=2))
    print('patterns',sorted(patterns),'min-four',amin,'sum-count',zcount)
    # Check scalar implications at the centre for every such sum.
    for z in range(2,29,3):
        c=((z-2)//3)%8
        for x,y,j in product(range(2),repeat=3):
            g,h=3+x,3+y
            a,b=((g+4)%8,h) if not j else (g,(h+4)%8)
            assert (f(z+a+b)-c)%8==(4,2)[(x,y)[j]]
    return F(zcount,8**7)*F(5,8)**12*F(amin,8**4)

@lru_cache(None)
def crossing(port,delta,centre,base,n,roll,want):
    # launch digit at time -1, its signed change, new centre at time 0,
    # sum at low changes, number of ordinary and rollover choices, desired half
    if n+roll==0:
        return int(((f(base+centre)-port-delta)%8>=4)==want)
    if n:
        step=1
        n-=1
    else:
        step=-7
        roll-=1
    l=crossing(port,delta,centre,base,n,roll,want)
    h=crossing(port,delta,centre,base+step,n,roll,want)
    # Probability of the high change multiplied by 8 is in this interval.
    m=delta%3
    assert m in [1,2]
    lo,hi=(2,3) if m==1 else (5,6)
    return max((8-lo)*l+lo*h,(8-hi)*l+hi*h)

@lru_cache(None)
def summary(delta):
    hist=Counter()
    for g in product(D,repeat=5):
        low=[(a+delta//3)%8 for a in g]
        hist[sum(g),sum(low),low.count(7)]+=1
    return hist

@lru_cache(None)
def arm(v,c,delta,other):
    # Return the contribution over 8^5 time-zero assignments
    # times an upper count over 8^5 private time-minus-one assignments.
    assert (v<4)==(delta in [-1,7])
    want=(v<4)
    total=0
    centres={(c+(r+delta+other)//3)%8 for r in range(3)}
    for (s,base,roll),mult in summary(delta).items():
        port=(f(s+c)-v)%8
        if port+delta not in D:
            continue
        upper=max(crossing(port,delta,cc,base,5-roll,roll,want) for cc in centres)
        total+=mult*upper
    assert total<=8**10
    return total

def upper():
    # request pair (4,2) on data 01
    sums=Counter(map(sum,product(D,repeat=4)))
    orig=0
    bound=0
    for a,b,c in product(D,D,D):
        count=sum(n for z,n in sums.items()
                  if (f((a+4)%8+b+z)-c)%8==4 and (f(a+(b+4)%8+z)-c)%8==2)
        if not count:
            continue
        assert a<4<=b
        orig+=count
        possible=sum(arm(a,c,dx,dy)*arm(b,c,dy,dx)
                     for dx,dy in product((-1,7),(1,-7)))
        assert possible<=8**20
        bound+=count*possible
    print('old numerator and new raw numerator',orig,bound)
    assert orig==21846
    return F(bound,8**27)

def check_rounding():
    for delta in (-7,-1,1,7):
        lo=delta//3
        for s in range(36):
            z=[f(s+w+delta)-f(s+w) for w in D]
            assert set(z)=={lo,lo+1}
            assert z.count(lo+1) in ((2,3) if delta%3==1 else (5,6))

def private():
    # Verify the ten private witnesses independently on the smaller torus.
    for side in (8,16):
        units=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
        add=lambda u,v: tuple((a+b)%side for a,b in zip(u,v))
        even=[(a,d,add(a,d)) for a in units[:2] for d in units if add(a,d)!=(0,0,0)]
        assert len(set(i for a,d,i in even))==10
        for a,d,i in even:
            w=add(i,d)
            assert sum(min(j,side-j) for j in w)==3
            assert sum(w in [add(k,t) for t in units] for _,_,k in even)==1

if __name__=='__main__':
    private()
    check_rounding()
    l,u=lower(),upper()
    print('lower',l,float(l))
    print('upper',u,float(u))
    assert F(95,8**63)<l<u<F(21846,8**7)
