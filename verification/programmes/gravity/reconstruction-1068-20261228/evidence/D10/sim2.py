import numpy as np,time
from weyl import *
rng=np.random.default_rng(7); L=14;T=6;g=.15;B=40;M=400
AK=Ak(L).astype(np.complex64)
w=series(T,L)
P=[np.linalg.eigh(s)[1][:,1] for s in S]
def step(p,c):
    a=np.exp(-1j*g*(abs(c)**2).sum(-1,keepdims=True)); b=np.exp(-1j*g*(abs(p)**2).sum(-1,keepdims=True))
    o=[]
    for f in (p*a,c*b):
        q=np.fft.fftn(f,axes=(1,2,3)); q=np.einsum('xyzij,bxyzj->bxyzi',AK,q); o.append(np.fft.ifftn(q,axes=(1,2,3)).astype(np.complex64))
    return o
def pl(p,ax):
    v=np.einsum('i,bxyzi->bxyz',P[ax].conj(),p); return v.sum(tuple(1+i for i in range(3) if i!=ax))/L
R=np.zeros((M,3,L),complex); t0=time.process_time()
AT=np.linalg.matrix_power(Ak(L),T).astype(np.complex64); u=(1+1j*g)**(2*T)/abs(1+1j*g)**(2*T)
fr=lambda p:np.fft.ifftn(np.einsum('xyzij,bxyzj->bxyzi',AT,np.fft.fftn(p,axes=(1,2,3))),axes=(1,2,3))
for m in range(M):
    p,c=[((rng.normal(size=(B,L,L,L,2))+1j*rng.normal(size=(B,L,L,L,2)))/2**.5).astype(np.complex64) for _ in range(2)]
    z=[(pl(p,a),pl(c,a)) for a in range(3)]
    p0,c0=fr(p),fr(c)
    for t in range(T): p,c=step(p,c)
    p,c=p*u-p0,c*u-c0
    for a in range(3):
        for f0,f in zip(z[a],(pl(p,a),pl(c,a))):
            for x in range(L): R[m,a,x]+=(np.roll(f,-x,1)*f0.conj()).mean()/2
    if time.process_time()-t0>40: M=m+1;break
R=R[:M]
print("samples",M*B)
for a in range(3):
    for D in range(0,2*T+1,2):
        x=(T-D)%L; pr=-g*g*sum((T-t)*w[t-1,a,(t-D)%L].real for t in range(1,T))
        if D==0: pr+=-g*g*T
        r=R[:,a,x]; print("axis",a,"behind by",D,"measured %.4f +- %.4f (imag %.4f) predicted %.4f"%(r.mean().real,r.real.std()/M**.5,r.mean().imag,pr))
