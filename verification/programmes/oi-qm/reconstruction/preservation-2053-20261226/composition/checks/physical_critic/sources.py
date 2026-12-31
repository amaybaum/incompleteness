"""Adversarial sorting, access, masks, matching and calibration controls."""
from fractions import Fraction as F
from itertools import product
from math import prod
from collections import Counter

bits=(0,1)
def aggregate(source,parity,ref_filter):
    rows=Counter()
    for h in ([0,1] if source=='shared' else [0]):
        p=[F(1,2) if source=='uniform' else F(2 if a==h else 1,3) for a in bits]
        for w in product(bits,repeat=5):
            x,y,s,z,t=w
            if (x^y)!=parity or (ref_filter and z!=t):continue
            rows[w]+=prod(p[a] for a in w)
    return {w:a/sum(rows.values()) for w,a in rows.items()}
def probability(rows,g):
    return sum(a for w,a in rows.items() if g(*w))
def available(rows):
    # Single-sector finite readout on X, the spectator and the matching reference coordinate.
    return [probability(rows,lambda x,y,s,z,t:(x,s,z)==w) for w in product(bits,repeat=3)]
for source in ['uniform','biased','shared']:
    cut=[]
    for k in bits:
        untagged=aggregate(source,k,False)
        selected=aggregate(source,k,True)
        p=probability(untagged,lambda x,y,s,z,t:x==0)
        s=probability(untagged,lambda x,y,s,z,t:x==s)
        r=probability(selected,lambda x,y,s,z,t:x==z)
        cut.append((p,s,r,available(selected)))
        print(source,k,'x=0, spectator match, selected reference match',p,s,r)
    assert (cut[0][3]==cut[1][3])==(source=='uniform')
    if source=='shared':
        assert cut[0][:3]==(F(1,2),F(3,5),F(17,25))
        assert cut[1][:3]==(F(1,2),)*3
    if source=='biased':assert cut[0][0]==F(4,5) and cut[1][0]==F(1,2)

# Native at one update only after external conditioning of previous receiver and five neighbours.
# Let x be target on slice -1, y on slice 0, z the previous receiver.
# The receiver is next to the target, so z and y have the same colour, distinct from x.
for q in [2,3]:
    for name,f,h in [('L',lambda S:S,0),('N1',lambda S:(S+1)//3,1)]:
        for y in bits:
            assert f(h+y)%q==y
            for S in range(5*(q-1)+1):
                assert sorted((f(S+y)-z)%q for z in range(q))==list(range(q))
        if q!=2:continue
        assert all((f(S)-f(6-S))%2==0 for S in range(7))
        for k in bits:
            different_background=[(x,y,x) for x,y in product(bits,repeat=2) if (x^y)==k]
            matched_background=[(x,y,z) for x,y,z in product(bits,repeat=3) if (x^y)==k]
            def output(table):return Counter((f(h+y)-z)%2 for x,y,z in table)
            assert output(different_background)=={k:2}
            assert output(matched_background)=={0:2,1:2}
            print(name,k,'previous z=x sorted by analyst, free z',output(different_background),output(matched_background))
# Checking settings and successes as a single accept/reject/output field.
# Cartesian support forces constant perfect agreement. A shared joint historical filter defeats it.
patches=list(product(bits,repeat=2))
assignments=list(product([-1,0,1],repeat=4))
nonempty=[w for w in assignments if max(w)>=0]
perfect=0
for left,right in product(nonempty,repeat=2):
    a={x for x in left if x>=0}
    b={x for x in right if x>=0}
    if all(x==y for x in a for y in b):
        assert len(a|b)==1
        perfect+=1
assert perfect==450
left=right=[0,0,1,1]
ok=[(left[i],right[j]) for i,j in product(range(4),repeat=2) if left[i]==right[j]]
assert Counter(ok)=={(0,0):4,(1,1):4}
print('perfect local pairs with any successes on disjoint patches',perfect,
      'constant, nonconstant via external acceptance',Counter(ok))
