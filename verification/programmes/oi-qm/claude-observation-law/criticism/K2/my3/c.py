import numpy as np
P=2147483647;rng=np.random.default_rng(8)
def rank(M):
    M=M.copy()%P;r=0
    for c in range(M.shape[1]):
        nz=np.flatnonzero(M[r:,c])
        if not len(nz):continue
        i=r+nz[0]
        if i!=r:M[[r,i]]=M[[i,r]]
        M[r,c:]=M[r,c:]*pow(int(M[r,c]),P-2,P)%P
        o=r+1+np.flatnonzero(M[r+1:,c])
        M[o,c:]=(M[o,c:]-M[o,c][:,None]*M[r,c:]%P)%P
        r+=1
        if r==M.shape[0]:break
    return r
def step(a,tie='I'):
    A=a.sum(0);b=np.where(A%2==0,A//2-a[[1,0,3,2]],a)
    return np.stack([np.roll(b[c],1-2*(c%2),c//2) for c in range(4)])
def feats(a,rs,quad=False):
    od=a%2;F=np.concatenate([a*od,a*(1-od)]+([] if quad else [od,1-od])).reshape(-1,a.shape[1]*a.shape[2]);out=[]
    G=F.reshape(-1,*a.shape[1:])
    for r in rs:
        M=F @ np.roll(G,(-r[0],-r[1]),(1,2)).reshape(F.shape).T
        out.append(M[np.triu_indices(len(M))] if r==(0,0) else M.ravel())
    return np.concatenate(out)
for name,rs,L in(('offset 0,+-e',[(0,0),(1,0),(0,1)],5),('offsets <=1',[(0,0),(1,0),(0,1),(1,1),(1,-1)],5)):
    n=len(feats(np.zeros((4,L,L),int),rs));A=[];B=[]
    for _ in range(n+20):
        a=rng.integers(-6,7,(4,L,L));f=feats(a,rs);A.append(f);B.append(feats(step(a),rs)-f)
    A=np.array(A);B=np.array(B);ra,rb=rank(A),rank(B)
    print(name,'features',n,'independent',ra,'conserved combinations',ra-rb,flush=True)
