import numpy as np
from d import st
from k2 import ok
rng=np.random.default_rng(43);n=.002;L=256
def trial(Q,T):
    u=rng.random((4,L,L));a=np.where(u<n/2,1,np.where(u<n,-1,0)).astype(np.int32)
    for q in Q:
        a[:,q[0]:q[0]+2,q[1]:q[1]+2]=0
        for port,dx,dy,s in((1,0,0,-1),(3,0,0,1),(0,1,1,-1),(2,1,1,1)):a[port,q[0]+dx,q[1]+dy]=s
    for t in range(T):a=st(a,2)
    return [bool(ok(a,q)) for q in Q]
x=sum((trial([(i,j) for i in(60,188) for j in(60,188)],124) for _ in range(30)),[]);print('X1',np.mean(x),len(x),'pred',np.exp(-4*n*124))
y=[sum(trial([(110+6*i,110+6*j) for i in range(4) for j in range(4)],250)) for _ in range(16)];print('X2 any left',np.mean([z>0 for z in y]),'numbers left',y,'independent',1-(1-np.exp(-4*n*250))**16)
