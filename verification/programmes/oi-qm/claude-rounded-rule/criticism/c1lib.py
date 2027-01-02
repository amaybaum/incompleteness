import numpy as np
from collections import defaultdict
NB=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(a,b):  # a now, b before -> next
    S=defaultdict(int)
    for (x,y,z),v in a.items():
        for d in NB: S[x+d[0],y+d[1],z+d[2]]+=v
    n={}
    for p in set(S)|set(b):
        v=(S.get(p,0)+1)//3-b.get(p,0)
        if v:n[p]=v
    return n,a
def load(f):
    L=open('../B2/pat/'+f+'.txt').read().split('\n'); h=list(map(int,L[0].split())); s=({},{})
    for l in L[1:]:
        r=l.split()
        if len(r)==5: s[int(r[0])][tuple(map(int,r[1:4]))]=int(r[4])
    return h,s[1],s[0]
def E(a,b):
    return sum(v*v for v in a.values())+sum(v*v for v in b.values())-sum(v*b.get((p[0]+d[0],p[1]+d[1],p[2]+d[2]),0) for p,v in a.items() for d in NB)/3
mv=lambda a,d,s=1:{(p[0]+d[0],p[1]+d[1],p[2]+d[2]):s*v for p,v in a.items()}
diag=({(0,0,0):-2},{(1,0,0):-1,(0,1,0):-1,(0,0,1):-1})
