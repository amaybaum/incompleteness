"""Explicit evolution and finite nuisance enumeration. No symbolic wave coefficients."""
from itertools import product
from collections import Counter
from ternary import axes,move,force,combine
def evolve(P,Q,E,q):
    if q==2:
        C=P.copy()
        for x in Q:
            for v in E:
                j=move(x,v)
                if j in C: del C[j]
                else: C[j]=1
        return Q,C
    return Q,combine(force(Q,E),P,-1)
def axial(d):
    E=axes(d)
    O=(0,)*d
    c=0
    for p,b in product((0,1),repeat=2):
        S={q:({O:q-1} if p else {}, {O:1} if b else {}) for q in [2,3]}
        for t in range(13):
            for k in range(13):
                for v in E:
                    x=tuple(k*i for i in v)
                    for q in [2,3]:
                        a=S[q][1].get(x,0)
                        assert a==(0 if t<k else (p if (t-k)%2 else b))
                        c+=1
            if t==2 and b:
                z=move(E[0],E[2])
                assert S[2][1].get(z,0)==0 and S[3][1][z]==2
            S={q:evolve(*state,E,q) for q,state in S.items()}
    return d,c
def small_ring():
    # All free pairs on 6 sites, two blank holders at ±1, target at zero.
    # Ring length 9, k=1, terminal t=3. Simulate direct coordinate recurrence.
    outputs={}
    for p,c in product([0,1],repeat=2):
        masks=Counter()
        for bits in product([0,1],repeat=12):
            a=[p,0,*bits[:6],0]
            b=[c,0,*bits[6:],0]
            seen=[]
            for _ in range(3):
                a,b=b,[a[i]^b[(i+1)%9]^b[(i-1)%9] for i in range(9)]
                seen.extend((b[1],b[8]))
            masks[tuple(seen)]+=1
        assert len(masks)==64 and set(masks.values())=={64}
        outputs[p,c]=masks
    return len(outputs),len(masks),set(masks.values())
def offset():
    # S1 four-site counterexample vs zero-offset. Use all static slices.
    fixed=[0,0]
    for x in product(range(5),repeat=4):
        for b in [0,1]:
            fixed[b]+=all((2*x[i]-x[i-1]-x[(i+1)%4]-b)%5==0 for i in range(4))
    assert fixed==[5,0]
    return fixed
if __name__=='__main__':
    for d in [2,3]: print('axis d checks',axial(d))
    print('ring inputs distinct_histories multiplicities', small_ring())
    print('S1 fixed points b=0,1',offset())
