# is there a finite pattern on the stripes that stays in place (a memory)?  small blocks, two slices
from g2 import *
from collections import Counter
import random
rng=random.Random(2);cnt=Counter();ex={}
def fate(P0,C0,T=100,W=15):
    P,C=set(P0),set(C0);lim=60*2+200
    for t in range(T):
        P,C=step3(P,C)
        if len(C)>250: return 'grows'
    near=[c for c in C|P if abs(c[2])<W]
    if near: return 'something stays, %s'%('few cells' if len(C)<30 else 'many cells')
    R,L=rl(P,C,T); return 'all leave' if len(R)+len(L)==len(C) else 'other'
cells=[(x,y,z) for x in range(2) for y in range(2) for z in range(3)]
pool=[(s,c) for s in(0,1) for c in cells if (sum(c)+s)%2==0]
print(len(pool),'cells of one sublattice in a 2x2x3 box, all',2**len(pool),'patterns')
for m in range(1,2**len(pool)):
    P={c for i,(s,c) in enumerate(pool) if m>>i&1 and s==0};C={c for i,(s,c) in enumerate(pool) if m>>i&1 and s==1}
    f=fate(P,C);cnt[f]+=1
    if f.startswith('something') and f not in ex: ex[f]=(P,C)
print(cnt,ex)
