"""second program for D2: law of the wrong cells (more wrong along z than beside, or three more beside) instead of the raw rule; numpy, own random numbers"""
import numpy as np
g=np.random.default_rng(77); K,H,M,rho=16,125,60,0.003
def run(o,n,T):
    out={}
    for t in range(2,T+1):
        side=sum(np.roll(n,d,a) for a in (1,2) for d in (1,-1)); al=np.zeros_like(n); al[...,1:]+=n[...,:-1]; al[...,:-1]+=n[...,1:]
        o,n=n,o^((al>side)|(side>=al+3)); 
        if t in (30,60): out[t]=n[:,5,5,H+t].copy()
    return out
s=np.zeros((2,2))
for r in range(12):
    A,B=[(g.random((M,K,K,2*H+1))<rho).astype(np.int8) for _ in 'ab']; a=run(A,B,60); A,B=A.copy(),B.copy(); A[:,5,5,H]=1; B[:,5,5,H+1]=1; b=run(A,B,60)
    for i,t in enumerate((30,60)): s[i]+=b[t].sum(),a[t].sum()
s/=12*M
for (x,y),t in zip(s,(30,60)): print("rho %g tick %d: with signal %.3f without %.3f difference %.3f  -ln/(rho D) %.1f"%(rho,t,x,y,x-y,-np.log(x-y)/rho/t))
