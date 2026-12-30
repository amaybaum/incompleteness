"""Self-timing comparator on one signal line. Exact integer replay.
Displacement field d(x,y,w)=(-1)^y [x+y=0] d(w); 1-D reduction d'(w)=R(d(w-1)+d(w+1))-d_old(w)."""
import numpy as np
from base import pulse,step,R
r=np.array([1,0,-1,0])
D=30; GE,GO,GQ=360,366,500
OSC=[(0,1),(D,1),(D+1,-1),(D+5,1)]
def dev(z,t,O=(0,0),D=D,osc=None):
    """idle device; O=(position of even copy, position of odd copy) of the record oscillator"""
    osc=osc or [(0,1),(D,1),(D+1,-1),(D+5,1)]
    v=np.zeros(z.shape,int)
    for k,(w,s) in enumerate(osc):
        for sec in (0,1):
            ww=w+(O[sec] if k==0 else 0)
            v=v+s*r[(t-sec-ww)%4]*(z==ww)
    return v
def signal(z,t,T,opp,query=True,G=None,Q=GQ):
    G=G if G is not None else (GO if opp else GE)
    u=t-T                      # a genuine time translation of one fixed signal
    v=pulse(z,u,0)+pulse(z,u,G)
    return v+pulse(z,u,Q) if query else v
# exits (left-going lags minus T)
EXIT={(0,0):(-12,348,488),(0,1):(-12,590,468),(1,0):(280,374,518),(1,1):(280,620,494)}
def cls(T): return (T%4)//2

import itertools,random
def trial(D,G,Q,T,sg=(1,1,1),osc=None,err=None,t1=None,H=None,verbose=False):
    H=H or 60+(Q or G)//2+3*D; z=np.arange(-H-200,D+40); u=lambda t:t-T
    f=lambda t: dev(z,t,osc=osc or [(0,1),(D,1),(D+1,-1),(D+5,1)])+sg[0]*pulse(z,t-T,0)+sg[1]*pulse(z,t-T,G)+(sg[2]*pulse(z,t-T,Q) if Q else 0)
    t=-40;a,b=f(t-1),f(t)
    if err: b=b+err[1]*(z==err[0])
    t1=t1 or max(G,Q or 0)+6*D+260; rec={}
    base=lambda t: dev(z,t,osc=osc or [(0,1),(D,1),(D+1,-1),(D+5,1)])
    i=int(np.flatnonzero(z==-4)[0]); on=[]
    while t<t1:
        a,b=step(a,b);t+=1; on.append(bool(a[i] or b[i]))
        if abs(b).max()>50: return None
    da,db=a-base(t-1),b-base(t)
    # outgoing pulses only?
    ex=[]; A,B=da.copy(),db.copy()
    for _ in range(4):
        nz=np.flatnonzero(B); 
        if len(nz)==0: break
        w=int(z[nz[0]]); ok=False
        for e in range(t-T+3*w-9,t-T+3*w+10):
            for s in (1,-1):
                pa,pb=s*pulse(-z,t-1-T,e),s*pulse(-z,t-T,e)
                m=(pa!=0)|(pb!=0)
                if pa.any() and np.array_equal(A[m],pa[m]) and np.array_equal(B[m],pb[m]): A-=pa;B-=pb;ex.append((e,s));ok=True;break
            if ok:break
        if not ok: return ('mess',)
    if A.any() or B.any(): return ('mess',)
    on=np.array(on); ts=np.arange(-39,t1+1)-T
    seg=[]; 
    for q in ts[on]:
        if seg and q==seg[-1][1]+1: seg[-1][1]=int(q)
        else: seg.append([int(q),int(q)])
    return tuple(sorted(ex)),[s for s in seg if s[1]-s[0]>20]
def batch(n,P,T,Q=GQ):
    W=np.array(list(itertools.product((0,1),repeat=n))); H=(n*P+600)//3+60; z=np.arange(-2*H,80,)
    def f(t):
        v=np.zeros((len(W),len(z)),np.int16)+dev(z,t).astype(np.int16)
        for k in range(n):
            v+=(pulse(z,t-T,k*P)+pulse(z,t-T,k*P+Q)).astype(np.int16)
            for o in (0,1): v[W[:,k]==o]+=pulse(z,t-T,k*P+(GO if o else GE)).astype(np.int16)
        return v
    t=-40;a,b=f(t-1),f(t); i=int(np.flatnonzero(z==-4)[0]); got=np.zeros_like(W)
    rd={T+k*P+c:k for k in range(n) for c in (430,431)}
    while t<n*P+760:
        a,b=step(a,b);t+=1
        if t in rd: got[:,rd[t]]|=(b[:,i]!=0)
    m=z>-60
    idle=(a[:,m]==dev(z,t-1)[m]).all(1)&(b[:,m]==dev(z,t)[m]).all(1)
    return int(((got==W).all(1)&idle).sum()),len(W)
def inject(words,T0s,s=100):
    """external sender adds each pulse at layer ~ -s when it is due; nothing else is touched"""
    z=np.arange(-900-0,80); f=lambda t: dev(z,t); t=min(T0s)-3*s-20
    ev={}
    for T0,o in zip(T0s,words):
        for g in (0,GO if o else GE,GQ): ev.setdefault(T0-3*s+g,[]).append((T0,g))
    a,b=f(t-1),f(t); i=int(np.flatnonzero(z==-4)[0]); j=slice(0,3); got=[]; 
    end=T0s[-1]+1000; idle=[]; m=z>-s-10
    while t<end:
        a,b=step(a,b);t+=1
        # open left end: outgoing pulses are removed far away
        if abs(b[:3]).any(): a[:12]=0;b[:12]=0
        for T0,g in ev.get(t,[]):
            pa,pb=pulse(z,t-1-T0,g),pulse(z,t-T0,g)
            n=np.flatnonzero((pa!=0)|(pb!=0)); assert not a[n[0]-3:n[-1]+4].any() and not b[n[0]-3:n[-1]+4].any()
            a=a+pa;b=b+pb
        for k,T0 in enumerate(T0s):
            if t==T0+430: r0=int(b[i]!=0)
            if t==T0+431: got.append(r0|int(b[i]!=0))
            if t==T0+955: idle.append(np.array_equal(a[m],dev(z,t-1)[m]) and np.array_equal(b[m],dev(z,t)[m]))
    return got==list(words),all(idle),len(idle)

def torus(cases,err=None,t1=740):
    """full six-neighbour raw rule mod 8 on a 4x4xN torus; the four lines x+y=k mod 4 carry four independent cases"""
    lo,hi=-265,60; z=np.arange(lo,hi); x,y,_=np.ogrid[:4,:4,:len(z)]; k=(x+y)%4; sg=1-2*(y%2)
    def f(t,fin=False):
        v=np.zeros((4,4,len(z)),int)
        for j,(T,opp) in enumerate(cases):
            d=dev(z,t)+(sum(pulse(-z,t-T,e) for e in EXIT[cls(T),opp]) if fin else signal(z,t,T,opp))
            v=v+(k==j)*sg*d
        return 3+v
    t=-40;a,b=f(t-1).astype(np.int16),f(t).astype(np.int16); got={}
    if err: b[err[0],err[1],err[2]-lo]+=1
    while t<t1:
        s=sum(np.roll(b,q,i) for i in range(3) for q in (1,-1)); a,b=b,((s+1)//3-a)%8; t+=1
        for j,(T,_) in enumerate(cases):
            if t-T in (430,431): got[j]=got.get(j,0)|int(b[j,0,-4-lo]!=3)
    return [got[j] for j in range(4)]==[c[1] for c in cases], bool((a==f(t-1,True)).all() and (b==f(t,True)).all())
