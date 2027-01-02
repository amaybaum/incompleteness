"""Both late inputs by hand, raw rule: question flips at height -L, plan flips at height H+K, all at clock times fixed in advance.
The plan is put in after device 1 has already answered.  Exhaustive over two cycles for one pair (L,K)."""
import itertools, numpy as np, ctypes
import sim
from t2 import *
def go(hs,Lq,Kp,T,**kw):
    hand={};hh=[];S=20; pf={}
    for k,h in enumerate(hs):
        q,f,p=sched(h); hh.append(([],[x+S for x in f],[]))
        for j,(c,a,b,F) in enumerate(h):
            for d in (0,1):
                for i in (0,1): hand.setdefault((B0+S+244*j+50*d+Q*(2*c+i)-Lq,-2,1,-Lq),[]).append(k)
        per=0
        for j,x in enumerate(h):                       # plan: arrival times at device 2 with the known delay 2 per earlier cycle
            n=len(sched([x])[2])
            for s in p[per:per+n]: hand.setdefault((s+S+2*j-Kp,-3,0,H+Kp),[]).append(k)
            per+=n
    X,z0,L,_,_=world(T,H,hh,**kw); ev=sorted(hand); Fl=np.array([(t,x+OX,y+OY,z+z0) for t,x,y,z in ev],np.int32); M=alig((len(ev),W))
    for i,e in enumerate(ev):
        for k in hand[e]: M[i]^=bit(k)
    r=run((X,z0,L,Fl,M),T,H,[(-1,1,0),(-3,1,H)])
    return sum(not good(h,ticks(r,0,k),ticks(r,1,k),B0+S) for k,h in enumerate(hs))
rng=np.random.default_rng(6); hs=[[one[i] for i in rng.integers(0,128,3)] for _ in range(512)]
for K in (6,10,20,40,44,48,50,56,64,80): print('question hand 10 below device 1, plan hand',K,'above device 2: bad',go(hs,10,K,740),'of 512')
# near hand: the false acts are exactly those with plan F(c,0)=0, F(c,1)=1 and answer 1 (act in the first half delays the questions of the second)
bad=lambda h:any(F[2*c+1] and not F[2*c] and (a,b)[c] for c,a,b,F in h); print('predicted for a near plan hand',sum(map(bad,hs)),'of 512')
two=list(itertools.product(one,repeat=2)); print('both by hand (10, 50), ALL pairs of cycles: bad',sum(go(two[i:i+512],10,50,490) for i in range(0,16384,512)),'of',len(two))
print('the same, random values outside 11x5 columns, 512: bad',go([h[:2] for h in hs],10,50,490,rod=(-7,3,-1,3),rng=rng))
