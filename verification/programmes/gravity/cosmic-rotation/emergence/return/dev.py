import numpy as np
from core import *
def simulate(right,left,osc,H,Z0=1100,extra=(),probes=(150,),snap=(),walls=(72,-72),probe=True):
    """right: right-going lags, left: left-going lags (lag in -z), osc: list of (z,sign). returns series at z0 & z0+1"""
    # domain large enough
    z=np.arange(-Z0,Z0+1)
    def st(t):
        u=np.zeros(len(z),np.int16)
        for w in walls:u[z==w]+=clock(t)
        if probe:u+=pulse(z,t,0)
        for c in right:u+=pulse(z,t,c)
        for c in left:u+=pulse(-z,t,c)
        for (w,s) in osc:u[z==w]+=s*clock(t)
        return u
    a,b=st(-1),st(0); ser={p:np.zeros((H+1,2),int) for p in probes}; sn={}
    for t in range(1,H+1):
        a,b=step(a,b)
        assert abs(b).max()<=3
        for p in probes: ser[p][t]=b[p+Z0],b[p+1+Z0]
        if t in snap: sn[t]=(a.copy(),b.copy())
    return ser,sn,z
def decode(s,p):
    """list of (dir,lag) from two adjacent site series"""
    def pk(x):
        out=[];x=x.copy();t=0
        while t<len(x)-7:
            if x[t]!=0:
                sg=(-1)**(t%2); pat=[-1,0,2,0,-2,0,1] # k=6..0 times f
                ok=all(x[t+i]==-(1-2*((t+i)%2))*F[6-i] for i in range(7))
                if ok: out.append(t); x[t:t+7]=0
                else: out.append(('?',t,x[t:t+7].tolist())); x[t:t+7]=0
            t+=1
        return out
    A,B=pk(s[:,0]),pk(s[:,1]); Bt=set(b for b in B if not isinstance(b,tuple)); r=[]
    for t in A:
        if isinstance(t,tuple): r.append(t);continue
        if t+3 in Bt: r.append(('R',t-3*p+8))
        elif t-3 in Bt: r.append(('L',t+3*p+8))
        else: r.append(('??',t))
    return r
if __name__=="__main__":
    zz=None
    # reference orbit table
    zr=np.arange(-300,301); m=abs(zr)<=100
    ra,rb=[(clock(t)*(abs(zr)==72)+pulse(zr,t,0)).astype(np.int16) for t in(-1,0)]; ref={}
    for t in range(1,T+1):
        ra,rb=step(ra,rb); ref[(ra[m].tobytes(),rb[m].tobytes())]=t
    import sys
    for Cc in (418,1266):
     for y in (T+418+n for n in (-400,-200,0,2,4,8,200,400,600)):
      if y%4!=2: continue
      res=[]
      for A,B in((310,310),(514,310),(310,514),(514,514)):
        H=6400
        ser,sn,z=simulate([A,y],[B,T+Cc],[],H,Z0=1900,probes=(150,-151),snap=(H,))
        a,b=sn[H]; mm=abs(z)<=100
        ph=ref.get((a[mm].tobytes(),b[mm].tobytes()))
        res.append((A,B,'offset',None if ph is None else (H-ph)%T,'right out',[x for x in decode(ser[150],150) if x[0]!='L'],'left out',[x for x in decode(ser[-151],-151) if x[0]!='R']))
      print('C',Cc,'D',y); [print('   ',r) for r in res]
