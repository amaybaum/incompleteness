import numpy as np, itertools, sys
def R2(n): return ((n>=2)&(n<=4))
def step(P,C):
    n=sum(np.roll(C,s,a).astype(np.int8) for a in (-1,-2,-3) for s in (1,-1))
    return C, P^R2(n)
def bg(t,X,Y,Z):
    x,y,z=np.ogrid[:X,:Y,:Z]; return np.broadcast_to(((t//2+x+y)%2).astype(bool),(X,Y,Z)).copy()
def test(cells,slot,T=30,N=12,win=6):
    """all 2^k states of the k cells on one slot (0 older,1 newer), stripes. returns #states clean near start at tick T, max dev near, dist"""
    Z=2*T+30; c=(N//2,N//2,Z//2); k=len(cells); B=1<<k
    S=[np.repeat(bg(t,N,N,Z)[None],B,0) for t in (-1,0)]
    for b in range(B):
        for i,(x,y,z) in enumerate(cells):
            if b>>i&1: S[slot][b,c[0]+x,c[1]+y,c[2]+z]^=True
    P,C=S; hist=[]
    first=None
    for t in range(1,T+1):
        P,C=step(P,C)
        zl=c[2]-win; zh=c[2]+win+1
        d=(P^bg(t-1,N,N,Z)[None])|(C^bg(t,N,N,Z)[None])
        near=d[:,:,:,zl:zh].reshape(B,-1).sum(1)
        obs=np.zeros(B,int)
        for (x,y,z) in cells: obs+=d[:,c[0]+x,c[1]+y,c[2]+z]
        if (obs==0).all() and first is None: first=t
        if not (obs==0).all(): first=None
    tot=d.reshape(B,-1).sum(1)
    return (near==0).sum(),B,near.max(),tot.max(),first
if __name__=="__main__":
    for sl in (0,1):
      for name,cells in [('one',[(0,0,0)]),('one shifted',[(1,0,0)]),('z-line 2',[(0,0,0),(0,0,1)]),('z-line 3',[(0,0,i) for i in range(3)]),('z every 2nd x3',[(0,0,2*i) for i in range(3)]),('z-line 5',[(0,0,i) for i in range(5)]),
        ('x pair',[(0,0,0),(1,0,0)]),('diag',[(0,0,0),(1,1,0)]),('antidiag',[(0,0,0),(1,-1,0)]),('x dist2',[(0,0,0),(2,0,0)]),('x dist3',[(0,0,0),(3,0,0)]),('x dist4',[(0,0,0),(4,0,0)]),('2x2',[(0,0,0),(1,0,0),(0,1,0),(1,1,0)])]:
        print(sl,name,'clean %d/%d near max %d total %d obs clean for all from tick %s'%test(cells,sl))
