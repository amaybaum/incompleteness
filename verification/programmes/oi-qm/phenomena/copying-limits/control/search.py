"""Search for the owner's positive control, q=2 rounded rule, quiet surroundings: four fixed excitations + one optional input.
tick 1: two pointers read the input; tick 2: each pointer alone controls its own target; tick 12: full return."""
from itertools import combinations,product
N6=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(P,C):
    n={}
    for s in C:
        for d in N6:
            w=(s[0]+d[0],s[1]+d[1],s[2]+d[2]); n[w]=n.get(w,0)+1
    return P^{w for w,k in n.items() if 2<=k<=4}
box=[(x,y,z) for x in range(2) for y in range(2) for z in range(2)]+[(x,y,z) for x in range(-1,2) for y in range(-1,2) for z in(0,) if not(0<=x<=1 and 0<=y<=1)]
S=(0,0,0)
def run(P,C,T):
    H=[P,C]
    for _ in range(T): H.append(step(H[-2],H[-1]))
    return H          # H[t+1] = slice t
cells=sorted(set(box)|{(1,-1,0),(-1,1,0),(2,0,0),(0,2,0),(-2,0,0),(0,-2,0)})
import sys
slots=[(c,s) for c in cells for s in (0,1) if not(c==S)]   # s=0 older slice, 1 newer
found=[]
for E in combinations(slots,4):
    P0=frozenset(c for c,s in E if s==0);C0=frozenset(c for c,s in E if s==1)
    H=[run(P0,C0|({S} if b else frozenset()),2) for b in(0,1)]
    # pointers at tick 1: cells that differ, not S
    D1=H[0][2]^H[1][2]
    if len(D1)<2: continue
    for p1,p2 in combinations(sorted(D1),2):
        # counterfactual: set pointers to all 4 values at tick 1, look at tick 2
        for b in (0,1):
            base=H[b]; out={}
            for v in product((0,1),repeat=2):
                X=(base[2]-{p1,p2})|{p for p,q in zip((p1,p2),v) if q}
                out[v]=step(base[1],X)
            t1=[c for c in out[0,0]^out[1,0] if (c in out[0,1])!=(c in out[1,1]) and (c in out[0,0])==(c in out[0,1]) and (c in out[1,0])==(c in out[1,1])]
            t2=[c for c in out[0,0]^out[0,1] if (c in out[1,0])!=(c in out[1,1]) and (c in out[0,0])==(c in out[1,0]) and (c in out[0,1])==(c in out[1,1])]
            if not(t1 and t2): break
        else:
            R=[run(P0,C0|({S} if b else frozenset()),12) for b in(0,1)]
            per=[next((t for t in range(1,13) if r[t]==r[0] and r[t+1]==r[1]),None) for r in R]
            if all(p and 12%p==0 for p in per): found.append((sorted(P0),sorted(C0),p1,p2,t1,t2,per))
print(len(found)); 
for f in found[:6]: print(f)
