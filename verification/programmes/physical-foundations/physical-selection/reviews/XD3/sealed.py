"""Nothing enters, nothing leaves.  A: write and read by pulses laid out at the start, then a long hold.  B: does writing one record destroy a second one through the colour balance?"""
from world import *
import sys,time
from big import share
t0=time.time();E=lambda:round(time.time()-t0)
def A(w,s0,col,sd,hold):
    rng=np.random.default_rng(sd);W=World((1100,24,24),.27,rng);W.m[:]=rng.random(W.sh)<.01;W.s[:]=rng.integers(0,2,W.sh);k=W.block((530,6,6),(542,18,18),s0)
    W.pulse((slice(225,525),slice(6,18),slice(6,18)),0,col);W.pulse((slice(150,170),slice(7,17),slice(7,17)),0,1);W.wrong(w);q=(W.energy(),W.momentum(),W.colour())
    W.run(410);U=(W.p&1)&(W.c&1);f=U[560:580,7:17,7:17].mean()-U[620:900,7:17,7:17].mean()*0;bg=U[1000:1090,7:17,7:17].mean();m1=W.mag(k);h=[]
    for _ in range(4 if hold else 0): W.run(hold//4);h.append(round(W.mag(k),2))
    print('A w',w,'before',s0,'sent',col,'after',round(m1,2),'reading pulse (up) behind body',round(float(f),2),'background',round(float(bg),2),'hold',h,'signals up',share(W),'exact',q==(W.energy(),W.momentum(),W.colour()),E(),flush=True)
def B2(w,kind,sd,T=6000):
    rng=np.random.default_rng(sd);W=World((200,48,48),.27,rng);W.m[:]=rng.random(W.sh)<.01;W.s[:]=rng.integers(0,2,W.sh)
    a=W.block((184,6,6),(196,18,18),0);b=W.block((94,30,30),(106,42,42),0)
    if kind!='none':
        K=(slice(2,182),slice(6,18),slice(6,18));W.pulse(K,0,1)
        if kind=='mixed': W.c[K]=(W.c[K]&~np.uint8(1))|(rng.random(W.c[K].shape)<.5)
    W.wrong(w);h=[]
    for _ in range(6): W.run(T//6);h.append((round(W.mag(a),2),round(W.mag(b),2)))
    print('B w',w,'pulse',kind,'(record hit, bystander), both down before, every',T//6,'ticks',h,'signals up',share(W),E(),flush=True)
if __name__=='__main__':
    for w in(0.,.02,.05,.10):
        for s0,col,sd in((0,1,11),(1,0,12),(0,0,13),(1,1,14)): A(w,s0,col,sd,4000 if (w in(.05,) and sd<13) else 0)
    for w in(0.,.05):
        for k in('up','mixed'): B2(w,k,21)
