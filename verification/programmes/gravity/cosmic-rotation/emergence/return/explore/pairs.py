import sync,numpy as np
from sync import *
sync.lags=np.array([418]); A,B=sync.inject(S[:1],-1,1)
for t in range(1,T+1): A,B=step(A,B)
Sp=(A[0,win].copy(),B[0,win].copy())
sync.lags=np.arange(330,330+1640,2)
for name,s in(('Sprime',Sp),('ref',S[0])):
  for side in(1,-1):
    A,B=sync.runinj([s],side,1); k=[A[i,win].tobytes()+B[i,win].tobytes() for i in range(len(sync.lags))]
    d={}
    for i in range(len(k)):
        for dl in(4,22,26,30):
            j=i+dl//2
            if j<len(k) and k[i]==k[j]: d.setdefault(dl,[]).append(int(sync.lags[i]))
    print(name,side,'distinct',len(set(k)),{x:(len(v),v[:12]) for x,v in d.items()})
