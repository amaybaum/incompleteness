import sys,numpy as np
from math import *
def series(f,d,L,n):
    nd=7 if d==3 else 3
    a=np.fromfile(f).reshape(-1,2,2,nd,L); out=[]
    for c in (0,1):   # the two independent chequerboard copies
        p=a[:,c,0]+1j*a[:,c,1]; m=p[:,0].sum(1); e=np.exp(-2j*pi*n*np.arange(L)/L)
        ap=(p*e).sum(2)*np.conj(m)[:,None]; am=(p*e.conj()).sum(2)*np.conj(m)[:,None]
        out.append((ap-am.conj())/(2j)/(np.abs(m)**2)[:,None])
    return np.stack(out,1)   # time, copy, direction
def fit(y,t,w0,g0=1e-3):
    # y(t) complex = e^{-g t}(a cos wt + b sin wt): variable projection, Gauss-Newton on (w,g)
    def res(p):
        B=np.exp(-p[1]*t)[:,None]*np.stack([np.cos(p[0]*t),np.sin(p[0]*t)],1)
        c=np.linalg.lstsq(B,y,rcond=None)[0]; r=y-B @ c; return np.concatenate([r.real,r.imag]).ravel()
    best=None
    g0=1/t[-1]; W=np.arange(.85*w0,1.03*w0,.3/t[-1])
    y1=y.mean(1) if y.shape[1]>1 else y[:,0]
    Q=np.abs(np.exp(-1j*np.outer(W,t)) @ y)**2+np.abs(np.exp(1j*np.outer(W,t)) @ y)**2
    best=(0,W[Q.sum(1).argmax()])
    p=np.array([best[1],g0]); lam=1e-6
    for _ in range(40):
        r=res(p); h=[1e-7,1e-7]; J=np.stack([(res(p+np.eye(2)[i]*h[i])-r)/h[i] for i in range(2)],1)
        H=J.T @ J; s=-np.linalg.solve(H+lam*np.diag(np.diag(H)),J.T @ r)
        if (res(p+s)**2).sum()<(r**2).sum(): p=p+s; lam=max(lam/5,1e-12)
        else: lam=max(lam,1e-9)*10
        if abs(s).max()<1e-10: break
    return p, sqrt((res(p)**2).sum()/(np.abs(y)**2).sum())
