# strong cells: one cell with chances x: (1+r)/2, p: (1+r)/2; picture W = (1 + r X + r Z)/2, x read as Z, p as X. Not a quantum state for r > 1/sqrt 2.
import numpy as np, itertools
I=np.eye(2);X=np.array([[0,1],[1,0.]]);Z=np.diag([1.,-1]);h=(X+Z)/2**.5;S1=np.diag([1,1j]);B0=np.diag([1.,0])
def kr(*L):
    M=np.eye(1)
    for a in L: M=np.kron(M,a)
    return M
def one(u,j,n): return kr(*[u if k==j else I for k in range(n)])
def add(a,b,n):
    M=np.zeros((2**n,2**n))
    for i in range(2**n): M[i^((i>>(n-1-a)&1)<<(n-1-b)),i]=1
    return M
def cell(r): return (I+r*X+r*Z)/2
def acts(n,phase=False):
    return [((j,),one(h,j,n)) for j in range(n)]+[((a,b),add(a,b,n)) for a in range(n) for b in range(n) if a!=b]+([((j,),one(S1,j,n)) for j in range(n)] if phase else [])
def key(W): return np.round(np.r_[W.real.ravel(),W.imag.ravel()]*4096).astype(np.int32).tobytes()
def simple(n):   # all simple quantum pictures (vectors)
    v=np.zeros(2**n,complex);v[0]=1;D={};Q=[v]
    def k(v):
        i=np.flatnonzero(abs(v)>1e-6)[0]; w=v*abs(v[i])/v[i]; return np.round(np.r_[w.real,w.imag]*999).astype(int).tobytes(),w
    D[k(v)[0]]=v
    while Q:
        v=Q.pop()
        for _,u in acts(n,True):
            c,w=k(u @ v)
            if c not in D: D[c]=w;Q.append(w)
    return np.array(list(D.values()))
def low(W,V): return np.einsum('ki,ij,kj->k',V.conj(),W,V).real.min()
V={n:simple(n) for n in (1,2,3)}; print("simple pictures",{n:len(v) for n,v in V.items()})
def bell(W): # S of cells 1,2 with xx+xp+px-pp, best over signs and over which question gets the minus
    E={(a,b):np.trace(W @ np.kron(A,B)).real for a,A in((0,Z),(1,X)) for b,B in((0,Z),(1,X))}
    return max(abs(sum(E[q]*(-1 if q==m else 1) for q in E)) for m in E)
Y=1j*X @ Z
link=lambda r:(np.eye(4)+r*(kr(Z,Z)+kr(Z,X)+kr(X,Z)-kr(X,X))+kr(Y,Y).real)/4
print("strong link, all simple questions, smallest chance",round(low(link(1),V[2]),6),"S",bell(link(1)))
# world: one strong cell and blank cells
for n in (2,3):
    W=kr(cell(1),*[B0]*(n-1)); D={key(W):W}; Q=[W]; mn=9; best=0; bad=0; tr=0; N=2**n; word={key(W):[]}; first=None
    while Q:
        W=Q.pop(0); p=np.diag(W).real; mn=min(mn,p.min()); b=bell(W) if n==2 else 0
        if b>3.99 and first is None: first=word[key(W)]; far=[np.round(np.trace(W @ kr(o,I)).real,3) for o in(Z,X)]
        best=max(best,b)
        for nm,u in acts(n):
            U=u @ W @ u.conj().T; k=key(U)
            if k not in D: D[k]=U; Q.append(U); word[k]=word[key(W)]+[nm]
            # finite world: counts N*p whole numbers, and untouched cells keep their chances (equal fibres -> one-to-one act)
            q=np.diag(U).real; bad+=abs(N*q-np.round(N*q)).max()>1e-6
            if len(nm)==1:
                t=1<<(n-1-nm[0]); bad+=any(abs(p[z]+p[z|t]-q[z]-q[z|t])>1e-9 for z in range(N) if not z&t)
            else: bad+=abs(np.sort(p)-np.sort(q)).max()>1e-9
            tr+=1
    print("one strong + blank, cells",n,"pictures",len(D),"smallest chance",mn,"S up to",best,"faults",bad,"of",tr,"first plan to S=4 (turn (j,), add (a,b)):",first)
    if n==2: Wstrong=[W for W in D.values()]; print("  linked picture = the coordinator's link up to renaming:", any(np.allclose(W,link(1)) for W in Wstrong))
# control: only blank cells
W=kr(B0,B0);D={key(W)};Q=[W];b=0
while Q:
    W=Q.pop();b=max(b,bell(W))
    for _,u in acts(2):
        U=u @ W @ u.T
        if key(U) not in D: D.add(key(U));Q.append(U)
print("control, blank cells only: S up to",b)
R=add(0,1,2) @ one(h,0,2) @ add(0,1,2)
for r in (1,.8,.71,.5**.5,.7):
    c=cell(r); print("r",round(r,4),"S one link",round(bell(R @ kr(c,B0) @ R.T),3),"smallest chance: one",round(low(c,V[1]),4),"two",round(low(kr(c,c),V[2]),5),"three",round(low(kr(c,c,c),V[3]),5),"formula (1-2rr)/4",round((1-2*r*r)/4,5))
for r,s in ((1,.5),(1,.51),(.9,.55),(.9,.56),(.8,.625),(.8,.63)): print("unlike",r,s,"S*T",round(16*r*s,3),"smallest chance",round(low(kr(cell(r),cell(s)),V[2]),5))
# questions between x and p; undoable decisions
print("question between x and p: smallest chance",(1-2**.5)/2)
CH=np.eye(4);CH[2:,2:]=h
G=acts(2)+[(('d',),CH)]
W=kr(cell(1),B0);D={key(W)};cur=[W];
for L in range(1,8):
    new=[]
    for W in cur:
        for _,u in G:
            U=u @ W @ u.T;k=key(U)
            if k not in D: D.add(k);new.append(U)
    cur=new; m=min(np.diag(U).real.min() for U in cur); print("undoable decision, plan length",L,"smallest chance",round(m,4),"new pictures",len(cur))
    if m<-1e-9 or len(cur)>4000: break
