import sys; sys.path.insert(0,'my')
from poly import *
import numpy as np
src=open('my/i.py').read(); exec(src[src.index('def neg'):src.index('ex=[[')])
def one(q,d,N,b):
    cells=list(itertools.product(range(b),repeat=d));e=[({c:1},{}) for c in cells];n=len(e);G={};a=lap(d)
    for j,v in enumerate(e):
        for s in range(N+1):
            for i,x in enumerate(e):
                for k,c in Om(x,v,q).items():
                    if all(z%N==0 for z in k): G.setdefault((s,k),np.zeros((n,n),np.int64))[i,j]=c
            v=F(v,q,a)
    X=np.arange(1,q**n);V=np.stack([(X//q**i)%q for i in range(n)],1).astype(np.int64)
    for g in G.values(): V=V[((V@g)*V).sum(1)%q==0]
    return len(V)
print('one-slice solutions: q3 d2 N3 box3',one(3,2,3,3),'; q2 d3 N2 box2',one(2,3,2,2))
# arithmetic of the counting bound
for d in(2,3,4): print('d',d,[(N,next((m for m in range(1,200) if (N+1)*(2*m+1)**d<(m*N)**d),None)) for N in(2,3,4,5,6,7,8)])
