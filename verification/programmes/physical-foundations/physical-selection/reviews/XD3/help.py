"""How much do the trial rules help?  reading margins, distance of the source, errors that keep coming, narrow pulses on bodies formed in a sealed box."""
from dev import *
from form import state,start,clusters
from selfmade import centre
import sys,time
t0=time.time();E=lambda:round(time.time()-t0)
def two(w,sd,dist):
    """prepared cube, source dist+6 cells away; writes twice; returns reading values (up body, down body) and success"""
    R=12;D=Dev((24+dist,24,24),[((6+dist,6,6),R,sd%2)],.27,w,sd);D.R=R;D.full=(6,18,6,18);D.mid=(7,17,7,17);D.go(100);u=[];d=[];ok=0;b=sd%2
    for _ in range(2):
        b=1-b;write(D,400+dist,b);D.go(60+dist);ok+=(D.mag()>0)==b and abs(D.mag())>=.5
        a=D.go(20,(0,1.,1,D.mid),count=[(0,D.mid)]);v=(a+D.go(D.W.sh[0]+20,count=[(0,D.mid)]))[0,1]/2000;(u if b else d).append(round(float(v),2))
    return u,d,ok
def noise(w0,e,sd,matter,T=5000,dt=50):
    """every dt ticks a share e of cells is replaced again (matter kept if matter=0)"""
    D=one(12,.27,w0,sd,0);W=D.W
    for t in range(0,T,dt):
        m=W.m.copy();s=W.s.copy();W.wrong(e)
        if not matter:
            q=W.m!=m;W.m[:]=m
        D.go(dt)
    return round(D.mag(),2),round(float(W.m[D.k[0]].mean()),2),round(W.T(),2)
def selfm(w,sd,op,win,T=9996):
    W=start(24,.15,.2,.02,6000+sd,w);L.seed(sd+177);W.run(T,open_=op);b,_=clusters(W);c=centre(b);sh=[4*round((12-x)/4) for x in c]
    for v in 'msrgpc': setattr(W,v,np.roll(getattr(W,v),sh,(0,1,2)))
    n=dens(.27,w);lo=12-win//2;full=(lo,lo+win)*2;mid=(8,16,8,16);s0=state(W);bit=int(s0['mag']<0);r=[]
    def rd(): return round(float((W.feed(20,n,w,[(0,1.,1,mid)],count=[(0,mid)])+W.feed(44,n,w,count=[(0,mid)]))[0,1]/1280),2)
    for _ in range(2):
        W.feed(500,n,w,[(0,1.,bit,full)]);W.feed(500,n,w);s=state(W);r.append((bit,s['mag'],rd()));bit=1-bit
    g=0
    for x in(0,1):
        for y in(0,1):
            W.feed(500,n,w,[(0,1.,0,full)]);W.feed(60,n,w);W.feed(450,n,w,[(0,.5,x,full),(2,.5,y,full)]);W.feed(100,n,w);g+=(state(W)['mag']>0)==(x&y)
    return s0['share'],s0['mag'],r,'AND',g
if __name__=='__main__':
    k=sys.argv[1]
    if k=='dist':
        for dist in(0,100,200):
            for w in(0.,.05,.15):
                q=[two(w,sd,dist) for sd in range(6)];u=sum([a[0] for a in q],[]);d=sum([a[1] for a in q],[]);print('source',dist+6,'cells away, w',w,'written',sum(a[2] for a in q),'of 12; reading value: up body',min(u),max(u),'down body',min(d),max(d),E(),flush=True)
    if k=='noise':
        for matter in(0,1):
            for e in(.001,.003,.01,.03): print('errors again every 50 ticks, share',e,'matter replaced' if matter else 'matter kept','(mean spin, filling, T)',[noise(0.,e,sd,matter) for sd in(1,2)],E(),flush=True)
    if k=='self':
        for op in(2,0):
            for w in(0.,.15):
                for win in(24,12): print('formed with open',op,'w',w,'pulse width',win,[selfm(w,sd,op,win) for sd in range(3)],E(),flush=True)
