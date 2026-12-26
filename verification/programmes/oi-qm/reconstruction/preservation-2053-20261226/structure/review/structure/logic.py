"""Checks on P1 finite failure control, guess bias bound, and product-channel tests."""
from itertools import product
from collections import Counter
from math import prod
BB=[(0,0),(0,1),(1,0),(1,1)]
# Size of projections and accepted count, from two free bits per branch.
def shape(m):
    return (m.bit_count(),sum(bool(m&s) for s in (3,12)),sum(bool(m&s) for s in (5,10)))
for parity in range(2):
    c=Counter()
    for m,n in product(range(16),repeat=2):
        p,i,j=shape(m)
        q,k,l=shape(n)
        if not p*q:
            c['one or none']+=1
            continue
        c['two']+=1
        c['balanced']+=p==q
        failures=i*l+k*j
        tight=failures**2==4*p*q
        assert failures**2>=4*p*q
        assert tight==(i*j==p and k*l==q and i*l==k*j)
        c['tight']+=tight
        if p==q: assert failures>=p+q
    print('projection test, parity relabelling',parity,c)
    # Separately all 256 pairs of local role subsets.
    active=0
    for m,n in product(range(16),repeat=2):
        i,j=(m&3).bit_count(),(m>>2).bit_count()
        k,l=(n&3).bit_count(),(n>>2).bit_count()
        if parity: k,l=l,k
        a,b=i*k,j*l
        f,g=i*l,j*k
        # Intended and crossed means (a+b)/8 and (f+g)/8.
        assert (f+g)**2>=4*a*b>=max(0,16*(a+b)-64)
        assert a!=b or f+g>=a+b
        if a==b==4: assert f==g==4
        active+=1
    print('role subsets',active)
    assert sum((x==(y^parity)) for x,y in BB)==2

# A common two-guess trial, all deterministic word-conditioned tables, and
# all pairs of them with equal probability. Signature keeps unnormalised
# counts for both-correct, left/right errors and yes events. No joint
# independence is presumed and no exchange of exclusive settings is allowed.
def signature(H):
    L=R=C=D=A=B=0
    for (x,y),(i,j) in zip(BB,H):
        s=1 if x==y else -1
        L+=s*i
        R+=s*j
        D+=s*(i*j)
        C+=(i!=x and j!=y)
        A+=int(i==x)
        B+=int(j==y)
    return L,R,C,D,A,B

sigs=Counter(signature(H) for H in product(BB,repeat=4))
result=Counter()
for (l,r,c,d,a,b),u in sigs.items():
    for (k,s,w,h,e,f),v in sigs.items():
        # 8 equally weighted tickets incl four in each label parity.
        # Biases a_phys=(a+e)/4-1 and b_phys=(b+f)/4-1,
        # and both-yes contrast D=(d+h)/4.
        left=2*(d+h)
        lower=(a+e+b+f)-12
        remainder=2*(c+w)
        assert left==lower+remainder+l+r+k+s
        if l+k or r+s:
            if left<lower: result["without individual hiding, bound fails"]+=u*v
            continue
        assert left>=lower
        result['marginals hidden']+=u*v
        result['tight']+=(left==lower)*u*v
        result['strictly above line']+=(lower>0)*u*v
        result['above line, hidden both yes']+=(lower>0 and left==0)*u*v
print('2-guess bound over',sum(sigs.values())**2,'tables',dict(result))

# Kinds of two-component product channels of size 3 per side, arbitrary
# ternary traces. Invariance of U vs V checked by whole-pair histograms.
laws=list({tuple(x.count(k) for k in range(3)) for x in product(range(3),repeat=3)})
cnt=Counter()
for a,b,c,d in product(laws,repeat=4):
    inv=all(a[i]*c[j]+b[i]*d[j]==a[i]*d[j]+b[i]*c[j] for i,j in product(range(3),repeat=2))
    assert inv==(a==b or c==d)
    cnt[inv]+=1
print("Size-three ternary product-channel histograms, U=V",dict(cnt))
