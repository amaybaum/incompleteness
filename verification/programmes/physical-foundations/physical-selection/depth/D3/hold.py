"""Hold: record in a dirty world for a long time; and in surroundings whose signal colours are biased (share pu up against a down record)."""
from dev import *
import time
t0=time.time()
def hold(R,w,sd,T,pu=.5,s0=0):
    D=one(R,.27,w,sd,s0);q=[]
    for _ in range(4): D.go(T//4,pu=pu);q.append(round(D.mag(),2))
    return q
for R in(4,6,8,12):
    for w in(.05,.10,.15): print('side',R,'w',w,'mean spin at 5,000 to 20,000 ticks, spin set down',[hold(R,w,sd,20000) for sd in range(4)],round(time.time()-t0),flush=True)
for pu in(.55,.6,.7,.8): print('bias: share up',pu,'side 12 w .1',[hold(12,.1,sd,8000,pu) for sd in range(3)],round(time.time()-t0),flush=True)
print('side 12 w .15, 100,000 ticks',[hold(12,.15,sd,100000,s0=sd%2) for sd in range(2)],round(time.time()-t0),flush=True)
