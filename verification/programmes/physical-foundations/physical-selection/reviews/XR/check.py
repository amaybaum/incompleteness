"""XR checks. numpy only. 'exact' = integers or symbols of size 0, 1; the rest is numerical (1e-9)."""
import numpy as np, itertools
rng=np.random.default_rng(7); ok=[]
def T(n,c): ok.append(bool(c)); print(('ok   ' if c else 'FAIL ')+n)
I=np.eye(2,dtype=complex); X=np.array([[0,1],[1,0]],complex); Y=np.array([[0,-1j],[1j,0]]); Z=np.diag([1,-1]).astype(complex)
P=[I,X,Y,Z]; kr=np.kron; tr=np.trace
br=lambda a,b:0.5j*(a @ b-b @ a)
def herm(n): m=rng.normal(size=(n,n))+1j*rng.normal(size=(n,n)); return m+m.conj().T
def expm(H,t): w,v=np.linalg.eigh(H); return (v*np.exp(-1j*t*w)) @ v.conj().T

# 1. "Fully known" must mean "on the boundary". Three-level cells: pure states have no memory, exact question, (R) for all f,h
c=True
for _ in range(20):
    f,h,k,g=[herm(3) for _ in range(4)]; e3=np.eye(3); L=lambda q:0.5j*(kr(f,h) @ q-q @ kr(f,h))
    c&=np.allclose(L(kr(e3,k)),kr(f,br(h,k))) and np.allclose(L(kr(g,e3)),kr(br(f,g),h)) and np.allclose(br(f,f),0)
v=np.zeros(9); v[0]=v[4]=2**-.5; rho=np.outer(v,v); m1=rho.reshape(3,3,3,3).trace(axis1=1,axis2=3)
T('three-level cells: (R) for every pair of questions',c)
T('three-level cells: a boundary state (diag 1/2,1/2,0) that is linked, so (1) fails only in the boundary reading',np.allclose(m1,np.diag([.5,.5,0])) and not np.allclose(rho,kr(m1,m1)))
f=np.diag([1.,0,-1]); basis=[herm(3) for _ in range(9)]
T('three-level cells: M_f fixes 3 numbers besides none: kernel dimension 3 with u, so "only f is fixed" fails',9-np.linalg.matrix_rank(np.array([br(f,b).ravel() for b in basis]),tol=1e-9)==3)

# 2. One contact with f = h on one axis: shared-axis world with 5 numbers (F1/K2 of #2087). Coordinates 1,Z,c1,c2 (complex)
# a state on the lines v,w is a two-bit state with X->v, Y->iv. The contact is one linear map for all lines.
def J(v): # images of 1,X,Y,Z in R^6 = (1, u, Re c1, Im c1, Re c2, Im c2)
    a=[v[0].real,v[0].imag,v[1].real,v[1].imag]; iv=1j*v; b=[iv[0].real,iv[0].imag,iv[1].real,iv[1].imag]
    return np.array([[1,0,0,0,0,0],[0,0]+a,[0,0]+b,[0,1,0,0,0,0]],float).T
Mz=np.zeros((6,6)); 
for j in (2,4): Mz[j+1,j]=1; Mz[j,j+1]=-1          # times i on c1, c2
E=np.zeros((6,6)); E[0,1]=E[1,0]=1                    # multiplication by Z on the pair {1,Z}
Pi=np.diag([1,1,0,0,0,0.])
Lgen=kr(E,Mz)+kr(Mz,E)                               # n @ 1->Z-linked etc., as a map of states
def U(t): return expm(kr(Z,Z)/2,t)
def rnd2(): w=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4)); r=w @ w.conj().T; return r/tr(r).real
def tab(r): return np.array([[tr(r @ kr(a,b)).real for b in P] for a in P])
def ex(A,t): 
    w,V=np.linalg.eig(A); return ((V*np.exp(w*t)) @ np.linalg.inv(V)).real
c=True; t=.7; F=ex(Lgen,t)
for _ in range(40):
    a,b=[(lambda q:q/np.linalg.norm(q))(rng.normal(size=2)+1j*rng.normal(size=2)) for _ in range(2)]
    r=rnd2(); s=(J(a) @ tab(r) @ J(b).T).ravel(); s2=(J(a) @ tab(U(t) @ r @ U(t).conj().T) @ J(b).T).ravel()
    c&=np.allclose(F @ s,s2)
T('shared-axis world, m=5: one linear contact for all choices of lines (40 random pairs)',c)
T('shared-axis world: the contact has rates f*M_h, M_f*h with f=h=axis; M_f fixes the axis only; yet m=5 (exact)',
  np.array_equal(Lgen.T @ kr([1,0,0,0,0,0],[0,0,1,0,0,0]),kr([0,1,0,0,0,0],Mz.T @ np.array([0,0,1,0,0,0.]))) and np.linalg.matrix_rank(Mz)==4)
q=lambda n:(np.abs(n[0])**4+np.abs(n[1])**4)**.25
T('shared-axis world: body with fourth-power norm is no ellipsoid (parallelogram rule fails)',
  abs(q([1,1])**2+q([1,-1])**2-2*q([1,0])**2-2*q([0,1])**2)>.5)

# 3. Quiet-plane theorem on quantum bits: half turn about w after "yes": quiet starts are w,w' only, and they turn the cell oppositely
Cn=kr((I+Z)/2,I)+kr((I-Z)/2,X); B={}
ap=lambda r:Cn @ r @ Cn.conj().T
def part(r,k): r=r.reshape(2,2,2,2); return r.trace(axis1=1,axis2=3) if k==0 else r.trace(axis1=0,axis2=2)
c=True
for s in (1,-1):
    w=(I+s*X)/2; r=ap(kr((I+X)/2,w)); B[s]=part(r,0)-I/2; c&=np.allclose(r,kr(part(r,0),part(r,1)))
T('quantum bits: the two quiet starts turn the cell oppositely (only a line is quiet, as the theorem demands)',c and np.allclose(B[1],-B[-1]) and not np.allclose(B[1],0))

# 4. Counting half turns. t1,t2,t1t2 in a torus, each fixing at most 1 direction, off-diagonal dims even => rank 1 beyond m=3
c=all(not((a+b<=1) and (a+d<=1) and (a+e<=1)) for a in range(4) for b in range(0,8,1) for d in range(8) for e in range(8) if a+b+d+e>3)
T('two different half turns with product: at most one fixed direction each forces m<=3 (exact, all splittings up to 24)',c)
fix=lambda j:sum(1 for k in range(-j,j+1) if k%2==0)   # half turn on spin j (dimension 2j+1)
T('turn groups of rank 1: a half turn fixing at most one direction leaves spin 1, i.e. three numbers (exact, j<=50)',[j for j in range(1,51) if fix(j)<=1]==[1])

# 5. three-forms. m=5: every form is a*e345+b*e125 in a suitable basis; direction e1 always has too large a kernel
def form(m,terms):
    w=np.zeros((m,)*3)
    for i,j,k,s in terms:
        for p,g in (((i,j,k),1),((j,k,i),1),((k,i,j),1),((j,i,k),-1),((i,k,j),-1),((k,j,i),-1)): w[p]+=s*g
    return w
T('m=5: normal form of a 3-form always has a question that is not alone in its kernel (exact)',all(np.linalg.matrix_rank(form(5,[(2,3,4,a),(0,1,4,b)])[0])<4 for a in range(-3,4) for b in range(-3,4)))
o7=form(7,[(0,1,2,1),(0,3,4,1),(0,5,6,1),(1,3,5,1),(1,4,6,-1),(2,3,6,-1),(2,4,5,-1)])
c=all(np.linalg.matrix_rank(np.einsum('ijk,i->jk',o7,rng.normal(size=7)),tol=1e-9)==6 for _ in range(200))
T('m=7: octonions pass every algebraic step a to e; only a pair argument removes them',c)

# 6. recorder speed as another increasing function of the answer clashes with linearity of laws
x=np.array([[np.cos(a),np.sin(a)] for a in (0,2*np.pi/3,4*np.pi/3)])  # three sharp states, mean = centre
y=np.array([[np.cos(a+.3),np.sin(a+.3)] for a in (0,2*np.pi/3,4*np.pi/3)])
g=lambda s,p:np.mean(s[:,0]**p)
T('speed f^3 instead of f: two mixtures of the centre would drive the recorder differently; speed f does not',abs(g(x,3)-g(y,3))>1e-3 and abs(g(x,1)-g(y,1))<1e-12)

# 7. smaller and larger joint state sets for quantum-bit cells
PT=lambda r:r.reshape(2,2,2,2).transpose(0,3,2,1).reshape(4,4)
p=(I+X)/2; V=expm(kr(Z,Z)/2,np.pi/2); r=V @ kr(p,p) @ V.conj().T
T('only unlinked mixtures allowed: the contact leaves them (negative partial transpose)',np.linalg.eigvalsh(PT(r)).min()<-.4)
W=PT(r).astype(complex); W2=V @ W @ V.conj().T; worst=9.
W3=V.conj().T @ W @ V; best=9.
for R in (W2,W3):
    for _ in range(4000):
        a,b=[(lambda q:q/np.linalg.norm(q))(rng.normal(size=2)+1j*rng.normal(size=2)) for _ in range(2)]
        best=min(best,(kr(a,b).conj() @ R @ kr(a,b)).real)
lo=min((kr(a,b).conj() @ W @ kr(a,b)).real for a,b in [[(lambda q:q/np.linalg.norm(q))(rng.normal(size=2)+1j*rng.normal(size=2)) for _ in range(2)] for _ in range(4000)])
T('all tables with chances >= 0 allowed: the contact makes a negative chance',lo>-1e-9 and best<-.1)

# 8. classical spins: readings of the recorder after the contact are new readings of the cell
z=np.linspace(-1,1,400); rk=[np.linalg.matrix_rank(np.array([np.exp(1j*t*z) for t in np.linspace(-20,20,n)]),tol=1e-6) for n in (3,6,12)]
T('classical spin: every further contact time adds a new number (3, 6, 12 times -> 3, 6, 12)',rk==[3,6,12])
# 9. polynomial energies on a flat phase space need not flow for ever: q'=q^2
qv,h=1.,1e-4
for _ in range(9990): qv+=h*qv*qv
T('classical example f=q^2 p: q reaches >100 before time 1 (no motion for all times); use spins instead',qv>100)
print('all as expected' if all(ok) else 'NOT as expected')
