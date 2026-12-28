# World 1: exact price set of single-cell flips, transplant, boxes
import numpy as np, itertools
from fractions import Fraction as F
faces=[v for v in itertools.product((-1,0,1),repeat=3) if sum(map(abs,v))==1]
edg=[v for v in itertools.product((-1,0,1),repeat=3) if sum(map(abs,v))==2]
nb=faces+edg; idx={v:i for i,v in enumerate(nb)}
n=np.arange(1<<18); bit=lambda i:(n>>i)&1
W=np.array([0,1,0,1,0]) ; 
def bend(o,p,q,r): # o,r diagonal ; p,q diagonal
    s=o+p+q+r; diag=((o==r)&(p==q)&(o!=p))
    return ((s==1)|(s==3))*1+2*diag
dN=0
for e in edg:
    ax=[i for i in range(3) if e[i]]
    p=[0,0,0];p[ax[0]]=e[ax[0]];q=[0,0,0];q[ax[1]]=e[ax[1]]
    P,Q,R=bit(idx[tuple(p)]),bit(idx[tuple(q)]),bit(idx[e])
    dN=dN+bend(1,P,Q,R)-bend(0,P,Q,R)
dA=6-2*sum(bit(idx[f]) for f in faces)
S=sorted(set(zip(dN.tolist(),dA.tolist())))
pr=sorted({F(a,b) for a,b in S if b})
print("values dN",sorted(set(dN.tolist())),"dA",sorted(set(dA.tolist())),"pairs",len(S))
print("smallest non-zero |dN/dA|",min(abs(x) for x in pr if x), "zero price moves with dA!=0:", any(a==0 and b for a,b in S))
def count(B):
    B=np.pad(B,2);A=sum(int(np.abs(np.diff(B,axis=i)).sum()) for i in range(3));N=0
    for i,j in ((0,1),(0,2),(1,2)):
        o=B;p=np.roll(B,1,i);q=np.roll(B,1,j);r=np.roll(p,1,j);N+=int(bend(o,p,q,r).sum())
    return N,A
for a,b,c in ((4,4,4),(8,8,8),(16,16,16),(4,8,16)):
    X=np.zeros((a+1,b,c),int);X[:a]=1;N0,A0=count(X)
    Y=X.copy();Y[a]=1;N1,A1=count(Y)
    Z=X.copy();Z[a,b//2,c//2]=1;N2,A2=count(Z)
    print((a,b,c),"N,A",N0,A0,"layer price",F(N1-N0,A1-A0),"= 2/(b+c)",F(2,b+c),"bump: dN,dA",N2-N0,A2-A0)
