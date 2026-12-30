from loop import *

from itertools import product
import time
t1,Z,t2=9280,1535,14484
D0=[2634];C0=[2278];X=[9594,10812,11980,12684]
D1=[1524,2752,3456]
def best(target,Ls,tol,m4):
    c=[]
    for x in range(target-130,target+130,2):
        if x%4!=m4: continue
        q=[crossR(x,L)[0]-target for L in Ls]
        if all(v%12==0 and abs(v)<=tol for v in q): c.append((max(map(abs,q)),x,q))
    return min(c) if c else None
def rightouts(A,B):
    ser,_,_,_=sim([A]+D1,[B],[],6800,2300,probes=(700,)); return [x[1] for x in decode(ser[700],700) if x[0]=='R']
def setup():
    ser,_,_,_=sim([310]+D0,[310]+C0,[],6400,2300,probes=(700,-701))
    L=[x[1] for x in decode(ser[-701],-701) if x[0]=='L']
    lst=L; out=[]
    for x,tg in zip(X,[t1+310]+[t1+d for d in D1]):
        y,lst=crossR(x,lst); assert y==tg; out.append(y)
    Ls=[lst+[t1+l for l in leftouts(D1,A,B)] for A,B in((310,310),(514,310),(310,514),(514,514))]
    a2=best(t2+310,Ls,72,2)
    Rs=[[D0[0]+26]+[t1+l for l in rightouts(A,B)] for A,B in((310,310),(514,310),(310,514),(514,514))]
    b2=best(t2+310,Rs,0,0)
    return a2,b2,Rs
def device(b,mirror=True,ret=None,a2=None,b2=None,Z0=5400,H=t2+T,**k):
    rl=[310+204*(1-b[0])]+D0+[X[0]+204*(1-b[1])]+X[1:]+[a2+204*(1-b[2])]
    ll=[310]+C0+[b2]+([t1+310+204*(1-ret)] if ret is not None else [])
    osc=[(Z,1)] if mirror else []
    return sim(rl,ll,osc,H,Z0,**k)
PS=1+(3-Z%4)//1  # clock phase of the one-way mirror: 1 for Z=3 mod 4, 3 for Z=1 mod 4
PS=1 if Z%4==3 else 3
def supplied(bit):
    """lag of an ordinary left-going pulse that arrives at the region with lag t1+310 (one) or t1+514 (zero)"""
    tg=t1+310+204*(1-bit); r=[best(tg,[[a,D0[0]]],0,m) for a in(362,566) for m in(2,0)]
    assert r[0]==r[2] and r[1]==r[3]; return (r[0] or r[1])[1]
def b2control():
    """balance pulse of the third round when no mirror is present (it then meets O_0 as well)"""
    Rs=[[a,D0[0]]+[t1+l for l in rightouts(A,B)] for a in(362,566) for A,B in((310,310),(514,310),(310,514),(514,514))]
    r=best(t2+310,Rs,0,2) or best(t2+310,Rs,0,0); return r[1]
def restored(sn,z,tt):
    mm=abs(z)<=100
    return all((u[mm]==(clock(s)*(abs(z)==72)+pulse(z,s,0))[mm]).all() for u,s in zip(sn[tt],(-1,0)))
def device(b,a2,b2,mirror=True,ret=None,mpos=None,Z0=5400,H=t2+T,**k):
    rl=[310+204*(1-b[0])]+D0+[X[0]+204*(1-b[1])]+X[1:]+[a2+204*(1-b[2])]
    ll=[310]+C0+[b2]+([supplied(ret)] if ret is not None else [])
    osc=[(mpos or Z,PS)] if mirror else []
    return sim(rl,ll,osc,H,Z0,**k)
if __name__=="__main__":
    a2,b2,Rs=setup(); a2=a2[1];b2=b2[1];bc=b2control(); print('control lags',bc,supplied(1),supplied(0));print('A2',a2,'B2',b2,Rs)
    for name,kw in(('mirror',{}),('no mirror',dict(mirror=False)),('no mirror, supplied one',dict(mirror=False,ret=1)),('no mirror, supplied zero',dict(mirror=False,ret=0)),('mirror moved by 2',dict(mpos=Z+2))):
      for b in product((1,0),repeat=3):
        ser,sn,z,h=device(b,a2,bc if name.startswith('no') else b2,snap=(t1,t2,t2+T),site=(72,76,-72,-76),**kw)
        print(name,b,'read',[h[u+660,72] for u in(0,t1,t2)],'restored',[restored(sn,z,u) for u in(t1,t2,t2+T)],flush=True)
