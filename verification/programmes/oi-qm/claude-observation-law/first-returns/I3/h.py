import numpy as np
from d import st
from f2 import count
rng=np.random.default_rng(6)
L=1024;beta=1.2;w=np.exp(-beta*np.arange(-4,5)**2.);w/=w.sum()
a=rng.choice(np.arange(-4,5),p=w,size=(4,L,L));print('S2 predicted',round(2*w[5]**4*w[4]**4*L*L,1),'start',count(a).sum())
a[1][count(a)>0]=0;print('after removal',count(a).sum());C=[]
for t in range(1,61):
    a=st(a,2)
    if t in(1,2,3,4,6,8,12,16,20,30,40,50,60):C.append((t,int(count(a).sum())))
print(C)
