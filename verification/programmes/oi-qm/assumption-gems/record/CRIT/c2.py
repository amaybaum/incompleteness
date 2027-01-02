# claim 2: classes l with weight, tables Q_s(a,x,p) (8), change g(x1,p1,x2,p2). 'even': a fair given l & independent of (X,P). own program (SLSQP, analytic gradients)
import sys,numpy as np,time
from itertools import product
from scipy.optimize import minimize
mode,common,K,tmax,seed=sys.argv[1],sys.argv[2]=='common',int(sys.argv[3]),float(sys.argv[4]),int(sys.argv[5])
U=np.array(list(product((1,-1),repeat=3)),float); a,x,p=U.T
dig=np.array([[ (xx<0)*2+(pp<0) for xx,pp in zip(x,p)]]).ravel()
idx=np.array([[4*dig[i]+dig[j] for j in range(8)] for i in range(8)])
one=np.outer
C_far=one(a*p,a*p); C_n1=one(x,x); C_n2=one(p,p); C_nn=one(x*p,x*p)
f0=a*x+a*p; f1=a*x-a*p
ng=16 if common else 16*K
# even: Q=(q(X,P))/2 with q 4 numbers
if mode=='even':
    L=np.zeros((8,4))
    for i in range(8): L[i, (a[i]*x[i]<0)*2+(a[i]*p[i]<0)]=.5
else: L=np.eye(8)
m=L.shape[1]; n=K+2*K*m+ng
def un(v):
    w=v[:K]; q=v[K:K+2*K*m].reshape(K,2,m); g=v[K+2*K*m:].reshape(-1,16); return w,q,g
def fg(v):
    w,q,g=un(v); Q=q@L.T; J=np.zeros(n); s0=Q[:,0]@f0; s1=Q[:,1]@f1
    J[:K]=s0+s1; Jq=np.zeros((K,2,m)); Jq[:,0]=w[:,None]*(f0@L); Jq[:,1]=w[:,None]*(f1@L); J[K:K+2*K*m]=Jq.ravel()
    return -(w@(s0+s1)),-J
ST=[(0,0),(0,1),(1,0),(1,1)]
def bil(v):
    """rows: far-true (4), n1, n2, nn differences (3 each)"""
    w,q,g=un(v); Q=q@L.T; val=np.zeros((4,4)); jac=np.zeros((4,4,n))
    for l in range(K):
        gl=g[0 if common else l]; G=gl[idx]; o=K+2*K*m+(0 if common else 16*l)
        for ci,M in enumerate((C_far*(G-1),C_n1,C_n2*G,C_nn*G)):
            CC=(C_far,None,C_n2,C_nn)[ci]
            for k,(s,t) in enumerate(ST):
                Mt=M@Q[l,t]; sM=Q[l,s]@M; z=Q[l,s]@Mt; val[ci,k]+=w[l]*z; jac[ci,k,l]+=z
                b=K+2*m*l; jac[ci,k,b+m*s:b+m*s+m]+=w[l]*(Mt@L); jac[ci,k,b+m*t:b+m*t+m]+=w[l]*(sM@L)
                if CC is not None: jac[ci,k,o:o+16]+=w[l]*np.bincount(idx.ravel(),(CC*np.outer(Q[l,s],Q[l,t])).ravel(),16)
    return val,jac
def con(v):
    w,q,g=un(v); val,_=bil(v); r=[w.sum()-1]+list((q.sum(2)-1).ravel())+list(val[0])
    for c in ((3,) if mode=='even' else (1,2,3)): r+=list(val[c,1:]-val[c,0])
    return np.array(r)
def jac(v):
    _,j=bil(v); r=[]; e=np.zeros(n); e[:K]=1; r.append(e)
    for i in range(2*K): e=np.zeros(n); e[K+i*m:K+i*m+m]=1; r.append(e)
    r+=list(j[0])
    for c in ((3,) if mode=='even' else (1,2,3)): r+=list(j[c,1:]-j[c,0])
    return np.array(r)
rng=np.random.default_rng(seed); t0=time.process_time(); best=0; bv=None; hist=[]
while time.process_time()-t0<tmax:
    v=np.concatenate([rng.dirichlet(np.ones(K)),rng.dirichlet(np.ones(m)*.4,2*K).ravel(),rng.uniform(-1,1,ng)])
    z=minimize(fg,v,jac=True,constraints={'type':'eq','fun':con,'jac':jac},bounds=[(0,1)]*(n-ng)+[(-1,1)]*ng,method='SLSQP',options={'maxiter':250,'ftol':1e-10})
    if abs(con(z.x)).max()<1e-7: hist.append(-z.fun)
    if abs(con(z.x)).max()<1e-7 and -z.fun>best: best=-z.fun; bv=z.x
print(mode,"common change" if common else "change knows l","K",K,"runs",len(hist),"best S",best,"next",np.round(sorted(hist)[-5:],4))
if mode!='even':
    w,q,g=un(bv); np.set_printoptions(precision=3,suppress=True,linewidth=160)
    for l in range(K): print("w",w[l].round(4),"\nQ0",q[l,0],"\nQ1",q[l,1])
    print("rows a,x,p:",U.astype(int).tolist()); np.save("bv_%s_%d.npy"%(sys.argv[2],K),bv)
