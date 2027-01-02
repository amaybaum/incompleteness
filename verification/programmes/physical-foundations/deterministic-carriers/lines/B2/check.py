"""Checks for REPORT.md. Exact arithmetic unless a line says otherwise. Needs numpy."""
import itertools, random, time
from fractions import Fraction as F
import numpy as np
T0=time.time(); random.seed(3)
def ok(name,c): 
    assert c,name; print("ok ",name,f"[{time.time()-T0:.1f}s]",flush=True)

# ---------- Pauli questions and stabiliser states, matrices over Z[i] (all entries exact in complex floats) ----------
I2=np.eye(2,dtype=complex); X=np.array([[0,1],[1,0]],complex); Y=np.array([[0,-1j],[1j,0]]); Z=np.diag([1,-1]).astype(complex)
P1={'I':I2,'X':X,'Y':Y,'Z':Z}
def states(nq):
    """all pure stabiliser states as 2^nq * projector, found by asking Pauli questions, starting from Z..Z=+"""
    d=2**nq; Q={}
    for w in itertools.product('IXYZ',repeat=nq):
        if set(w)!={'I'}:
            m=np.eye(1)
            for c in w: m=np.kron(m,P1[c])
            Q[''.join(w)]=m
    r=np.zeros((d,d),complex); r[0,0]=d
    key=lambda r: tuple(np.round(r.flatten()).tolist())
    S=[r]; idx={key(r):0}; T={}
    i=0
    while i<len(S):
        for q,m in Q.items():
            for a in (0,1):
                Pi=(np.eye(d)+(-1)**a*m)/2
                n=Pi@S[i]@Pi; p=np.trace(n).real/d
                if p<1e-9: T[i,q,a]=(F(0),None); continue
                n=n/p; assert np.allclose(n,np.round(n)) and min(abs(p-.5),abs(p-1))<1e-12
                k=key(n)
                if k not in idx: idx[k]=len(S); S.append(np.round(n))
                T[i,q,a]=(F(round(2*p),2),idx[k])
        i+=1
    return S,Q,T
S2,Q2,T2=states(2); S1,Q1,T1=states(1)
ok("one two-valued carrier: 6 labels, 3 questions; pair: 60 labels, 15 questions",(len(S1),len(Q1),len(S2),len(Q2))==(6,3,60,15))

# ---------- the law W: contact table (label, question, tape digit) -> (new label, answer) ----------
def table(S,Q,T):
    C={}
    for s in range(len(S)):
        for q in Q:
            for r in (0,1):
                a=r if T[s,q,0][0]==F(1,2) else (0 if T[s,q,0][0]==1 else 1)
                C[s,q,r]=(T[s,q,a][1],a)
    return C
C2=table(S2,Q2,T2); C1=table(S1,Q1,T1)
def kernel(C,s,q):
    out={}
    for r in (0,1): out[C[s,q,r]]=out.get(C[s,q,r],0)+F(1,2)
    return out
ok("contact table with a fair tape digit = quantum question with its after-state, all 900 cases",
   all(kernel(C2,s,q)=={(T2[s,q,a][1],a):T2[s,q,a][0] for a in (0,1) if T2[s,q,a][0]} for s in range(60) for q in Q2))

# the lattice law, one line of cells; three channels per cell:
#   carrier k (moves right), device d at rest: question / (question,answer) / empty, tape digit h in {0,1,empty} (moves left)
# next cell x = contact( k[x-1], d[x], h[x+1] ):  all three present and unasked -> table, digit used up; else pass by
def step(C,k,d,h,lo,hi):
    nk,nd,nh={},{},{}
    for x in range(lo,hi+1):
        a,b,c=k.get(x-1),d.get(x),h.get(x+1)
        if a is not None and isinstance(b,str) and c is not None:
            s,o=C[a,b,c]; a=s; b=(b,o); c=None
        if a is not None: nk[x]=a
        if b is not None: nd[x]=b
        if c is not None: nh[x]=c
    return nk,nd,nh
def run(C,k,d,h,T,lo,hi):
    for _ in range(T): k,d,h=step(C,k,d,h,lo,hi)
    return k,d
def quantum(k0,d0,S,Q,T,L):
    """same start, quantum prediction: carriers |s><s|, devices Lueders questions; which devices are asked depends only on
    the visible start (a tape digit serves one contact). returns law of (labels of states, records)"""
    used=set(); worlds={(tuple(sorted(k0.items())),tuple(sorted(d0.items(),key=lambda t:t[0]))):F(1)}
    for t in range(1,L+1):
        new={}
        for (ks,ds),p in worlds.items():
            d=dict(ds); br=[({},d,p)]
            for x,s in ks:
                y=x+1; b=d.get(y); dig=y+t
                if isinstance(b,str) and dig not in used:
                    br=[({**kk,y:T[s,b,a][1]},{**dd,y:(b,a)},pp*T[s,b,a][0]) for kk,dd,pp in br for a in (0,1) if T[s,b,a][0]]
                else: br=[({**kk,y:s},dd,pp) for kk,dd,pp in br]
            for kk,dd,pp in br:
                key=(tuple(sorted(kk.items())),tuple(sorted(dd.items(),key=lambda t:t[0]))); new[key]=new.get(key,0)+pp
        # digits used at this tick (same in all worlds: depends on positions only)
        ks,ds=next(iter(worlds)); d=dict(ds)
        used|={x+1+t for x,_ in ks if isinstance(d.get(x+1),str)}
        worlds=new
    return worlds
def trial(C,S,Q,T,nc,nd,L=7):
    k0={x:random.randrange(len(S)) for x in random.sample(range(0,5),nc)}
    d0={x:random.choice(list(Q)) for x in random.sample(range(1,11),nd)}
    qm=quantum(k0,d0,S,Q,T,L)
    # digits that can matter
    rel=sorted({x+t+t for x in k0 for t in range(1,L+1) if x+t in d0})
    law={}
    for bits in itertools.product((0,1),repeat=len(rel)):
        h={y:0 for y in range(0,40)}; h.update(zip(rel,bits))
        k,d=run(C,k0,d0,h,L,-1,40)
        key=(tuple(sorted(k.items())),tuple(sorted(d.items(),key=lambda t:t[0])))
        law[key]=law.get(key,0)+F(1,2**len(rel))
    return law==qm, len(rel)
res=[trial(C2,S2,Q2,T2,random.choice((1,2,3)),random.choice((3,4,5))) for _ in range(60)]
ok(f"lattice run = quantum law exactly, 60 random patterns of up to 3 carriers and 5 devices, up to {max(r[1] for r in res)} digits",all(r[0] for r in res))

# ---------- Peres-Mermin square in one place ----------
sq=[['XI','IX','XX'],['IZ','ZI','ZZ'],['XZ','ZX','YY']]
rows=[(r,1) for r in sq]+[([sq[i][j] for i in range(3)],-1 if j==2 else 1) for j in range(3)]
good=True
for s in range(60):
    for ctx,sign in rows:
        for perm in itertools.permutations(ctx):
            for bits in itertools.product((0,1),repeat=4):
                t=s; v=[]
                for q,b in zip(perm+(perm[0],),bits): t,a=C2[t,q,b]; v.append((-1)**a)
                good&= v[0]*v[1]*v[2]==sign and v[3]==v[0]
ok("square: all 60 starts, 6 contexts, all orders, all tape digits: products +++ ++- and repeats agree",good)
best=max(sum(sg*np.prod([v[3*i+j] for i,j in c]) for c,sg in [([(i,0),(i,1),(i,2)],1) for i in range(3)]+[([(0,j),(1,j),(2,j)],-1 if j==2 else 1) for j in range(3)])
         for v in itertools.product((1,-1),repeat=9))
ok("same sum: fixed answers reach at most 4, the carrier 6",best==4)

# ---------- known tape digits, and biased ones ----------
lab={tuple(np.round(m.flatten()).tolist()):i for i,m in enumerate(S1)}
L=lambda q,a: next(T1[s,q,a][1] for s in range(6) if T1[s,q,a][1] is not None)
zmix=[L('Z',0),L('Z',1)]; xmix=[L('X',0),L('X',1)]
pr=lambda mix,b: sum(F(1,2)*((1-b) if C1[s,'X',0][1]==1 else 0)+F(1,2)*(b if C1[s,'X',1][1]==1 else 0) for s in mix)
ok("two mixtures with one quantum state: answer '1' to X differs by b-1/2 if a tape digit is 1 with chance b",
   all(pr(zmix,b)-pr(xmix,b)==b-F(1,2) for b in (F(0),F(1,4),F(1,2),F(1))))

# ---------- how special is the table? every change of one entry ----------
PR=1000003
def rank_mod(rowsv):
    basis=[]
    for v in rowsv:
        v=[x%PR for x in v]
        for p,b in basis:
            if v[p]: c=v[p]; v=[(x-c*y)%PR for x,y in zip(v,b)]
        p=next((i for i,x in enumerate(v) if x),None)
        if p is not None:
            inv=pow(v[p],-1,PR); v=[x*inv%PR for x in v]; basis.append((p,v))
    return len(basis)
def opdim(C,n,qs):
    """number of independent numbers that repeated questions can reveal about the label (fair tape)"""
    half=pow(2,-1,PR); vecs=[[1]*n]; basis=[]
    def add(v):
        v=v[:]
        for p,b in basis:
            if v[p]: c=v[p]; v=[(x-c*y)%PR for x,y in zip(v,b)]
        p=next((i for i,x in enumerate(v) if x),None)
        if p is None: return False
        inv=pow(v[p],-1,PR); basis.append((p,[x*inv%PR for x in v])); return True
    todo=[[1]*n]; add(todo[0])
    while todo:
        f=todo.pop()
        for q in qs:
            for a in (0,1):
                g=[sum(half*f[C[s,q,r][0]] for r in (0,1) if C[s,q,r][1]==a)%PR for s in range(n)]
                if add(g): todo.append(g)
    return len(basis)
ok("true table: 4 numbers for one two-valued carrier, 16 for a pair (quantum: 4 and 16)",(opdim(C1,6,Q1),opdim(C2,60,Q2))==(4,16))
cnt={}
for key in C1:
    for new in itertools.product(range(6),(0,1)):
        if new!=C1[key]:
            D=dict(C1); D[key]=new; r=opdim(D,6,Q1); cnt[r]=cnt.get(r,0)+1
print("    one-entry changes of the 36-entry table, by numbers revealed:",dict(sorted(cnt.items())))
four=[(k,n) for k in C1 for n in itertools.product(range(6),(0,1)) if n!=C1[k] and opdim({**C1,k:n},6,Q1)==4]
own=lambda s,q: T1[s,q,0][0]!=F(1,2)
def two_certain(k,n):
    """label asked a foreign question now answers for certain, in both tape digits, while all labels stay certain on their own question"""
    D={**C1,k:n}; s,q,_=k
    return not own(s,q) and D[s,q,0][1]==D[s,q,1][1] and all(D[t,p,r][1]==C1[t,p,r][1] for t in range(6) for p in Q1 for r in (0,1) if own(t,p))
def noisy_quantum(k,n):
    """explicit two-level representation: label k[0] stands for the even mixture, all else as before"""
    D={**C1,k:n}; rho=[m/2 for m in S1]; rho[k[0]]=np.eye(2)/2
    for s in range(6):
        for q in Q1:
            for a in (0,1):
                w=sum((rho[D[s,q,r][0]]/2 for r in (0,1) if D[s,q,r][1]==a),np.zeros((2,2)))
                Pi=(np.eye(2)+(-1)**a*Q1[q])/2; after=next(i for i in range(6) if T1[i,q,a][0]==1)
                if not np.allclose(w,np.trace(Pi@rho[s])*rho[after]): return False   # "ask q, then prepare rho[after]"
    return True
c1=sum(two_certain(*f) for f in four); c2=sum(noisy_quantum(*f) for f in four)
ok("of 396 changes 360 need a fifth number, 24 give a label certain for two exclusive questions, 12 stay quantum (noisier)",
   (cnt.get(5),len(four),c1,c2,any(two_certain(*f) and noisy_quantum(*f) for f in four))==(360,36,24,12,False))
rd={}
for _ in range(300):
    D={k:(random.randrange(6),random.randrange(2)) for k in C1}; r=opdim(D,6,Q1); rd[r]=rd.get(r,0)+1
print("    300 random tables:",dict(sorted(rd.items())))

# ---------- the same recipe carries non-quantum carriers ----------
B={}
for x,p in itertools.product((0,1),repeat=2):
    for r in (0,1): B[2*x+p,'x',r]=(2*x+r,x); B[2*x+p,'p',r]=(2*r+p,p)
ok("box carrier under the same recipe: x and p each certain in one state, each question destroys the other",
   all(len(kernel(B,s,q))==2 and len({a for _,a in kernel(B,s,q)})==1 for s in range(4) for q in 'xp') and opdim(B,4,'xp')==3)

# ---------- loss is needed: contacts without loss never exclude (small complete search) ----------
def exclusive(n,qs):
    """qs: list of (next,out). True if all pairs can be told apart but no word tells all apart"""
    def refine(part): # Moore classes
        while True:
            sig=[(part[s],)+tuple((o[s],part[t[s]]) for t,o in qs) for s in range(n)]
            ids={v:i for i,v in enumerate(sorted(set(sig)))}; new=[ids[v] for v in sig]
            if len(set(new))==len(set(part)): return new
            part=new
    if len(set(refine([0]*n)))<n: return False
    seen={tuple((0,s) for s in range(n))}; todo=list(seen)
    # state: for each start (class by outputs so far, content now)
    while todo:
        w=todo.pop()
        if len({c for c,_ in w})==n: return False
        for t,o in qs:
            v=[(c,o[s],t[s]) for c,s in w]; ids={k:i for i,k in enumerate(sorted({(c,a) for c,a,_ in v}))}
            u=tuple((ids[c,a],s) for c,a,s in v)
            if u not in seen: seen.add(u); todo.append(u)
    return True
stat={}
for n in (2,3):
    f=[(t,o) for t in itertools.product(range(n),repeat=n) for o in itertools.product((0,1),repeat=n)]
    for q1,q2 in itertools.combinations(f,2):
        nl=all(len({(q[0][s],q[1][s]) for s in range(n)})==n for q in (q1,q2)); e=exclusive(n,(q1,q2))
        stat[n,nl,e]=stat.get((n,nl,e),0)+1
print("    (contents, contacts without loss, exclusion): count",stat)
ok("exclusion never without loss, never with 2 contents, does occur with 3 contents and loss",
   not any(e and (nl or n==2) for n,nl,e in stat) and stat.get((3,False,True),0)>0)

# ---------- half-known carriers: one foreign contact undoes the restriction (two toy pairs, 16 contents) ----------
pt=list(itertools.product((0,1),repeat=4)); num={v:i for i,v in enumerate(pt)}   # (x1,p1,x2,p2)
om=lambda u,v:(u[0]*v[1]+u[1]*v[0]+u[2]*v[3]+u[3]*v[2])%2
add=lambda u,v: tuple((a+b)%2 for a,b in zip(u,v))
nz=[v for v in pt if any(v)]
trans=lambda w: [num[add(v,w) if om(v,w) else v] for v in pt]    # linear contacts that keep the pairing
gens=[trans(w) for w in nz]+[[num[add(v,w)] for v in pt] for w in nz]
known=frozenset(num[v] for v in pt if v[0]==v[1]==0)
def orbit(gs,start):
    seen={start}; todo=[start]
    while todo:
        s=todo.pop()
        for g in gs:
            t=frozenset(g[i] for i in s)
            if t not in seen: seen.add(t); todo.append(t)
    return seen
half=frozenset(num[v] for v in pt if v[0]==v[2]==0)
O=orbit(gens,half)
ok("contacts that keep the pairing: 60 half-known states, never x and p of one carrier known",len(O)==60 and known not in O)
bad=0; N=200
for _ in range(N):
    g=list(range(16))
    if _%2: i,j=random.sample(range(16),2); g[i],g[j]=j,i
    else: random.shuffle(g)
    bad+= known in orbit(gens+[g],half)
ok("add one more loss-free contact (100 exchanges of two contents, 100 random): x and p both known, every time",bad==N)

# ---------- which premises of the joint-answer theorem the six labels fail ----------
six=np.array([v for i in range(3) for v in (np.eye(3)[i],-np.eye(3)[i])])
corner=(1+six @ np.array([1,1,1]))/2
ok("six labels: (1+x+y+z)/2 has chances 0 and 1 only, but is no quantum test (length sqrt 3): 'all tests' fails",set(corner)=={0.,1.})
v=np.array([0,1,1,1])/3**.5; xz=np.trace(np.kron(X,X)@np.outer(v,v))
ok("'not both 0' on two carriers started in X=+ leaves a pair outside the 60 labels (XX = 2/3)",abs(xz-2/3)<1e-12)
print("all as expected",f"{time.time()-T0:.1f}s")
