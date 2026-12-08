# minimal exact linear algebra over GF(q), q prime
def rref(rows, q):
    R=[list(r) for r in rows]; piv=[]; r=0
    ncol=len(R[0]) if R else 0
    for c in range(ncol):
        p=next((i for i in range(r,len(R)) if R[i][c]%q),None)
        if p is None: continue
        R[r],R[p]=R[p],R[r]; inv=pow(R[r][c],-1,q)
        R[r]=[v*inv%q for v in R[r]]
        for i in range(len(R)):
            if i!=r and R[i][c]%q:
                f=R[i][c]; R[i]=[(a-f*b)%q for a,b in zip(R[i],R[r])]
        piv.append(c); r+=1
    return R[:r],piv
def rank(rows,q): return len(rref(rows,q)[0]) if rows else 0
def nullspace(rows,ncol,q):
    if not rows: return [[int(i==j) for j in range(ncol)] for i in range(ncol)]
    R,piv=rref(rows,q); free=[c for c in range(ncol) if c not in piv]; out=[]
    for f in free:
        v=[0]*ncol; v[f]=1
        for i,c in enumerate(piv): v[c]=(-R[i][f])%q
        out.append(v)
    return out
def intersect(U,W,dim,q):
    # subspaces given by spanning rows; return spanning rows of intersection
    if not U or not W: return []
    # x = sum a_i U_i = sum b_j W_j
    rows=[[U[i][k] for i in range(len(U))]+[(-W[j][k])%q for j in range(len(W))] for k in range(dim)]
    N=nullspace(rows,len(U)+len(W),q)
    vecs=[[sum(v[i]*U[i][k] for i in range(len(U)))%q for k in range(dim)] for v in N]
    R,_=rref(vecs,q) if vecs else ([],[])
    return R
def matmul(X,Y,q): return [[sum(X[i][k]*Y[k][j] for k in range(len(Y)))%q for j in range(len(Y[0]))] for i in range(len(X))]
def ringA(L,q):
    A=[[0]*L for _ in range(L)]
    for i in range(L): A[i][(i+1)%L]+=1; A[i][(i-1)%L]+=1
    return [[v%q for v in r] for r in A]
def Mmat(A,q):
    n=len(A); M=[[0]*(2*n) for _ in range(2*n)]
    for i in range(n): M[i][n+i]=1; M[n+i][i]=(-1)%q
    for i in range(n):
        for j in range(n): M[n+i][n+j]=A[i][j]%q
    return M
def eye(m): return [[int(i==j) for j in range(m)] for i in range(m)]
def period(M,q):
    X=M; P=1; I=eye(len(M))
    while X!=I: X=matmul(X,M,q); P+=1
    return P
