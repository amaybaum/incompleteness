"""The surroundings (three values, ring of 4, sites 0 and 2, all known) for which XX and PP are not both visible within 60 ticks: which one is visible?"""
import numpy as np, itertools as I
q,L=3,4
def traj(b,x,T=60):
    h=[]
    for _ in range(T):
        n=tuple((x[i-1]+(x[(i+2)%L] if x[(i+1)%L]==0 else x[(i+1)%L])-b[i])%q for i in range(L)); b,x=x,n; h.append((x[1],x[3]))
    return tuple(h)
for b1,b3,x1,x3 in I.product(range(3),repeat=4):
    C={}
    for b0,b2,x0,x2 in I.product(range(3),repeat=4): C.setdefault(traj((b0,b1,b2,b3),(x0,x1,x2,x3)),set()).add((x0==x2,b0==b2,x0,x2,b0,b2))
    f=[all(len({z[k] for z in c})==1 for c in C.values()) for k in(0,1)]
    if not all(f): print('before',(b1,b3),'now',(x1,x3),'XX visible',f[0],'PP visible',f[1],'largest class',max(len(c) for c in C.values()))
