from core import *
C=np.array([2,1,1,0]); F=lambda v:(2*v-(v%4)+8*C[v%4])%48
t=np.arange(-160,260)
# (1) abstract reader for the co-launched block: first miss in each colour, five samples
def cl(s,T,n=48):
    u=t-T; win=(u>=0)&(u<n); return ((np.where(win,(-u-8*s+F(u)),0)%48)<24).astype(int)
for s in (0,1,2,4):
    r=[]
    for T in (0,1):
        h=cl(s,T); fire=0
        for p in (0,1):
            x=h[(t%2)==p]; k=np.argmin(x) if (x==0).any() else None
            if k is not None and ''.join(map(str,x[k:k+5])) in ('01011','00000'): fire=1
        r.append(fire)
    print('source',s,'fires',r)
# (2) unmodified analyser train started L ticks before the source: smallest lead that certifies B
def h2(s,T,L,red):
    u=t-T; v=u+L-L  # same profile F(u), window opened L ticks earlier (continued backwards)
    x=(np.where((u>=-L)&(u<48),F(u),0)+np.where((u>=0)&(u<48),-u-8*s,0))%48
    return x if red=='raw' else (x<24).astype(int)
for red in ('raw','clicks'):
    out=[]
    for L in range(0,13):
        A=[set(),set()]
        for s in (0,2):
            for T in range(-60,61):
                h=h2(s,T,L,red)
                for p in(0,1): A[p].add(h[(t%2)==p].tobytes())
        g=[all(any(h2(s,T,L,red)[(t%2)==p].tobytes() not in A[p] for p in(0,1)) for T in range(-3,4)) for s in(1,4)]
        out.append(all(g))
    print('lead',red,out)
# (3) free-running analyser: latest tick (after launch) at which the decision is safe, clicks only
from collections import defaultdict
def h3(s,T,T0):
    u=t-T; return ((F(t-T0)+np.where((u>=0)&(u<48),-u-8*s,0))%48<24).astype(np.uint8)
Aall=[[],[]]
for T0 in range(24):
    for s in (0,2):
        for T in range(-100,150):
            h=h3(s,T,T0)
            for p in(0,1): Aall[p].append(h[(t%2)==p])
Aall=[np.unique(np.array(x),axis=0) for x in Aall]
worst=0;tot=[]
for T0 in range(24):
    for s in(1,4):
        for T in(0,1):
            h=h3(s,T,T0); best=10**9
            for p in(0,1):
                x=h[(t%2)==p]; tt=t[(t%2)==p]
                eq=np.cumprod(Aall[p]==x,axis=1).any(axis=0)  # some A history still agrees
                k=np.argmin(eq) if not eq.all() else None
                if k is not None: best=min(best,tt[k]-T)
            tot.append(best)
print('free-running: decision delay after launch min/max',min(tot),max(tot))
