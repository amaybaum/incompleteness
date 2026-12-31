# d=5 world: two commuting Clifford families of real symmetric 16x16 matrices, laws SO(16), numbers Sym_16(R). Integers; ranks mod p (a lower bound of the true rank).
import numpy as np, itertools
from functools import reduce
p=1000003
def rk(rows):
    A=np.array(rows,dtype=np.int64)%p; r=0
    for c in range(A.shape[1]):
        nz=np.nonzero(A[r:,c])[0]
        if len(nz)==0: continue
        k=r+nz[0]; A[[r,k]]=A[[k,r]]; A[r]=A[r]*pow(int(A[r,c]),p-2,p)%p
        m=A[:,c].copy(); m[r]=0; A=(A-np.outer(m,A[r]))%p; r+=1
        if r==A.shape[0]: break
    return r
K=lambda *a:reduce(np.kron,a); I=np.eye(2,dtype=np.int64); O=np.eye(4,dtype=np.int64)
X=np.array([[0,1],[1,0]]);Z=np.array([[1,0],[0,-1]]);e=np.array([[0,1],[-1,0]])
Li=np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]]);Lj=np.array([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]]);Lk=Li@Lj
Ri=np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,1],[0,0,-1,0]]);Rj=np.array([[0,0,-1,0],[0,0,0,-1],[1,0,0,0],[0,1,0,0]]);Rk=Ri@Rj
g=[K(X,I,O),K(Z,I,O)]+[K(e,I,q) for q in (Li,Lj,Lk)]; d=[K(I,X,O),K(I,Z,O)]+[K(I,e,q) for q in (Ri,Rj,Rk)]
N=np.eye(16,dtype=np.int64); com=lambda A,B:A@B-B@A; f=lambda A:A.reshape(-1)
for F in (g,d):
    for a in range(5):
        assert (F[a]==F[a].T).all()
        for b in range(5): assert (F[a]@F[b]+F[b]@F[a]==2*(a==b)*N).all()
assert all((com(a,b)==0).all() for a in g for b in d)
T1=[g[a]@g[b] for a in range(5) for b in range(a)];T2=[d[a]@d[b] for a in range(5) for b in range(a)]
M=[a@b for a in [N]+g for b in [N]+d]; E=[a@b for a in T1 for b in T2]
print('dim M',rk([f(x) for x in M]),'dim E (skew x skew)',rk([f(x) for x in E]),'together',rk([f(x) for x in M+E]),'= dim Sym_16 =',136)
def fixed(B,T): return len(B)-rk([np.concatenate([f(com(t,x)) for t in T]) for x in B])
print('fixed by turns of cell 1:',fixed(M+E,T1),' cell 2:',fixed(M+E,T2),' both:',fixed(M+E,T1+T2),' (1+5, 1+5, 1)')
def el(a,b):
    m=np.zeros((16,16),dtype=np.int64);m[a,b]=1;m[b,a]=-1;return m
SO=[el(a,b) for a in range(16) for b in range(a)]
print('M + one law step spans',rk([f(x) for x in M]+[f(com(z,x)) for z in SO[::3] for x in M]))
prod=(N+g[0])@(N+d[0]); link=(N+g[0]@d[0])@(N+g[1]@d[1])
for n,A in (('product',prod),('linked',link)): print(n,'A^T=A',(A==A.T).all(),'A^2=4A',(A@A==4*A).all(),'rank',np.trace(A)//4)
print('correlations of linked state',[[int(np.trace(link@a@b))//16 for b in d] for a in g])
