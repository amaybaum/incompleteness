"""XD2: opponent's checks of D2 and D5. Own code, numpy + fractions. About 1 s."""
import numpy as np, itertools, random, time
from fractions import Fraction as Fr
t0=time.time(); ok=[]; rng=np.random.default_rng(7); random.seed(7)
def T(n,c): ok.append(bool(c)); print(('ok   ' if c else 'FAIL ')+n)
kr=np.kron; I=np.eye(2,dtype=complex); X=np.array([[0,1],[1,0]],complex); Y=np.array([[0,-1j],[1j,0]]); Z=np.diag([1,-1]).astype(complex)
# ---- D2 (1): every hypothesis of Theorem X needed? worlds that miss one
# World S: ball with m=5, x=(1;p,v), v in C^2=R^4. C_th turns v by angle +-th for the other cell's p=+-1.
m=5; J=kr(np.eye(2),np.array([[0.,-1],[1,0]]))
def ax(k):                       # orthogonal map of R^5 taking e_0 to e_k
    P=np.eye(5); P[[0,k]]=P[[k,0]]; return P
def S(th,Q1,Q2):                 # contact on R^6 (x) R^6 with axis Q1 e0 in cell 1 and Q2 e0 in cell 2
    def emb(A): r=np.eye(6); r[1:,1:]=A; return r
    U=kr(emb(Q1),emb(Q2)); PV=np.diag([0,0,1,1,1,1.]); PS=np.diag([1,1,0,0,0,0.]); JJ=np.zeros((6,6)); JJ[2:,2:]=J
    sw=np.zeros((6,6)); sw[0,1]=sw[1,0]=1
    c,s=np.cos(th),np.sin(th)
    M=kr(PS,PS)+kr(PV,PV)+c*(kr(PV,PS)+kr(PS,PV))+s*(kr(JJ,sw)+kr(sw,JJ))
    return U @ M @ U.T
one=lambda x:np.concatenate([[1.],x]); e=lambda k:np.eye(5)[k]
def world(Q1,Q2):
    b,w=Q1 @ e(0),Q2 @ e(0); good=True
    for th in (.4,1.,2.3):
        C=S(th,Q1,Q2); good&=np.allclose(C @ S(-th,Q1,Q2),np.eye(36)) and np.allclose(C @ S(.7,Q1,Q2),S(th+.7,Q1,Q2))
        V={}
        for sg in (1,-1):
            for y in list(np.eye(5))+[np.zeros(5)]:
                r=(C @ kr(one(sg*b),one(y))).reshape(6,6); good&=np.allclose(r,np.outer(one(sg*b),r[0])); V[sg,tuple(y)]=r[0]
            good&=np.allclose(V[sg,tuple(w)],one(w))                    # quiet
        R=[np.array([V[sg,tuple(y)][1:] for y in np.eye(5)]).T for sg in (1,-1)]
        good&=np.allclose(R[0] @ R[0].T,np.eye(5)) and not np.allclose(*R) and np.linalg.matrix_rank(R[1].T @ R[0]-np.eye(5),tol=1e-9)==4
        for _ in range(200):                                              # (1): reduced state sharp only if unlinked
            x,y=[v/np.linalg.norm(v) for v in rng.normal(size=(2,5))]; r=(C @ kr(one(x),one(y))).reshape(6,6)
            zy,zx=y @ w,x @ b; n1=r[1:,0] @ r[1:,0]
            good&=abs(n1-(zx**2+(1-zx**2)*(np.cos(th)**2+np.sin(th)**2*zy**2)))<1e-9 and n1<1
    return good
T('same axis, m=5: all of Theorem X but "w differs from b, b\'" (its turns commute with C, so they may be laws)',world(np.eye(5),np.eye(5)))
T('crossed axes, m=5, no one-cell laws: all but F3, with w different from b, b\'; so F3 is needed',world(np.eye(5),ax(1)))
real=lambda a:np.outer(a,a); s2=2**-.5
CN=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0.]]); z0,z1,p=real(np.array([1.,0])),real(np.array([0,1.])),real(np.array([s2,s2]))
T('real bits with a sudden flip: all but gradual (m=2)',all(np.allclose(CN @ kr(b,p) @ CN.T,kr(b,p)) for b in (z0,z1)) and not np.allclose(CN @ kr(z1,z0) @ CN.T,kr(z1,z0)))
def ask(R):                                        # world of unlinked mixtures, any m: ask, forget, turn the recorder
    d=R.shape[0]; P=np.zeros((d+1,d+1)); q=np.zeros((d+1,d+1)); P[0,0]=P[1,1]=P[0,1]=P[1,0]=.5; q[0,0]=q[1,1]=.5; q[0,1]=q[1,0]=-.5
    E=np.eye(d+1); E[1:,1:]=R; return kr(P,np.eye(d+1))+kr(q,E)
R=np.eye(5); R[1:3,1:3]=[[0,-1],[1,0]]; A=ask(R)
T('ask, forget, turn (m=5): all but undoable',np.allclose(A @ kr(one(-e(0)),one(e(1))),kr(one(-e(0)),one(e(2)))) and np.allclose(A @ kr(one(e(0)),one(e(1))),kr(one(e(0)),one(e(1)))) and np.linalg.matrix_rank(A)<36)
# "faithful in both factors" is weaker than the Lean input (tensor lift injective): product of polynomials
a=np.array([[np.convolve(np.eye(2)[i],np.eye(2)[k]) for k in range(2)] for i in range(2)])
T('a product can be faithful in each factor and still not be injective on tensors',np.linalg.matrix_rank(a.reshape(4,3))==3 and all(np.linalg.matrix_rank(np.tensordot(v,a,1))==2 for v in rng.normal(size=(9,2))))
# w = b is no obstacle if a one-cell law moves it: conjugate the recorder
H=(X+Z)/2**.5; g=True
for th in (.3,1.):
    U=np.diag(np.exp(-1j*th*np.diag(kr(Z,Z)))); U=kr(I,H) @ U @ kr(I,H).conj().T; w=(I+X)/2
    g&=all(np.allclose(U @ kr(b,w) @ U.conj().T,kr(b,w)) for b in ((I+Z)/2,(I-Z)/2))
T('contact with quiet state b, one-cell turn before and after: quiet state outside b, b\'',g)
# ---- D2 (2),(3)
SW=np.eye(4)[[0,2,1,3]]; pure=lambda:(lambda v:np.outer(v,v.conj())/np.vdot(v,v).real)(rng.normal(size=2)+1j*rng.normal(size=2))
x1,x2=pure(),pure(); perp=lambda r:I-r
g=abs(np.trace(SW @ kr(x1,x1))-1)<1e-9 and abs(np.trace(SW @ kr(x2,perp(x2))))<1e-9 and abs(np.trace(x1 @ x2))>1e-3 and abs(np.trace(x1 @ perp(x2)))>1e-3 and all(-1e-9<np.trace(SW @ kr(pure(),pure())).real<1+1e-9 for _ in range(300))
phi=np.zeros(4); phi[0]=phi[3]=s2; Phi=np.outer(phi,phi).reshape(2,2,2,2)
rest=np.einsum('abcd,ceag,dfbh->efgh',SW.reshape(2,2,2,2),Phi,Phi).reshape(4,4)
T('twin bits: SWAP is a sound question of ONE cell with non-orthogonal certain "yes" and "no"; beside linked partners it leaves an impossible rest, so F1 forbids it',g and np.linalg.eigvalsh(rest).min()<-.2)
def lie(gens):
    vec=lambda q:np.concatenate([q.real.ravel(),q.imag.ravel()]); Q=np.zeros((0,2*gens[0].size)); B=[]; todo=list(gens)
    while todo:
        q=todo.pop(); v=vec(q); n=np.linalg.norm(v)
        if n<1e-9: continue
        w=v/n; w=w-Q.T @ (Q @ w); w-=Q.T @ (Q @ w)
        if np.linalg.norm(w)<1e-7: continue
        q=q/n; Q=np.vstack([Q,w/np.linalg.norm(w)]); todo+=[q @ b-b @ q for b in B]; B.append(q)
    return len(B)
K=lambda a,b,c:kr(kr(a,b),c); CNc=CN.astype(complex); F=kr(I,CNc)      # q1 q2 d
loc=[1j*M for s in (X,Y,Z) for M in (K(s,I,I),K(I,s,I),K(I,I,s))]; qq=[1j*K(Z,Z,I)]
T('one SUDDEN flip between the kinds also joins them (18 -> 63): "gradual" is not needed there',lie(loc+qq)==18 and lie(loc+qq+[F @ q @ F.conj().T for q in loc+qq])==63)
pt=lambda r:r.reshape(2,2,2,2).transpose(0,3,2,1).reshape(4,4); u=kr(H,I); bell=CNc @ u @ kr((I+Z)/2,(I+Z)/2) @ u.conj().T @ CNc.conj().T
b2=pt(kr(H,H) @ CNc @ pt(bell) @ CNc.conj().T @ kr(H,H).conj().T); vals=[]
for _ in range(400):
    L=kr(np.linalg.qr(rng.normal(size=(2,2))+1j*rng.normal(size=(2,2)))[0],np.linalg.qr(rng.normal(size=(2,2))+1j*rng.normal(size=(2,2)))[0])
    r=pt(CNc @ pt(L @ bell @ L.conj().T) @ CNc.conj().T); vals.append(np.diag(L @ r @ L.conj().T).real.min())
T('contacts of both hands between the same two kinds give negative chances, so the hand is fixed per pair of kinds',min(vals)<-.05)
# cancel: uniqueness of the certain "no" is needed (classical trit a, a', c)
ee=np.array([1,0,0.]); h=np.eye(3)[[2,1,0]]; s=np.array([.5,.5,0])
T('Lemma cancel without "only one certain no": classical trit, record changes nothing',ee @ (h @ s)==0 and .5*ee @ h[:,0]+.5*ee @ h[:,1]==0)
# ---- D2 section 5: own state (angle, lam). second question to the same cell; exact
cs=lambda k:Fr(1,2)*(1+[Fr(1),Fr(0),Fr(-1),Fr(0)][k%4])         # chance of yes at angle k*90 degrees
def second(k,turn): c1,c2=cs(k),cs(k+turn); return min(c1,c2)/c1
T('own hidden state: after "yes" at 90 degrees a quarter turn gives "yes" with 1 or 0, quantum 1/2 and 1/2 (exact)',(second(1,-1),second(1,1),second(1,0))==(1,0,1))
ph=np.linspace(0,2*np.pi,60); fam=np.array([np.minimum(1,np.cos((q+ph)/2)**2/np.cos(q/2)**2) for q in np.linspace(.2,2.8,8)])
T('own hidden state: two questions show 8 independent functions from 8 starts, three numbers would allow 3',np.linalg.matrix_rank(fam,tol=1e-6)==8)
# ---- D5
E6=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]; add=lambda s,t:(s[0]+t[0],s[1]+t[1],s[2]+t[2])
def step(u,v,act):
    c={}
    for s in v:
        for d in E6: q=add(s,d); c[q]=c.get(q,0)+1
    return u^{q for q,n in c.items() if n in act}
def closure(S,r):
    M=set(S)
    while True:
        c={}
        for s in M:
            for d in E6:
                q=add(s,d)
                if q not in M: c[q]=c.get(q,0)+1
        new={q for q,n in c.items() if n>=r}
        if not new: return M
        M|=new
viol=tight=leave=0
for tr in range(1500):
    acts=[tuple(k for k in range(2,7) if random.random()<.6) for _ in range(3)]
    if random.random()<.5: acts=[(2,3,4)]*3
    S=[(0,0,0)]
    while len(S)<random.randint(2,7): S.append(add(random.choice(S),random.choice([(2,0,0),(1,1,0),(1,0,-1),(1,0,0),(0,1,1),(1,-1,0),(-1,0,0)])))
    u={s for s in S if random.random()<.6}; v={s for s in S if s not in u or random.random()<.3}
    flip=lambda A:{s for s in A if s[0]>0 or random.random()<.4}|{q for q in [(random.randint(-1,0),random.randint(-1,1),0)] if random.random()<.3}
    u2,v2=flip(u),flip(v); N=max(len(u|v),len(u2|v2)); far=0; M=closure(u|v,2)
    for n in range(40):
        far=max([far]+[s[0] for s in u^u2]); leave+=not u<=M
        u,v=v,step(u,v,acts[n%3]); u2,v2=v2,step(u2,v2,acts[n%3])
    if far>0: viol+=far+3>2*N; tight+=far+3>=2*N-1
T('T1/T1\' on 1500 random pairs, receivers anywhere, both starts free at x<=0, law changing in time: no violation (%d near-tight)'%tight,viol==0 and tight>20)
T('no history ever leaves the 2-neighbour bootstrap closure of its start: T1 is that classical bound plus this',leave==0)
def mincover(n,d):
    cells=[c+(0,)*(3-d) for c in itertools.product(range(n),repeat=d)]
    for k in range(1,9):
        for S in itertools.combinations(cells,k):
            if len({c for c in closure(S,2)}&set(cells))==len(cells): return k
T('least sets filling [n]^d at threshold 2 are ceil(d(n-1)/2)+1, the textbook value',all(mincover(n,d)==-(-d*(n-1)//2)+1 for n,d in ((2,3),(3,2),(4,2),(3,3))))
L4=[(1,0),(-1,0),(0,1),(0,-1)]
def per(M): return sum((a+c,b+d) not in M for a,b in M for c,d in L4)
def shapemin(k):       # least outline of a layer set containing a cell and k of its neighbours (window 3x3 suffices: rows and columns)
    W=list(itertools.product((-1,0,1),repeat=2)); r=99
    for nb in itertools.combinations(L4,k):
        core={(0,0)}|set(nb); rest=[w for w in W if w not in core]
        for q in range(len(rest)+1):
            for ex in itertools.combinations(rest,q): r=min(r,per(core|set(ex)))
    return r
T('T3: least outlines 6, 8, 10, 12; but four cells as such can have 8, so the shape must be used',[shapemin(k) for k in (1,2,3,4)]==[6,8,10,12] and per({(0,0),(0,1),(1,0),(1,1)})==8)
b=[Fr([6,8,10,12][j-3]+(2*j-6)*(j-1),6+2*j-6) for j in (3,4,5,6)]
T('T3: arithmetic gives 1, 7/4, 13/5, 7/2',b==[1,Fr(7,4),Fr(13,5),Fr(7,2)])
v=0
for tr in range(300):
    j=random.choice((3,4,5)); S={(random.randint(0,3),random.randint(0,3),random.randint(0,2)) for _ in range(random.randint(6,30))}; M=closure(S,j)
    sf=sum(add(s,d) not in M for s in M for d in E6); v+=sf>6*len(S)-(2*j-6)*(len(M)-len(S))
T('T3: surface inequality on 300 random sets',v==0)
R=6; T('octahedron: a cell just outside sees at most 3 cells inside (the 4 confined pairs, for every size by the sign argument)',max(sum(sum(map(abs,add(s,d)))<=R for d in E6) for s in itertools.product(range(-R-1,R+2),repeat=3) if sum(map(abs,s))==R+1)==3)
print('%.0f s'%(time.time()-t0)); print('all as expected' if all(ok) else 'NOT as expected')
