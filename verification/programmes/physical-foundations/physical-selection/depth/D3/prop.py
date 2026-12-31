"""Signals and sound in a self-formed vacuum; and a closed deterministic world (no fresh particles) that is run back to its start."""
from form import *
from dev import dens
import time
t0=time.time();E=lambda:round(time.time()-t0)
def grow(phi,n0,ps,w,sd,T=12000): W=start(24,phi,n0,ps,sd,w);W.run(T,open_=2);return W
def tube(W,N,axis=0):
    """N copies of the self-formed world side by side (long way); then every colour of the signals removed that would hide the pulse is NOT done: noise stays"""
    V=World((24*N,24,24),.3,W.rng)
    for v in 'msrgpc': setattr(V,v,np.concatenate([getattr(W,v)]*N,0))
    V.t=W.t;return V
if __name__=='__main__':
    print('A. pulse through a self-formed world: share of the pulse still in step after a distance; line of sight free of the body, and through it')
    for w in(0.,.15):
      for sd in range(3):
        W=grow(.12,.2,.02,w,2000+sd);s=state(W);b,_=clusters(W);V=tube(W,20)
        pr=b.any(0);free=~pr; f2=free.copy()
        for ax in(0,1):
            for q in(1,-1): f2&=np.roll(free,q,ax)
        # the pulse: a sheet of 4 layers of up signals in all lines
        V.p[2:6]|=1;V.c[2:6]|=1;up=int(2*W.s[b].mean()>1);res=[]
        for D in(24,96,192,384,400)[:4]:
            V.run(D+(-V.t+W.t)); a=(V.p[2+D:6+D]&1)&(V.c[2+D:6+D]&1); bg=(V.p[40+D:60+D]&1)&(V.c[40+D:60+D]&1) if D+60<480 else 0
            g=np.mean(bg) if D+60<480 else g
            res.append((D,round(float((a[:,f2].mean()-g)/(1-g)),2),round(float((a[:,pr].mean()-g)/(1-g)),2) if pr.any() else None))
        print('w',w,'seed',sd,s,'body up' if up else 'body down','(distance, free lines, lines through bodies)',res,E(),flush=True)
