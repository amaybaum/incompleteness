# additive invariants of double step for binary toggle laws, densities on one star in either sublattice
import numpy as np, itertools, sys
P=2147483629
def rank(M):
    M=M.copy()%P; r=0; rows,cols=M.shape
    for c in range(cols):
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        i=r+nz[0]
        if i!=r: M[[r,i]]=M[[i,r]]
        M[r]=M[r]*pow(int(M[r,c]),P-2,P)%P
        o=np.nonzero(M[:,c])[0]; o=o[o>r]
        M[o]=(M[o]-M[o,c][:,None]*M[r][None,:]%P)%P
        r+=1
        if r==rows: break
    return r
def nb(X,d): return [np.roll(X,s,ax) for ax in range(d) for s in (1,-1)]
def setup(d,L,K,rng):
    g=np.indices((L,)*d).sum(0)%2
    X=np.stack([(rng.random((L,)*d)<p) for p in rng.choice([.05,.15,.3,.5,.5,.7,.9],K)]).astype(np.int64)
    # mixtures of densities per sublattice
    for i in range(0,K,3): X[i]=np.where(g==0,rng.random((L,)*d)<rng.random(),rng.random((L,)*d)<rng.random())
    return g,X
def feats(X,g,d):
    K=len(X); N=[np.roll(X,s,ax+1) for ax in range(d) for s in (1,-1)]
    mons=[np.ones_like(X)]
    for n in N: mons+= [m*n for m in mons]
    out=[]
    for par in (0,1):
        w=(g==par)
        for m in mons:
            for c in (0,1):
                out.append(((m*X if c else m)*w).reshape(K,-1).sum(1))
    return np.stack(out,1)
def step(X,g,d,S,par):
    n=sum(np.roll(X,s,ax+1) for ax in range(d) for s in (1,-1))
    f=np.array([1 if i in S else 0 for i in range(2*d+1)])[n]
    return np.where(g==par,X^f,X)
def dims(d,S,L=6,seed=1,K=None):
    rng=np.random.default_rng(seed); nf=4*4**d; K=K or nf+80
    g,X=setup(d,L,K,rng); F=feats(X,g,d); Y=step(step(X,g,d,S,1),g,d,S,0); D=feats(Y,g,d)-F
    return rank(F)-rank(D)-1   # independent non-constant invariants
if __name__=="__main__":
    d=int(sys.argv[1]); L=int(sys.argv[2])
    for s in range(2**(2*d+1)):
        S={i for i in range(2*d+1) if s>>i&1}; R={2*d-i for i in S}
        if sorted(R)<sorted(S): continue
        k=dims(d,S,L); 
        if k: print("S",sorted(S),"invariants",k,flush=True)
    print("done")
