"""U5: wrong-cell law on any finite set of columns (stripes background, q=2): cell toggles iff p>a or a>=p+3.  p wrong among two z neighbours, a among four side ones."""
import numpy as np
def step(o,n):   # arrays [x,y,z], zero outside in x,y ; z big enough
    P=np.pad(n,1); p=P[1:-1,1:-1,2:]+P[1:-1,1:-1,:-2]; a=P[2:,1:-1,1:-1]+P[:-2,1:-1,1:-1]+P[1:-1,2:,1:-1]+P[1:-1,:-2,1:-1]
    return o^((p>a)|(a>=p+3))
def sim(old,new,T,shape,zc):
    o=np.zeros((shape[0],shape[1],2*zc+1),int); n=o.copy()
    for x,y,z in old:o[x,y,z+zc]^=1
    for x,y,z in new:n[x,y,z+zc]^=1
    yield 0,o; yield 1,n
    for t in range(2,T+1): o,n=n,step(o,n); yield t,n
