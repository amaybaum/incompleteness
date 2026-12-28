# spectral check: fields periodic in x; {h[N],h[M]} = dV_N[gdot_M]-dV_M[gdot_N] against int zeta_x (D_j pi^{xj})
import numpy as np
n=128; X=2*np.pi*np.arange(n)/n; kk=np.fft.fftfreq(n,1/n)*1j; kk[n//2]=0
d=lambda f: np.fft.ifft(kk*np.fft.fft(f,axis=-1),axis=-1).real
rng=np.random.default_rng(3)
def rf(amp): return amp*sum(rng.normal()*np.cos(k*X)+rng.normal()*np.sin(k*X) for k in (1,2))
def sym(amp):
    a=np.zeros((3,3,n))
    for i in range(3):
        for j in range(i,3): a[i,j]=a[j,i]=rf(amp)
    return a
def geo(g):
    gi=np.moveaxis(np.linalg.inv(np.moveaxis(g,2,0)),0,2); dg=np.zeros((3,3,3,n)); dg[0]=d(g)   # dg[k,i,j]
    low=0.5*(np.einsum('jlix->lijx',dg)+np.einsum('iljx->lijx',dg)-dg)
    G=np.einsum('klx,lijx->kijx',gi,low)
    Ric=d(G[0])-0; 
    t=np.zeros((3,3,n)); t[:,0]=d(np.einsum('kikx->ix',G)); Ric=Ric-t
    Ric=Ric+np.einsum('kklx,lijx->ijx',G,G)-np.einsum('kjlx,likx->ijx',G,G)
    return gi,G,np.einsum('ijx,ijx->x',gi,Ric),np.sqrt(np.linalg.det(np.moveaxis(g,2,0)))
dx=2*np.pi/n
def V(W,g,al): _,_,R,s=geo(g); return dx*np.sum(W*s*(R+al*R*R))
def dV(W,g,v,al):
    h=1e-3; f=lambda e:V(W,g+e*v,al); return (8*(f(h)-f(-h))-(f(2*h)-f(-2*h)))/(12*h)
def one(lam,al):
    g=np.eye(3)[:,:,None]*np.array([1.3,1,.8])[:,None,None]+sym(.04); p=sym(1.); N=1+rf(.3);M=1+rf(.3)
    gi,G,R,s=geo(g); tr=np.einsum('ijx,ijx->x',g,p); pl=np.einsum('ikx,klx,ljx->ijx',g,p,g)
    kin=2*(pl-lam*tr*g)/s
    B=dV(N,g,kin*M,al)-dV(M,g,kin*N,al)
    Dp=d(p[:,0][0])+np.einsum('ijx,ijx->x',G[0],p)
    return B/(dx*np.sum((N*d(M)-M*d(N))*Dp))
for lam,al in ((.5,0),(1.,0),(1/3,0),(.5,.3)): print("lam %.3f alpha %.1f"%(lam,al),["%.6f"%one(lam,al) for _ in range(5)])
