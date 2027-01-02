"""Exact grid identities, support, sorted threshold and entropy controls."""
from itertools import product,combinations_with_replacement
from collections import Counter
from math import log2,sqrt
from fractions import Fraction as F
def H(w):return -sum(x*log2(float(x)) for x in w if x)
def price(r):
    a,b,c=sorted(r,reverse=True)
    t=max(c,a*b)
    w=((1+a+b+t)/4,(1+a-b-t)/4,(1-a+b-t)/4,(1-a-b+t)/4)
    assert sum(w)==1 and min(w)>=0
    assert all(w[0]*w[i]>=w[i%3+1]*w[(i+1)%3+1] for i in (1,2,3))
    if t>c:assert w[0]*w[3]==w[1]*w[2]
    assert tuple(2*(w[0]+w[j])-1 for j in (1,2,3))==(a,b,t)
    assert 4*sum(x*x for x in w)==1+a*a+b*b+t*t
    p=(1+sqrt(3*float(a*a+b*b+c*c)))/4
    assert H(w)<=H([p]+[(1-p)/3]*3)+1e-12
    return 2-H(w)
def controls():
    grid=list(combinations_with_replacement([F(k,20) for k in range(21)],3))
    for r in grid:price(r)
    print("sorted thresholds",len(grid))
    # All consistent and inconsistent hit distributions at denominators 1..20
    seen=0
    for d in range(1,21):
        for i in range(d+1):
            for j in range(d+1-i):
                for k in range(d+1-i-j):
                    w=[F(x,d) for x in [i,j,k,d-i-j-k]]
                    for sign in [-1,1]:
                        bias=[max(F(0),sign*(2*(w[0]+v)-1)) for v in w[1:]]
                        assert price(bias)<=2-H(w)+1e-12
                        seen+=1
    print("four-pattern laws",seen)
    for b in [F(0),F(49,100),F(1,2),F(1)]:
        print("two 85% requirements, parity bias",str(b),round(price([F(7,10),F(7,10),b]),9))
    p=(1+sqrt(3))/4
    print("sphere threshold",round(2-H([p]+[(1-p)/3]*3),9))
    print("three binary TV",round((24-sqrt(282))/60,9))
    # Every rounded low-bit fibre and each label.
    checks=0
    for a,b,x,y in product(range(2),repeat=4):
        vals=Counter()
        for u,v in product(range(4),repeat=2):
            l=(2*u+a+1-x)%8
            r=(2*v+b+1-y)%8
            assert (1-l%2,1-r%2)==(x^a,y^b)
            vals[(l//2,r//2)]+=1
            checks+=1
        assert len(vals)==16 and max(vals.values())==1
    print('high branches',checks)
if __name__=='__main__':controls()
