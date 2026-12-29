import random, copy, itertools
from ri import *
r=random.Random(8); res=collections.Counter(); C=[(0,0),(0,1),(1,0),(1,1)]
def cont(W,car):   # ids of particles that ever took part in a slot exchange as fast partner and met anybody later
    pass
for t in range(500):
    base=[]; 
    for _ in range(r.randint(5,9)):
        v=r.choice([(0,0),(2,0),(-2,0),(0,2),(0,-2),(4,0),(0,4),(-4,0),(0,-4),(0,4),(4,0)]); base.append(P((2*r.randint(-2,2)-2*0,2*r.randint(-2,2)),v,x=r.randint(0,1),p=None))
    a=len(base)-1; H=set(); met=False; exch=0
    for x,p in C:
        W=copy.deepcopy(base); W[a].x=x; W[a].p=p; hist=[]; waste=set()
        logs=[]
        for s in range(14):
            pf=[q.p is not None for q in W]; lg=[]; hist.append((s,W)); cpy=copy.deepcopy(W); hist[-1]=cpy
            step(W,(),lg)
            for i,j,fa,fb,mx in lg:
                if i in waste or j in waste: met=True
            for i,j,fa,fb,mx in lg:
                if (W[i].p is not None)!=pf[i]: waste.add(i if fa else j); exch+=1
        hist.append(copy.deepcopy(W)); logs.append((hist,waste)); H.add((tuple(visible(q,waste) if False else tuple((k.z,k.p is None,k.x if k.p is None and i not in waste else None) for i,k in enumerate(q)) for q in hist)))
    res[(len(H),'fast partner met somebody' if met else 'never met','exchange' if exch else 'no exchange')]+=1
for k,v in sorted(res.items()): print(k,v)
