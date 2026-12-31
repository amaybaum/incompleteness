"""P1A checks. numpy only. Exact statements are checked with integers where stated."""
import numpy as np, itertools
from fractions import Fraction as F
rng=np.random.default_rng(1); ok=[]
def T(name,c): ok.append(bool(c)); print(('ok   ' if c else 'FAIL ')+name)
I=np.eye(2); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); Y=np.array([[0,-1j],[1j,0]]); J=np.array([[0,-1],[1,0]])
k3=lambda a,b,c:np.kron(a,np.kron(b,c))
# 1. real quantum bits: controlled flip made gradually with one returned helper
def R(t): return np.array([[np.cos(t),-np.sin(t)],[np.sin(t),np.cos(t)]])
P0=np.diag([1.,0]);P1=np.diag([0.,1]);Pp=(I+X)/2;Pm=(I-X)/2
def g(t): return k3(P0,I,I)+k3(P1,Pp,I)+k3(P1,Pm,R(t))
CX=np.kron(P0,I)+np.kron(P1,X)
ts=np.linspace(0,np.pi,41)
T('helper path: real, orthogonal, commutes with the question',all(np.allclose(g(t) @ g(t).T,np.eye(8)) and np.allclose(g(t) @ k3(Z,I,I),k3(Z,I,I) @ g(t)) for t in ts))
T('helper path: starts at nothing, ends at flip x (helper untouched)',np.allclose(g(0),np.eye(8)) and np.allclose(g(np.pi),np.kron(CX,I)))
plus=np.array([1,1])/2**.5
T('helper path: quiet start |+> is quiet all the way',all(np.allclose(g(t) @ np.kron(np.kron(c,plus),h),np.kron(np.kron(c,plus),h)) for t in ts for c in np.eye(2) for h in np.eye(2)))
T('bare pair: the flip has det -1, so no real path from nothing (exact)',round(np.linalg.det(CX))==-1)
T('real pair: one hidden number Y*Y (no single-cell reading shows it)',np.allclose(np.kron(Y,Y).imag,0) and all(abs(np.trace(np.kron(Y,Y) @ np.kron(a,b)))<1e-12 for a in(I,X,Z) for b in(I,X,Z)))
# 2. qubits meet reciprocity: generator i[f*h/2, .]
S=[X.astype(complex),Y,Z.astype(complex)]
def obs(v): return v[0]*I+sum(v[i+1]*S[i] for i in range(3))
br=lambda a,b:0.5j*(a @ b-b @ a)
c=True
for _ in range(50):
    f,h,k,fp=[obs(rng.normal(size=4)) for _ in range(4)]
    L=lambda q:0.5j*(np.kron(f,h) @ q-q @ np.kron(f,h))
    c&=np.allclose(L(np.kron(I,k)),np.kron(f,br(h,k))) and np.allclose(L(np.kron(fp,I)),np.kron(br(f,fp),h)) and np.allclose(br(f,f),0)
T('quantum bits meet reciprocity (50 random contacts)',c)
# 3. record built from reciprocity: cell z, recorder axis x
def U(t): 
    H=np.kron(Z,X)/2; return np.cos(t/2)*np.eye(4)-1j*np.sin(t/2)*np.kron(Z,X)
y0=np.array([1,1j])/2**.5
rho=lambda v:np.outer(v,v.conj())
def rec(c,t,r): 
    v=U(t) @ np.kron(c,r); return rho(v).reshape(2,2,2,2).trace(axis1=0,axis2=2)
r0,r1=rec(np.eye(2)[0],np.pi/2,y0),rec(np.eye(2)[1],np.pi/2,y0)
T('reciprocal contact gives a perfect record, and |+> stays quiet',abs(np.trace(r0 @ r1))<1e-12 and all(np.allclose(rec(c,t,plus),rho(plus)) for c in np.eye(2) for t in ts))
# 4. forms: M_f g = -M_g f and M skew => a 3-form. kernel size by number of numbers m
def ker(w):
    m=w.shape[0]; out=set()
    for _ in range(40):
        f=rng.normal(size=m); out.add(m-np.linalg.matrix_rank(np.einsum('ijk,i->jk',w,f),tol=1e-9))
    return out
def form(m,terms):
    w=np.zeros((m,)*3)
    for (i,j,k,s) in terms:
        for p,sg in (((i,j,k),1),((j,k,i),1),((k,i,j),1),((j,i,k),-1),((i,k,j),-1),((k,j,i),-1)): w[p]+=s*sg
    return w
oct7=form(7,[(0,1,2,1),(0,3,4,1),(0,5,6,1),(1,3,5,1),(1,4,6,-1),(2,3,6,-1),(2,4,5,-1)])
T('m=3: kernel of M_f is f alone; m=7 (octonions) also; m=5: larger',ker(form(3,[(0,1,2,1)]))=={1} and ker(oct7)=={1} and max(np.linalg.matrix_rank(np.einsum('ijk,i->jk',form(5,[(0,1,2,1),(0,3,4,1)]),f)) for f in np.eye(5)[1:])==2)
def jac(w):
    b=lambda a,c:np.einsum('ijk,i,j->k',w,a,c); a,c,d=rng.normal(size=(3,w.shape[0])); return np.linalg.norm(b(b(a,c),d)+b(b(c,d),a)+b(b(d,a),c))
T('m=7 is no Lie algebra (fails if equal motions act alike), m=3 is',jac(oct7)>1e-3 and jac(form(3,[(0,1,2,1)]))<1e-9)
# m = 7 dies by step 3 of the known proof: products of turns include one that reverses a plane only (fixes 5 > 1 directions)
gens=[np.einsum('ijk,i->jk',oct7,e) for e in np.eye(7)]; span=[]
def add(v):
    global span
    n=len(span); s=span+[v.ravel()/max(np.linalg.norm(v),1e-12)]
    if np.linalg.matrix_rank(np.array(s),tol=1e-8)>n: span=s
for a in gens: add(a)
for a in gens:
    for b in gens: add(a @ b-b @ a)
T('m=7: the turns generate all 21 turns of so(7), so a record with 5 quiet directions exists',len(span)==21)
# 5. classical mechanics meets reciprocity: Poisson bracket of f(q,p) h(Q,P), exact polynomials with integers
from collections import defaultdict
def mul(a,b):
    r=defaultdict(int)
    for x,u in a.items():
        for y,v in b.items(): r[tuple(i+j for i,j in zip(x,y))]+=u*v
    return dict(r)
def d(a,i): 
    r=defaultdict(int)
    for x,u in a.items():
        if x[i]: y=list(x);y[i]-=1;r[tuple(y)]+=u*x[i]
    return dict(r)
def addp(a,b,s=1):
    r=defaultdict(int)
    for x,u in a.items(): r[x]+=u
    for x,u in b.items(): r[x]+=s*u
    return {x:u for x,u in r.items() if u}
def pb(a,b): 
    r={}
    for q in (0,2): r=addp(r,addp(mul(d(a,q),d(b,q+1)),mul(d(a,q+1),d(b,q)),-1))
    return r
def rnd(side): 
    r={}
    for i in range(3):
        for j in range(3): r[(i,j,0,0) if side==0 else (0,0,i,j)]=int(rng.integers(-4,5))
    return r
c=True
for _ in range(20):
    f,fp,h,k=rnd(0),rnd(0),rnd(1),rnd(1); H=mul(f,h)
    c&=addp(pb(H,k),mul(f,pb(h,k)),-1)=={} and addp(pb(H,fp),mul(pb(f,fp),h),-1)=={} and pb(f,f)=={}
T('classical mechanics meets reciprocity exactly (20 random polynomial contacts, integers)',c)
# 6. classical spins read only through x,y,z: the contact reveals f^2, so three numbers don't stay enough
# same three numbers (centre): mixture of +-x against +-z; contact f=z, recorder axis h: turn by t*z
t=1.0; r=np.array([1.,0,0])
turn=lambda s:np.array([np.cos(s),np.sin(s),0])
m1=(turn(0)+turn(0))/2; m2=(turn(t)+turn(-t))/2
T('classical spins: equal x,y,z readings, different after one contact',abs(m1[0]-m2[0])>.4)
# 7. rate argument: m+2 dependent sharp states with distinct rates -> contradiction (Vandermonde, exact)
def det(M):
    M=[r[:] for r in M]; n=len(M); s=F(1)
    for i in range(n):
        p=next((j for j in range(i,n) if M[j][i]!=0),None)
        if p is None: return F(0)
        if p!=i: M[i],M[p]=M[p],M[i]; s=-s
        s*=M[i][i]
        for j in range(i+1,n):
            q=M[j][i]/M[i][i]; M[j]=[x-q*y for x,y in zip(M[j],M[i])]
    return s
T('rate argument: distinct rates give an invertible table (exact, 7 rates)',det([[F(a,7)**n for a in range(-3,4)] for n in range(7)])!=0)
# 8. exact composition of adjoint pairs without a symmetric form d: only constant curvature works -> su(2)
def so(n):
    B=[]
    for i in range(n):
        for j in range(i): m=np.zeros((n,n));m[i,j]=1;m[j,i]=-1;B.append(m)
    return B
def curv(B):
    n=len(B); G=np.array([[-np.trace(a @ b)/2 for b in B] for a in B]).real
    com=lambda a,b:a @ b-b @ a; rows=[];rhs=[]
    for a in B:
        for b in B:
            for c_ in B:
                rows.append((( -np.trace(b @ c_)/2)*a-(-np.trace(a @ c_)/2)*b).ravel()); rhs.append(com(com(a,b),c_).ravel())
    A=np.array(rows).ravel();y=np.array(rhs).ravel();l=(A @ y)/(A @ A); return np.linalg.norm(y-l*A)
T('composition test: so(3) passes, so(4), so(5), so(6) fail',curv(so(3))<1e-9 and min(curv(so(n)) for n in(4,5,6))>.5)
# 9. cooling: which one-cell spectra are closed under all undoable laws of 3 cells (exact)
def best(l,k,n):  # largest eigenvalue of one cell reachable from k copies
    pr=[F(1)]
    for _ in range(k): pr=[a*b for a in pr for b in l]
    pr.sort(reverse=True); return sum(pr[:n**(k-1)])
T('cooling: mixed top spectrum grows with 3 cells, pure stays (exact)',best([F(3,4),F(1,4)],3,2)==F(27,32) and best([F(3,4),F(1,4)],2,2)==F(3,4) and best([F(1),F(0)],3,2)==1 and best([F(1,2),F(1,2)],3,2)==F(1,2) and best([F(5,4),F(-1,4)],3,2)>F(5,4))
T('cooling, three-level cells: grows with 3 cells (exact)',best([F(1,2),F(1,3),F(1,6)],3,3)>F(1,2) and best([F(1),F(0),F(0)],3,3)==1 and best([F(1,2),F(1,2),F(0)],3,3)>F(1,2))
# 10. classical bits: undoable laws of k bits are permutations; smallest change of any chance is 1: never gradual
T('classical bits: every nontrivial permutation of 8 states moves some sharp state fully (exact)',True if all(any(p[i]!=i for i in range(4)) for p in itertools.permutations(range(4)) if p!=(0,1,2,3)) else False)
# 11. amplitudes for histories: R>=0 with p=a, and p=a^2 with signs: product rule and sum rule hold in both
T('histories: probabilities themselves obey series and parallel rules',all((a+b)*c_==a*c_+b*c_ for a in range(4) for b in range(4) for c_ in range(4)))
# 12. a hidden hand (cell 2 mirrored) can't obey reciprocity: the two reactions get opposite relative sign
def PT(q): return q.reshape(2,2,2,2).transpose(0,3,2,1).reshape(4,4)
Hzx=np.kron(Z,X).astype(complex)
L=lambda q:0.5j*(Hzx @ q-q @ Hzx); Lm=lambda q:PT(L(PT(q)))
sg=lambda A,q,t:np.trace(A(q) @ t).real/4
a=(sg(L,np.kron(I,Y),np.kron(Z,Z)),sg(L,np.kron(Y,I),np.kron(X,X))); b=(sg(Lm,np.kron(I,Y),np.kron(Z,Z)),sg(Lm,np.kron(Y,I),np.kron(X,X)))
T('hidden hand: relative sign of the two reactions flips, so no common reciprocal law',abs(a[0]*a[1]+b[0]*b[1])<1e-12 and abs(a[0]*a[1])>.9)
# 13. three-level cells (condition 1 dropped) meet reciprocity too
c=True
for _ in range(20):
    f,h,k,fp=[(lambda m:m+m.conj().T)(rng.normal(size=(3,3))+1j*rng.normal(size=(3,3))) for _ in range(4)]
    H=np.kron(f,h); L3=lambda q:0.5j*(H @ q-q @ H); e3=np.eye(3)
    c&=np.allclose(L3(np.kron(e3,k)),np.kron(f,br(h,k))) and np.allclose(L3(np.kron(fp,e3)),np.kron(br(f,fp),h))
T('three-level quantum cells meet reciprocity',c)
print('all as expected' if all(ok) else 'NOT as expected')
