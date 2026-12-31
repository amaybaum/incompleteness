# can a thick block hide the state of its central cell? pairs of worlds that differ only in the centre of a 7^3 block, random known surroundings (box 23^3, vacuum outside)
import numpy as np
rng=np.random.default_rng(11); N=23; M=N+2; h=M//2; r=3
def step(P,C):
    s=np.zeros(C.shape,np.uint8)
    for a in range(3):
        for d in(1,-1): s+=np.roll(C,d,a)
    n=P^((s>=2)&(s<=4)); return n
g=np.indices((M,M,M))-h; l=g.sum(0); blk=(abs(g)<=r).all(0); box=(abs(g)<=N//2).all(0)
kinds={"zeros":lambda t:l*0,"ones":lambda t:l*0+1,"wave 0011 (every count is 3)":lambda t:(((l+t)%4)>=2)*1,"random":lambda t:rng.integers(0,2,l.shape),"checkerboard":lambda t:(l+t)%4//2*0+(g[0]+g[1])%2}
for name,f in kinds.items():
    first=[];both=[]
    for k in range(6):
        P=rng.integers(0,2,l.shape).astype(bool)&box;C=rng.integers(0,2,l.shape).astype(bool)&box
        P[blk]=f(-1)[blk];C[blk]=f(0)[blk]; Q=P.copy();D=C.copy(); D[h,h,h]^=True; a=b=None
        for t in range(1,401):
            P,C=C,step(P,C);Q,D=D,step(Q,D); e=(P!=Q)|(C!=D)
            if a is None and (e&~blk).any(): a=t
            if a and e[:h-r].any() and e[h+r+1:].any(): b=t;break
        first.append(a);both.append(b)
    print(f"{name:32s} first seen outside {first}  in both outer parts {both}")
