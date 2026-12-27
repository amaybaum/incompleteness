# own check, random unrestricted starts on L^3, q=101. w(t+1)=c*sum6 w(t)-w(t-1), c=1/3 mod q.
import numpy as np
rng=np.random.default_rng(5); q=101; c=pow(3,-1,q); L=6
S=lambda a,i,s:np.roll(a,-s,axis=i+1)
dp=lambda a,i:S(a,i,1)-a      # forward
dm=lambda a,i:a-S(a,i,-1)     # backward
def curl(w,d): return np.stack([d(w[[2]],1)[0]-d(w[[1]],2)[0], d(w[[0]],2)[0]-d(w[[2]],0)[0], d(w[[1]],0)[0]-d(w[[0]],1)[0]])
div=lambda w,d:sum(d(w[[i]],i)[0] for i in range(3))
def run(rnd=False,cc=c,n=12):
    w0,w1=rng.integers(0,q,(2,3,L,L,L)); bad=dict(divE=0,divB=0,far=0,amp=0); nz=0
    for t in range(n):
        s=sum(S(w1,i,1)+S(w1,i,-1) for i in range(3)); 
        w2=(cc*s-w0)%q if not rnd else ((np.floor((s%q+1)/3)).astype(int)-w0)%q
        G=lambda w:curl(w,dp); B=lambda w:curl(G(w),dm)   # G on faces->B on edges type
        E0=-(G(w1)-G(w0)); E1=-(G(w2)-G(w1)); 
        bad['divE']+=int(((div(E1,dp))%q!=0).sum()); bad['divB']+=int((div(B(w1),dm)%q!=0).sum())
        bad['far']+=int((((B(w2)-B(w1))+curl(E1,dm))%q!=0).sum())
        # E1-E0 = -(second difference of G) = -c*Lap G = c*curl curl G = c*curl+ B  (div G=0)
        bad['amp']+=int(((E1-E0-cc*curl(B(w1),dp))%q!=0).sum()); nz+=int((E1%q!=0).sum())
        w0,w1=w1,w2
    return bad,'nonzero E entries',nz
print('selected linear rule',run()); print('control: other coefficient',run(cc=5)); print('control: rounded',run(rnd=True))
# signed charge from wrapped flux, all configurations
th=rng.uniform(-np.pi,np.pi,(3,L,L,L)); F=curl(th,dp); W=(F+np.pi)%(2*np.pi)-np.pi; m=div(W,dp)/(2*np.pi)
print('charges integer',np.abs(m-np.round(m)).max()<1e-9,'values',sorted(set(np.round(m).astype(int).ravel())),'sum',int(round(m.sum())))
