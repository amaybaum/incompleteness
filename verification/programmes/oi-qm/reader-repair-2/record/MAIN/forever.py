"""One-state crystal on the unlimited lattice, exact and sparse (only the changed cells are followed).
For every flip in the store at ticks 0..3: the changed cells at round end n fall into an upper and a lower group; at round end n+2 (8 ticks) the upper group is the same shifted by +8, the lower by -8 along z.
The crystal repeats every 8 cells. If the groups are more than 18 cells apart, each evolves by itself for 8 ticks (nothing travels faster than one cell a tick), so the step repeats for ever: the groups run away and nothing else is ever changed."""
import json,itertools as I
d=json.load(open('MAIN/x_2x2x1_4_0_FF_L8-8-8_R3K1D2_one.json')); L,T,o=d['CR'],d['T'],d['o']; C={tuple(p) for p in d['CELL']}
m=lambda p:tuple(x%l for x,l in zip(p,L)); nb=lambda p:[(p[0]+1,p[1],p[2]),(p[0]-1,p[1],p[2]),(p[0],p[1]+1,p[2]),(p[0],p[1]-1,p[2]),(p[0],p[1],p[2]+1),(p[0],p[1],p[2]-1)]
CR=[{p:p in C for p in I.product(*map(range,L))}]
for t in range(T): CR.append({p:(v^(2<=sum(CR[-1][m(q)] for q in nb(p))<=4) if (sum(p)+t+o)%2 else v) for p,v in CR[-1].items()})
assert CR[T]==CR[0]
def step(D,t):
    c=CR[t%T]; f=lambda q:c[m(q)]^(q in D); out=set(D)
    for p in {q for p in D if (sum(p)+t+o)%2==0 for q in nb(p)}:
        a=2<=sum(f(q) for q in nb(p))<=4; b=2<=sum(c[m(q)] for q in nb(p))<=4
        if a!=b: out^={p}
    return frozenset(out)
box=[(0,0,0),(1,0,0),(0,1,0),(1,1,0)]; ok=True; states=set()
for t0 in range(T):
    for p in box:
        if (sum(p)+t0+o)%2: continue
        D=frozenset([p]); H={}
        for t in range(t0,8*T):
            D=step(D,t)
            if (t+1)%T==0: H[(t+1)//T]=D
        n=6; up=[q for q in H[n] if q[2]>0]; lo=[q for q in H[n] if q[2]<=0]; sep=min(q[2] for q in up)-max(q[2] for q in lo)
        shift={(x,y,z+8) for x,y,z in up}|{(x,y,z-8) for x,y,z in lo}
        good=all(not any(q in box for q in H[k]) for k in range(2,9)) and sep>18 and shift==H[n+2]; states.add(H[6]); ok&=good
        # store right inside the 8 repeated ticks' round ends too; groups at |z|>9 stay outside the store
        ok&=all(abs(q[2])>12 for k in (6,7,8) for q in H[k]); print('flip',p,'tick',t0,'changed cells at round end 6:',sorted(H[6]),'gap',sep,'repeats shifted:',good)
print('all eight flips proved right for ever:',ok,'; different end states',len(states))
