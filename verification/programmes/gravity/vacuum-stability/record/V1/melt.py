import numpy as np, sys
from core import Sim
def melt(N,p,seed,q=0,c=0,Tm=700,step=5,signs=True):
    g=np.random.default_rng(seed)
    def noise(): return ((g.random((N,N,N))<p)*(np.where(g.random((N,N,N))<.5,1,-1) if signs else 1)).astype(np.int32)
    a,b=noise(),noise(); s=Sim(q,a+c,b+c,0); out=[];t=0
    while t<Tm:
        t+=step; s.to(t)
        # slice t-1 -> s.a, t -> s.b ; inert evolution: slice n equals (-1)^(n//2)*(a if n even else b), slice0=a, slice1=b ; Sim t=0 has b as newest => newest index = t+1
        n=t+1; ref=(b if n%2 else a)*(-1)**(n//2)
        f=float(np.mean(s.b-c!=ref)); out.append((t,f))
        if f>.5: break
    return out
if __name__=='__main__':
    for p,N in ((.03,64),(.01,96),(.003,128),(.001,160),(.0005,224)):
        r=[]
        for seed in range(3 if N<200 else 2):
            o=melt(N,p,seed); t0=next((t for t,f in o if f>.01),None); r.append((t0,o[-1][0] if o[-1][1]>.5 else None))
        print(p,N,'t(1%), t(50%):',r,' t50*p^(2/3)=',[round(x[1]*p**(2/3),2) for x in r if x[1]],flush=True)
