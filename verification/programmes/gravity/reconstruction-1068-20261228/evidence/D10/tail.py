import numpy as np
from weyl import *
T,L=34,70
A=Ak(L).astype(np.complex64); U=np.broadcast_to(np.eye(2,dtype=np.complex64),A.shape).copy()
x=(np.arange(L)+L//2)%L-L//2; c=np.zeros((2,3)); v=[np.linalg.eigh(s)[1][:,1] for s in S]; idx=(-np.arange(L))%L
for t in range(1,T+1):
    U=A@U; G=np.fft.ifftn(U,axes=(0,1,2)); f=(abs(G)**2).sum((3,4)); fo=f[np.ix_(idx,idx,idx)]; r=[]
    for j,h in enumerate((f,fo)):
        for a in range(3):
            w=(np.einsum('i,...ij,j',v[a].conj(),G,v[a])*h).sum(tuple(i for i in range(3) if i!=a)); c[j,a]+=((t-x)*w).sum().real
    if t in(1,2,3,4,6,10,14,18,22,26,30,34): print(t,"same hand",np.round(c[0],4),"opposite hand",np.round(c[1],4),flush=True)
