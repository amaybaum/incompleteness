import numpy as np
from d import st
from k2 import put,ok
# exact k.py layout: ring at (32,32), command unit +1 port 0 row 32; D=20 (S4) and x=22 (S5)
for name,x0,T in(('S4',12,28),('S5',22,40)):
    a=np.zeros((4,80,80),int);put(a,(32,32));a[0,x0,32]=1;tr=[]
    for t in range(T):
        a=st(a,2);tr.append(int(a[0,x0+t+1,32]))
    print(name,'ring kept',bool(ok(a,(32,32))),'command slot by tick',tr,'units on row 32 port0/1',[(p,int(x)-32,int(a[p,x,32])) for p in(0,1) for x in np.nonzero(a[p,:,32])[0]])
