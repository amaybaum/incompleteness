import numpy as np
rng=np.random.default_rng(1)
# pair table W (rows carrier1, cols carrier2), glue = odd comparison outcome (---): eta=diag(1,-1,-1,-1)
W=np.array([[1,0,0,.5],[0,.5,0,0],[0,0,-.5,0],[.5,0,0,0]]);eta=np.diag([1,-1,-1,-1.])
def R(q):
    q=q/np.linalg.norm(q);w,x,y,z=q
    r=np.eye(4);r[1:,1:]=[[1-2*(y*y+z*z),2*(x*y-z*w),2*(x*z+y*w)],[2*(x*y+z*w),1-2*(x*x+z*z),2*(y*z-x*w)],[2*(x*z-y*w),2*(y*z+x*w),1-2*(x*x+y*y)]];return r
def val(v,k):
    M=np.eye(4)
    for i in range(k): M=M @ R(v[4*i:4*i+4]) @ eta @ (W if i%2==0 else W.T)
    return np.trace(M)

def desc(k):
    v=rng.normal(size=4*k);b=val(v,k);h=.5
    for t in range(1500):
        u=v+h*rng.normal(size=4*k);c=val(u,k)
        if c<b: v,b=u,c;h=min(h*1.3,1)
        else: h=max(h*.97,1e-3)
    return b
for k in (1,2,3,4): print(k,round(min(desc(k) for _ in range(4)),5))
