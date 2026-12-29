import numpy as np
def count(a):
    c=0
    for s in(1,-1):
        g=lambda port,dx,dy,v: np.roll(a[port],(-dx,-dy),(0,1))==v*s
        z=lambda port,dx,dy: np.roll(a[port],(-dx,-dy),(0,1))==0
        c=c+(g(1,0,0,-1)&g(3,0,0,1)&g(0,1,1,-1)&g(2,1,1,1)&z(0,0,0)&z(2,0,0)&z(1,1,1)&z(3,1,1)).astype(int)
    return c
