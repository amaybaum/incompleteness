"""Investigator C.  Independent checks: raw rule in full 3-D (numpy arrays, integer division), small exact counting tests, controls.  No use of the C++ programs."""
import numpy as np, random, re
from itertools import permutations, product
from math import log2
rng=np.random.default_rng(7); random.seed(7)
def step(P,C,parity=False):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return C,(((s if parity else (s+1)//3)-P)%2)
# --- 1. complete state copied with one known slot per apparatus cell, everything else in the box random (lists read from Half.lean)
src=open('Half.lean').read()
def lst(name):
    b=src[src.index('def '+name):]; b=b[b.index('[('):b.index(')]')+2]
    return [(int(x),int(y),int(z),int(v=='true')) for x,y,z,v in re.findall(r'\((-?\d+),(-?\d+),(-?\d+),(true|false)\)',b)]
old,new=lst('olderCells'),lst('newerCells'); L=11; o=5
assert len(old)==11 and len(new)==36 and not {q[:3] for q in old}&{q[:3] for q in new} and all(q[:3]!=(0,0,0) for q in old+new)
def world(a,b,flip=None):
    P=rng.integers(0,2,(L,)*3);C=rng.integers(0,2,(L,)*3)
    for x,y,z,v in old: P[x+o,y+o,z+o]=v
    for x,y,z,v in new: C[x+o,y+o,z+o]=v
    if flip: (P if flip[0]=='o' else C)[flip[1]+o,flip[2]+o,flip[3]+o]^=1
    P[o,o,o]=a;C[o,o,o]=b; return P,C
def answers(P,C,parity=False):
    P,C=step(*step(P,C,parity),parity)       # P: tick 1, C: tick 2
    f=lambda A,x:int(A[x+o,o,o])
    return (f(C,-1),1-f(P,1)),(f(P,0),f(C,2))
def errors(n,flip=None,parity=False): return sum(answers(*world(a,b,flip),parity)!=((a,b),(a,b)) for _ in range(n) for a in(0,1) for b in(0,1))
assert errors(500)==0
allflips=[('o',)+q[:3] for q in old]+[('n',)+q[:3] for q in new]
matter=[f for f in allflips if errors(20,f)]
e_par=errors(100,None,True); assert e_par>200          # additive rule, same preparation: fails
print(f"1 half-known world: 2000 raw 3-D worlds, 0 errors; {len(old)} older + {len(new)} newer slots known; wrong value of one known slot is noticed at {len(matter)} of 47; additive rule {e_par}/400 wrong")
assert matter
# --- 2. #2142 row: complete state in two cells at tick 2, exact shifted clone at tick 3, return at tick 6
def row(x,y):
    P=np.zeros((L,)*3,int);C=P.copy(); P[o,o,o]=y;C[o,o,o]=x
    for k in(2,3): P[o+k,o,o]=C[o+k,o,o]=1
    H=[P,C]
    for _ in range(6): H.append(step(H[-2],H[-1])[1])
    return H
for x,y in product((0,1),repeat=2):
    H=row(x,y); S=lambda t:(H[t][o,o,o],H[t+1][o,o,o]); Q=lambda t:(H[t][o+1,o,o],H[t+1][o+1,o,o])   # state at tick t
    assert S(0)==(y,x) and S(2)==(y,x) and Q(2)==(x,y) and Q(3)==(y,x) and (H[6]==H[0]).all() and (H[7]==H[1]).all()
print("2 row S,P,A,E: S and P both hold (x,y) at tick 2, P is an exact clone at tick 3, full return at tick 6")
# --- 3. counting bound K^k <= M^(k-1)|O1|..|Ok||R|
def best(N,M,sizes,r):          # largest number of starts that all holders can get right, over all injections and decoders
    # only the decoder class sizes matter: K_v = min(M, r*prod x_iv)
    def comps(t,n): 
        if n==1: yield (t,); return
        for i in range(t+1):
            for c in comps(t-i,n-1): yield (i,)+c
    return max(sum(min(M,r*int(np.prod(z))) for z in zip(*xs)) for xs in product(*[list(comps(s,N)) for s in sizes]))
tight=0;n=0
for N in(2,3,4):
    for M in(1,2,3,4):
        for s1 in range(1,5):
            for s2 in range(1,5):
                for r in(1,2,4):
                    if s1*s2*r<N*M: continue
                    K=best(N,M,(s1,s2),r); n+=1; assert K*K<=M*s1*s2*r; tight+=K*K==M*s1*s2*r
assert best(4,4,(2,2),4)==8 and 8*8==4*16               # no ready state, N=4: both right for exactly half = 1/sqrt(4)
# brute force of the same number for one tiny case: all bijections
N=M=2; m=max(sum(ga[o1]==s and gb[o2]==s for (s,a),(o1,o2) in zip(product(range(2),repeat=2),p)) for p in permutations(list(product(range(2),repeat=2))) for ga in product(range(2),repeat=2) for gb in product(range(2),repeat=2))
assert m==best(2,2,(2,2),1)==2
print(f"3 counting bound: {n} size combinations hold, attained in {tight}; N=4, no ready state: both holders right in 1/2 of the cases, attained")
# --- 4. zero ready states: each of two holders right with 1/2+1/(2N), but the source has moved
N=4; starts=list(product(range(N),range(N),(0,1))); img={(s if k else a, a if k else s,k) for s,a,k in starts}
assert len(img)==len(starts) and all(sum((s if k==w else a)==s for s,a,k in starts)==len(starts)*(N+1)//(2*N) for w in(0,1))
# --- 5. rounds: memory fault, repair, retained copy: equality N^k M E^n = |outside|
n=3; out=set()
for s in product((0,1),repeat=n):
    for e in product((0,1),repeat=n):
        mem=0; slots=[[s[i],0,0] for i in range(n)]
        for i in range(n):
            mem^=e[i]; mem,slots[i][2]=slots[i][2],mem; slots[i][1]^=slots[i][0]; assert mem==0
        assert all(t[0]==t[1]==s[i] for i,t in enumerate(slots)); out.add(tuple(map(tuple,slots)))
assert len(out)==2**(2*n) and (2**n)**2*2**n==2**(3*n)
print("4,5 coin swap and three rounds (fault moved out, one retained copy each): the budget is attained")
# --- 6. quiet surroundings: additive rule copies without any prepared cell, rounded rule does not
def grow(parity,T):
    n=2*T+3; P=np.zeros((n,)*3,int);C=P.copy();C[(T+1,)*3]=1;r=[]
    for t in range(1,T+1):
        P,C=step(P,C,parity); r.append(int(C.sum()))
    return r
a,b=grow(True,15),grow(False,15); assert [a[0],a[2],a[6],a[14]]==[6,36,216,1296] and max(b)<=1
print("6 one input bit in vacuum: copies at tick 1,3,7,15: additive",[a[0],a[2],a[6],a[14]],"rounded",max(b))
# --- 7. information budget on the native six-cell row, one known slot per apparatus cell (rounded rule; exterior quiet)
def H(c): 
    t=sum(c.values()); return -sum(v/t*log2(v/t) for v in c.values())
from collections import Counter
def rowrun(parity):
    know={('o',0):1,('n',1):0,('o',3):1,('n',4):1,('o',5):1}; free=[(s,i) for i in range(6) for s in 'on' if (s,i) not in know]; res=[]
    for bits in product((0,1),repeat=len(free)):
        d=dict(know);d.update(zip(free,bits)); p=[d['o',i] for i in range(6)];c=[d['n',i] for i in range(6)];u=(p[2],c[2])
        for _ in range(2):
            m=[(c[i-1] if i else 0)+(c[i+1] if i<5 else 0) for i in range(6)]; p,c=c,[((k if parity else (k+1)//3)-q)%2 for k,q in zip(m,p)]
        res.append((u,tuple(p[i] for i in(1,3))+tuple(c[i] for i in(1,3)),tuple(p[i] for i in(0,2,4,5))+tuple(c[i] for i in(0,2,4,5))))
    return res
def inf(R,j): return H(Counter(r[0] for r in R))+H(Counter(r[j] for r in R))-H(Counter((r[0],r[j]) for r in R))
for par in(False,True):
    R=rowrun(par); i=[inf(R,1),inf(R,2)]; hs=[H(Counter(r[j] for r in R)) for j in(1,2)]; bound=2+sum(hs)-7
    assert len(set(R))==128 and sum(i)<=bound+1e-9; print("7 row, "+("additive" if par else "rounded ")+": the two parts know %.3f and %.3f of 2 bits; budget %.3f"%(*i,bound))
    assert (sum(i)>3.999)==(not par)
# --- 8. seven-cell row in vacuum, one known slot per cell: cell 3 is completely known at tick 3 (rounded), never in the additive rule at that place
def distil(parity):
    kn={0:('n',1),1:('o',1),2:('o',0),3:('n',0),4:('n',0),5:('o',1),6:('o',0)}; got=set()
    for bits in product((0,1),repeat=7):
        p=[kn[i][1] if kn[i][0]=='o' else bits[i] for i in range(7)];c=[kn[i][1] if kn[i][0]=='n' else bits[i] for i in range(7)]
        for _ in range(3):
            m=[(c[i-1] if i else 0)+(c[i+1] if i<6 else 0) for i in range(7)]; p,c=c,[((k if parity else (k+1)//3)-q)%2 for k,q in zip(m,p)]
        got.add((p[3],c[3]))
    return got
assert len(distil(False))==1 and len(distil(True))>=2
print("8 seven half-known cells: cell 3 completely known at tick 3 (rounded) ",distil(False))
print("all as expected")
