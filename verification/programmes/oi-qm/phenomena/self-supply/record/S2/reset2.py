import numpy as np, itertools, sys
from reset import R2,step,bg
rng=np.random.default_rng(1)
def testw(slots,T=40,N=12,win=8,maxB=256,states=None):
    """slots=[(x,y,z,s)], s=0 older. all (or random) states."""
    Z=2*T+30; c=(N//2,N//2,Z//2); k=len(slots)
    if states is None: states=np.arange(1<<k) if (1<<k)<=maxB else rng.integers(0,1<<k,maxB)
    B=len(states)
    S=[np.repeat(bg(t,N,N,Z)[None],B,0) for t in (-1,0)]
    for i,(x,y,z,s) in enumerate(slots): S[s][:,c[0]+x,c[1]+y,c[2]+z]^=(states>>i&1).astype(bool)
    P,C=S; first=None
    for t in range(1,T+1):
        P,C=step(P,C)
        d=(P^bg(t-1,N,N,Z)[None])|(C^bg(t,N,N,Z)[None])
        near=d[:,:,:,c[2]-win:c[2]+win+1].reshape(B,-1).sum(1)
        if (near==0).all():
            if first is None: first=t
        else: first=None
    return dict(clean=int((near==0).sum()),B=B,full=(B==1<<k),near=int(near.max()),first=first,far=int(d.reshape(B,-1).sum(1).max()))
if __name__=="__main__":
    for shape in [(1,1,1),(1,1,2),(1,1,4),(2,1,1),(1,2,1),(2,2,1),(3,1,1),(3,3,1),(2,1,2),(2,2,2),(4,1,1),(2,2,3),(3,3,3)]:
        for w in (0,1):
            sl=[(x,y,z,s) for x in range(shape[0]) for y in range(shape[1]) for z in range(shape[2]) for s in (0,1) if (x+y+z+s)%2==w]
            print(shape,'world',w,len(sl),testw(sl))
