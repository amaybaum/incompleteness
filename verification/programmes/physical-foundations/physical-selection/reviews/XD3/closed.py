"""One closed, strictly deterministic world: nothing enters or leaves.  Reading pulse, gap, writing pulse, body, all laid out at the start, wrong cells everywhere.  Then run back."""
from world import *
import sys,time
def world(col,s0,w,sd,rcol=1):
    rng=np.random.default_rng(sd);W=World((1100,24,24),.27,rng);W.m[:]=rng.random(W.sh)<.01;W.s[:]=rng.integers(0,2,W.sh)
    k=W.block((530,6,6),(542,18,18),s0);W.pulse((slice(125,525),slice(6,18),slice(6,18)),0,col);W.pulse((slice(5,25),slice(7,17),slice(7,17)),0,rcol);W.wrong(w);return W,k
if __name__=='__main__':
    t0=time.time()
    for w,col,s0,sd in((.1,1,0,1),(.1,0,1,2),(.1,0,0,3),(.1,1,1,4),(.15,1,0,5),(.15,0,1,6)):
        W,k=world(col,s0,w,sd);a=[getattr(W,v).copy() for v in 'msrgpc'];q=(W.energy(),W.momentum(),W.colour());g0=float(np.array([bin(i).count('1') for i in range(64)])[W.g].mean()/6);m0=W.mag(k)
        W.run(560);f=((W.p&1)&(W.c&1))[565:585,7:17,7:17].mean();g1=float(np.array([bin(i).count('1') for i in range(64)])[W.g].mean()/6)
        print('w',w,'colour sent',col,'spin before',round(m0,2),'after',round(W.mag(k),2),'share of reading pulse behind the body',round(float(f),2),'conserved',q==(W.energy(),W.momentum(),W.colour()),'gas density',round(g0,4),round(g1,4),end=' ')
        if sd==1:
            W.run(560,inv=1);print('run back = start',all((x==getattr(W,v)).all() for x,v in zip(a,'msrgpc')),end='')
        print('',round(time.time()-t0),flush=True)
