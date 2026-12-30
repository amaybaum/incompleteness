import numpy as np
def solve(A,b,c=None,it=20000,seed=1,eps=1e-7):
    """min c.x, A x=b, x>=0. Revised simplex with artificial columns; returns (x, value, infeasibility, dual)."""
    A=np.array(A,float); b=np.array(b,float); s=np.where(b<0,-1.,1.); A=A*s[:,None]; b=b*s
    m,n=A.shape; c=np.zeros(n) if c is None else np.array(c,float)
    bp=b+np.random.default_rng(seed).random(m)*eps   # small shift against cycling
    F=np.c_[A,np.eye(m)]; B=list(range(n,n+m)); inv=np.eye(m)
    for ph in(0,1):
        cc=np.r_[np.zeros(n),np.ones(m)] if ph==0 else np.r_[c,np.full(m,1e4)]
        for k in range(it):
            if k%50==0: inv=np.linalg.inv(F[:,B])
            y=cc[B] @ inv; rc=cc[:n]-y @ A; j=int(np.argmin(rc))
            if rc[j]>-1e-9: break
            d=inv @ A[:,j]; x=inv @ bp; q=np.where(d>1e-9,x/np.where(d>1e-9,d,1),np.inf); i=int(np.argmin(q))
            if q[i]==np.inf: break
            B[i]=j; p=inv[i]/d[i]; inv=inv-np.outer(d,p); inv[i]=p
        if ph==0:
            inv=np.linalg.inv(F[:,B]); inf=sum(v for v,u in zip(inv @ b,B) if u>=n); y0=y*s
            if inf>1e-6: return None,None,inf,y0
    inv=np.linalg.inv(F[:,B]); xs=inv @ b; x=np.zeros(n+m); x[B]=xs
    return x[:n],float(c @ x[:n]),float(abs(x[n:]).sum()),(cc[B] @ inv)*s
