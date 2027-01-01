"""Independent crossing bound. Optimize a fixed choice of endpoint probabilities per arm.
Enumerate sorted multisets of each five site face, count all subevents with generating polynomials.
"""
from collections import Counter
from itertools import product, combinations_with_replacement
from functools import cache
from fractions import Fraction
from math import factorial, prod, log2
import json

digits=range(8)
def r(n):
    return (n+1)//3

def coeff(seq):
    return factorial(len(seq))//prod(map(factorial,Counter(seq).values()))

def fold(changes):
    poly={0:1}
    for d,num in changes:
        g=Counter()
        for w,t in poly.items():
            g[w]+=t*(8-num)
            g[w+d]+=t*num
        poly=g
    return dict(poly)
@cache
def outcomes(delta,wrap):
    probs=sorted(set(sum(r(t+delta)-r(t)>delta//3 for t in range(l,l+8))
                     for l in range(36)))
    assert len(probs)==2
    laws=[]
    for p in combinations_with_replacement(probs,wrap):
        for q in combinations_with_replacement(probs,5-wrap):
            law=fold([(-7,a) for a in p]+[(1,a) for a in q])
            assert sum(law.values())==8**5
            laws.append(law)
    return laws
@cache
def best(delta,wrap,base,origin,upper):
    return max(sum(v for k,v in law.items() if (((r(base+k)-origin)%8>=4)==upper))
               for law in outcomes(delta,wrap))

@cache
def score(val,c,delta,other):
    tot=0
    centres={(c+r(i+delta+other))%8 for i in (-1,0,1)}
    for face in combinations_with_replacement(digits,5):
        init=(r(c+sum(face))-val)%8
        alter=init+delta
        if alter not in digits:continue
        lo=[(s+delta//3)%8 for s in face]
        allowed=max(best(delta,lo.count(7),sum(lo)+C,alter,val<4) for C in centres)
        tot+=coeff(face)*allowed
    return tot

def bounds():
    z=Counter()
    for face in combinations_with_replacement(digits,4):
        z[sum(face)]+=coeff(face)
    count=hi=0
    for c in digits:
        for x,y in product(digits,repeat=2):
            good=sum(weight for s,weight in z.items()
                     if (r(s+(x^4)+y)-c)%8==4 and (r(s+x+(y^4))-c)%8==2)
            if not good:continue
            assert x<4<=y
            count+=good
            hi+=good*sum(score(x,c,i,j)*score(y,c,j,i) for i,j in product((-1,7),(1,-7)))
    sectors={tuple(sum(((r(t)-w)%8)%3==k for t in range(s,s+8)) for k in range(3))
             for s,w in product(range(36),digits)}
    small=8**4
    for a in combinations_with_replacement(sectors,4):
        residues=[0,0,0]
        for ids in product(range(3),repeat=4):
            residues[sum(ids)%3]+=prod(s[k] for s,k in zip(a,ids))
        small=min(small,*residues)
    low=Fraction(sum(n for s,n in z.items() if s%3==2)*5**12*small,8**23)
    high=Fraction(hi,8**27)
    assert count==21846 and small==1131 and low==Fraction(188592041015625,295147905179352825856)
    assert low<high<=Fraction(3109334460455113069522,8**27)
    print(json.dumps(dict(necessary=count,floor=str(low),ceiling=str(high),numerator=hi,
                    departure=[round(-log2(x),6) for x in (high,low)]),sort_keys=True))
if __name__=='__main__':
    bounds()
