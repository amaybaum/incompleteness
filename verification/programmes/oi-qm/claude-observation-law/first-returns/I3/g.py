import numpy as np,itertools
from d import st,ring
from f2 import count
rng=np.random.default_rng(21)
PO=((1,0,0,-1),(3,0,0,1),(0,1,1,-1),(2,1,1,1))
def gas(d,L,n):
    u=rng.random((2*d,)+(L,)*d); return np.where(u<n/2,1,np.where(u<n,-1,0))
def put(a,q,v=1):
    for port,dx,dy,s in PO:a[(port,q[0]+dx,q[1]+dy)+tuple(q[2:])]=s*v
def okring(a,q): return all(a[(port,q[0]+dx,q[1]+dy)+tuple(q[2:])]==s for port,dx,dy,s in PO)
for d,L,sp,T,n,rep in((2,480,24,16,.01,2),(3,96,24,16,.01,6)):
    N=S=0
    for _ in range(rep):
        a=gas(d,L,n);pts=list(itertools.product(range(4,L,sp),repeat=d))
        for q in pts:put(a,q)
        # start gas ON the free ports of the ring nodes is kept
        for t in range(T):a=st(a,d)
        N+=len(pts);S+=sum(okring(a,q) for q in pts)
    r=-np.log(S/N)/T/n;print('S1 d',d,'rings',N,'left',S,'rate/n %.2f +- %.2f'%(r,np.sqrt((N-S)/S/N)/T/n),'pred',4*(d-1))
# S3 test units: difference method = follow port 0 image with and without the unit
for d,L,rep in((2,480,2),(3,96,5)):
    n=.01;T=20;N=S=0
    for _ in range(rep):
        a=gas(d,L,n);pts=[q for q in itertools.product(range(4,L,24),repeat=d)]
        b=a.copy()
        for q in pts: b[(0,)+q]=1;a[(0,)+q]=0
        for t in range(T):a=st(a,d);b=st(b,d)
        for q in pts:
            z=(0,(q[0]+T)%L)+q[1:]; N+=1;S+= (b[z]-a[z])==1
    r=-np.log(S/N)/T/n;print('S3 d',d,'N',N,'left',S,'rate/n %.2f +- %.2f'%(r,np.sqrt((N-S)/S/N)/T/n),'pred',1.5 if d==2 else 2)
