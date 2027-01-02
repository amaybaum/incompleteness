# (a) more primes; (b) independent forward check of the pair with ONE fully known neighbour, step 2
import random, numpy as np
from s2 import *
rng=random.Random(9); r=(0,0,0); e=(1,0,0)
for q in (7,11,13,17,101): 
    w=W(3,q); print("slice, T=0, q",q,[ "".join(c for c in "xp" if fact(w,0,t,c,[],25,rng)) or "-" for t in (2,3)],"T=1 (before known)",[ "".join(c for c in "xp" if fact(w,1,t,c,[],25,rng)) or "-" for t in (1,2)],"one full neighbour, pair at 2:",pairf(w,0,2,[e],30,rng),flush=True)
def phi(w,z,t,what,k):
    f={}
    for key,v in z.items():
        g=(w.sh(k-1,r,-v) if what=="x" else w.sh(k,r,-v)) if key==STAR(3) else w.sh(k-1 if key[0]==0 else k,key[1:],-v)
        for n,c in g.items(): f[n]=(f.get(n,0)+c)%w.q
    return {n:c for n,c in f.items() if c}
L=21
for q in (2,3,5,7):
    w=W(3,q); t=2; ok=False
    for k in range(200):
        x=cand(w,0,t,"x",[e],rng,k); p=cand(w,0,t,"p",[e],rng,k)
        if not(x and p): continue
        B=w.supp(x,0,t,"x")|w.supp(p,0,t,"p"); x2=w.sol(B,0,t,"x",[e]); p2=w.sol(B,0,t,"p",[e])
        if x2 and p2: ok=True; break
    B2=w.supp(x2,0,t,"x")|w.supp(p2,0,t,"p"); good=True; reach=0
    for z,what in ((x,"x"),(p,"p"),(x2,"x"),(p2,"p")):
        a,b=phi(w,z,t,what,t-1),phi(w,z,t,what,t)
        reach=max([reach]+[max(map(abs,key[1:])) for key in z])
        for s in range(6):
            g=np.random.default_rng(s); u0=g.integers(0,q,(L,)*3); v0=g.integers(0,q,(L,)*3); u,v=u0,v0
            for _ in range(t): u,v=(sum(np.roll(u,k,i) for i in range(3) for k in (1,-1))-v)%q,u
            read=(sum(c*int(u[n]) for n,c in a.items())-sum(c*int(v[n]) for n,c in b.items()))%q
            want=int(u0[r] if what=="x" else v0[r])+sum(c*int((u0 if key[0]==0 else v0)[key[1:]]) for key,c in z.items() if key!=STAR(3))
            good&=read==want%q
    print("one full neighbour q",q,"regions",len(B),len(B2),"disjoint",not B&B2,"four readings right:",good,"known digits within",reach,"steps per axis")
