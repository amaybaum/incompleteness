import sync, numpy as np
from sync import *
sync.lags=np.array([418,1266,2114]); 
import sync as s
def show(states,side,sgn,Tend,lg):
    s.lags=np.array(lg); globals()['lags']=s.lags
    A,B=s.inject(states,side,sgn)
    for t in range(1,Tend+1):
        A,B=step(A,B)
        if t%4==0 and (A[:,win].tobytes()==0): pass
    m=len(lg)
    for i in range(len(states)):
        for j in range(m):
            r=B[i*m+j]; q=A[i*m+j]
            print('S%d'%(i+1),'lag',lg[j],'t',Tend,[(int(z[k]),int(r[k])) for k in np.flatnonzero(r)],'| prev core',[(int(z[k]),int(q[k])) for k in np.flatnonzero(q) if abs(z[k])<100])
show(S,-1,1,1300,[418]); show(S,-1,1,1628,[418]);show(S,-1,1,2200,[1266])
