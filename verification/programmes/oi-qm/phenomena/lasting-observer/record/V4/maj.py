import numpy as np
from raw3d import rule
def bgs(sh,t): return ((t//2)+np.add.outer(np.add.outer(np.arange(sh[0]),np.arange(sh[1])),np.zeros(sh[2],int)))%2
def run(Q,uses,half=None,T=None):
    """plus of five columns on stripes (8 x 8 torus). uses: list of (l1,l2,l3) bits; helper always there. returns movers per column at the end"""
    n=len(uses);half=Q*(n+3)+20;T=T or Q*(n+1)+Q//2+6;sh=(8,8,2*half);a,b=bgs(sh,0),bgs(sh,1);c=(4,4)
    def put(dx,dy,dirn,dist): # at tick 1 the mover is dist short of height 0
        b[c[0]+dx,c[1]+dy,half-dirn*dist]^=1;a[c[0]+dx,c[1]+dy,half-dirn*(dist+1)]^=1
    for j,u in enumerate(uses):
        D=Q*(j+1)
        for (dx,dy,s),v in zip(((1,0,1),(-1,0,1),(0,1,-1)),u):
            if v: put(dx,dy,s,D)
        put(0,-1,-1,D)
    for t in range(2,T+1): a,b=b,rule(a,b)
    m=b^bgs(sh,T);return {(x-4,y-4):int(m[x,y].sum()) for x,y in {(x,y) for x,y,z in np.argwhere(m)}}
if __name__=='__main__':
    for Q in (8,12,16,24,32):
        print(Q,[ (u,run(Q,u)) for u in ([(1,1,1)],[(1,1,0)],[(1,0,0)],[(1,1,1),(0,0,0)],[(0,0,0),(1,1,1)],[(1,1,0),(0,0,0)])])
