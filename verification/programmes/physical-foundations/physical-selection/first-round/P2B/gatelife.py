import numpy as np
from gate import run
rng=np.random.default_rng(4)
for q in (128,256,512):
    r=[]
    for f in (.001,.003,.01,.03,.06):
        w=int(f*q*q); ok=tot=0
        for _ in range(3 if q<512 else 1):
            ab,out,_=run('sum',q,1,w,0,rng,L=36); g=(out[:,0]<.025).astype(int); ok+=(g==ab.prod(1)).sum(); tot+=len(g)
        r.append((f,w,round(ok/tot,2)))
    print('q',q,'(age/q^2, age, share right)',r)
# after the gate: how fast does the place become clean again?  same noise with and without the gate
from rules import *
q=4096;L=64;c=q//2;X=rng.integers(-1,2,(L,)*3)+c;P=rng.integers(-1,2,(L,)*3)+c;U,V=X.copy(),P.copy()
U[31,32,32]+=int(.45*q);U[33,32,32]+=int(.45*q);V[32,32,32]-=int(.275*q);U%=q;V%=q
for t in range(1,65):
    X,P=step_sum(X,P,q),X;U,V=step_sum(U,V,q),U
    if t in(1,2,4,8,16,32,48,64): d=wrap(U-X,q+1)[29:36,29:36,29:36]; print('tick',t,'rms change near the gate / q',round(float(np.sqrt((d**2.).mean())/q),5))
