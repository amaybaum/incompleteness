# three cells, float SEARCH only (evidence, not proof): does the new contact stay nonnegative when pairs overlap?
import numpy as np
rng=np.random.default_rng(5)
def G(eps):
    m=len(eps);n=2+2*m   # index 0:one, 1:axis, 2..:x
    M=np.zeros((n,n,n,n)) # out a b, in c d
    for a,b in((0,0),(1,1),(0,1),(1,0)): M[a,b,a,b]=1
    j=lambda i:(i+1,1) if i%2==0 else (i-1,-1)
    for i in range(2,n):
        M[i,1,i,0]=M[i,0,i,1]=M[1,i,0,i]=M[0,i,1,i]=1
        for k in range(2,n):
            (p,s),(q,t)=j(i),j(k); M[p,q,i,k]=s*t*eps[(i-2)//2][(k-2)//2]
    return M,n
def ap(M,T,p):
    q=[k for k in range(3) if k not in p][0]
    R=np.tensordot(M,T,axes=([2,3],list(p)))
    return np.moveaxis(R,[0,1,2],[p[0],p[1],q])
def u(n):
    v=rng.normal(size=n-1); return np.r_[1,v/np.linalg.norm(v)]
def low(T,n,k):
    best=9
    for _ in range(k):
        r=[u(n) for _ in range(3)]
        for _ in range(12):
            for c in range(3):
                o=[i for i in range(3) if i!=c]
                w=np.einsum(np.moveaxis(T,c,0),[0,1,2],r[o[0]],[1],r[o[1]],[2],[0])
                nv=np.linalg.norm(w[1:]); r[c]=np.r_[1,-w[1:]/nv] if nv>1e-9 else r[c]
                best=min(best,(w[0]-nv)/8)
    return best
for name,eps in(("d=3",[[1]]),("T_m d=5",[[1,1],[1,1]]),("new d=5",[[1,1],[1,-1]])):
    M,n=G(eps)
    for seq in([(0,1),(1,2)],[(0,1),(1,2),(0,2)],[(0,1),(1,2),(0,1),(1,2)]):
        b=9
        for _ in range(12):
            T=np.einsum('i,j,k->ijk',u(n),u(n),u(n))
            for p in seq: T=ap(M,T,p)
            b=min(b,low(T,n,6))
        print(name,seq,round(b,5))
