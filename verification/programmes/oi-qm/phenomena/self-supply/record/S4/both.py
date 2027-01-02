# Can BOTH disjoint parts give BOTH c and p?  All older slots known, all newer unknown (width w); torus L^3; T ticks; parts = two random halves of all cells.
import numpy as np, sys
from snap import step
from spec import rho
def mats(L):
    n=L**3; idx=np.arange(n).reshape(L,L,L); M=np.zeros((n,n),np.float64)
    for a in range(3):
        for d in(1,-1): M[idx.ravel(),np.roll(idx,d,a).ravel()]+=1/3
    return M,(np.indices((L,)*3).sum(0)%2).ravel()
def design(L,T):
    """X_t = A_t u + sum_j G_{t-j} r_j - G.. old ; returns coefficient matrices of (newer0),(older0),(r_1..r_T) for X_T,X_{T-1}"""
    M,par=mats(L); n=len(M); I=np.eye(n)
    G=[np.zeros((n,n)),I]                      # G_0=0,G_1=I, G_{k+1}=M G_k-G_{k-1}
    for k in range(T+1): G.append(M@G[-1]-G[-2])
    # X_t = G_{t+1} new - G_t old + sum_{j=1..t} G_{t-j+1} r_j
    return G,par
def decoder(G,T,P,sg,r):
    n=len(G[1]); 
    def rows(t): return P
    N=np.vstack([G[T+1][P],G[T][P]]); O=np.vstack([-G[T][P],-G[T-1][P]])
    C=sg*sg*(N[:,1:]@N[:,1:].T)
    for j in range(1,T+1):
        B=np.vstack([G[T-j+1][P],G[T-j][P]]); C+=r*r*(B@B.T)
    C+=1e-9*np.eye(len(C))
    H=np.stack([N[:,0],O[:,0]],1); K=np.linalg.solve(C,H); F=H.T@K
    try: Fi=np.linalg.inv(F+1e-14*np.eye(2))
    except Exception: return None
    return K@Fi,np.sqrt(np.diag(Fi)),N,O
if __name__=="__main__":
    L=int(sys.argv[1]); w=int(sys.argv[2]); q=100003; sg=np.sqrt((w*w-1)/12); rng=np.random.default_rng(5); mid=q//2; s=int(sys.argv[3])
    for T in map(int,sys.argv[4].split(',')):
        G,par=design(L,T); n=L**3
        for seed in range(int(sys.argv[5])):
            pr=np.random.default_rng(seed).permutation(n); P=[np.sort(pr[:n//2]),np.sort(pr[n//2:])]
            D=[decoder(G,T,p,sg,rho) for p in P]
            err=[]
            for _ in range(200):
                u=rng.integers(0,w,n)-(w-1)//2; old=rng.integers(-2000,2001,n); c,p=rng.integers(-s,s+1,2); u[0]=c; kn=old.astype(float); kn[0]=0; old[0]=p
                a,b=(mid+old).reshape((L,)*3)%q,(mid+u).reshape((L,)*3)%q
                for t in range(T): a,b=b,step(b,a,q)
                X=np.concatenate; e=[]
                for (W,E,N,O),pp in zip(D,P):
                    y=np.concatenate([b.ravel()[pp],a.ravel()[pp]])-mid-O@kn; est=W.T@y; e+=[est[0]-c,est[1]-p]
                err.append(e)
            r=np.sqrt((np.array(err)**2).mean(0))
            print("L%d w%d T%d seed%d raw rule: part1 c %.1f p %.1f | part2 c %.1f p %.1f || predicted %s %s  signal sd %.0f sg %.0f"%(L,w,T,seed,*r,D[0][1].round(1),D[1][1].round(1),s/3**.5,sg),flush=True)
