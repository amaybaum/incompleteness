"""flat vacuum q=8, c=3 with unit errors arriving for ever: each cell, each tick, +-1 with probability p (newest slice). time until the block at the centre is disturbed by growth."""
import numpy as np, sys
from core import Sim
def T(p,L=72,seed=0,q=8,c=3,Tm=4000):
    r=np.random.default_rng(seed); s=Sim(q,np.full((L,)*3,c),np.full((L,)*3,c),0)
    for t in range(1,Tm):
        s.to(t); n=r.poisson(p*L**3); 
        if n: i=tuple(r.integers(0,L,(3,n))); s.b[i]=(s.b[i]+r.choice((-1,1),n))%q
        if t%2==0:
            f=np.mean(np.abs((s.b-c+4)%8-4)>=2)
            if f>.25: return t
    return None
if __name__=='__main__':
    for p in (1e-3,1e-4,1e-5,1e-6): print(p,[T(p,seed=k) for k in range(3)], 'p^-2/5 =',round(p**-.4,1))
