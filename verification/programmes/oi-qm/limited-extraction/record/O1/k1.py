import random, copy
from ri import *
r=random.Random(4); bad=0; steps=0; fl=0; ct=collections.Counter()
for t in range(15):
    W=[]; 
    for _ in range(r.randint(4,16)):
        q=P((r.randint(-6,6),r.randint(-6,6)),x=r.randint(0,1),p=r.choice([None,0,1]),h=r.choice([0,0,0,1,3,6])); 
        q.r=[r.randint(-2,2),r.randint(-2,2)]; q.l=list(q.r) if r.random()<.7 else [r.randint(-2,2),r.randint(-2,2)]; W.append(q)
    n=r.randint(2,4); k=len(W); z=(r.randint(-8,0),r.randint(-6,6))
    for i in range(n): W.append(P((z[0]+5*i,z[1]),x=1))
    for i in range(n-1): bond(W,k+i,k+i+1,0)
    e=cons(W); f0=full(W); T=25
    for s in range(T):
        f=full(W); lg=[]; fl+=step(W,(),lg); steps+=1
        for a in lg: ct[(a[2]!=a[3],a[4])]+=1
        if cons(W)!=e or not legal(W): bad+=1
        X=copy.deepcopy(W); back(X); bad+=full(X)!=f
    for s in range(T): back(W)
    bad+=full(W)!=f0
print('crowds: steps',steps,'bond flips',fl,'faults (energy, momentum, bond law, inverse):',bad,'contacts by (one fast, one empty):',dict(ct))
