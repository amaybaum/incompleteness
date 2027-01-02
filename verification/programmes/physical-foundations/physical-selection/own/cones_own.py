"""Own check of D4: discrete chain of n kinds of phases with couplings s_i and conversions. Counts waves whose frequency vanishes at long wavelength, and their speeds, from the full matrix at two small k (no perturbation theory)."""
import numpy as np
eigh=lambda A,B,eigvals_only:np.linalg.eigvalsh(np.diag(np.diag(B)**-.5)@A @ np.diag(np.diag(B)**-.5))
g=np.random.default_rng(11); bad=0
def w2(m,s,R,K,k): return eigh(np.diag(s*(2-2*np.cos(k)))+R.T @ np.diag(K)@R,np.diag(m),eigvals_only=True)
for _ in range(400):
    n=g.integers(2,6); q=g.integers(1,n+1); m=g.uniform(.5,2,n); s=g.uniform(.5,2,n); R=g.integers(-2,3,(q,n)).astype(float); K=g.uniform(.5,2,q)
    free=n-np.linalg.matrix_rank(R)                        # sums v with R v = 0
    k=1e-3; a=w2(m,s,R,K,k)/k**2; z=w2(m,s,R,K,1e-6)<1e-9; light=a[z]   # massless = vanishes at k -> 0; a soft heavy wave (square 3e-4) occurs and is not massless; bad+=len(light)!=free
    if free==1:
        v=np.linalg.svd(R)[2][-1]; e=[abs((lambda x:x[0]/kk**2)(w2(m,s,R,K,kk))-(s*v*v).sum()/(m*v*v).sum()) for kk in(4e-2,2e-2,1e-2)]
        if abs(light[0]-(s*v*v).sum()/(m*v*v).sum())>1e-3: print("checked at larger k: n",n,"charges",free,"errors shrink like k^2:",np.array(e).round(7),"heavy squares",w2(m,s,R,K,1e-9)[1:].round(4))
        bad+=not(e[2]<2e-3 or e[2]<.3*e[1])
print("random networks that disagree:",bad)
# complete conversion of two kinds: light and heavy partner
m=np.array([1.,2.]); c=np.array([1.5,.4]); s=m*c; R=np.array([[1.,-1.]]); K=np.array([1.]); f=lambda k:w2(m,s,R,K,k)
k=1e-2; sl=(f(k)-f(0))/k**2; print("slopes light, heavy",sl.round(4),"formula",(c@m/3).round(4),((c[0]*m[1]+c[1]*m[0])/3).round(4))
# OI wave rule: symmetric direction-dependent mixing with sum M, eigenvalue 1 kinds: along (1,1,1) all have 1/sqrt3
n=4; A=[g.normal(size=(n,n)) for _ in range(3)]; A=[(a+a.T)/2 for a in A]; T=sum(A); A=[a+(np.eye(n)-T)/3 for a in A]
w=lambda kv:np.arccos(np.clip(np.linalg.eigvalsh(sum(np.cos(x)*a for x,a in zip(kv,A))),-1,1))
d=1e-3; print("diagonal speeds",(w([d]*3)/(d*3**.5)).round(5)); ax=[(np.linalg.eigvalsh(np.eye(n)-A[i]*(1-np.cos(d)))) for i in range(3)]
print("squared axis speeds, sum over kinds and axes / kinds",(sum((2*(1-a)/d**2).sum() for a in ax)/n/1).round(4))
print("all as expected" if bad==0 and abs(sl[0]-c@m/3)<1e-3 else "UNEXPECTED")
