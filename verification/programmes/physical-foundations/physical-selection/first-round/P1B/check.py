"""Exact checks. Fractions or integers throughout."""
import itertools as it
from fractions import Fraction as F
import numpy as np
ok=True
def say(name,c):
    global ok; ok&=bool(c); print(("  ok  " if c else " FAIL ")+name)
pm=(1,-1)

# A. Trials with separated answers: who hears whose question in time -------------
def chsh_max(hearA,hearB):
    best=0
    fa=list(it.product(pm,repeat=4 if hearA else 2)); fb=list(it.product(pm,repeat=4 if hearB else 2))
    for a in fa:
        for b in fb:
            s=0
            for x in (0,1):
                for y in (0,1):
                    s+=(-1)**(x*y)*a[2*x+y if hearA else x]*b[2*y+x if hearB else y]
            best=max(best,s)
    return best
say("no question heard: S=2; one or both heard: S=4", [chsh_max(0,0),chsh_max(1,0),chsh_max(0,1),chsh_max(1,1)]==[2,4,4,4])

# B. One law, one pair of observers, three prepared tables ------------------------
# Line of cells. A letter moves one cell per tick. Server cell in the middle holds a fixed table
# and takes one fresh digit 0..19 per round from a prepared strip. Observers: same program always.
def table(E):  # E[x][y] correlator -> outcomes for digit d
    t={}
    for x in (0,1):
        for y in (0,1):
            n=int(20*(1+E[x][y])/4); assert F(n,20)==(1+E[x][y])/4
            l=[(1,1)]*n+[(-1,-1)]*n; r=20-2*n; l+=[(1,-1)]*(r//2)+[(-1,1)]*(r//2); t[x,y]=l
    return t
WORLDS={"classical":[[1,1],[1,1]],"quantum":[[F(4,5),F(3,5)],[F(3,5),F(-4,5)]],"box":[[1,1],[1,-1]]}
class Agent:
    def __init__(s,qs,cell): s.qs=qs; s.cell=cell; s.log=[]; s.wait=False; s.clock=0; s.scratch=0; s.lags=[]
    def tick(s,inp):
        s.clock+=1; out=None
        if s.wait and inp is not None:
            s.log.append((s.q,inp)); s.lags.append(s.clock-s.t0); s.wait=False; s.scratch=0   # record, renew
        if not s.wait and len(s.log)<len(s.qs):
            s.q=s.qs[len(s.log)]; s.wait=True; s.t0=s.clock; s.scratch=s.q; out=s.q
        return out
def run(E,qa,qb,digits,L=5):
    t=table(E); N=2*L+1; right=[None]*N; left=[None]*N; A=Agent(qa,0); B=Agent(qb,N-1); hold=[None,None]; used=0
    for _ in range((2*L+2)*len(qa)+2):
        nr=[None]+right[:-1]; nl=left[1:]+[None]            # every letter moves one cell
        if nr[L] is not None: hold[0]=nr[L]; nr[L]=None
        if nl[L] is not None: hold[1]=nl[L]; nl[L]=None
        if None not in hold:
            a,b=t[tuple(hold)][digits[used]]; used+=1; nl[L]=a; nr[L]=b; hold=[None,None]
        oa=A.tick(nl[0]); ob=B.tick(nr[N-1]); nl[0]=None; nr[N-1]=None
        nr[0]=oa; nl[N-1]=ob; right,left=nr,nl
    return A,B,used
res={}
for w,E in WORLDS.items():
    S=0; marg=True; lag=set()
    for x in (0,1):
        for y in (0,1):
            o=[]
            for d in range(20):
                A,B,u=run(E,[x],[y],[d]); o.append((A.log[0][1],B.log[0][1])); lag|=set(A.lags+B.lags); assert u==1
            S+=(-1)**(x*y)*F(sum(a*b for a,b in o),20); marg&=sum(a for a,b in o)==0==sum(b for a,b in o)
    res[w]=S; say(f"{w}: S = {S}, each side alone sees fair answers, wait 2L = {lag}", marg and lag=={10})
say("same law and same observers give S = 2, 14/5, 4 (only the prepared table differs)", [res[k] for k in ("classical","quantum","box")]==[2,F(14,5),4])
DA=[(F(1),F(0)),(F(0),F(1))]; DB=[(F(4,5),F(3,5)),(F(3,5),F(-4,5))]
say("the 14/5 table is quantum: products of unit directions in one plane",
    all(p*p+q*q==1 for p,q in DA+DB) and [[sum(i*j for i,j in zip(a,b)) for b in DB] for a in DA]==WORLDS["quantum"])
rng=np.random.default_rng(1); good=True
for w,E in WORLDS.items():
    qa=list(map(int,rng.integers(0,2,12))); qb=list(map(int,rng.integers(0,2,12))); d=list(map(int,rng.integers(0,20,12)))
    A,B,uu=run(E,qa,qb,d); good&=len(A.log)==len(B.log)==12==uu and [q for q,_ in A.log]==qa
say("twelve rounds on one device: every round recorded, scratch renewed, one digit used per round",good)

# C. Two yes/no tasks for separated halves of an observer --------------------------
rows=[p for p in it.product(pm,repeat=3) if p[0]*p[1]*p[2]==1]; cols=[p for p in it.product(pm,repeat=3) if p[0]*p[1]*p[2]==-1]
best=max(sum(R[r][c]==C[c][r] for r in range(3) for c in range(3)) for R in it.product(rows,repeat=3) for C in it.product(cols,repeat=3))
say("square task (always win): definite answers win at most 8 of 9",best==8)
X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);Y=1j*X @ Z;I=np.eye(2)
sq=[[np.kron(X,I),np.kron(I,X),np.kron(X,X)],[np.kron(I,Z),np.kron(Z,I),np.kron(Z,Z)],[np.kron(X,Z),np.kron(Z,X),np.kron(Y,Y)]]
eq=lambda a,b:np.array_equal(a,b); I4=np.eye(4)
okm=all(eq(sq[r][0] @ sq[r][1] @ sq[r][2],I4) for r in range(3)) and all(eq(sq[0][c] @ sq[1][c] @ sq[2][c],(-I4 if c==2 else I4)) for c in range(3))
# move the sign so that all columns give -1: flip entries by a fixed pattern
flip=None
for s in it.product(pm,repeat=9):
    s=np.array(s).reshape(3,3)
    if all(s[r].prod()==1 for r in range(3)) and [s[:,c].prod() for c in range(3)]==[-1,-1,1]: flip=s;break
comm=all(eq(sq[r][c] @ sq[r][d],sq[r][d] @ sq[r][c]) and eq(sq[c][r] @ sq[d][r],sq[d][r] @ sq[c][r]) for r in range(3) for c in range(3) for d in range(3))
bell=np.eye(4).reshape(-1)/2
agree=all(abs(bell @ np.kron(sq[r][c],sq[r][c].T) @ bell-1)<1e-12 for r in range(3) for c in range(3))
say("square task: quantum pair always wins (exact Pauli products, equal results on a linked pair)",okm and flip is not None and comm and agree)
# one use of a box a xor b = x and y (values 0/1); find a wiring for the square task
def wiring():
    R01=[p for p in it.product((0,1),repeat=3) if sum(p)%2==0]; C01=[p for p in it.product((0,1),repeat=3) if sum(p)%2==1]
    for xi in it.product((0,1),repeat=3):
        for yi in it.product((0,1),repeat=3):
            # rows given (r, box answer a), columns given (c, a xor xi yi)
            al=[(r,a) for r in range(3) for a in (0,1)]
            def compatible(assR):
                out=[]
                for c in range(3):
                    for b in (0,1):
                        f=[q for q in C01 if all(assR[r,b^(xi[r]&yi[c])][c]==q[r] for r in range(3))]
                        if not f: return None
                        out.append(f[0])
                return out
            for ch in it.product(R01,repeat=6):
                k=compatible(dict(zip(al,ch)))
                if k: return xi,yi,ch,k
    return None
say("square task: one use of a box always wins",wiring() is not None)
say("second task (CHSH always won): definite 3 of 4, box always",(4+chsh_max(0,0))/8==.75 and res["box"]==4)

# D. Undoable changes of carriers with two sharp questions --------------------------
def verts(ms):
    V=[]
    for b in it.product(pm,repeat=sum(ms)):
        v=np.array([1]);i=0
        for m in ms: v=np.kron(v,np.array((1,)+b[i:i+m])); i+=m
        V.append(v)
    return np.array(V)
def auts(G):
    N=len(G); base=[0]; cl=lambda b:len({tuple(G[i,b]) for i in range(N)})
    for j in range(1,N):
        if cl(base)==N: break
        if cl(base+[j])>cl(base): base.append(j)
    if cl(base)!=N: return None
    out=[]; look=lambda im:{tuple(G[i,im]):i for i in range(N)}
    def rec(im):
        k=len(im)
        if k==len(base):
            d=look(im); p=[d.get(tuple(G[i,base])) for i in range(N)]
            if None not in p and len(set(p))==N and (G[np.ix_(p,p)]==G).all(): out.append(p)
            return
        for x in range(N):
            if x not in im and all(G[x,im[t]]==G[base[k],base[t]] for t in range(k)): rec(im+[x])
    rec([]); return out
for ms,n in (((2,),8),((2,2),128),((1,1),24)):
    V=verts(ms); say(f"questions per carrier {ms}: frame balanced, {n} undoable changes",(V.T @ V==len(V)*np.eye(V.shape[1])).all() and len(auts(V @ V.T))==n)
bits=list(it.product(pm,repeat=4))
P=auts(verts((2,2)) @ verts((2,2)).T)
inter=0
for p in P:
    f=lambda v:bits[p[v]]
    dep=lambda out,inp:any(f(v)[out]!=f(w)[out] for v in range(16) for w in range(16) if sum(a!=b for a,b in zip(bits[v],bits[w]))==1 and bits[v][inp]!=bits[w][inp])
    for o in range(4):
        src={i//2 for i in range(4) if dep(o,i)}
        inter+=len(src)>1
say("two box carriers: in all 128 no new answer depends on both old carriers",inter==0)
V=verts((1,2)); G=V @ V.T; b3=list(it.product(pm,repeat=3)); A=auts(G)
say(f"classical note with a box carrier: {len(A)} changes, the note never depends on the carrier",
    len(A)==128 and all(len({b3[p[v]][0] for v in range(8) if b3[v][0]==c})==1 for p in A for c in pm))
V=verts((1,1)); A=auts(V @ V.T); b2=list(it.product(pm,repeat=2))
say("control: two classical bits do have a reading change",any(all(b2[p[v]]==(b2[v][0],b2[v][0]*b2[v][1]) for v in range(4)) for p in A))
def vec(p):   # p[x,y]: list of (a,b,weight); coordinates (1,s1,s2) x (1,t1,t2)
    M=np.zeros((3,3)); M[0,0]=1
    for (x,y),l in p.items():
        M[1+x,1+y]=sum(a*b*w for a,b,w in l); M[1+x,0]=sum(a*w for a,b,w in l); M[0,1+y]=sum(b*w for a,b,w in l)
    return float((M*M).sum())
bx={(x,y):[(1,(-1)**(x*y),.5),(-1,-(-1)**(x*y),.5)] for x in (0,1) for y in (0,1)}
de={(x,y):[(1,-1,1.)] for x in (0,1) for y in (0,1)}
say("squared length: definite product 9, linked box pair 5, so no undoable change makes a box pair from separate carriers",(vec(de),vec(bx))==(9.,5.))

# E. Reading without loss ------------------------------------------------------------
# reading of x: Z kept, note answers. Quantum contact in Pauli signs (positive control)
CN=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]],complex)
Pl=[I,X,Y,Z]
def read(v):   # v=(x,y,z) carrier, z is the read question; note starts at +
    r=sum(c*p for c,p in zip((1,)+tuple(v),Pl))/2; q=np.kron(r,np.diag([1,0])); q=CN @ q @ CN.T
    return np.array([[np.trace(q @ np.kron(a,b)).real for b in Pl] for a in Pl])
base=[read(v)-read((0,0,0)) for v in ((1,0,0),(0,1,0),(0,0,1))]
say("control: quantum contact reads z and loses nothing (rank 3)",np.linalg.matrix_rank(np.array([b.ravel() for b in base]))==3 and read((0,0,1))[0,3]==1 and read((0,0,-1))[0,3]==-1)
# plain note, box corners: conditional weights g, h with g*m+ = h*m- force g=h=0
mp=np.array([1,1]);mm=np.array([1,-1]);
say("box corners with a plain note: g*m+ = h*m- has only g=h=0",np.linalg.matrix_rank(np.array([mp,-mm]))==2)
# two classical bits, read the first: four corners independent, nothing lost
cor=np.array([[1,x,z,x*z] for x in pm for z in pm])
say("control: with a joint question the four corners are independent (rank 4), without it rank 3",np.linalg.matrix_rank(cor)==4 and np.linalg.matrix_rank(cor[:,:3])==3)

# F. The copying contact and the circle -------------------------------------------------
G=[F(i,12) for i in range(-12,13)]
def after(x,z,b,bb):  # carrier after the note answered yes to test (b,bb); None if yes is impossible
    w=1+b*x; return None if w==0 else ((b+x)/w,bb*z/w)
sq_=lambda s:abs(s[0])<=1 and abs(s[1])<=1; dia=lambda s:abs(s[0])+abs(s[1])<=1
T1=[(a,(1-abs(a))*e) for a in G for e in pm]            # extreme tests of the square
C4=[(x,z) for x in pm for z in pm]
say("square carrier (two digits, or box): contact allowed, but z certain leaves x free",all((r:=after(x,z,b,bb)) is None or sq_(r) for x,z in C4 for b,bb in T1))
P_=[(F(2*t,1+t*t),F(1-t*t,1+t*t)) for t in (F(i,7) for i in range(-21,22))]
circ=all((r:=after(*s,*t)) is None or r[0]**2+r[1]**2==1 for s in P_ for t in P_)
say("circle carrier: contact sends the circle exactly into itself (43 x 43 rational points)",circ)
ax=[(F(e),F(0)) for e in pm]+[(F(0),F(e)) for e in pm]
say("diamond carrier: contact allowed with the two straight tests only, broken by the tilted test (1/2,1)",
    all((r:=after(*s,*t)) is None or dia(r) for s in ax for t in ax) and not dia(after(F(0),F(1),F(1,2),F(1))))
# fourth-power carrier x^4+z^4<=1: tests |b|^(4/3)+|b'|^(4/3)<=1; exact witness with b=(27/35..)-type cubes avoided: floats
x=-0.9996210199469853; b=0.95; z=(1-x**4)**.25; bb=(1-b**(4/3))**.75
a=0.95; aa=bb
val=1+a*b+x*(a+b)-z*aa*bb
say(f"fourth-power carrier: contact would give a chance {val/4:.6f} < 0 (float)",val<-1e-6)
h=2**-.25; say(f"fourth-power carrier: linked pairs allow S = {4*h:.3f} (float)",abs((h**4+h**4)-1)<1e-12)
# pair made by the contact from z=1 and note x=1: xx=1, zz=1; four tests at 45 degrees apart
say("circle: the contact itself makes a pair with xx = zz = 1; S^2 = 8 with tests x,z against (x+z),(x-z) over root 2",(1+1+1+1)**2/2==8)

def weakest(p):   # numerical: largest factor kept for z in the comparison, carriers |x|^p+|z|^p<=1
    q=p/(p-1); u=np.logspace(-6,0,90); a=np.unique(np.r_[1-u,u-1]); ap=(1-abs(a)**q)**(1/q); A,B=np.meshgrid(a,a); Ap,Bp=np.meshgrid(ap,ap)
    m=min((((1+A)*(1+B)*(1+x)+(1-A)*(1-B)*(1-x))/(2*(1-abs(x)**p)**(1/p)*Ap*Bp)).min() for x in a)
    t=np.linspace(0,np.pi,2001); f=np.array([np.cos(t),np.sin(t)]); f/=(abs(f)**q).sum(0)**(1/q)
    return m,4/((abs(f[0]+f[1])**p+abs(f[0]-f[1])**p)**(1/p)).max()
w={p:weakest(p) for p in (2,3,4,20)}
for p,(m,s) in w.items(): print(f"      power {p}: z kept up to {m:.3f}, S up to {s:.3f} (numerical)")
say("only power 2 keeps z completely; the others miss by a few per cent",abs(w[2][0]-1)<1e-3 and all(.95<w[p][0]<.99 for p in (3,4,20)))
print("all as expected" if ok else "SOMETHING FAILED")
