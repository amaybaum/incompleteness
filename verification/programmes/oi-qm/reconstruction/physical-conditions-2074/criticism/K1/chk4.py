import numpy as np
rng=np.random.default_rng(0); c=lambda *s:rng.normal(size=s)+1j*rng.normal(size=s)
def P(f,g,v,lam=0):
    d=len(f); R=np.zeros((d,d))
    for k in range(d):
        R[k,k]=(1+v)*abs(f[k]*g[k])**2
        for l in range(k+1,d):
            A,B=f[k]*g[l],f[l]*g[k]; R[k,l]=abs(A)**2+abs(B)**2+2*v*(A*np.conj(B)).real
    R[0,0]+=lam*abs(np.vdot(f,g))**2; return R
# K1.25 loophole
worst=0;mn=9
for _ in range(300):
    f,g=c(3),c(3); U=np.linalg.qr(c(3,3))[0]; Q=P(f,g,.3,.4)
    D1,D2=np.exp(1j*rng.uniform(0,6,3)),0
    worst=max(worst,abs(Q.sum()-P(U@f,U@g,.3,.4).sum()),abs(P(D1*f,D1*g,.3,.4)-Q).max(),abs(P(g,f,.3,.4)-Q).max(),abs(P(f*np.exp(1j),g,.3,.4)-Q).max()); mn=min(mn,Q.min())
e=np.eye(3); print("K1.25 extra term: invariances violated by",worst,"min weight",mn)
print("  sources at 1,2 ->",P(e[0],e[1],.3,.4).round(2).tolist()," both at 2 ->",P(e[1],e[1],.3,.4).round(2).tolist())
# K1.26: correlation tensor from general junctions and Horodecki
s0=np.eye(2);S=[np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])]
for v in(-1,-.5,0,.6,1):
    T=np.zeros((3,3)); one=0
    for i in range(3):
        for j in range(3):
            Ua=np.linalg.eigh(S[i])[1].conj().T; Ub=np.linalg.eigh(S[j])[1].conj().T
            f=np.r_[Ua[:,0],Ub[:,0]]/2**.5; g=np.r_[Ua[:,1],Ub[:,1]]/2**.5; R=P(f,g,v); sg=[-1,1]
            one=R[:2,2:].sum(); T[i,j]=sum(sg[a]*sg[b]*R[a,2+b] for a in(0,1) for b in(0,1))/one; tot=R.sum()
    sv=np.linalg.svd(T)[1]; m=2*np.hypot(sv[0],sv[1]); print("K1.26 v",v,"P(one each)",round(one,3),"total",round(tot,3),"CHSH sel %.4f formula %.4f; all %.4f"%(m,2*(1+v*v)**.5,m/2+1))
# K1.29: minimise weight of 'both in one lab' vs. linkage, general v
for v in(-1,0,.5,1):
    best=0
    for _ in range(4000):
        a,b,x,y=c(2),c(2),c(2),c(2)
        if v==-1: t=c(2); a2,b2=a*t[0],b*t[1]; f,g=np.r_[a,b],np.r_[a2,b2]   # parallel in each lab
        else: f,g=np.r_[a,0,0],np.r_[0,0,b]
        R=P(f,g,v); assert R[:2,:2].sum()+R[2:,2:].sum()<1e-9*max(1,R.sum())
        M=np.outer(f[:2],g[2:])+(v if abs(v)==1 else 0)*np.outer(g[:2],f[2:]); s=np.linalg.svd(M)[1]; best=max(best,s[1]/s[0])
    print("K1.29 v",v,"largest second/first Schmidt ratio with one per lab for certain: %.1e"%best)
h=4/(3+2**.5); print("loss threshold",h,h*h*(1+2**.5)+2*(1-h)**2)
