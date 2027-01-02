import numpy as np
from stats import ns,evo,L,D
rng=np.random.default_rng(11); m=(D<=14)&((D%2)==0); R=[]
for s in range(128):
    S={i for i in range(7) if s>>i&1}
    if sorted(6-i for i in S)<sorted(S): continue
    l=np.array([i in S for i in range(7)],dtype=np.int8); v=[]
    for k in range(16):
        X=(rng.random((L,)*3)<.5).astype(np.int8);Y=(rng.random((L,)*3)<.5).astype(np.int8);Z=Y.copy();Z[L//2,L//2,L//2]^=1
        v.append((evo(X,Y,l,14)[1]!=evo(X,Z,l,14)[1])[m].mean())
    R.append((float(np.mean(v)),float(np.std(v)/4),''.join(map(str,sorted(S))) or '-'))
R.sort()
for i,r in enumerate(R): print(i+1,r[2],round(r[0],3),'+-',round(r[1],3))
