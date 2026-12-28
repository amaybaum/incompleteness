import numpy as np
L=48;T=250;A=60;rng=np.random.default_rng(3);g=np.arange(L);k=2*np.pi/L;w=np.arccos((2+np.cos(k))/3)
nb=lambda x:sum(np.roll(x,d,a) for d in(1,-1) for a in range(3))
q=np.fft.fftfreq(L)*L;Q=np.stack(np.meshgrid(q,q,q,indexing='ij'));n2=(Q**2).sum(0);low=(n2>0)&(n2<=4)&~((abs(Q[0])==1)&(Q[1]==0)&(Q[2]==0))
cs=sum(np.cos(2*np.pi*q_/L) for q_ in Q)/3
for carry in (0,1)*4:
    x=np.rint(A*np.cos(k*g))[:,None,None]*np.ones((1,L,L));y=np.rint(A*np.cos(k*g+w))[:,None,None]*np.ones((1,L,L));x=x.astype(int)+rng.integers(0,2,(L,)*3);y=y.astype(int)+rng.integers(0,2,(L,)*3)
    r=rng.integers(0,3,(L,)*3); r0=r.copy();x0=x.copy();y0=y.copy()
    def E(): return (x*x+y*y).sum()-(x*nb(y)).sum()/3
    def lo():
        a,b=np.fft.fftn(x)/L**1.5,np.fft.fftn(y)/L**1.5; return (abs(a)**2+abs(b)**2-2*cs*(a*b.conj()).real)[low].mean()
    e0=E();l0=lo()
    for t in range(T):
        S=nb(x)+(r if carry else 1); x,y,r=S//3-y,x,(S%3 if carry else r)
    print("carry",carry,"energy start/cell",round(e0/L**3,3),"heating per cell and tick",round((E()-e0)/L**3/T,4),"per long wave",round((lo()-l0)/T,5),"predicted ratio 2-2cos w ~",round((2-2*cs[low]).mean(),4))
    if carry:
        for t in range(T): S=nb(y); rr=(r-S)%3; x,y,r=y,(S+rr)//3-x,rr
        print("run back exactly",(x==x0).all() and (y==y0).all() and (r==r0).all())
