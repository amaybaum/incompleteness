"""device D=10 shift -6, q=8,c=3; every cell within 1 of the device box gets +-1 on the newest slice with probability p per tick. Lifetime = first period end at which the device block is not on its orbit (one-cell harmless leftovers count as alive if few)."""
import numpy as np, itertools
from dev import state,MOT
from core import Sim
def life(p,seed,mot=MOT,H=22,per=400):
    r=np.random.default_rng(seed); N=2*H+1; a,b=state(10,1,[(mot,-6)] if mot else [([],-6)],H,N)
    a0,b0=a.copy(),b.copy(); used=np.zeros((N,)*3,bool); s=Sim(0,a.copy(),b.copy(),0)
    for t in range(1,97): used|=s.b!=0; s.to(t)
    bd=lambda u:np.any([np.roll(u,k,(0,1,2)) for k in itertools.product((-1,0,1),repeat=3)],0)
    Z=np.argwhere(bd(used)); s=Sim(0,a.copy(),b.copy(),0)
    for t in range(1,96*per):
        s.to(t); n=r.poisson(p*len(Z))
        for i in r.integers(0,len(Z),n): s.b[tuple(Z[i])]+=r.choice((-1,1))
        if np.count_nonzero(s.b)>60: return t,len(Z)
    return None,len(Z)
if __name__=='__main__':
    for p in(1e-4,3e-5):
        L=[life(p,k) for k in range(24)]; x=[l[0] for l in L if l[0]]; print(p,'cells',L[0][1],'mean lifetime',round(np.mean(x)),'median',np.median(x),'n',len(x),'1/(174p)=',round(1/174/p))
