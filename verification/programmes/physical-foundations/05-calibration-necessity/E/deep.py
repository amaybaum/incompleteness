from fractions import Fraction as F
from itertools import product
# one-sided infinite hidden sector, cut off at m bits (exact for the listed cylinder events). law: controlled swap (nonlinear), then v:=h0, shift; old v lost
def mk(p1):
    pr=lambda bits:__import__('math').prod([p1 if b else 1-p1 for b in bits])
    return pr
def step(s):
    s=list(s)
    if len(s)>3 and s[1]: s[2],s[3]=s[3],s[2]     # controlled swap of h1,h2 by h0: keeps energy
    return tuple(s[1:])                              # v:=h0, shift, old v forgotten
for p1 in (F(1,3),F(1,2)):
    pr=mk(p1); m=8
    for n in (1,2,3):
        T={(i,j):F(0) for i in(0,1) for j in(0,1)}
        for h in product((0,1),repeat=m):
            for i in (0,1):
                s=(i,)+h
                for _ in range(n): s=step(s)
                T[i,s[0]]+=pr(h)
        print("odds",p1/(1-p1),"steps",n,"T(d>u)/T(u>d)",T[0,1]/T[1,0])
    # invariance on cylinder of first 4 sites
    D={}
    for s in product((0,1),repeat=m+1):
        t=step(s)[:4]; D[t]=D.get(t,0)+pr(s)
    print(" invariant on 4-site events:",all(D[t]==pr(t) for t in D))
# the uniform prior split by total energy: same reversible law, three energies of visible probe 0/1, hidden levels E=0..5 with 2^E states
import random; random.seed(3)
S={}
for v in (0,1):
    for E in range(6):
        for k in range(2**E): S.setdefault(v+E,[]).append((v,E,k))
ph={}
for l in S.values():
    r=l[:]; random.shuffle(r); ph.update(zip(l,r))   # arbitrary bijection on each shell, NOT reversal symmetric
def ratio(tot):
    st=[x for K in tot for x in S[K]]; n=[sum(x[0]==v for x in st) for v in (0,1)]
    fl=lambda a,b:sum(x[0]==a and ph[x][0]==b for x in st)
    return (F(fl(0,1),n[0])/F(fl(1,0),n[1])) if n[0] and n[1] and fl(1,0) else None
for K in S: print("total",K,"P(d>u)/P(u>d)",ratio([K]))
print("all energies together, uniform:",ratio(list(S)))
