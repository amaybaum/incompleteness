import sync, numpy as np
from sync import *
# state after cleanup (right lag 418), at local t=1628 (abs 2T), common
sync.lags=np.array([418]); A,B=sync.inject(S[:1],-1,1)
for t in range(1,T+1): A,B=step(A,B)
Sp=(A[0,win].copy(),B[0,win].copy())
zz=z[win]
sync.lags=np.arange(330,330+1640,2)
def classify(qa,qb):
    # identify walls at ±72 with probe lag c at local time t0=0 (mod 1628)
    nz=np.flatnonzero(qb)
    return [(int(zz[k]),int(qb[k])) for k in nz],[(int(zz[k]),int(qa[k])) for k in np.flatnonzero(qa)]
for side in(1,-1):
    A,B=sync.runinj([Sp],side,1)
    A=A[:,win];B=B[:,win]
    # reference orbit
    ra,rb=[(clock(t)*(abs(z)==72)+pulse(z,t,0)).astype(np.int8)[None] for t in(-1,0)]
    ref={}
    for t in range(1,T+1):
        ra,rb=step(ra,rb)
        ref[(ra[0,win].tobytes(),rb[0,win].tobytes())]=t
    for i,l in enumerate(sync.lags):
        k=(A[i].astype(np.int8).tobytes(),B[i].astype(np.int8).tobytes())
        if k in ref: print('side',side,'lag',l,'-> reference orbit phase',ref[k],flush=True)
