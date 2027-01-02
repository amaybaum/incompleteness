"""Question put in by a hand at height -L, clock times fixed in advance, raw rule.  Is the answer still recorded?  Does device 2 act rightly?"""
import itertools, numpy as np
from t2 import *
H3=list(itertools.product(itertools.product((0,1),repeat=3),repeat=3)); P=60
print('one device, three cycles, all 512: lead L, wrong answers, histories whose question lane does NOT show question and answer (distance 12 for 1, 14 for 0)')
for Lh in (3,5,6,7,8,9,10,11,12,13,14,20):
    hand={};hh=[]
    for k,h in enumerate(H3):
        f=[]
        for j,(c,a,b) in enumerate(h):
            f+=[40+P*j+Q*a,40+P*j+Q*(2+b)]
            for s in (2*c,2*c+1): hand.setdefault((40+P*j+Q*s+2*j-Lh,-Lh),[]).append(k)
        hh.append(([],f,[]))
    r=run(world(260,0,hh,False,hand=hand,top=10),260,0,[(-1,1,0),(-2,1,10)]); bad=rec=0
    for k,h in enumerate(H3):
        t=[40+P*j+2*j+Q*2*c for j,(c,a,b) in enumerate(h)]; v=[(a,b)[c] for c,a,b in h]
        bad+=ticks(r,0,k)!=[t[j]+Q*v[j]+1 for j in range(3)]
        rec+=ticks(r,1,k)!=[u for j in range(3) for u in (t[j]+10,t[j]+10+Q+2*(1-v[j]))]
    print('  L',Lh,':',bad,rec)
rng=np.random.default_rng(5); hs=[[one[i] for i in rng.integers(0,128,3)] for _ in range(512)]; T=720
print('two devices, three cycles, 512 random histories: lead L, histories with a wrong or missing answer or act')
for Lh in (5,6,7,8,10,12,14,16,18,19,20,24):
    hand={};hh=[]
    for k,h in enumerate(hs):
        q,f,p=sched(h); hh.append(([],f,p))
        for j,(c,a,b,F) in enumerate(h):
            for d in (0,1):
                for i in (0,1): hand.setdefault((B0+20+244*j+4*Q*d+2*d+Q*(2*c+i)-Lh,-Lh),[]).append(k)
    hh=[(q,[x+20 for x in f],[x+20 for x in p]) for q,f,p in hh]
    r=run(world(T+20,H,hh,hand=hand),T+20,H,[(-1,1,0),(-3,1,H)])
    n1=sum(ticks(r,0,k)!=[B0+20+244*j+50*d+Q*(2*c+(a,b)[c])+1 for j,(c,a,b,F) in enumerate(h) for d in (0,1)] for k,h in enumerate(hs))
    print('  L',Lh,': answers wrong',n1,' answers or acts wrong',sum(not good(h,ticks(r,0,k),ticks(r,1,k),B0+20) for k,h in enumerate(hs)))
