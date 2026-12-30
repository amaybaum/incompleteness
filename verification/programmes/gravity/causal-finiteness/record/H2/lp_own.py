# Best constant c in  S-2 <= c*(x0+x1+y0+y1)  under own-record no-signalling (one round, side records u,v).
# u -> type (m0,m1), v -> type (m'0,m'1): merging equal types loses nothing (all constraints linear).
import numpy as np, itertools, sys
from fractions import Fraction as F
T=list(itertools.product([1,-1],repeat=2))
def build():
    idx={}; 
    def v(k): return idx.setdefault(k,len(idx))
    for u in range(4):
        for w in range(4): v(('p',u,w))
    for a in (0,1):
        for b in (0,1):
            for u in range(4):
                for w in range(4):
                    for f in (0,1):
                        for g in (0,1): v(('W',a,b,u,w,f,g))
    n=len(idx); rows=[];rhs=[]
    def row(d,r):
        x=np.zeros(n)
        for k,c in d: x[idx[k]]+=c
        rows.append(x);rhs.append(r)
    row([(('p',u,w),1) for u in range(4) for w in range(4)],1)
    for a in (0,1):
        for b in (0,1):
            for u in range(4):
                for w in range(4):
                    row([(('W',a,b,u,w,f,g),1) for f in (0,1) for g in (0,1)]+[(('p',u,w),-1)],0)
    for u in range(4):
        for a in (0,1): row([(('W',a,b,u,w,1,g),1-2*b) for b in (0,1) for w in range(4) for g in (0,1)],0)
    for w in range(4):
        for b in (0,1): row([(('W',a,b,u,w,f,1),1-2*a) for a in (0,1) for u in range(4) for f in (0,1)],0)
    S=np.zeros(n);XA=np.zeros(n);YB=np.zeros(n)
    for a in (0,1):
        for b in (0,1):
            for u in range(4):
                for w in range(4):
                    for f in (0,1):
                        for g in (0,1):
                            i=idx[('W',a,b,u,w,f,g)]
                            S[i]=(-1)**(a*b)*T[u][a]*T[w][b]*(-1)**(f+g)
                            if f: XA[i]=.5   # average over b (equal anyway)
                            if g: YB[i]=.5
    return idx,np.array(rows),np.array(rhs,float),S,XA,YB
def simplex(A,b,c):
    # max c x, A x=b, x>=0, b>=0 ; big-M two phase with artificials, perturbation against cycling
    m,n=A.shape; rng=np.random.default_rng(1); b=b+1e-7*rng.random(m)*0
    M=1e4
    T_=np.hstack([A,np.eye(m),b[:,None]]); B=list(range(n,n+m)); cost=np.concatenate([c,-M*np.ones(m)])
    z=np.concatenate([cost,[0]])-cost[B]@T_
    for it in range(20000):
        if it<3000: j=int(np.argmax(z[:-1])); 
        else: 
            w=np.where(z[:-1]>1e-9)[0]; j=int(w[0]) if len(w) else 0
        if z[j]<1e-9: break
        col=T_[:,j]; ok=col>1e-9
        if not ok.any(): return None
        r=np.where(ok,T_[:,-1]/np.where(ok,col,1),np.inf); mn=r.min(); cand=np.where(r<=mn+1e-12)[0]
        i=min(cand,key=lambda t:B[t]) if it>=3000 else int(cand[np.argmax(col[cand])])
        T_[i]/=T_[i,j]
        o=np.arange(m)!=i; T_[o]-=np.outer(T_[o,j],T_[i]); z-=z[j]*T_[i]; B[i]=j
    x=np.zeros(n+m); x[B]=T_[:,-1]; return x[:n],float(cost@x),it
if __name__=="__main__":
    idx,A,b,S,XA,YB=build()
    for c in (1,1.5,2,2.5,3,3.5,4):
        x,val,it=simplex(A,b,S-c*(XA+YB)); print(c,round(val,6),'S',round(S@x,5),'xA',round(XA@x,5),'yB',round(YB@x,5),it,flush=True)
