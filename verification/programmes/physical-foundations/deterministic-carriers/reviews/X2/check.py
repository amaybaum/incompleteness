"""Own checks for the attack on B2, B4, B6. Exact unless a line says otherwise."""
import itertools, random, time, math
from fractions import Fraction as F
import numpy as np
T0=time.time(); random.seed(11)
def ok(name,c):
    assert c,name; print("ok ",name,f"[{time.time()-T0:.1f}s]",flush=True)

# ---- signed Pauli groups ("tableaux"): element (x,z,k) = i^k X^x Z^z ----
pc=lambda v: bin(v).count('1')
mul=lambda a,b:(a[0]^b[0],a[1]^b[1],(a[2]+b[2]+2*pc(a[1]&b[0]))%4)
herm=lambda x,z,s:(x,z,(pc(x&z)+2*s)%4)
com=lambda a,b:(pc(a[0]&b[1])+pc(a[1]&b[0]))%2==0
def labels(n):
    P=[(x,z) for x in range(2**n) for z in range(2**n) if x|z]
    S={(0,0,0)}
    for i in range(n): S|={mul(s,herm(0,1<<i,0)) for s in S}
    st=[frozenset(S)]; ix={st[0]:0}; T=[]
    for S in st:
        row=[]
        for q in P:
            r=[]
            for o in (0,1):
                g=herm(*q,o)
                if herm(*q,1-o) in S: r.append(None); continue
                t=S if g in S else (lambda C: frozenset(C)|{mul(s,g) for s in C})([s for s in S if com(s,g)])
                if t not in ix: ix[t]=len(st); st.append(t)
                r.append(ix[t])
            row.append(r)
        T.append(row)
    return P,st,T
P1,S1,T1=labels(1); P2,S2,T2=labels(2)
X=np.array([[0,1],[1,0]],complex); Z=np.diag([1,-1]).astype(complex)
def mat(g,n):
    m=np.eye(1)
    for i in range(n): m=np.kron(m,(X if g[0]>>i&1 else np.eye(2))@(Z if g[1]>>i&1 else np.eye(2)))
    return 1j**g[2]*m
rho={2:[sum(mat(g,2) for g in s)/4 for s in S2],1:[sum(mat(g,1) for g in s)/2 for s in S1]}
ok("6 and 60 labels",(len(S1),len(S2))==(6,60))

# ==== B2, law W: own program. contact(k,d,h); channels: k right, d rest, h left ====
def W(T):
    def c(k,d,h):
        if k is None or d is None or h is None or len(d)==2: return k,d,h
        a=T[k][d[0]]; o=h if None not in a else (0 if a[0] is not None else 1)
        return a[o],(d[0],o),None
    return c
def run(c,k,d,h,L):
    ev=[]
    for t in range(L):
        k={x+1:v for x,v in k.items()}; h={x-1:v for x,v in h.items()}; 
        for x in sorted(set(k)&set(d)):
            r=c(k[x],d[x],h.get(x))
            if len(r[1])>len(d[x]): ev.append((t,x))
            k[x],d[x]=r[0],r[1]
            if r[2] is None: h.pop(x,None)
            else: h[x]=r[2]
        assert len(ev)<40
    return k,d,h,ev
def pattern(T,nc,nd):
    k={x:random.randrange(len(T)) for x in random.sample(range(5),nc)}
    d={x:(random.randrange(len(T[0])),) for x in random.sample(range(1,11),nd)}
    return k,d
def wtest(T,Ps,n,L=11):
    k0,d0=pattern(T,random.choice((1,2,3)),random.choice((3,4)))
    dig=sorted({x+2*t for x in k0 for t in range(1,L+1) if x+t in d0})
    ev0=None; cnt={}
    for bits in itertools.product((0,1),repeat=len(dig)):
        h={y:0 for y in range(45)}; h.update(zip(dig,bits))
        k,d,_,ev=run(W(T),dict(k0),dict(d0),h,L)
        ev0=ev0 or ev; assert ev==ev0             # who is asked by whom does not depend on the digits
        key=(tuple(d[x] for x in sorted(d)),tuple(k[x] for x in sorted(k))); cnt[key]=cnt.get(key,0)+1
    # quantum: matrices only, one carrier after the other, Lueders rule
    for (rec,lab),c in cnt.items():
        rd=dict(zip(sorted(d0),rec)); p=1.
        for x0,l in zip(sorted(k0),lab):
            r=rho[n][k0[x0]]
            for t,x in ev0:
                if x-t-1==x0:
                    q,o=rd[x]; Pi=(np.eye(2**n)+(-1)**o*mat(herm(*Ps[q],0),n))/2; r=Pi@r@Pi
            w=np.trace(r).real; p*=w
            if w>1e-9 and not np.allclose(r/w,rho[n][l]): return False
        if abs(p-c/2**len(dig))>1e-12: return False
    return True
ok("W: 40 random patterns of four-level carriers and 20 of two-level ones: records and end labels = Lueders rule with matrices",
   all(wtest(T2,P2,2) for _ in range(40)) and all(wtest(T1,P1,1) for _ in range(20)))

# ---- the count 384 of 396, own rank with fractions ----
def rank_ops(C,n,nq):
    basis=[]; 
    def add(v):
        v=list(v)
        for p,b in basis:
            if v[p]: c=v[p]; v=[x-c*y for x,y in zip(v,b)]
        p=next((i for i,x in enumerate(v) if x),None)
        if p is None: return False
        basis.append((p,[x/v[p] for x in v])); return True
    todo=[[F(1)]*n]; add(todo[0])
    while todo:
        f=todo.pop()
        for q in range(nq):
            for o in (0,1):
                g=[sum((f[C[s,q,r][0]] for r in (0,1) if C[s,q,r][1]==o),F(0))/2 for s in range(n)]
                if add(g): todo.append(g)
    return len(basis)
tab={}
for s in range(6):
    for q in range(3):
        for r in (0,1):
            a=T1[s][q]; o=r if None not in a else (0 if a[0] is not None else 1); tab[s,q,r]=(a[o],o)
stat={4:0,5:0}; sure2=0; keep=0
for key,v in tab.items():
    for new in itertools.product(range(6),(0,1)):
        if new==v: continue
        C={**tab,key:new}; r=rank_ops(C,6,3); stat[r]=stat.get(r,0)+1
        if r==4:
            s,q,_=key
            if C[s,q,0][1]==C[s,q,1][1]: sure2+=1
            else: keep+=1
ok("384 of 396 right: 360 changes need 5 numbers, 24 make one label certain for two exclusive questions, 12 remain",(stat,sure2,keep)==({4:36,5:360},24,12))

# ==== B2, C3: a REVERSIBLE version of W whose waste stays silent for M-1 meetings ====
def reversible(T,M):
    nq=len(T[0]); w=W(T); fib={}; code={}
    for k in range(len(T)):
        for q in range(nq):
            for r in (0,1):
                k2,d2,_=w(k,(q,),r); l=fib.setdefault((k2,d2),[]); code[k,(q,),r]=len(l); l.append((k,(q,),r))
    N=max(map(len,fib.values()))
    def c(k,d,h):
        if k is None or d is None or h is None: return k,d,h
        if len(d)==1:
            if isinstance(h,tuple): return k,d,h
            k2,d2,_=w(k,d,h); return k2,d2,(code[k,d,h],0)
        if not isinstance(h,tuple): return k,d,h
        i,m=h
        if m<M-1: return k,d,(i,m+1)
        f=fib.get((k,d),[]); return f[i] if i<len(f) else (k,d,(i,0))
    H=[None,0,1]+[(i,m) for i in range(N) for m in range(M)]
    D=[None]+[(q,) for q in range(nq)]+[(q,o) for q in range(nq) for o in (0,1)]
    return c,[None]+list(range(len(T))),D,H
def bij(T,M):
    c,K,D,H=reversible(T,M); im={c(k,d,h) for k in K for d in D for h in H}
    return len(im)==len(K)*len(D)*len(H) and im=={(k,d,h) for k in K for d in D for h in H}, len(K)*len(D)*len(H)
b1,b2=bij(T1,4),bij(T2,3)
ok(f"reversible W: contact is one-to-one on all {b1[1]} and {b2[1]} cell contents (shifts are too), so the law is reversible",b1[0] and b2[0])
def same(T,M,nc,nd,L=14):
    k0,d0=pattern(T,nc,nd); c=reversible(T,M)[0]
    for _ in range(12):
        h={y:random.randrange(2) for y in range(45)}
        a=run(W(T),dict(k0),dict(d0),dict(h),L); b=run(c,dict(k0),dict(d0),dict(h),L)
        if a[:2]!=b[:2]: return False
    return True
ok("reversible W, M=4: records and labels equal those of W, digit by digit, for 150 patterns with up to 4 carriers",
   all(same(T1,4,random.randint(1,4),random.randint(1,8)) for _ in range(100)) and all(same(T2,4,random.randint(1,4),random.randint(1,8)) for _ in range(50)))
ok("M=1 (waste acts back at the first meeting): records do get undone in some of 200 patterns",not all(same(T1,1,4,8) for _ in range(200)))

# ==== one place with one record: how many Pauli states can share one content? (greatest fixed point) ====
def valid_families():
    N=60; V=set(); lev={frozenset(c) for c in itertools.combinations(range(N),2)}; sizes={}; m=2
    while lev:
        cand=set(lev)
        while True:
            bad=set()
            for f in cand:
                for q in range(15):
                    for o in (0,1):
                        im={T2[s][q][o] for s in f}
                        if None in im: continue
                        g=frozenset(im)
                        if len(g)==1 or g in V or g in cand: break
                    else: bad.add(f); break
            if not bad: break
            cand-=bad
        sizes[m]=len(cand); V|=cand; nxt=set()
        for f in cand:
            for s in range(max(f)+1,N):
                g=f|{s}
                if all(g-{x} in cand for x in f): nxt.add(g)
        lev=nxt; m+=1
    return sizes
sz=valid_families(); print("    sets of the 60 states that one content may serve, by size:",sz)
ok("at most 5 of 60 states share a content, so a pair under all Pauli questions needs at least 12 contents (levels: 4), chance allowed",max(m for m,c in sz.items() if c)==5)

# ==== B4: copies that may end ====
def copies(settings,die=True):
    """A copies (c,g): c fixed bit, g guess of the far setting; writes c xor (x and g). B copies c: write c."""
    A=[(c,g,(),True) for c in (0,1) for g in (0,1)]; B=[(c,()) for c in (0,1)]; most=0
    for x,y in settings:
        A=[(c,g,nb+(c^(x&g),),al) for c,g,nb,al in A]; B=[(c,nb+(c,)) for c,nb in B]
        live=[a for a in A if a[3]]
        assert sum(a[2][-1] for a in live)*2==len(live) and sum(b[1][-1] for b in B)==1   # both sides silent among live copies
        most=max(most,len(A))
        good=[a for a in A if a[3] and a[1]==y]; rest=[a[:3]+(False,) for a in A if not(a[3] and a[1]==y)]
        A=[(c,g,nb,True) for c,_,nb,_ in good for g in (0,1)]+([] if die else rest)
    nbB={c:nb for c,nb in B}
    allok=[all((p^q)==(x&y) for p,q,(x,y) in zip(nb,nbB[c],settings)) for c,g,nb,al in A if al]
    return most,all(allok),len(A)
S4=list(itertools.product((0,1),repeat=2))
r=[copies(s) for s in itertools.product(S4,repeat=6)]
ok("copies that may end: 4 and 2 copies serve all 4^6 lists of 6 rounds, every surviving notebook agrees with its partner, value 4",{q[:2] for q in r}=={(4,True)})
r=copies([random.choice(S4) for _ in range(3000)]); ok("the same 4 and 2 copies after 3000 rounds",r[:2]==(4,True))
n=40; r=copies([random.choice(S4) for _ in range(n)],False); g=2
ok(f"copies that only stop splitting: {n} rounds, {r[2]} copies, still 2 satisfied; the formula of `price` (k=n, q=0) would need g 4^n <= LA LB 3^n: broken, so equal splitting is essential",
   r[1] and g*4**n>(r[2]*2)*3**n and r[2]<=2*n+4)

# ==== B6: sign rules that depend on both questions ====
vals={}
Chi=[c for c in itertools.product((0,1),repeat=3) if any(c)]
for al in itertools.product(Chi,repeat=2):
    for ch in itertools.product(Chi,repeat=4):   # ch[2s+y]: sign rule of B's mark, all non-trivial (each single mark fair)
        cer=[al[s]==ch[2*s+y] for s in (0,1) for y in (0,1)]; own=ch[0]==ch[2] and ch[1]==ch[3]
        S=sum(cer)                               # best signs
        vals.setdefault(own,set()).add(S)
ok("largest S of silent preparations: rule of own question only: 0,1,2,4; rule of both questions: 0,1,2,3,4",vals=={True:{0,1,2,4},False:{0,1,2,3,4}})
# three wings, one mark for each of two questions; rule of own question; hidden influence may set the signs
types={}
Chi=[c for c in range(1,8)]
strs=list(itertools.product((0,1),repeat=3))
# a certain product: a set of marks (wing, question), one or no mark per wing; pairs and triples (single marks are fair)
REL=[tuple((w,q) for w,q in enumerate(t) if q is not None) for t in itertools.product((None,0,1),repeat=3) if sum(q is not None for q in t)>=2]
WD=list(itertools.product((None,0,1),repeat=3))                      # vectors X psi, X = at most one mark per wing
def mom(u,v):   # word of X_u X_v per wing (marks square to 1), up to reversal of the whole product
    w=tuple(() if p==q else tuple(x for x in (p,q) if x is not None) for p,q in zip(u,v)); return min(w,tuple(x[::-1] for x in w))
VAR={(i,j):mom(u,v) for i,u in enumerate(WD) for j,v in enumerate(WD)}; ONE=((),(),())
def contradiction(R,e):
    """exact sign propagation in the table of real parts of <X psi, Y psi>: value +-1 makes two vectors equal up to sign,
    equal vectors have equal rows. True only if quantum theory (any size) is impossible."""
    par={}; zero=set()
    def find(u):
        g=0
        while u in par: u,h=par[u]; g^=h
        return u,g
    def tie(u,v,h):
        x,g=find(u); y,k=find(v)
        if x==y:
            if g^k^h: zero.add(x)
            return False
        par[x]=(y,g^k^h)
        if x in zero: zero.add(y)
        return True
    for r,v in zip(R,e):
        w=[None]*3
        for i,q in r: w[i]=q
        tie(mom(w,(None,)*3),ONE,v)
    ch=True
    while ch:
        ch=False
        if find(ONE)[0] in zero: return True
        for (i,j),v in VAR.items():
            if i<j:
                x,g=find(v); y,k=find(ONE)
                if x==y:
                    for l in range(27): ch|=tie(VAR[i,l],VAR[j,l],g^k)
    return find(ONE)[0] in zero
cache={}; tot={}
par3=[frozenset(tuple(enumerate(s)) for s in strs if sum(s)%2==j) for j in (0,1)]
for c in itertools.product(Chi,repeat=6):
    R=[]
    for r in REL:
        g=0
        for w,q in r: g^=c[2*w+q]
        if g==0: R.append(r)
    R=tuple(R)
    if R in cache: continue
    fixed={tuple(sum(m[2*w+q] for w,q in r)%2 for r in R) for m in itertools.product((0,1),repeat=6)}
    a=b=q=0; seen=set()
    for e in itertools.product((0,1),repeat=len(R)):
        if e in seen: continue
        cls={tuple(x^y for x,y in zip(e,f)) for f in fixed}; seen|=cls     # flips of marks change nothing
        if e in fixed: a+=len(cls)
        elif contradiction(R,e): b+=len(cls)
        else: q+=len(cls); assert frozenset(R) in par3 and sum(e)%2==1
    cache[R]=(a,b,q); k=(len(R),frozenset(R) in par3); t=tot.get(k,(0,0,0)); tot[k]=(t[0]+a,t[1]+b,t[2]+q)
print("    three wings,",len(cache),"sets of certain products (size, parity pattern): sign lists (ordinary, impossible in quantum theory, rest)",tot)
Y=1j*X@Z; k3=lambda a,b,c: np.kron(a,np.kron(b,c)); v=np.zeros(8); v[0]=v[7]=2**-.5
gh=[np.vdot(v,k3(*[(X,Y)[i] for i in s])@v).real for s in strs]
ok("three wings: the only nonclassical rest is the parity pattern with sign product -1, and there it is always the GHZ table",
   tot[4,True]==(16,0,16) and all(t[2]==0 for k,t in tot.items() if k!=(4,True)) and np.allclose(gh,[1,0,0,-1,0,-1,-1,0]))
even=[s for s in itertools.product((0,1),repeat=4) if sum(s)%2==0]
pat=lambda th,ph:{tuple(round(math.cos(ph*math.pi+sum(t*x for t,x in zip(tt,s))*math.pi/2)) for s in even) for tt in itertools.product(th,repeat=4)}
cl=pat((0,2),0)|pat((0,2),1); gz=pat((1,3),0)|pat((1,3),1)
ok("four wings, parity pattern: 256 sign lists, 16 ordinary, 16 of GHZ type, so 224 without either: three wings is a coincidence of size",(len(cl),len(gz),len(cl&gz))==(16,16,0))
# census, independent and direct
D9=list(itertools.product((0,1,-1),repeat=2)); good=cand=good3=c3=0
def res(rule,h,ys,ss):
    o=[]
    for y,s in zip(ys,ss):
        if h==0: o.append(0); continue
        m,h2=rule[3*y+s]; o.append(m*h); h=h2*h
    return tuple(o)
tests=[(ys,ss) for l in (1,2,3) for ys in itertools.product((0,1),repeat=l) for ss in itertools.product((0,1,2),repeat=l) if any(ss)]
for rule in itertools.product(D9,repeat=6):
    if rule[0][0]==0 or rule[3][0]==0: continue
    m=[rule[i][0] for i in (0,3,1,2,4,5)]          # marks: a0,a1, b(0|0),b(0|1),b(1|0),b(1|1)
    z=sum(1 for i in m[2:] if i)
    if z<3: continue
    p=m[0]*m[2]*m[1]*m[3]*m[0]*m[4]*m[1]*m[5]
    S=4 if z==4 and p==-1 else 3 if z==3 else 2
    if S==2: continue
    cand+=S==4; c3+=S==3
    if all(sorted(res(rule,h,ys,ss) for h in (1,-1))==sorted(res(rule,h,ys,(0,)*len(ys)) for h in (1,-1)) for ys,ss in tests):
        good+=S==4; good3+=S==3
ok("census repeated: 23,328 rules of value 4, 32 silent; 93,312 of value 3, none silent",(cand,good,c3,good3)==(23328,32,93312,0))

# ==== a concrete proposal: directions, a fresh random direction, take the sign ====
def shell(d,R2):
    r=math.isqrt(R2); out=[]
    def rec(p,left,k):
        if k==1:
            s=math.isqrt(left)
            if s*s==left: out.append(p+(s,)); s and out.append(p+(-s,))
            return
        for x in range(-math.isqrt(left),math.isqrt(left)+1): rec(p+(x,),left-x*x,k-1)
    rec((),R2,d); return out
dot=lambda u,v: sum(x*y for x,y in zip(u,v))
def E(sh,a,b):   # partner's direction is a; answer = sign of b.(a+xi), xi uniform on the shell, ties shared
    c=dot(a,b); return F(sum((q:=c+dot(b,x),(q>0)-(q<0))[1] for x in sh),len(sh))
Sv={}
for d,m in ((3,1),(3,5),(3,15),(4,1)):
    R=29*m; sh=shell(d,R*R); z=(0,)*(d-2); a0,a1,b0,b1=(R,0)+z,(0,R)+z,(20*m,21*m)+z,(20*m,-21*m)+z
    e=[E(sh,a0,b0),E(sh,a0,b1),E(sh,a1,b0),E(sh,a1,b1)]; Sv[d,R]=(len(sh),round(float(e[0]+e[1]+e[2]-e[3]),4))
print("    (dimension, radius): (number of directions, S):",Sv,"; smooth limits: 2 (plane), 2.828 (space), 3.273 (four dimensions)")
ok("threshold law: S comes near 2.83 in three dimensions as directions become many, 3.27 in four; coarse shells overshoot",
   Sv[3,29][1]>2.9 and abs(Sv[3,435][1]-82/29)<.02 and Sv[4,29][1]>3.2)
sg=lambda q:F((q>0)-(q<0)+1,2)
sh=shell(3,841); half=all(sum(sg(dot(b,tuple(s*i+j for i,j in zip(a,x)))) for s in (1,-1) for x in sh)==len(sh) for a in sh[::7] for b in sh[::11])
ok("one linked pair: near answer exactly 1/2 for every far question on the finite shell (only xi -> -xi is used)",half)
b=(29,0,0); known=(20,21,0); p=[sum(sg(dot(b,tuple(s*i+j for i,j in zip(a,known)))) for s in (1,-1))/2 for a in ((0,29,0),(29,0,0))]
ok("but a KNOWN direction in place of the fresh one shows the far question: chances 1 and 1/2",p==[1,F(1,2)])
print("all as expected",f"{time.time()-T0:.1f}s")
