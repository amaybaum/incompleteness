from dev import *
import random
random.seed(3)
d=dict(C=0x9669,D=0x6ff6,M=0x1ff8,type=1)
best=None;n=0
for t in range(60000):
    st=start(d);h=[]
    prev=None;ups=[]
    for k in range(9):
        a,b=[random.choice((random.getrandbits(16),random.getrandbits(16)|random.getrandbits(16),0,0xffff)) for _ in(0,1)]
        o=F(st[1],st[2])>>4&1
        if prev==0 and o: ups.append(k)
        prev=o;h.append((a,b));st,_=inner(st,a,b)
    if ups:
        n+=1
        if best is None or ups[0]<best[0]:best=(ups[0],h)
print('random runs with silent->fire when tick 0 is free too:',n,'of 60000')
if best:
    k,h=best;s=set().union(*[sites(w,x+1) for x,w in enumerate(start(d))]);tr=[]
    for a,b in h[:k+1]:
        s={p for p in s if 0<p[0]<5}|sites(a,0)|sites(b,5);s,f=lit_step(s);tr.append(int((2,1,1) in f))
    print('literal replay, centre firing by tick',tr,'drives',[('%04X'%a,'%04X'%b) for a,b in h[:k]])
