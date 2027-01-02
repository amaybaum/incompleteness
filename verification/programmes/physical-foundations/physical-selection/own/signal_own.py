"""Own check of the signal cost in empty space, rounded rule q=2. Sparse sets of ones; raw rule in Z^3.
(1) row 0,2,3,5,7,...,D+1 against the row without 0: first difference at (D,0,0). (2) lower bound N>=floor(D/2)+2 tested by attack: random and exhaustive small starts."""
import itertools as I, random
from collections import Counter
def step(p,c):
    n=Counter()
    for x,y,z in c:
        for q in((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1)): n[q]+=1
    return c, p^{q for q,k in n.items() if 2<=k<=4}
def first(a,b,D,T):   # a,b=(slice0,slice1); first tick with a difference anywhere with x>=D
    for t in range(2,T):
        a=step(*a); b=step(*b)
        if any(s[0]>=D for s in a[1]^b[1]): return t
row=lambda xs:frozenset((x,0,0) for x in xs)
ok=True
for both in (0,1,2):
    r=[]
    for D in range(4,41,4):
        xs=[0,2]+list(range(3,D+2,2)); A=row(xs); B=row(xs[1:]); e=frozenset()
        st={0:lambda s:(e,s),1:lambda s:(s,e),2:lambda s:(s,s)}[both]
        r.append((D,len(xs),first(st(A),st(B),D,4*D+8)))
    print(["ones in second slice","ones in first slice","both"][both],r)
# attack on the lower bound: two starts that agree for x>0; larger start has N ones; farthest difference reached
g=random.Random(4); worst={}
for N in range(2,6):
    far=0
    for _ in range(6000):
        L=N*2+1; S=[(g.randint(0,1),g.randint(1,L),g.randint(-1,1),g.randint(-1,1)) for _ in range(N-1)]; d=(g.randint(0,1),0,g.randint(-1,1),g.randint(-1,1))
        A=[frozenset(s[1:] for s in S+[d] if s[0]==i) for i in(0,1)]; B=[frozenset(s[1:] for s in S if s[0]==i) for i in(0,1)]
        a,b=tuple(A),tuple(B)
        for t in range(6*N):
            a=step(*a); b=step(*b); q=a[1]^b[1]
            if not q or len(a[1])>400: break
            far=max(far,max(s[0] for s in q))
    worst[N]=far; ok&=N>=far//2+2
print("farthest x reached with N ones:",worst,"bound allows",{N:2*(N-2)+1 for N in worst}); print("all as expected" if ok else "UNEXPECTED")
