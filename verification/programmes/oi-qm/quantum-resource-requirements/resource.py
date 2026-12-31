"""Independent finite checks. Epsilon here counts TV, information units are nats."""
from itertools import combinations, product
from math import log, log1p, exp, sqrt, ceil, comb

def f(u):
    return (u-log1p(u))/2

def binary(p):
    return -sum(z*log(z) for z in [p,1-p] if z)

def lower(m, v, choice=0, rect=False):
    if v<=0: return 0.
    u=v*sqrt(2*m)
    if not rect:u*=exp(-(choice+binary(v))/(2*v))
    return f(u)/log(2)

def exact(d):
    for r in range(d):
        if comb(r+1,2)<d-1: continue
        # Full XOR coverage forces a spanning set. Translate a basis
        # element to zero and use an invertible binary transformation
        # sending some n independent nonzero vectors to the unit vectors.
        units=tuple(1<<i for i in range(d.bit_length()-1))
        for C in combinations(sorted(set(range(1,d))-set(units)),r-len(units)):
            B=(0,)+units+C
            if len({x^y for x in B for y in B})==d:
                return B

def audit():
    for d,goal in [(2,1),(4,2),(8,4),(16,5),(32,9)]:
        B=exact(d)
        assert len(B)==goal+1
        for s in range(1,d):
            x=next(x for x in B if x^s in B)
            pairs=[tuple(sorted([x^t,x^s^t])) for t in range(d)]
            assert len(set(pairs))==d//2
            assert all(pairs.count(pair)==2 for pair in pairs)
        print('basis',d,len(B)-1,B)
    # Enumerate all nonempty message classes on four independent sign bits
    # and all choice distributions with denominator 4, including point masses.
    d=4
    laws=[(tuple(z/4 for z in a),sum((z/4)*log(3*z/4) for z in a if z))
          for a in product(range(5),repeat=3) if sum(a)==4]
    laws.append(((1/3,)*3,0.))
    count=0
    near=(float('inf'),None)
    for mask in range(1,1<<16):
        xs=[k for k in range(16) if mask>>k&1]
        mu=[max(abs(sum(1-2*(((x>>i)^(x>>(i^s)))&1) for x in xs))
                  for i in range(d))/len(xs) for s in range(1,d)]
        cost=log(16/len(xs))
        assert f(sqrt(2*sum(z*z for z in mu)))<=cost+1e-12
        for q,leak in laws:
            p=sum(z*y for z,y in zip(q,mu))
            if p:
                info=p*log(3)+2*p*log(p/sqrt(sum(z*z for z in mu)))-binary(p)
                assert info<=leak+1e-12
                assert lower(3,p,leak)*log(2)<=cost+1e-12
                if cost and not leak:near=min(near,(cost/ f(sqrt(6)*p),mask))
            count+=1
    assert count==65535*16 and near[1]
    print('posterior pairs',count,'nearest nonzero uniform ratio and mask',near)
    for n in [10,20,30,40,60]:
        v=.98
        m=(1<<n)-1
        print('n, exact rank floor, one-way 1% TV bits, feedback 2 bits information, 5% erasure one-way bits',n,ceil((sqrt(8*m+1)-1)/2),round(lower(m,v,rect=True),3),round(lower(m,v,2*log(2)),3),round(lower(m,.95,rect=True),3))
if __name__=='__main__':
    audit()
