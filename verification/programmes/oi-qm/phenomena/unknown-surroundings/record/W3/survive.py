"""Turn.lean's reader with ONE wrong cell prepared ahead (every place in 6 x 6 columns, heights 3..20, both slices, signal's half-world), or with random sets of k cells: survive.py k sets: does the past come back, and does the reader go on reading?
two pasts 011 / 100, then the same random 8 bits"""
import json, os, numpy as np
from lab import step
d=json.load(open('turn.json')); A=np.zeros((12,4,4,5),np.uint8)
for t,x,y,z in d['w0']: A[t,x,y,z+2]=1
rng=np.random.default_rng(2); fut=rng.integers(0,2,8); words=[np.r_[p,fut] for p in ([0,1,1],[1,0,0])]; T=136; L=T+12
P=[(s,x,y,z) for s in (0,1) for x in range(6) for y in range(6) for z in range(3,21) if (x+y+z+s)%2==1]   # half-world of the signal: (2,2,-3) on slice 0, columns shifted by 1
import sys
k=int(sys.argv[1]) if len(sys.argv)>1 else 1; allP=P
if k>1: P=[tuple(allP[i] for i in rng.choice(len(allP),k,replace=False)) for _ in range(int(sys.argv[2]))]
else: P=[(p,) for p in P]
n=len(P); S=[np.zeros((2*n+2,6,6,2*L+1),np.uint8) for _ in (0,1)]
for t in (0,1):
    for z in range(-L,L+1): S[t][:,1:5,1:5,z+L]=A[(t-max(abs(z)-2,0))%12][:,:,min(max(z,-2),2)+2]
    for w in (0,1):
        for j in range(11):
            if words[w][j]: S[t][w::2,3,3,t-3-12*j+L]^=1
for i,p in enumerate(P):
  for (s,x,y,z) in p: S[s][[2*i+2,2*i+3],x,y,z+L]^=1
a,b=S; C=np.ones(2*n+2,bool); ret=np.zeros(n+1,bool)
for t in range(2,T+1):
    a,b=step(a,b)
    if t>=40: ret|=(b[0::2,:,:,L-2:L+3]!=b[1::2,:,:,L-2:L+3]).any((1,2,3))
    if t%12==4 and 3<=t//12<11: C&=b[:,3,2,L]==1-words[0][t//12]
C=C[0::2]&C[1::2]; print("clean ahead: reads on",bool(C[0]),"past returns",bool(ret[0])); C=C[1:];ret=ret[1:]
print("wrong cells",k,"sets",n,"| reads on, nothing returns",int((C&~ret).sum()),"| reads on, past returns",int((C&ret).sum()),"| reading spoiled, past returns",int((~C&ret).sum()),"| reading spoiled, nothing returns",int((~C&~ret).sum()))
print("reads on although the past returned, e.g.",[P[i] for i in np.nonzero(C&ret)[0][:4]])
