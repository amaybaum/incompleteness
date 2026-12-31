import numpy as np, itertools, sys, time
rng=np.random.default_rng(2)
K=list(itertools.product((0,1),repeat=4))
pr={k:.5*((k[0]^k[1])==(k[2]&k[3])) for k in K}; co={k:.5*(k[0]==k[1]) for k in K}
def wire(P):
    Q=dict.fromkeys(K,0.)
    for x,y,a1,b1,a2,b2 in itertools.product((0,1),repeat=6): Q[a1^a2,b1^b2,x,y]+=P[a1,b1,x,y]*P[a2,b2,x&a1,y&b1]
    return Q
def S(P):
    E=lambda x,y: sum((-1)**(a^b)*P[a,b,x,y] for a in(0,1) for b in(0,1))
    return E(0,0)+E(0,1)+E(1,0)-E(1,1)
for d in [0,.001,.005,.01,.02,.05]:
  for e0 in (.05,.3,.9):
    P={k:e0*pr[k]+(1-e0)*co[k] for k in K}
    tr=[]
    for t in range(200):
        P=wire(P); P={k:(1-d)*P[k]+d*.25 for k in K}
        for x,y in itertools.product((0,1),repeat=2):
            s=sum(P[a,b,x,y] for a in(0,1) for b in(0,1))
            for a in(0,1):
                for b in(0,1): P[a,b,x,y]/=s
        tr.append(S(P))
    print('white',d,e0,'max',round(max(tr),4),'end',round(tr[-1],4))
def gue(d):
    a=rng.normal(size=(d,d)); a=(a+a.T)/2; return a/abs(np.linalg.eigvalsh(a)).max()
def norm(ms,A,B,it=250):
    d=len(A[0]);V=rng.normal(size=(d,d));V/=np.linalg.norm(V)
    for _ in range(it):
        U=sum(s*(a@V@b) for s,a,b in zip(ms,A,B));l=np.linalg.norm(U);V=U/l
    return l
for d in [40,80,160]:
    A=[gue(d) for _ in range(2)];B=[gue(d) for _ in range(2)]
    print('quantum generic d',d,[(round(t,2),round(norm((2*np.cos(t),2*np.sin(t)),A,B),4)) for t in np.linspace(0,np.pi/4,6)],flush=True)
# heavy tails: S for box parents with alpha-stable weights
def stab(a,n):
    U=rng.uniform(-np.pi/2,np.pi/2,n);W=rng.exponential(size=n)
    return np.sin(a*U)/np.cos(U)**(1/a)*(np.cos((1-a)*U)/W)**((1-a)/a)
for a in [2,1.9,1.7,1.5,4/3,1.2,1.1,1.05]:
    n=8_000_000;q,r=abs(stab(a,n)),abs(stab(a,n))
    mm=(q+r)/2
    f=((q+r)**a+abs(q-r)**a)**(1/a)
    # subtract control variate: f-(q+r) heavy part cancels partly
    m=q.mean()
    g=np.exp(0) # exact E|q| via Gamma
    from math import gamma,pi
    ex=2/pi*gamma(1-1/a)
    print('alpha',round(a,3),'E|q| exact',round(ex,4),'mc',round(m,4),'S',round((f.mean()-2**(1/a)*0)/m,4),'S cv',round(((f-2**(1/a)*np.maximum(q,r)).mean()+0)/ex,4), 'max/E',round(np.maximum(q,r).mean()/m,4))
