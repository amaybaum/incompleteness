# First-order deformations of a contact: all d with "no zero chance becomes negative" for sampled words (2 cells).
# unknown: 12 free rows x 16 (constant included) + 1 skew of the turn (y -> e*y + a*(x - e*p)).
import numpy as np, sys
rng=np.random.default_rng(1)
rows=[2,3]+[6,7]+list(range(8,16)); rows=[q for q in range(16) if q not in(0,1,4,5)]
sw=[(q&3)*4+q//4 for q in range(16)]; S=np.eye(16)[sw]
def load(name):
    out=[]
    for l in open(name):
        v=list(map(int,l.split())); out.append(v)
    return out
def mat(v):
    T=np.zeros((16,16)); T[0,0]=1
    for q in range(1,16):
        x=v[4+q]; T[abs(x),q]=np.sign(x)
    return T
E2=[]
for a in(1,2,3):
    for b in(1,2,3):
        for s in(1,-1):
            for t in(1,-1):
                e=np.zeros(16); e[0]=1; e[4*a]=s; e[b]=t; e[4*a+b]=s*t; E2.append(e)
E2=np.array(E2)
def turn(e):
    h=np.zeros((4,4)); h[0,0]=1; h[1,2]=h[2,1]=1; h[3,3]=e; d=np.zeros((4,4)); d[3,1]=1; d[3,2]=-e
    I=np.eye(4); return np.kron(h,I),np.kron(I,h),np.kron(d,I),np.kron(I,d)
def cons(T,e,nw,L):
    h1,h2,d1,d2=turn(e); Tp=S @ T @ S; G=[h1,h2,T,Tp,T.T,Tp.T]  # T.T = inverse (signed permutation)
    A=set()
    for _ in range(nw):
        w=[rng.integers(6) for _ in range(rng.integers(1,L+1))]
        i=rng.integers(36); r=E2[i]; st=[r]
        for g in w: st.append(G[g] @ st[-1])
        # effects backward
        F=E2.copy(); D=np.zeros((36,16,16)); al=np.zeros(36)
        for k in range(len(w)-1,-1,-1):
            g=w[k]; r=st[k]
            if g==2: D+=F[:,:,None]*r
            elif g==3: D+=(F @ S)[:,:,None]*(S @ r)
            elif g==4: D-=(F @ T.T)[:,:,None]*(T.T @ r)     # d(T^-1) = -T^-1 dT T^-1
            elif g==5: D-=(F @ S @ T.T)[:,:,None]*(T.T @ S @ r)
            elif g==0: al+=F @ d1 @ r
            else: al+=F @ d2 @ r
            F=F @ G[g]
        p=E2 @ st[-1]
        for j in np.nonzero(np.abs(p)<1e-9)[0]:
            a=np.append(D[j][rows].ravel(),al[j]).round().astype(int)
            if a.any():
                gd=np.gcd.reduce(a); A.add(tuple(a//gd))
    return np.array(list(A),float)
def dim(A,tests=6,it=1500):
    # projections of random vectors onto the cone A d >= 0 ; their span. First strip the subspace forced by opposite pairs.
    s=set(map(tuple,A.astype(int))); eq=np.array([a for a in s if tuple(-x for x in a) in s],float)
    n=A.shape[1]
    if len(eq):
        w,V=np.linalg.eigh(eq.T @ eq); N=V[:,w<1e-7]
    else: N=np.eye(n)
    B=A @ N; B=B[np.abs(B).max(1)>1e-9]
    if N.shape[1]==0: return len(A),0,0,N
    if len(B)==0: return len(A),N.shape[1],N.shape[1],N
    B=np.unique((B/np.linalg.norm(B,axis=1)[:,None]).round(7),axis=0); B=B if len(B)<2500 else B[rng.permutation(len(B))[:2500]]; Lc=np.linalg.eigvalsh(B.T @ B).max(); P=[]
    for _ in range(min(tests,N.shape[1])):
        z=rng.normal(size=N.shape[1]); lam=np.zeros(len(B)); y=lam; t=1
        for _ in range(it):
            g=B @ (z+B.T @ y); l2=np.maximum(0,y-g/Lc); t2=(1+(1+4*t*t)**.5)/2; y=l2+(t-1)/t2*(l2-lam); lam=l2;t=t2
        P.append(z+B.T @ lam)
    P=np.array(P); return len(A),N.shape[1],int((np.linalg.svd(P,compute_uv=False)>1e-2).sum()),N
if __name__=="__main__":
    f3=load("found3.txt"); f=[(v[0],v[2:]) for v in f3]
    pick={}
    for ok,v in f:
        k=("3cells-ok" if ok else "3cells-no","lin" if v[1] else "nonlin","sym" if v[2] else "nonsym","ORD" if v[3] else "","turn-" if v[0] else "turn+","Z1" if v[4] else "")
        pick.setdefault(k,[]).append(v)
    for k,vs in pick.items():
        for v in vs[:(4 if k[5] else 1)]:
            A=cons(mat(v),-1 if v[0] else 1,int(sys.argv[1]),14); r=dim(A); print(k,len(vs),"ineqs",r[0],"dim after equalities",r[1],"cone span",r[2],flush=True)
