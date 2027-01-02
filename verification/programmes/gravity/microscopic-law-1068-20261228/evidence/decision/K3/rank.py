import numpy as np,sys
def rk(M):
    p=2147483629 # exact rank mod a prime
    M=M.astype(np.int64)%p;r=0
    for c in range(M.shape[1]):
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        i=r+nz[0]; M[[r,i]]=M[[i,r]]; M[r]=M[r]*pow(int(M[r,c]),p-2,p)%p
        o=np.nonzero(M[:,c])[0]; o=o[o!=r]; M[o]=(M[o]-M[o,c][:,None]*M[r][None,:])%p
        r+=1
        if r==M.shape[0]: break
    return r
if sys.argv[1]=='t':
    w=np.fromfile('table.bin',np.int32).reshape(-1,8);A=w.max()+1
    rng=np.random.default_rng(1);w=w[rng.permutation(len(w))[:1200]]
    M=np.zeros((len(w),8*A),np.int64)
    for j in range(8): M[np.arange(len(w)),j*A+w[:,j]]+= 1 if j<4 else -1
    r=rk(M);print('one-channel unknowns',8*A,'rank',r,'invariants',8*A-r)
else:
    n=int(sys.argv[2]);X=np.fromfile('box.bin').reshape(-1,n);r=rk(X);print('box unknowns',n,'rank',r,'conserved',n-r)
