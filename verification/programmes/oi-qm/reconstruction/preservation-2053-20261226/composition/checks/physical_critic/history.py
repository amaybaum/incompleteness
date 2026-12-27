"""Structural past by distance and parity. Forward sparse 3D evolution from a zero extension."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod

O=(0,0,0)
A,b,c,U,V,M,W=(1,8,0),(1,9,0),(1,8,1),(2,8,0),(2,7,0),(3,8,0),(5,8,0)
def e(j):return (j,0,0)
def axis_neighbours(p):
    x,y,z=p
    return ((x-1,y,z),(x+1,y,z),(x,y-1,z),(x,y+1,z),(x,y,z-1),(x,y,z+1))
def manhattan(p):return sum(map(abs,p))
def layers(p,d):
    # Each two-tick centre step consumes distance budget two, preserving parity.
    # Remaining one-tick steps can take any nearest-neighbour path.
    if d<0:return
    for delta in product(range(-d,d+1),repeat=3):
        r=manhattan(delta)
        if r<=d and (d-r)%2==0: yield tuple(x+y for x,y in zip(p,delta))
def footprint(events,cut=0):
    r=set()
    for p,t in events:
        assert t>=cut
        for s in (cut,cut-1):
            r.update((v,s) for v in layers(p,t-2*cut+s))
    return r
def wing(h):return [(e(h*d),d+1) for d in (1,2,3)]
events=[(O,t) for t in (1,3,5)]+[(A,2)]+sum([wing(h)+[(e(h),4)] for h in (-1,1)],[])
G=footprint(events)|{(W,0)}
assert len(G)==389 and sum(t==0 for p,t in G)==248
assert max(manhattan(p) for p,t in G)==13
assert all((sum(p)+t)%2==1 for p,t in G)
for cut in (0,1):
    east,west=[footprint(wing(h),cut) for h in (1,-1)]
    meet=east&west
    assert meet==({(O,-1)}|{(v,0) for v in axis_neighbours(O)} if cut==0 else {(O,1)})
    assert not (footprint([(A,2)],cut)&(east|west))
    print('cut, wing size, intersection',cut,len(east),sorted(meet))
small=footprint([(e(1),2),(e(-1),2)])
assert len(small)==43
print('G on 0,-1',Counter(t for p,t in G),'two tick-2 readings',len(small))
def f(n):return (n+1)//3
def evolve(initial,q,tmax=5):
    """Track all nonzero symbols on the infinite lattice. Zero outside the finite patch."""
    d={s:{p:x for (p,t),x in initial.items() if t==s and x} for s in (0,-1)}
    for t in range(tmax):
        sums=Counter()
        for p,x in d[t].items():
            for v in axis_neighbours(p):sums[v]+=x
        d[t+1]={}
        for p in set(sums)|d[t-1].keys():
            x=(f(sums[p])-d[t-1].get(p,0))%q
            if x:d[t+1][p]=x
    return lambda v,t:d[t].get(v,0)
def make(q,Z,B,C,m):
    c0={e(i):q-1 for i in [-5,-3,3,5]}
    y={O:Z,e(2):1,e(-2):1}
    p0={v:(f(sum(c0.get(i,0) for i in axis_neighbours(v)))-y.get(v,0))%q
        for v,t in G if t==-1}
    c0.update({V:1,M:m,W:1-m})
    p0.update({b:-B%q,c:-C%q})
    initial={(v,t):(c0 if t==0 else p0).get(v,0) for v,t in G}
    return initial
def likelihood(q,law):
    return ([F(1,q)]*q if law is None else
            [F(2,3) if i==law else F(1,3*(q-1)) for i in range(q)])
def mass(frequencies,p):return prod(pr**n for pr,n in zip(p,frequencies))
words=list(product([0,1],repeat=4))
for q in [2,3]:
    assignments={w:make(q,*w) for w in words}
    assert len({tuple(v.items()) for v in assignments.values()})==16
    counts={w:tuple(Counter(v.values())[j] for j in range(q)) for w,v in assignments.items()}
    baseline=counts[(0,0,0,0)]
    assert baseline==((379,10) if q==2 else (363,22,4))
    print('q, G base counts',q,baseline)
    for (Z,B,C,m),initial in assignments.items():
        x=evolve(initial,q)
        assert [x(O,t) for t in (1,3,5)]==[Z,0,(Z if q==2 else 1)]
        assert [x(p,1) for p in [b,c,U]]==[B,C,m]
        assert [x(p,1) for p in axis_neighbours(A) if p not in (b,c,U)]==[0,0,0]
        assert x(A,2)==(max(B,C) if m else min(B,C))
        trace=[]
        for h in [1,-1]:
            read=lambda k,t:x(e(k*h),t)
            assert [read(2,1),read(3,2),read(5,2),read(4,3)]==[1]*4
            assert [read(1,2),read(2,3),read(3,4),read(1,4)]==[Z,(Z-1)%q,-Z%q,(Z if q==2 else 1+Z)]
            assert sum(x(i,3) for i in axis_neighbours(e(3*h)) if i!=e(2*h))==1
            test=dict(initial)
            test[e(2*h),-1]=(1+test[e(2*h),-1])%q
            w=evolve(test,q,3)
            trace.append((w(e(h),2),w(e(-h),2),w(O,3)))
            assert trace[-1]==(0,Z,-Z%q)
        print(q,(Z,B,C,m),'right outward',tuple(x(*k) for k in wing(1)),
              'A2, O5',x(A,2),x(O,5),'perturbations',trace)
    for h in [-1,1]:
        w=evolve({(O,-1):q-1,(e(2*h),-1):q-1},q,2)
        assert w(e(h),2)==1 and w(e(-h),2)==0
    g={}
    for H in [None,0,1]:
        p=likelihood(q,H)
        raw={w:mass(counts[w],p) for w in words}
        g[H]=sum(raw.values())
        assert g[H]==2*mass(baseline,p)*(1+p[-1]/p[0])**3
        a=p[-1]/(p[-1]+p[0])
        for w in words:
            n=sum(w[:3])
            assert raw[w]==g[H]*a**n*(1-a)**(3-n)/2
        # Omitting the extra marker W leaves setting weights dependent on H.
        ratio=p[1]/(p[1]+p[0])
        assert (ratio==F(1,2))==(H is None)
        print('law',H,'g',g[H],'setting P(1) without balance',ratio,
              'unfiltered mismatch lower bound',2*p[-1]**2*p[0]**41)
    shared=(g[0]+g[1])/2
    print('uniform, favoured, shared',*[f'{float(x):.4g}' for x in [g[None],g[0],shared]])
    assert (1/g[0]+1/g[1])/2>1/shared
    print('inflation conditioned retries / fresh H',float((1/g[0]+1/g[1])*shared/2))
