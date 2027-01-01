"""Finite exact illustrations and controls for the alphabet theorem."""
from fractions import Fraction as F
from collections import Counter
from itertools import product
from math import comb
from marginals import a_law,w_law

alpha=F(1,4)

def profile(weights,r):
    t=r*len(weights)
    return sum(w*min(1,max(0,t-i)) for i,w in enumerate(sorted(weights,reverse=True)))/sum(weights)

def spectral(weights,law):
    assert sum(law.values())==1
    return sum(profile(weights,sum(p for h,p in law.items() if h>=i))
               for i in range(1,max(law)+1))

def crude(m):
    c=Counter({0:1-alpha})
    for j in range(m+1):
        c[j]+=alpha*comb(m,j)/(2**m)
    return c

def ordered(law,overlap):
    # Increasing quantile pairing of the next pair's availability and later hits.
    rem=law.copy()
    bins={0:1-2*alpha+overlap,1:2*(alpha-overlap),2:overlap}
    res=Counter()
    for h,k in product(sorted(rem),range(3)):
        count=min(rem[h],bins[k])
        rem[h]-=count
        bins[k]-=count
        for z in range(k+1):
            res[h+z]+=count*comb(k,z)/2**k
    return res

def check_counts(pair,valid):
    n=sum(pair.values())
    cs=[F(pair[a,b],n) for a,b in product(valid,repeat=2)]
    beta=sum(cs)
    print('joint masses',*cs)
    tails=[{0:1-alpha+c,1:alpha-2*c,2:c} for c in cs]
    # A hypothetical moderately biased initial stock, density 4 on a quarter.
    weights=[1,0,0,0]
    # Try a more concentrated profile too.
    for t in range(1,5):
        for w in [weights,[1]+[0]*31]:
            coarse=spectral(w,crude(2*t))
            strong=sum(spectral(w,k) for k in tails)/4
            print('n',t,'support 1/',len(w),'pair bound',float(strong/(2*t)),
                  'alphabet only',float(coarse/(2*t)))
            assert strong<=coarse
        for k in tails:
            assert sum(p*s for s,p in k.items())==t*alpha
        tails=[ordered(k,beta) for k in tails]

def adversaries():
    # Fixed one-digit read on an eight-state uniform register. Different offsets.
    trials=list(product(range(8),range(2),range(2)))
    single=[(u==x)+((u-2)%8==y) for u,x,y in trials]
    assert sum(k>0 for k in single)==8
    print('P(at least one)',F(sum(k>0 for k in single),32),'comparator',1-crude(2)[0])
    # Slot one and two use the identical digit without a request effect.
    two=[(u==x)+(u==y) for u,x,y in trials]
    assert sum(k==2 for k in two)==2
    print('P(both over two)',F(sum(k==2 for k in two),32),'product proposal',F(1,64))
    # External choice after seeing the register.
    selected=[u if u in (0,1,4,5) else (u-2)%8 for u in range(8)]
    assert sum(v<2 for v in selected)==4
    print('conditioning invalidates uniformity',selected)
    # Sharpness with a valid sector, two trials, N=64. Full labels use
    # digit=bit inside the sector, 2 through 7 on its complement.
    scores=Counter()
    D=list(product(range(2),repeat=2))
    for s in range(64):
        for d,e in product(D,repeat=2):
            state=s
            hit=0
            for i,row in enumerate((d,e)):
                if state<16:
                    state^=(row[0]+2*row[1])<<(2*i)
                    h=[(state>>(2*i+j))%2 for j in range(2)]
                else:
                    h=[2+(state-16)//8]*2
                hit+=sum(int(v==b) for v,b in zip(h,row))
            expected=4-s.bit_count() if s<16 else 0
            assert hit==expected
            scores[hit]+=1
    assert {h:F(k,1024) for h,k in scores.items()}==crude(4)
    print('sharp sector table',sorted(scores.items()))

if __name__=='__main__':
    adversaries()
    check_counts(a_law(),(4,2))
    check_counts(w_law(),(3,4))
