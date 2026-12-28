# own exact checks (sympy-free integer matrices)
import numpy as np, itertools
P=1000003
def rk(R):
    A=np.array(R,dtype=np.int64)%P;r=0
    for c in range(A.shape[1]):
        nz=np.nonzero(A[r:,c])[0]
        if not len(nz):continue
        k=r+nz[0];A[[r,k]]=A[[k,r]];A[r]=A[r]*pow(int(A[r,c]),P-2,P)%P
        m=A[:,c].copy();m[r]=0;A=(A-np.outer(m,A[r]))%P;r+=1
        if r==len(A):break
    return r
K=np.kron
# quaternion left/right multiplications on R^4
Li=np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]]);Lj=np.array([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]]);Lk=Li@Lj
Ri=np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,1],[0,0,-1,0]]);Rj=np.array([[0,0,-1,0],[0,0,0,-1],[1,0,0,0],[0,1,0,0]]);Rk=Ri@Rj
L=[Li,Lj,Lk];R=[Ri,Rj,Rk]
assert all((a@b==b@a).all() for a in L for b in R)
c=lambda A,B:A@B-B@A
# GAP in R2 step 5: H0=left unit quaternions on S^3 (transitive). reflection q->conj q swaps L and R algebras
C=np.diag([1,-1,-1,-1]); f=lambda X:X.reshape(-1)
conj=[C@a@C for a in L]
print('d=4: reflection sends so-part L into span R:',rk([f(x) for x in R+conj])==3,' leaves L:',rk([f(x) for x in L+conj])==3)
# G0 = L x L x diag(R): isotypic content of V1xV2 (16 dim): invariants under diag R -> (1/2,1/2,0) 4-dim, rest 12 irreducible
I4=np.eye(4,dtype=np.int64)
D=[K(r,I4)+K(I4,r) for r in R]; l1=[K(a,I4) for a in L]; l2=[K(I4,a) for a in L]
print('V1xV2 vectors killed by diag R:',16-rk(np.vstack(D)))
com=lambda gens,n:n*n-rk(np.vstack([K(g,np.eye(n,dtype=np.int64))-K(np.eye(n,dtype=np.int64),g.T) for g in gens]))
print('commutant dim on V1xV2 under L,L,diagR:',com(D+l1+l2,16),'(2 = two inequivalent real irreps: 4 and 12)')
# 2.5: d=3 inside M4(R): commutant of g1,g2,g3 on R^4 (h's would have to be symmetric members)
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);e=np.array([[0,1],[-1,0]]);I=np.eye(2,dtype=np.int64)
g=[K(X,I),K(Z,I),K(e,e)]
assert all((a@a==I4).all() for a in g) and all((a@b==-b@a).all() for a,b in itertools.combinations(g,2))
def commut(gens,n,sym):
    B=[]
    for i in range(n):
        for j in range(i if sym else 0,n):
            m=np.zeros((n,n),dtype=np.int64);m[i,j]=1
            if sym:m[j,i]=1
            B.append(m)
    return len(B)-rk([np.concatenate([f(c(G,b)) for G in gens]) for b in B])
print('M4(R), d=3: symmetric commutant',commut(g,4,True),'(1 = only the identity, so no partner)')
# quaternions H^4=R^16 : operators commuting with right mult; cells d=4 -> symmetric commutant
rg=[K(I4,r) for r in R]
def cell(gs): return commut(gs+rg,16,True)
d3=[K(X,I),K(Z,I)]
G2=[K(m,I4) for m in d3]; w=K(I4,Li); G3=G2+[w@G2[0]@G2[1]]; G4=G3+[K(I4,Lj)@G2[0]@G2[1]]; G5=G4+[K(I4,Lk)@G2[0]@G2[1]]
for n,G in((2,G2),(3,G3),(4,G4),(5,G5)):
    assert all((a@a==np.eye(16)).all() and (a==a.T).all() for a in G) and all((a@b==-b@a).all() for a,b in itertools.combinations(G,2))
    print('M4(H), d=%d: symmetric commutant dim'%n,cell(G),'need',n+1)
# 2.4: CHSH operator, d=2 generators in the 5-gamma rep (N=4): B^2=8 multiplicity = N^2/4
Y=np.array([[0,-1j],[1j,0]]);a1=K(X,I).astype(int);a2=K(Z,I).astype(int)
S=K(c(a1,a2),c(a1,a2));o=np.eye(16,dtype=np.int64);B2=4*o-S
print('eigenspace B^2=8:',16-rk(B2-8*o),' B^2 in {0,8}:',(B2@B2==8*B2).all(),'-> top value of B has multiplicity 4=N^2/4')
# 2.6 rebit contact YxX: first-order change of reduced states
