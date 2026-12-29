import numpy as np, itertools
from law import *
def allst(names):
    n=len(names)*2; N=4**n; i=np.arange(N,dtype=np.int64); S={k:[0*i[:1],0*i[:1]] for k in SL}
    for j,k in enumerate(names): S[k]=[(i//4**(2*j))%4,(i//4**(2*j+1))%4]
    return S,N
def enc(S,names): return sum((S[k][0]+4*S[k][1])*16**j for j,k in enumerate(names))
for f,nm in [(rec,'gRCM'),(reada,'gECMF'),(readb,'gECMF'),(lambda S:cadd(S,'M','F',1),'gZMF'),(lambda S:cadd(S,'F','M',-1),'gZMF')]:
    S,N=allst(nm); f(S); e=enc(S,nm); print(nm,N,'one-to-one' if np.bincount(e,minlength=N).max()==1 else 'COLLISION')
# control: a shear without the kick on C is still one-to-one, so test the pairing: fine tangent map of the site map
J=np.kron(np.eye(7,dtype=int),np.array([[0,1],[1,0]]))
rng=np.random.default_rng(1); B=20000
def run(v,fn): 
    S={k:[v[...,2*j].copy(),v[...,2*j+1].copy()] for j,k in enumerate(SL)}; fn(S)
    return np.stack([S[k][c] for k in SL for c in(0,1)],-1)
def tang(fn,B):
    z=rng.integers(0,2,(B,14)); b=run(z,fn); D=np.stack([(((run(z+2*np.eye(14,dtype=int)[j],fn)-b)%4)) for j in range(14)],-1)
    assert (D%2==0).all(); D//=2
    w=rng.integers(0,2,(B,14)); lin=(((run((z+2*w)%4,fn)-b)//2-np.einsum('bij,bj->bi',D,w))%2==0).all()
    return lin,((np.einsum('bji,jk,bkl->bil',D,J,D)-J)%2!=0).any((1,2)).sum()
print('site map: affine on fine bits, pairing failures of',B,':',tang(site,B))
def bad(S): # control: record of x without kick on C
    k=S['C'][1].copy(); site(S); S['C'][1]=k
print('control without kick on carrier:',tang(bad,2000))
