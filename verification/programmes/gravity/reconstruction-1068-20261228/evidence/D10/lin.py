import numpy as np
from weyl import *
rng=np.random.default_rng(1)
def A(k):
    r=np.eye(2,dtype=complex)
    for q,s in zip(k,S): r=r @ (np.cos(q)*np.eye(2)-1j*np.sin(q)*s)
    return r
def ex(H,a):
    w,v=np.linalg.eigh(H); return (v*np.exp(1j*a*w)) @ v.conj().T
X=sx.real; I=np.eye(2); worst=0
def ph(M): return np.sort(np.angle(np.linalg.eigvals(M)))
for _ in range(200):
    k=rng.uniform(-3,3,3); f=rng.uniform(0,1.5); U=A(k); m=np.kron(ex(X,-f/2),I)
    W=m @ np.block([[U,0*U],[0*U,-U.conj().T]]) @ m
    w=ph(U); a=np.sort(np.sin(ph(W))); b=np.sort(np.repeat(np.cos(f)*np.sin(w),2)); worst=max(worst,abs(a-b).max())
print("B1 worst error of sin w' = cos f sin w:",worst)
H=np.array([[0,1,1],[1,0,0],[1,0,0]],float)
for e,th in((.1,1.),(.4,1.),(.4,2.5)):
    m=np.kron(ex(H,-e/2),I)
    for n in ((1,0,0),(1,1,1),(1,-2,.5)):
        n=np.array(n)/np.linalg.norm(n);q=1e-4;U=A(q*n)
        W=m @ np.kron(np.diag([1,0,0]),U) @ m+m @ np.kron(np.diag([0,np.exp(1j*th),np.exp(-1j*th)]),I) @ m
        p=ph(W); print("B2",e,th,"c'",np.round(np.sort(abs(p))[:2]/q,6),"formula",round(1/(1+np.tan(e/2**.5)**2/np.sin(th/2)**2),6))
