import itertools, copy
from ri import *
from k2 import machine
# (1) the PLACE of the body decides: a second full pair flies up column 17; the body's 2nd particle is there only if the first fact pushed the body
for (x,p) in [(0,1),(1,0)]:
    res=[]
    for (a,b) in [(0,0),(0,1),(1,0),(1,1)]:
        S=P((17,-80),(0,2),a,b,tag='S'); L=P((17,-4*46),(0,4),0,None)
        W=machine([(x,p),(0,0)],[3,3],extra=[S,L]); e=cons(W)
        for t in range(60): step(W)
        s=[q for q in W if q.tag=='S'][0]; res.append(((a,b),'rests at' if s.r==[0,0]==s.l else 'flies on',s.x if s.p is None else 'no fact')); assert cons(W)==e
    print('first fact',x,'-> second pair:',res)
# (2) warm pair hit by a loose particle of unknown speed: all inner states with numbers in -1..1, total momentum 0
tab=collections.Counter(); odd=0; many=0; opened=0; cent=0
for v in (2,4):
    for n in itertools.product((-1,0,1),repeat=4):
        if sum(n): continue
        r1,r2,l1,l2=n; W=[P((0,0),x=1),P((5+l1-r2,0),x=1),P((0,0),(v,0),x=1)]
        W[0].r=[r1,0];W[0].l=[l1,0];W[1].r=[r2,0];W[1].l=[l2,0]; bond(W,0,1,0); e=r2+l1; assert legal(W)
        c0=W[0].z[0]+W[1].z[0]; vs=[]; 
        for t in range(60):
            step(W); vs.append(W[2].r[0]+W[2].l[0])
        PP=sum(W[i].r[0]+W[i].l[0] for i in(0,1)); opened+=W[0].f is None; many+=len(set(vs))>1
        if len(set(vs))==1 and W[0].f: cent+= (W[0].z[0]+W[1].z[0]-c0)==60*PP
        if e%2: odd+=1; assert vs[-1]==v or len(set(vs))>1
        tab[(v,e,'P after',PP,'leaves with',vs[-1])]+=1
print('warm pair, v in {2,4}, 19 inner states each: bond opened',opened,'more than one contact',many,'odd e (first landing passes through)',odd,'centre moved exactly P*T/2 in',cent)
for k,v in sorted(tab.items()): print(k,v)
