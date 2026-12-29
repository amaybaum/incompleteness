import numpy as np
from c import *
rng=np.random.default_rng(1)
# D1
D=20;T=28;L=64
for m in(1,2):
  for n,R in((0,1),(.001,1500),(.01,1500)):
    g=gas(rng,(R,L,L),n);o=[]
    for c in(0,1):
        a=g.copy();put(a,(32,30),m)
        a[0,:,32-D,30]=c
        for t in range(T):a=step(a)
        o.append((~ok(a,(32,30),m),a[0,:,32-D+T,30]==1))
    print('D1 m',m,'n',n,'gone|0 %.3f gone|1 %.3f carrier unchanged|1 %.3f gone&unchanged|1 %.3f'%(o[0][0].mean(),o[1][0].mean(),o[1][1].mean(),(o[1][0]&o[1][1]).mean()))
# D2
L=64;T=48;A=(32,32)
geo=[(p,B) for p in((2,32,12),(2,33,12),(3,32,52),(3,33,52),(0,12,33),(1,53,33),(0,12,32),(1,53,32),(2,32,11),(2,33,11),(3,32,53),(3,33,53),(0,11,33),(1,54,33)) for B in [(32+s*r,32+o) for s in(1,-1) for r in(6,7,8,9) for o in(0,1,-1)]+[(32+o,32+s*r) for s in(1,-1) for r in(6,7,8,9) for o in(0,1,-1)]]
def run(useA,c,m,late=True):
    a=np.zeros((4,len(geo),L,L),np.int16)
    for i,(p,B) in enumerate(geo):
        if useA:put(a,A,m,0,i)
        put(a,B,m,0,i)
        if late:a[p[0],i,p[1],p[2]]+=1
    a[0,:,22,32]+=c
    for t in range(40):a=step(a)
    return np.array([ok(a[:,i:i+1],B,m)[0] for i,(p,B) in enumerate(geo)]),a[0,:,(22+40)%L,32]==1
for m in(1,2):
    r={(u,c):run(u,c,m) for u in(0,1) for c in(0,1)}
    w=r[1,0][0]!=r[1,1][0];wo=r[0,0][0]!=r[0,1][0]
    good=w&r[1,1][1];nl=run(1,0,m,False)[0]!=run(1,1,m,False)[0]
    print('D2 m',m,'layouts',len(geo),'B depends on command with A',w.sum(),'without A',wo.sum(),'with A only & carrier unchanged',(good&~wo).sum(),'of these also without late unit undecided (true use of stored record)',(good&~wo&~nl).sum())
# D3
L=128;U=((0,-1,0,-1),(1,1,0,-1),(3,1,0,1),(2,1,0,-1),(0,1,0,-1),(3,2,3,1))
def six(v,v2):
    a=np.zeros((4,1,L,L),np.int16);
    for p,x,y,s in U:a[p,0,64+x,64+y]+=s
    a[0,0,62,65]+=v;a[0,0,62-40,65]+=v2
    for t in range(56):a=step(a)
    k=a[0,0,62+56,65],a[0,0,22+56,65];b=a.copy();b[0,0,62+56,65]=0;b[0,0,78,65]=0;return k,b
k,b=six(1,0);k2,b2=six(-1,0);print('D3 exits',k[0],k2[0],'ends differ',bool((b!=b2).any()))
print('D3 second carrier recorded',[bool((six(v,1)[1]!=six(v,-1)[1]).any()) for v in(1,-1)],'second exits',[int(six(1,z)[0][1]) for z in(1,-1)])
