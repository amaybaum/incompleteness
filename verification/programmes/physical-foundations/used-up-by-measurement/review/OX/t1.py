"""One device.  All 512 histories of three cycles, slots 4 ticks (smallest allowed), raw rule."""
import itertools, numpy as np
from sim import *
H3=list(itertools.product(itertools.product((0,1),repeat=3),repeat=3)); Q=4; T0=lambda j,s:2+Q*(4*j+s)+2*j     # timetable incl. one answer per cycle
def lanes_of(h,ask=None):
    q=[];f=[]
    for j,(c,a,b) in enumerate(h):
        for s in ((2*c,2*c+1) if ask is None else ask): q.append(2+Q*(4*j+s))
        f+=[2+Q*(4*j+a),2+Q*(4*j+2+b)]
    return q,f,[]
for rnd in (0,1):
    w=world(110,0,[lanes_of(h) for h in H3],False,(-3,3,-1,3),np.random.default_rng(9) if rnd else None,top=40)
    hs=(1,2,17,40); r=run(w,110,0,[(-1,1,0)]+[(-2,1,h) for h in hs]); bad=rec=0
    for k,h in enumerate(H3):
        bad+=ticks(r,0,k)!=[T0(j,2*c+(a,b)[c])+1 for j,(c,a,b) in enumerate(h)]
        for i,z in enumerate(hs):
            for j,(c,a,b) in enumerate(h):
                v=(a,b)[c]; rec+=[bool(r[T0(j,s)+z,1+i,k]) for s in range(4)]!=[not c,(not c) and bool(v),bool(c),bool(c and v)]
    print('one device, 512 histories,','random values outside the rod' if rnd else 'stripes',': wrong selections',bad,'wrong record looks',rec)
# is the question exclusive?  send ALL FOUR question signals: both facts in one cycle
w=world(110,0,[lanes_of(h,(0,1,2,3)) for h in H3],False); r=run(w,110,0,[(-1,1,0)]); ok=0
for k,h in enumerate(H3):
    e=[];d=0
    for j,(c,a,b) in enumerate(h):
        for s in (a,2+b): e.append(2+Q*(4*j+s)+2*d+1); d+=1
    ok+=ticks(r,0,k)==e
print('all four slots asked: BOTH facts answered in every cycle,',ok,'of 512')
# the choice by a hand: three cycles, all 512, slots 12, cycle 60, height -5, raw rule
Q=12;P=60;hand={};hh=[]
for k,h in enumerate(H3):
    f=[]
    for j,(c,a,b) in enumerate(h):
        f+=[30+P*j+Q*a,30+P*j+Q*(2+b)]
        for s in (2*c,2*c+1): hand.setdefault((30+P*j+Q*s+2*j-5,-5),[]).append(k)
    hh.append(([],f,[]))
r=run(world(230,0,hh,False,hand=hand),230,0,[(-1,1,0)])
print('hand, one device: wrong',sum(ticks(r,0,k)!=[30+P*j+2*j+Q*(2*c+(a,b)[c])+1 for j,(c,a,b) in enumerate(h)] for k,h in enumerate(H3)),'of 512')
