import numpy as np, itertools, sys
def rref(M,q):
    M=M.copy()%q; r=0; piv=[]
    for c in range(M.shape[1]):
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        k=r+nz[0]
        if k!=r: M[[r,k]]=M[[k,r]]
        M[r]=M[r]*pow(int(M[r,c]),-1,q)%q
        o=M[:,c].copy(); o[r]=0; ix=np.nonzero(o)[0]
        M[ix]=(M[ix]-np.outer(o[ix],M[r]))%q
        piv.append(c); r+=1
        if r==M.shape[0]: break
    return M[:r],piv
def rank(M,q): return 0 if M.shape[0]==0 else len(rref(M,q)[1])
def torus(L,d,directed=False):
    n=L**d; A=np.zeros((n,n),dtype=np.int64)
    for i,x in enumerate(itertools.product(range(L),repeat=d)):
        for a in range(d):
            for s in ((1,) if directed else (1,-1)):
                y=list(x); y[a]=(y[a]+s)%L; j=0
                for v in y: j=j*L+v
                A[i,j]+=1
    return A
def step(A,al,q):
    n=len(A); I=np.eye(n,dtype=np.int64); Z=0*I
    return np.block([[Z,I],[-I,al*A]])%q
def om(n):
    I=np.eye(n,dtype=np.int64); Z=0*I
    return np.block([[Z,I],[-I,Z]])
def FR(St,R,K,T,q):
    """basis (rows, coordinates [p_T,c_T]) of recoverable target functionals; K rows on full 2n, supported off T"""
    n=St.shape[0]//2; R=list(R); T=list(T)
    M=[i for i in range(n) if i not in T]
    B=np.vstack([St[R],St[[n+i for i in R]],K]) if len(R) else K
    cols=M+[n+i for i in M]+T+[n+i for i in T]
    if B.shape[0]==0: return np.zeros((0,2*len(T)),dtype=np.int64)
    E,p=rref(B[:,cols],q); k=2*len(M)
    return E[[i for i,c in enumerate(p) if c>=k]][:,k:]
def unit(n,ix):
    K=np.zeros((len(ix),2*n),dtype=np.int64)
    for a,i in enumerate(ix): K[a,i]=1
    return K
def supply(kind,n,T,q,rng,x=0):
    M=[i for i in range(n) if i not in T]
    if kind=='c': return unit(n,[n+i for i in M])
    if kind=='p': return unit(n,M)
    if kind=='full': return unit(n,M+[n+i for i in M])
    if kind=='none': return unit(n,[])
    # random Lagrangian on M: graph p = B c, B symmetric, then random swap of slots per cell
    # x>0: x cells fully known; x<0: |x| cells wholly unknown
    m=len(M); perm=rng.permutation(m); B=rng.integers(0,q,(m,m)); B=(B+B.T)%q
    spec=perm[:abs(x)]; K=[]
    for a in range(m):
        if a in spec: continue
        v=np.zeros(2*n,dtype=np.int64); v[M[a]]=1
        for b in range(m):
            if b not in spec: v[n+M[b]]=(-B[a,b])%q
        K.append(v)
    if x>0:
        for a in spec:
            for s in (M[a],n+M[a]):
                v=np.zeros(2*n,dtype=np.int64); v[s]=1; K.append(v)
    K=np.array(K,dtype=np.int64).reshape(-1,2*n)
    for a in range(m):
        if rng.random()<.5:
            i=M[a]; t=K[:,i].copy(); K[:,i]=K[:,n+i]; K[:,n+i]=(-t)%q
    return K
