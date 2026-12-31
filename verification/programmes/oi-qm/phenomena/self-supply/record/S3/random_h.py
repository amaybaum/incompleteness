"""Fully random but exactly known surroundings: how often do both half spaces {x>=1} and {x<=0} determine the complete state of S=(0,0,0) at tick T? Torus side 2T+4."""
import numpy as np, sys, time
rng=np.random.default_rng(5)
def step(P,C):
    s=sum(np.roll(C,d,a) for a in(1,2,3) for d in(1,-1)); return C,(((s>=2)&(s<=4)).astype(np.int8))^P
for T,n in ((1,4000),(2,4000),(3,4000),(4,4000),(5,4000),(6,6000),(8,6000),(10,4000)):
    L=2*T+4;o=L//2;bad=0;done=0;b=max(20,min(500,3000000//L**3));one=0;t0=time.time()
    while done<n and time.time()-t0<25:
        P=rng.integers(0,2,(b,L,L,L),dtype=np.int8);C=rng.integers(0,2,(b,L,L,L),dtype=np.int8)
        fin=[]
        for k in(None,0,1):
            A,B=P.copy(),C.copy()
            if k==0:A[:,o,o,o]^=1
            if k==1:B[:,o,o,o]^=1
            for t in range(T):A,B=step(A,B)
            fin.append((A,B))
        ok=np.ones(b,bool)
        for k in(1,2):
            d=(fin[0][0]!=fin[k][0])|(fin[0][1]!=fin[k][1]); r=d[:,o+1:].any((1,2,3)); l=d[:,1:o+1].any((1,2,3)); ok&=r&l
        bad+=(~ok).sum();done+=b
    print(f'T={T} samples {done} not copied {bad} fraction {bad/done:.5f}',flush=True)
print('needed for k-wise uniform preparations (1/(4 e^2k)): k=2 0.0046, k=4 0.000084')
