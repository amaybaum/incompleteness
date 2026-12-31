"""Repeats the claims of REPORT.md that were computed. Under a minute."""
import numpy as np, time
from gas5 import table,rank,euler,sound,fit,survive
from rot2 import run,lines
from kink import kink
from warm import speed
t0=time.time(); ok=True
def say(name,c,*v):
    global ok; ok&=bool(c); print('ok ' if c else 'BAD',name,*v,f'[{time.time()-t0:.0f}s]',flush=True)
rng=np.random.default_rng(3)
# 1 gas of five kinds
t=table(); say('gas undoes itself; 3 changes, 2 conserved sums',(t[t]==np.arange(32)).all() and rank()==3)
say('exact: speed squared 2',np.allclose(np.linalg.eigvals(euler())**2,2))
for kind in ((0,1),(2,3)):
    y,k=sound(kind,128,2500,144,.15,rng); w,_=fit(y,8); say(f'sound after disturbing kinds {kind}',abs(w/k-2**.5)<.02,round(w/k,4))
fB=survive(2,6,48,20000,rng); say('marked B front keeps speed 2 but fades',abs(fB[0]-.5)<.05 and fB[5]<.05,np.round(fB,3))
# 2 conversion network: number of cones = number of conserved charges
bad=0
for _ in range(300):
    N=rng.integers(2,6); r=rng.integers(-2,3,(rng.integers(0,N),N)); rk=np.linalg.matrix_rank(r) if len(r) else 0
    m=rng.uniform(.5,2,N); s=rng.uniform(.3,2,N); L=(r.T @ np.diag(rng.uniform(1,3,len(r)))@r) if len(r) else np.zeros((N,N)); k2=1e-6; h=1/np.sqrt(m)
    e=np.linalg.eigvalsh(h[:,None]*(L+k2*np.diag(s))*h)
    if len(r): Vt=np.linalg.svd(r)[2][rk:]
    else: Vt=np.eye(N)
    p=np.sort(np.linalg.eigvals(np.linalg.solve(Vt @ np.diag(m) @ Vt.T,Vt @ np.diag(s) @ Vt.T)).real) if len(Vt) else np.array([])
    bad+=(e<1e-3).sum()!=N-rk or (len(p)>0 and not np.allclose(e[:N-rk]/k2,p,rtol=1e-3))
say('300 random networks: cones = charges, speeds as predicted',bad==0)
V=np.array([[1,1,1],[1,-1,0]]); s=np.diag([1.5,.4,.9]); p=np.linalg.eigvals(np.linalg.solve(V @ V.T,V@s @ V.T)); say('A+B<->2C: two cones, two speeds',abs(p[0]-p[1])>.5,np.round(np.sqrt(np.sort(p)),4))
# 3 two waves, unequal inertia: heavy partner has its own slope
m1,m2,s1,s2,K,x=1.,3.,1.,.75,1.,1e-5; c1,c2=s1/m1,s2/m2
f=lambda x:np.sort(np.linalg.eigvals(np.array([[(s1*x+K)/m1,-K/m1],[-K/m2,(s2*x+K)/m2]])).real)
a=(f(x)-f(0))/x; say('slopes: light, heavy, sum = c1^2+c2^2',np.allclose(a,[(s1+s2)/(m1+m2),(c1*m2+c2*m1)/(m1+m2)],rtol=1e-3) and abs(a.sum()-c1-c2)<1e-3,np.round(a,4))
# 4 rotors, warm
for G,K,want in ((0,0,(1.225,.632)),(.5,0,(1.414,.949)),(0,3.,(.975,.975))):
    z,k,w,spec,_,T=run(1.5,.4,G,K,.05,L=10,warm=400,steps=5000); q=lines(z,k,w,spec); say(f'rotors G={G} K={K} T={T:.3f}',max(abs(q[0]-want[0]),abs(q[1]-want[1]))<.05,q)
# 5 bodies
r=1/3; eta=r*np.pi*.012/.8; f_=1/(1+r*r)**.5; v=[kink(K,eta,w)/f_ for K,w in ((3.,2),(0.,0),(0.,1))]
say('pushed bodies follow .79 (locked), 1 and .5 (separate)',all(abs(a-b)<.03 for a,b in zip(v,(.7906,1,.5))),np.round(v,3))
# 6 nearest neighbours without self-reading
bad=0
for _ in range(400):
    N=rng.integers(1,5); A=[]
    for _ in range(3): B=rng.normal(0,1,(N,N)); A.append(B @ B.T)
    S=sum(A); w,U=np.linalg.eigh(S); H=U @ np.diag(w**-.5) @ U.T; A=[H@a@H for a in A]      # sum = identity: N massless kinds
    q=1e-3; e=np.linalg.eigvalsh(sum(a*np.cos(q/3**.5) for a in A)); sp=np.arccos(np.clip(e,-1,1))/q; bad+=not np.allclose(sp,3**-.5,atol=1e-4)
    ax=[np.linalg.eigvalsh(a) for a in A]; bad+=abs(sum(a.sum() for a in ax)-N)>1e-8
say('any direction-dependent hops: every kind has 1/sqrt3 along the space diagonal; squares sum to N over the axes',bad==0)
k=rng.uniform(-np.pi,np.pi,(200000,3)); m=rng.uniform(-1,1,200000); g=m*np.cos(k).sum(1)/3; v2=(m**2*(np.sin(k)**2).sum(1)/9)/(1-g*g); say('group speed never above 1/sqrt3',v2.max()<=1/3+1e-9,round(float(v2.max()),5))
a=[speed(g,1.,L=24,T=54,reps=3)[0]*3**.5 for g in (0,.3)]; say('warm surroundings: speed depends on the nonlinear part',a[0]>.99 and a[1]<.98,np.round(a,4))
print('all as expected' if ok else 'SOMETHING FAILED')
