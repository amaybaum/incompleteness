"""Exact four-index control by full response-table enumeration."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

def vectors():
    for s in range(1,4):
        yield [(i,i^s,z) for i in range(4) if i<i^s for z in (1,-1)]

def control():
    xs=[(1,)+x for x in product((1,-1),repeat=3)]
    strategies=list(product(*vectors()))
    score=[tuple(sum(z*x[i]*x[j] for i,j,z in T) for x in xs) for T in strategies]
    distributions=Counter(tuple(t.count(y) for y in [-3,-1,1,3]) for t in score)
    print('complete score distributions',sorted(distributions.items()))
    assert sum(distributions.values())==64
    for size in [1,2,3,4]:
        opt=-100
        for C in combinations(score,size):
            val=sum(map(max,zip(*C)))
            opt=max(opt,val)
            if opt==24:break
        print('configured strategies, optimal score, TV',size,F(opt,24),F(24-opt,48))
        assert opt==[0,12,16,24][size-1]
    # All partial answers have determined rank, on uniform table prior.
    # Count solutions rather than use a linear algebra library.
    cover=Counter()
    for T in product(*([None]+v for v in vectors())):
        count=sum(all(x[i]*x[j]==z for i,j,z in filter(None,T)) for x in xs)
        if count:
            assert count&(count-1)==0
            cover[sum(t is not None for t in T), 4-count.bit_length()]+=1
    print('consistent (covered, rank)',sorted(cover.items()))
    assert set(cover)=={(0,0),(1,1),(2,2),(3,2),(3,3)}
    # For each signed triangle effect, ratio to the input prior is 3
    # at both maximizers and 1/3 elsewhere. Compare whole joint law.
    seen=0
    for T,scores in zip(strategies,score):
        if scores.count(3)!=2:continue
        V=sorted(set(i for a,b,_ in T for i in (a,b)))
        assert len(V)==3
        y=xs[scores.index(3)]
        for x,z in zip(xs,scores):
            ratio=F(sum(x[i]*y[i] for i in V)**2,3)
            assert ratio==(3 if z==3 else F(1,3))
        seen+=1
    print('triangle tactics with optimal likelihood ratios',seen)
    assert seen==16

if __name__=='__main__':
    control()
