import numpy as np
from d import st
rng=np.random.default_rng(9);L=20;T=12;found=[];und=0
pr={}
for b in(1,-1):
    p=np.zeros((4,L,L),int);p[0,3,10]=b
    q=p
    for t in range(T):q=st(q,2)
    pr[b]=(p,q)
for n in range(6001):
    a=np.zeros((4,L,L),int)
    if n:
        for _ in range(5): a[rng.integers(4),rng.integers(7,11),rng.integers(8,12)]=rng.choice((-1,1))
    f={}
    for b in(1,-1):
        x=a+pr[b][0]
        for t in range(T):x=st(x,2)
        f[b]=x-pr[b][1]; 
        if x[0,3+T,10]!=b: f=None;break
    if f is None: continue
    und+=1
    if np.any(f[1]!=f[-1]):
        found.append(n)
        if len(found)==1: ex=(np.argwhere(a!=0).tolist(),a[a!=0].tolist(),np.argwhere(f[1]!=f[-1]).tolist())
print('T5 devices',n,'both signs pass unchanged',und,'of these sign recorded',len(found),'empty device recorded',0 in found);print(ex if found else '')
