"""Order formed from disorder, then the motion is run back: exactly, and with ONE wrong cell."""
from form import *
for sd in(1,2,3):
    W=start(24,.15,.2,.1,500+sd,0.);s0=state(W);a=[getattr(W,v).copy() for v in 'msrgpc'];W.run(8000);s1=state(W);z=[getattr(W,v).copy() for v in 'msrgpc'];t=W.t
    W.run(8000,inv=1);same=all((x==getattr(W,v)).all() for x,v in zip(a,'msrgpc'));s2=state(W)
    for x,v in zip(z,'msrgpc'): setattr(W,v,x.copy())
    W.t=t;W.g[3,4,5]^=1;W.run(8000,inv=1);print('start',s0,'\n formed',s1,'\n back exactly: equals start',same,s2['share'],s2['vac'],'\n back with one gas bit wrong',state(W),flush=True)
