"""Own check of the one-known-cell device and of the self-made patch: raw rounded rule, q=2, 3-D, 9^3 periodic box around quiet surroundings."""
import numpy as np
from itertools import product
from collections import Counter
K=9;o=4
def step(P,C):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return C,((s+1)//3-P)%2
def at(A,c): return int(A[c[0]+o,c[1]+o,c[2]+o])
box=[(0,y,z) for y in range(3) for z in range(2)]; src=(-1,1,0); a,b=(-1,0,0),(-1,1,1)
def one(bits,p,c,wait,known=1,load_at=src):
    P=np.zeros((K,K,K),int);C=P.copy(); P[o,o,o]=C[o,o,o]=known
    for i,r in enumerate(box[1:]): P[o,r[1]+o,r[2]+o],C[o,r[1]+o,r[2]+o]=bits[2*i],bits[2*i+1]
    for _ in range(wait): P,C=step(P,C)
    A=(P.copy(),C.copy()); P,C=P.copy(),C.copy(); P[src[0]+o,src[1]+o,src[2]+o],C[src[0]+o,src[1]+o,src[2]+o]=p,c
    for _ in range(2): P,C=step(P,C)
    return A,P,C
good=0; rest={}; cl=0; marg=[Counter() for _ in box]
for bits in product((0,1),repeat=10):
    for p,c in product((0,1),repeat=2):
        A,P,C=one(bits,p,c,11); good+=(at(P,a)|at(P,b),at(C,a)|at(C,b))==(c,p)
        Q,R=P.copy(),C.copy()
        for r in(a,b): Q[r[0]+o,r[1]+o,r[2]+o]=R[r[0]+o,r[1]+o,r[2]+o]=0
        k=Q.tobytes()+R.tobytes(); cl+=rest.setdefault(k,(p,c))!=(p,c)
    for i,r in enumerate(box): marg[i][at(A[0],r),at(A[1],r)]+=1
print('one known cell, 1024 unknown contents x 4 source states: two pointer cells right in',good,'of 4096; clashes for the rest of the world:',cl)
print('states of the six apparatus cells when the source is loaded (each count of 1024):',[dict(sorted(m.items())) for m in marg][:3])
for nm,w,k in(('used at once',0,1),('known cell 0',11,0),('10 ticks alone',10,1)):
    g=sum((lambda P,C:(at(P,a)|at(P,b),at(C,a)|at(C,b))==(c,p))(*one(bits,p,c,w,k)[1:]) for bits in list(product((0,1),repeat=10))[::7] for p,c in product((0,1),repeat=2)); print('control,',nm+':',g,'of',4*147)
