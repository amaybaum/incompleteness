# Exact rank test: all cell-dependent E=sum f_nm(p_n,y_m), |n-m|<=1, on a ring (steps 1: nothing else can occur for w<=3). excess = conserved, non-constant.
import numpy as np,sys,time
sys.path.insert(0,'K2')
P=32749
def rank(M):
    M=M%P;r=0
    for c in range(M.shape[1]):
        k=np.flatnonzero(M[r:,c])
        if not k.size: continue
        k=k[0]+r;M[[r,k]]=M[[k,r]];M[r]=M[r]*pow(int(M[r,c]),P-2,P)%P
        o=np.flatnonzero(M[:,c]);o=o[o!=r];M[o]=(M[o]-np.outer(M[o,c],M[r]))%P;r+=1
        if r==M.shape[0]: break
    return r
def feat(p,y,q):
    B,L=p.shape;M=np.zeros((B,3*L*q*q),np.int64);r=np.arange(B)
    for n in range(L):
        for e in(-1,0,1): M[r,(3*n+e+1)*q*q+p[:,n]*q+y[:,(n+e)%L]]=1
    return M
rng=np.random.default_rng(3)
for q,L in((4,5),(4,6),(5,5),(5,6),(6,5)):
    t=time.process_time();B=L*(3*q*(q-1))+60
    p,y=rng.integers(0,q,(2,B,L));yn=((np.roll(y,1,1)+np.roll(y,-1,1)+1)//3-p)%q
    a=feat(p,y,q);R=rank(a.copy());D=rank(feat(y,yn,q)-a)
    print(q,L,'functions',R,'rank of change',D,'conserved non-constant',R-1-D,f"{time.process_time()-t:.1f}s",flush=True)
