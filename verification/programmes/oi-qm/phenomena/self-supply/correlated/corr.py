"""Copying with a correlated apparatus of which no single cell is known (counterexample proposed by Alex Maybaum), raw rounded rule, q=2, dense 3-D box.
Apparatus = the known 'keep' device (cells (1,2,0),(-1,2,0) are 1 on both slices, all else 0), then flipped by one of 16 patterns:
the four classes (site parity, slice) are each flipped or not, everywhere in the box except in the source cell. The source state is chosen independently."""
import numpy as np
from itertools import product
from collections import Counter
K=20; c=10                                   # even size: the periodic box keeps the site parity
x=np.indices((K,K,K)); par=(x.sum(0)+3*c)%2  # 0 on the sublattice of the source
def step(P,C):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return C,((s+1)//3-P)%2
S=(c,c,c); cl=[(0,0,0),(1,1,0),(-1,1,0)]
def world(p,q,f):
    P=np.zeros((K,)*3,int);C=P.copy()
    for a in(1,-1): P[c+a,c+2,c]=C[c+a,c+2,c]=1
    P=(P+np.where(par==0,f[0],f[1]))%2; C=(C+np.where(par==0,f[2],f[3]))%2; P[S],C[S]=p,q; return P,C
good=back=ctrl=0; marg=Counter()
for p,q in product((0,1),repeat=2):
    for f in product((0,1),repeat=4):
        w0=world(p,q,f); w=w0
        for t in range(4): w=step(*w)
        got=[tuple(int(s[tuple(np.add(S,d))]) for s in w) for d in cl]; good+=all(g==(p,q) for g in got)
        for t in range(8): w=step(*w)
        back+=all((a==b).all() for a,b in zip(w,w0))
        # control: the clone on the other sublattice does NOT show the state: neighbour cell (1,0,0) as raw value
        # control 2: flip only the two auxiliary cells, not their class
A={}
for f in product((0,1),repeat=4):
    P,C=world(0,0,f)
    for r in np.ndindex(K,K,K):
        if r!=S: A.setdefault(r,Counter())[int(P[r]),int(C[r])]+=1
uni=all(len(v)==4 and set(v.values())=={4} for v in A.values())
# control: with independent flips of the four slots of the two auxiliary cells copying is no longer guaranteed (4 of these 64 cases are the unflipped device)
bad=0
for p,q in product((0,1),repeat=2):
    for g in product((0,1),repeat=4):
        P,C=world(p,q,(0,0,0,0)); P[c+1,c+2,c]^=g[0];C[c+1,c+2,c]^=g[1];P[c-1,c+2,c]^=g[2];C[c-1,c+2,c]^=g[3]; w=(P,C)
        for t in range(4): w=step(*w)
        bad+=not all(tuple(int(s[tuple(np.add(S,d))]) for s in w)==(p,q) for d in cl)
print('source kept and two exact clones at tick 4:',good,'of 64; whole world back at tick 12:',back,'of 64')
print('each apparatus cell takes its four states equally often over the 16 preparations:',uni)
print('control, uncorrelated flips of the auxiliary slots: copying fails in',bad,'of 64')
print('all as expected' if (good,back,uni)==(64,64,True) and bad>0 else 'UNEXPECTED')
