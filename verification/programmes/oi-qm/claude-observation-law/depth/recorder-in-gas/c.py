import numpy as np
def step(a):            # a[port,...,x,y]; ports +x,-x,+y,-y
    S=a[0]+a[1]+a[2]+a[3];m=(S&1)==0;V=S>>1
    return np.stack([np.roll(np.where(m,V-a[1],a[0]),1,-2),np.roll(np.where(m,V-a[0],a[1]),-1,-2),np.roll(np.where(m,V-a[3],a[2]),1,-1),np.roll(np.where(m,V-a[2],a[3]),-1,-1)])
PO=((1,0,0,-1),(3,0,0,1),(0,1,1,-1),(2,1,1,1))
def gas(rng,sh,n):
    u=rng.random((4,)+sh);return ((u<n/2).astype(np.int16)-((u>=n/2)&(u<n))).astype(np.int16)
def put(a,q,m,clear=1,r=slice(None)):
    if clear:a[:,r,q[0]:q[0]+2,q[1]:q[1]+2]=0
    for p,dx,dy,s in PO:a[p,r,q[0]+dx,q[1]+dy]+=s*m
def ok(a,q,m): return np.all([a[p,:,q[0]+dx,q[1]+dy]==s*m for p,dx,dy,s in PO],0)

def openstep(rng,a,n):
    a=step(a);R,X,Y=a.shape[1:]
    f=lambda sh:((lambda u:(u<n/2).astype(np.int16)-((u>=n/2)&(u<n)))(rng.random(sh)) if n else 0)
    a[0][:,0,:]=f((R,Y));a[1][:,-1,:]=f((R,Y));a[2][:,:,0]=f((R,X));a[3][:,:,-1]=f((R,X))
    return a
