"""Life of a down record when the colours outside are not balanced: size R, share up pu, w=.10.  Time (ticks) of the change of sign, or > limit."""
from dev import *
import sys,time
def lost(R,w,pu,sd,T=8000,dt=500):
    D=one(R,.27,w,sd,0)
    for t in range(0,T,dt):
        D.go(dt,pu=pu)
        if D.mag()>0: return t+dt
    return None
if __name__=='__main__':
    t0=time.time()
    for pu in(.53,.56,.58,.60,.64):
        for R in(6,8,12,16,20): print('share up',pu,'side',R,[lost(R,.1,pu,s) for s in range(3)],round(time.time()-t0),flush=True)
