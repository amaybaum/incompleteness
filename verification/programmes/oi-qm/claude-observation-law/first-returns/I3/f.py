import numpy as np
from d import st
rng=np.random.default_rng(5)
# R6 rings in a gas, d=2; port law P(a)~exp(-beta a^2)
def count(a):
    c=0
    for s in(1,-1):
        g=lambda port,dx,dy,v: np.roll(a[port],(-dx,-dy),(0,1))==v*s
        z=lambda port,dx,dy: np.roll(a[port],(-dx,-dy),(0,1))==0
        c+=(g(1,0,0,-1)&g(3,0,0,1)&g(0,1,1,-1)&g(2,1,1,1)&z(0,0,0)&z(2,0,0)&z(1,1,1)&z(3,1,1))
    return c
L=1024;beta=1.2;w=np.exp(-beta*np.arange(-4,5)**2.);w/=w.sum()
a=rng.choice(np.arange(-4,5),p=w,size=(4,L,L));p1=w[5];p0=w[4];pred=2*p1**4*p0**4*L*L
c0=count(a);a[1][c0]=0;E0=(a**2).sum();print('R6 predicted',round(pred,1),'start',int(c0.sum()),'after removal',int(count(a).sum()))
C=[]
for t in range(1,161):
    a=st(a,2)
    if t in(1,2,4,8,16,32) or t%20==0: C.append((t,int(count(a).sum())))
print(C,'E kept',(a**2).sum()==E0,'port law now',np.round([(a==v).mean() for v in(0,1,2)],5),'start',np.round(w[4:7],5))
