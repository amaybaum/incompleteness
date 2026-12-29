#!/usr/bin/env python3
"""Non-author controls for C. No imports from the supplied packets."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb
from time import process_time
start=process_time()

def cuts(n):
    # Difference of pure quadratic evaluations, indexed only by shift and origin.
    def mask(d,x):
        z=0
        for i,j in combinations(range(n),2):
            di,dj=d>>i&1,d>>j&1
            xi,xj=x>>i&1,x>>j&1
            z=z*2+((di&xj)^(dj&xi)^(di&dj))
        return z
    return {d: frozenset(mask(d,x) for x in range(1<<n)) for d in range(1,1<<n)}

def rank_profile_3():
    # Count annihilating coefficient labels by intersections of bit sets.
    def annihilator(w,columns):
        return sum(1<<a for a in range(1<<columns) if (w&a).bit_count()%2==0)
    shifts=cuts(3)
    assert all(len(st)==4 for st in shifts.values())
    def profile(include_linear):
        cols=3+3*include_linear
        tables=[[annihilator(w | (d<<3 if include_linear else 0),cols)
                 for w in st] for d,st in shifts.items()]
        result=Counter()
        for choices in product(*tables):
            cell=(1<<(1<<cols))-1
            for z in choices: cell &= z
            size=cell.bit_count()
            assert size>0 and size&(size-1)==0
            result[cols+1-size.bit_length()]+=1
        return sorted(result.items())
    graph=profile(True)
    pure=profile(False)
    print("n=3 graph rank profile",graph,"pure quadratic",pure)
    assert graph[0]==(4,448) and sum(c for _,c in graph)==4**7
    assert pure[0][0]==1

def graph_4():
    masks=cuts(4)
    # Retain all light shifts and two triples; no independent linear terms.
    triv=[d for d in masks if d.bit_count()<=2]
    extra=[7,11]
    assert all(0 in masks[d] for d in triv)
    common=masks[7]&masks[11]
    assert 0 not in common and common
    chosen=triv+extra
    assert len(chosen)==12 and sorted(set(d&7 for d in chosen))==list(range(8))
    print("n=4 pure, shattering h=3 on",len(chosen),"shifts, rank 1. Common nonzero masks",sorted(common))
    # If rank <=5, choose one row for each basis shift. Subtract their
    # linear section. Every other chosen row must reduce to 0 or one common value.
    explored=survivors=0
    for basis in product(*(masks[1<<j] for j in range(4))):
        explored+=1
        options=set(range(1,64))
        for d, possible in masks.items():
            offset=0
            for j,z in enumerate(basis):
                if d>>j&1: offset^=z
            if offset not in possible:
                options.intersection_update(z^offset for z in possible)
                if not options: break
        if options:
            survivors+=1
            witness=(basis,min(options))
    print("n=4 graph rank <=5, viable sections",survivors,"of",explored)
    assert explored==8**4 and survivors==448
    basis,extra_bit=witness
    print("rank-five linear section",basis,"extra pure mask",extra_bit)
    # Form explicit 10-bit masks directly by evaluation of the nominal
    # endpoint polynomials. Independently check all labels and shifts.
    coords=list(combinations(range(4),2))
    def q_eval(x):
        return sum(1<<(5-i) for i,(j,k) in enumerate(coords)
                   if (x>>j&1) and (x>>k&1))
    def eval_label(label,x):
        return (label & ((x<<6)|q_eval(x))).bit_count()%2
    targets=[]
    for d in range(1,16):
        predicted=0
        for j,row in enumerate(basis):
            if d>>j&1: predicted^=row
        choice=next((i,j,e) for i,j in combinations(range(16),2) if i^j==d
                    for e in (0,1) if q_eval(i)^q_eval(j)==predicted^(e*extra_bit))
        targets.append(choice)
    print("deterministic witnesses (u,v,extra coefficient) in shift order",targets)
    for label in range(1024):
        message=sum(((((1<<(j+6)) | row)&label).bit_count()%2)<<j for j,row in enumerate(basis))
        message|=((extra_bit&label).bit_count()%2)<<4
        for d,(i,j,e) in enumerate(targets,1):
            reported=((d|e<<4)&message).bit_count()%2
            assert reported==eval_label(label,i)^eval_label(label,j)
    print("n=4 checked 1024 labels x 15 shifts, minimum graph rank 5")
    # A split into coordinates 0,1 and 2,3 uses just two quadratic columns.
    used=set()
    for d in masks:
        if 0 not in masks[d]:
            x,y=d&3,d&12
            z=(32 if x==3 else 0)+(1 if y==12 else 0)
            assert z in masks[d]
            used.add(z)
    print("n=4 split quadratic masks",sorted(used),"split gives the weaker upper bound 6")

def cancellation():
    # For a shift of weight j on n=2r-1 coordinates, all complement
    # indices must be selected in S. A zero at one such origin coordinate
    # kills the contribution. Classify by the remaining overlap i.
    totals={}
    for r in (2,3,4,5,6,7,8,16):
        n=2*r-1
        failures=0
        for j in range(r-1,n+1):
            choose=j+1-r
            for i in range(j+1):
                value=(comb(i,choose)+comb(j-i,choose))%2
                if value!=(j==n):
                    failures+=comb(n,j)*comb(j,i)
        totals[r]=failures
        assert (failures==0)==(r&(r-1)==0)
    print("counted identity failures by degree",totals)
    assert totals[3]==132

def single_bit():
    # Optimize the pair of decoder response strings first. Assign each
    # full input label to a maximizing usable decoder afterwards.
    masks=[[ (1<<i)+(1<<j) for i,j in combinations(range(4),2) if i^j==d]
           for d in (1,2,3)]
    def options(allow_abort):
        return product(*[[(e,sg) for e in choices for sg in (1,-1)] + ([(0,0)] if allow_abort else [])
                       for choices in masks])
    def gains(strategy):
        for label in range(16):
            answers=[sg*((-1)**((e&label).bit_count())) for e,sg in strategy]
            yield sum(answers),(-100 if min(answers)<0 else sum(answers))
    def optimized(noerror):
        gains_by_program=[tuple(z[noerror] for z in gains(s)) for s in options(noerror)]
        return max(sum(map(max,a,b)) for a,b in product(gains_by_program,repeat=2))
    score=Fraction(optimized(0),48)
    acceptance=Fraction(optimized(1),48)
    print("one bit full tables d=4 optimum score",score,"no-error acceptance",acceptance)
    assert score==Fraction(1,2) and acceptance==Fraction(1,3)

def weighted_fourth():
    # Gray-code walk over the full independent sign table, updating the
    # quadratic sum by exactly the flipped coordinate contribution.
    c=[[0]*16 for _ in range(16)]
    for k,(i,j) in enumerate(combinations(range(16),2)):
        c[i][j]=c[j][i]=(11*k+5)%17-8
    x=[1]*16
    val=sum(sum(row) for row in c)//2
    total=val**4
    for t in range(1,1<<16):
        j=(t&-t).bit_length()-1
        val-=2*x[j]*sum(a*b for a,b in zip(x,c[j]))
        x[j]=-x[j]
        total+=val**4
    ans=Fraction(total,1<<16)
    print("independent full d=16 fourth moment",ans)
    assert ans==26261121

def capacity():
    M=(1<<64)-1
    # For p=64 compare directly to powers bracketing the required alphabet.
    assert (1<<1601)*126**64 < M**32 <= (1<<1602)*126**64
    P=1<<30
    assert (4*(P-1))**2<M
    print("n=64 p=64 threshold 1602; p=2^30 threshold strictly above p")

if __name__=="__main__":
    assert __debug__
    rank_profile_3()
    graph_4()
    cancellation()
    single_bit()
    weighted_fourth()
    capacity()
    print("CPU seconds after imports",process_time()-start)
