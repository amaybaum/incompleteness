"""Own check of depth/D3 (law M+): fresh seeds, own bookkeeping of energy, momentum, colour, matter, own body finder.
Uses only the update routine `run` of law.cpp through world.World; all measurements are written anew."""
import sys,os,time,numpy as np
from collections import deque
here=os.path.dirname(os.path.abspath(__file__))
for d in (os.path.join(here,'..','D3'),os.path.join(here,'..','depth','D3')):
    if os.path.exists(os.path.join(d,'world.py')): sys.path.insert(0,d)
import world as Wd
t0=time.time(); ok=True
def say(c,s):
    global ok; ok&=bool(c); print("ok  " if c else "BAD ",s,flush=True)
D=[(0,1),(0,-1),(1,1),(1,-1),(2,1),(2,-1)]
def books(W):
    kind=np.where(W.m==1,1+W.s.astype(int),0); E=0
    for a in range(3): E+=np.count_nonzero(kind!=np.roll(kind,1,a))
    P=[0,0,0]; col=int(W.s.sum())
    for b,(a,sg) in enumerate(D):
        g=(W.g>>b)&1; p=(W.p>>b)&1; n=int(g.sum())+int(p.sum()); E+=n; P[a]+=sg*n; col+=int((((W.c>>b)&1)&p).sum())
    return E+int(W.r.sum()),tuple(P),col,int(W.m.sum())
def body(m):
    seen=np.zeros(m.shape,bool); best=[]; S=m.shape
    for c in zip(*np.nonzero(m)):
        if seen[c]: continue
        seen[c]=True; q=deque([c]); comp=[c]
        while q:
            v=q.popleft()
            for a,sg in D:
                u=list(v); u[a]=(u[a]+sg)%S[a]; u=tuple(u)
                if m[u] and not seen[u]: seen[u]=True; q.append(u); comp.append(u)
        if len(comp)>len(best): best=comp
    return best
def start(L,n,rng):
    W=Wd.World((L,)*3,n,rng); W.m=(rng.random(W.sh)<.15).astype(np.uint8); W.s=(rng.integers(0,2,W.sh)*W.m).astype(np.uint8)
    p=np.zeros(W.sh,np.uint8); c=p.copy()
    for b in range(6):
        u=rng.random(W.sh)<.1; p|=(u*(1<<b)).astype(np.uint8); c|=((u&(rng.random(W.sh)<.5))*(1<<b)).astype(np.uint8)
    W.p=p; W.c=c; return W
def look(W):
    b=body(W.m); M=int(W.m.sum()); idx=tuple(np.array(b).T); out=M-len(b); return len(b)/M,out/(W.m.size-len(b)),abs(2*W.s[idx].mean()-1)
Wd.L.seed(987654321)
rng=np.random.default_rng(20261231)
W=start(24,.2,rng); b0=books(W); keep=[getattr(W,v).copy() for v in 'msrgpc']; W.run(2000); b1=books(W)
say(b0==b1,f"sealed box, 2000 ticks: energy, momentum, colour + spin, matter exact {(int(b1[0]),)+b1[1:]}")
sh=look(W); W.run(2000,inv=1); say(all(np.array_equal(a,getattr(W,v)) for a,v in zip(keep,'msrgpc')),f"run back bit by bit to the start; largest body before going back {sh[0]:.2f} of the matter")
W.run(2000); i=(3,4,5); W.g[i]^=1; W.run(2000,inv=1); s2=look(W); say(s2[0]>.3,f"one gas bit changed: the backward run does not find the disorder again, largest body {s2[0]:.2f}")
for n,hot in ((.2,0),(.4,1)):
    res=[]
    for k in range(int(sys.argv[1]) if len(sys.argv)>1 else 3):
        W=start(24,n,rng); W.run(20000,open_=2); res.append(look(W))
    good=sum(a>=.6 and v<.05 and s>=.6 for a,v,s in res)
    print("     gas %.2f:"%n," ".join("(body %.2f, matter outside %.3f, spin %.2f)"%r for r in res))
    say(good==0 if hot else good>=1,f"gas {n}: {good} of {len(res)} meet all three criteria")
print("all as expected" if ok else "NOT as expected"); print("seconds",round(time.time()-t0),file=sys.stderr)
