"""X4 checks: border facts of the raw rounded rule, the library reader, dates, fading danger, persistence (second program), lane."""
import itertools,random,math
import numpy as np
from lanex import table
bad=[]
def ck(name,ok): print(('ok   ' if ok else 'FAIL ')+name); ok or bad.append(name)
tog=lambda s:(s+1)//3%2
ck('three more ones always reverse the step',all(tog(k+3)!=tog(k) for k in range(4)))
def S(a): return sum(np.roll(a,s,ax) for ax in (0,1,2) for s in (1,-1))
def step(o,n): return n,o^((S(n)+1)//3%2)
rng=np.random.default_rng(1)
# quiet wall: two planes hold for ever against random matter; one plane does not
def wall(th,T=60):
    a=rng.integers(0,2,(16,16,16));b=rng.integers(0,2,(16,16,16));a[:,:,:th]=b[:,:,:th]=0
    for _ in range(T):
        a,b=step(a,b)
        if b[:,:,:th].any(): return False
    return True
ck('zero wall of two planes holds 60 ticks against random matter on both sides (5 runs)',all(wall(2) for _ in range(5)))
ck('control: a wall of one plane does not hold',not wall(1))
# finite region: outer zeros against outer ones
def corner():
    D=rng.integers(0,2,(12,12,12)).astype(bool); D[[0,-1]]=0;D[:,[0,-1]]=0;D[:,:,[0,-1]]=0
    c0,c1=rng.integers(0,2,(2,12,12,12)); x,y,z=max(map(tuple,np.argwhere(D))); r=[]
    for o in (0,1):                                         # only the three upper neighbours, all outside D, are changed
        for u in ((x+1,y,z),(x,y+1,z),(x,y,z+1)): assert not D[u]; c1[u]=o
        r.append(step(c0,c1)[1][x,y,z])
    return r[0]!=r[1]
ck('random finite regions: the extreme cell steps differently under three outer zeros and three outer ones (50)',all(corner() for _ in range(50)))
# library reader
def fwd(w):
    a,E,m,p,d,r=w; r^=a[p]                                  # forget the fact of the old place
    if d and p<m: p+=1
    elif d: m+=1; d=0                                       # at the frontier: fact m was new; turn
    elif p: p-=1
    else: d=1
    r^=a[p]; e=(d,int(d and p==0),r&d)
    assert E[0]==(0,0,0); return (a,((0,0,0),)+(e,)+E[1:-1] if False else E[1:]+(e,),m,p,d,r)
def bwd(w):
    a,E,m,p,d,r=w; e=E[-1]; assert e==(d,int(d and p==0),r&d); E=((0,0,0),)+E[:-1]; r^=a[p]
    if d and p: p-=1
    elif d: d=0
    elif m==p+1: m-=1; d=1
    else: p+=1
    return (a,E,m,p,d,r^a[p])
def lib(T,seed):
    g=random.Random(seed); a=tuple(g.getrandbits(1) for _ in range(T)); w=s=(a,((0,0,0),)*T,0,0,1,a[0])
    out=[];vis={}
    for t in range(T): w=fwd(w); out.append(w[1][-1]); vis.setdefault(w[3],[]).append(t)
    v=w
    for t in range(T): v=bwd(v)
    n=None;good=0;wrong=0                                   # read the output word alone: count since the last start flag = date
    for d,f,b in out:
        if f:n=0
        elif d and n is not None:n+=1
        if d and n is not None: good+=a[n]==b; wrong+=a[n]!=b
    gap=max(y-x for x,y in zip(vis[0],vis[0][1:]) if y>T//2)
    return v==s,good,wrong,w[2],gap/T
r=[lib(T,3) for T in (400,1600,6400)]
print('     reversed, right (date,bit), wrong, facts read, longest gap/age:',r)
ck('library reader: reversible, every output pair (date, bit) right, facts read keep growing, gap/age falls',all(x[0] and x[2]==0 for x in r) and r[0][3]<r[1][3]<r[2][3] and r[0][4]>1.8*r[1][4]>3.2*r[2][4])
# dates of W4's echo word are the digits of a clock
def echo(a,n):
    while n%2: n//=2
    return a[n//2]
a=[random.Random(2).getrandbits(1) for _ in range(3000)]
def date(n): s=bin(n+1)[2:].rstrip('0')[:-1]; return int(s,2) if s else 0
ck('echo word: date = binary clock n+1 without its last 1 and the zeros behind it',all(echo(a,n)==a[date(n)] and any(n+1==2**k*(2*date(n)+1) for k in range(13)) for n in range(5000)))
# fading danger
p=1.0
for n in range(100000): p*=1-1/(n+2)**2
ck('danger 1/(n+2)^2 > 0 at every tick, still intact with chance 1/2 (%.6f)'%p,abs(p-.5)<1e-4)
# persistence, second program (numpy, tables by float mean) against persist.cpp, tick <= 12
L=40;keep=np.zeros(13)
for run in range(24):
    a=rng.integers(0,2,(L,)*3,dtype=np.int8);b=rng.integers(0,2,(L,)*3,dtype=np.int8);q=np.ones((L,)*3,bool);keep[0]+=q.mean()
    for t in range(1,13):
        o=a;a,b=step(a,b); q&=(b!=o); keep[t]+=q.mean()
keep/=24
ref=[]; on=False
for l in open('persist2.log'):
    if l.startswith('cell always'): on=True;continue
    if on and l[:3]==' T ': continue
    if on:
        if not l.startswith(' '): break
        ref.append(float(l.split()[1]))
ref=[x/ref[0] for x in ref]
ck('persistence of the toggling order agrees with persist.cpp (tick 4 %.4f/%.4f, tick 12 %.4f/%.4f)'%(keep[4],ref[4],keep[12],ref[12]),all(abs(keep[t]-ref[t])<.03*ref[t] for t in range(13)))
h=[1-ref[t+1]/ref[t] for t in range(64)]
ck('danger for that order falls from %.3f to %.3f and flattens (h - 0.37/t: %.3f %.3f %.3f)'%(h[0],h[60],h[24]-.37/24,h[40]-.37/40,h[60]-.37/60),h[60]<h[0]/2.5 and abs(h[40]-.37/40-h[60]+.37/60)<.002)
# box of 27 cells: every 3000th of the 346053 hardest contents (box3.cpp) is broken by the slow second program too
from shield import simulate
import re
C=list(itertools.product((-1,0,1),repeat=3)); g=random.Random(4); worst=0; hard=[int(x,16) for x in open('hard.txt')]; un=0
for h in hard:
    c={((sum(p))%2,p):h>>i&1 for i,p in enumerate(C)}; ref_=simulate(3,c,10,'0',0)
    for k in range(400):
        o=('h',g.randrange(1,256)) if k%4==0 else ('r',g.randrange(10**9))
        if simulate(3,c,10,*o)!=ref_: break
    else: un+=1
    worst=max(worst,k+1)
ck('27-cell box: %d hard contents, all penetrated within 10 ticks (unbroken %d, most tries %d)'%(len(hard),un,worst),un==0)
# lane
t=table(12)
ck('lane above a quiet border: a silent past never excludes an arrival (some start continues with an arrival, some with silence)',all(any(len(k)<4 for k in c) and any(len(k)>0 for k in c) for c in t.values()))
print('all as expected' if not bad else 'FAILED: %s'%bad)
