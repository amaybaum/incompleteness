"""Own test of line A (raw rule, dense 3-D array): clones with and without the original, the plane reader in a random world, and the positive control's place in it."""
import numpy as np
from itertools import product
rng=np.random.default_rng(11)
def step(P,C):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return C,((s+1)//3-P)%2
def run(P,C,n):
    for _ in range(n): P,C=step(P,C)
    return P,C
K=21;c=10; ok=True
def cell(w,x,y,z=0): return int(w[0][c+x,c+y,c+z]),int(w[1][c+x,c+y,c+z])
for name,aux,T,where in (('one auxiliary cell, tick 3',[(1,1)],3,[(1,0),(0,1)]),('two auxiliary cells, tick 4, original kept',[(1,2),(-1,2)],4,[(0,0),(1,1),(-1,1)])):
    good=True; rows=[]
    for p,q in product((0,1),repeat=2):
        P,C=np.zeros((2,K,K,K),int)
        for x,y in aux: P[c+x,c+y,c]=C[c+x,c+y,c]=1
        P[c,c,c],C[c,c,c]=p,q; w0=(P,C); w=run(P,C,T); got=[cell(w,*x) for x in where]; good&=all(g==(p,q) for g in got)
        good&=all((a==b).all() for a,b in zip(run(P,C,12),w0)); rows.append(((p,q),cell(w,0,0)))
    print(name,'- clones exact and whole world back at tick 12:',good,'| (state, source cell then):',rows); ok&=good
F=lambda k:((k>=2)&(k<=4)).astype(int); bad=0
for trial in range(400):
    n,m=rng.integers(1,8,2); L=(n+12,m+12,20); P,C=rng.integers(0,2,(2,)+L)
    z0=9; sl=(slice(3,n+9),slice(3,m+9)); p,q=np.zeros((2,)+L[:2],int); p[6:6+n,6:6+m],q[6:6+n,6:6+m]=rng.integers(0,2,(2,n,m))
    for z in range(-6,7):
        P[sl+(z0+z,)]=p[sl] if z==0 else int(z in(2,3,-2)); C[sl+(z0+z,)]=q[sl] if z==0 else int(z==2)
    A,B=run(P,C,3); i=(slice(6,6+n),slice(6,6+m))
    for S,u,d in ((A,2,-1),(B,3,-2)):        # older slots of layers 2,-1 ; newer slots of layers 3,-2
        cc=np.zeros(L[:2],int); cc[i]=1-S[i+(z0+u,)]; k=sum(np.roll(cc,s,a) for a in(0,1) for s in(1,-1)); pp=(S[i+(z0+d,)]^F(k)[i])
        bad+=not((cc[i]==q[i]).all() and (pp==p[i]).all())
print('plane reader: random patterns on random rectangles, random world outside the slab: failures',bad,'of 800 readings'); ok&=bad==0
print('all as expected' if ok else 'UNEXPECTED')
