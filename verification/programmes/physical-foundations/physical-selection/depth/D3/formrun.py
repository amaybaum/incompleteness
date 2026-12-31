"""Disordered starts: matter share phi and spins random in every cell, gas density n0, signals of random colour at .1 per place."""
from form import *
import sys
def go(n0,phi,w,seeds,T0=10000,T1=20000,op=2):
    tot=0
    for sd in seeds:
        W=start(24,phi,n0,.1,1000+sd,w);W.run(T0,open_=op);s0=state(W);W.run(T1-T0,open_=op);s1=state(W)
        c=(s1['share']>=.6,s1['vac']<.05,abs(s1['mag'])>=.6);tot+=all(c);print(n0,phi,w,op,sd,s0['share'],s0['vac'],s0['mag'],'|',s1,[int(v) for v in c],flush=True)
    print('SETTING n0',n0,'phi',phi,'w',w,'open',op,': all three criteria',tot,'of',len(seeds),flush=True)
if __name__=='__main__':
    go(.2,.15,0.,range(20));go(.2,.15,.15,range(20))
    for n0 in(.25,.3,.35,.4): go(n0,.15,0.,range(4))
    go(.2,.15,0.,range(5),op=0)
