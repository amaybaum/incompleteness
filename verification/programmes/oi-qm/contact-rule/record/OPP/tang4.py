# first-order deformations: 2-cell equalities first, then all words on THREE cells inside the space left (forward derivatives)
from tang import *
from itertools import product
import time
def three(v,N,nw,L):
    T=mat(v); e=-1 if v[0] else 1; K=N.shape[1]
    dT=np.zeros((K,16,16)); 
    for k in range(K): dT[k][rows]=N[:192,k].reshape(12,16)
    h=np.zeros((4,4)); h[0,0]=1; h[1,2]=h[2,1]=1; h[3,3]=e; dh=np.zeros((4,4)); dh[3,1]=1; dh[3,2]=-e
    def on1(A,i): return np.kron(np.kron(np.eye(4**i),A),np.eye(4**(2-i)))
    def on2(A,i,j):
        t=A.reshape(A.shape[:-2]+(4,4,4,4)); o=[x for x in range(3) if x not in(i,j)][0]
        out=np.einsum('...abcd,ef->...abecdf',t,np.eye(4)); lead=out.ndim-6
        pos=[i,j,o]; inv=[pos.index(q) for q in range(3)]
        return out.transpose(list(range(lead))+[lead+x for x in inv]+[lead+3+x for x in inv]).reshape(out.shape[:lead]+(64,64))
    G=[];D=[]
    for i in range(3): G.append(on1(h,i)); D.append(np.array([on1(dh,i)*N[192,k] for k in range(K)]))
    Ti=T.T; dTi=-Ti @ dT @ Ti
    for i in range(3):
        for j in range(3):
            if i!=j:
                G.append(on2(T,i,j)); D.append(on2(dT,i,j)); G.append(on2(Ti,i,j)); D.append(on2(dTi,i,j))
    E=[]
    for q in product((1,2,3),repeat=3):
        for s in product((1,-1),repeat=3):
            r=np.ones(1)
            for a,b in zip(q,s): c=np.zeros(4); c[0]=1; c[a]=b; r=np.kron(r,c)
            E.append(r)
    E=np.array(E); out=[]
    for _ in range(nw):
        r=E[rng.integers(216)]; d=np.zeros((64,K))
        for g in rng.integers(len(G),size=L): d=G[g] @ d+(D[g] @ r).T; r=G[g] @ r; 
        p=E @ r; assert p.min()>-1e-9
        a=E[p<1e-9] @ d; a=a[np.abs(a).max(1)>1e-6]; out.append(np.unique(a.round(7),axis=0))
    return np.vstack(out)
f=[(v[0],v[2:]) for v in load("found3.txt")]
want={"quantum Z1":lambda o,v:o and v[0] and v[4],"quantum other":lambda o,v:o and v[0] and not v[4],"ordinary Z1":lambda o,v:o and not v[0] and v[4],"ordinary other":lambda o,v:o and not v[0] and not v[2]}
for n in sys.argv[2:]:
    v=[v for o,v in f if want[n](o,v)][0]
    A=cons(mat(v),-1 if v[0] else 1,int(sys.argv[1]),6); r=dim(A,1,1); N=r[3]; k2=N.shape[1]
    B=three(v,N,700,8); B=B/np.linalg.norm(B,axis=1)[:,None]; B=np.unique(B.round(6),axis=0)
    s=set(map(tuple,B+0.0)); eq=np.array([a for a in s if tuple(0.0-x for x in a) in s])
    if len(eq): w,V=np.linalg.eigh(eq.T @ eq); M=N @ V[:,w<1e-7]
    else: M=N
    print(n,"| 2 cells: dim",k2,"| 3 cells: ineqs",len(B),"equal pairs",len(eq),"dim left",M.shape[1])
    if M.shape[1]:
        C=three(v,M,300,10); C=C/np.linalg.norm(C,axis=1)[:,None]; C=np.unique(C.round(6),axis=0); P=[]
        Lc=np.linalg.eigvalsh(C.T @ C).max()
        for _ in range(12):
            z=rng.normal(size=M.shape[1]); lam=np.zeros(len(C)); y=lam;t=1
            for _ in range(600):
                l2=np.maximum(0,y-C @ (z+C.T @ y)/Lc); t2=(1+(1+4*t*t)**.5)/2; y=l2+(t-1)/t2*(l2-lam); lam=l2;t=t2
            P.append(z+C.T @ lam)
        print("    cone span with 3 cells:",(np.linalg.svd(np.array(P),compute_uv=False)>1e-2).sum(), "of",M.shape[1])
        idx=[rows.index(q)*16+c for q in(2,8,10) for c in range(16)]; w=np.linalg.svd(M[idx],compute_uv=False); print("    of these keep Z1:",M.shape[1]-int((w>1e-6).sum()),"; skew part of the turn:",round(float(np.abs(M[192]).max()),6))
