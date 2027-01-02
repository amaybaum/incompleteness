"""X6: independent recomputation of the A1 claims, and the depth question. Ends with 'all as expected'. Needs numpy only."""
import itertools, random, collections
from fractions import Fraction as F
from math import comb, sqrt
import numpy as np
ok=True
def expect(n,got,want):
    global ok; g=got==want; ok&=g; print("  " if g else "XX",n,":",got,"" if g else f"  expected {want}")
def rank(M):
    M=[[F(x) for x in r] for r in M]; r=0
    for c in range(len(M[0])):
        p=next((i for i in range(r,len(M)) if M[i][c]),None)
        if p is None: continue
        M[r],M[p]=M[p],M[r]
        for i in range(r+1,len(M)):
            if M[i][c]: q=M[i][c]/M[r][c]; M[i]=[a-q*b for a,b in zip(M[i],M[r])]
        r+=1
    return r
# ---------- law L, by events (own program): contact at tick d after d turns ----------
CAR=list(itertools.product((0,1),repeat=4)); U=[(0,1)]
def shoot(s,probes):          # probes: list (d,u,v)
    x,p,h,g=s; t=0; out=[]
    for d,u,v in sorted(probes):
        if (d-t)%2: x,p=p,x
        t=d; out.append((d,u^x,h)); g^=x; p^=v; h=v
    return tuple(out)
def table(slots,k,ku,kv,b=F(0)):   # list of experiments, each content -> law of the record; b = bias of an unknown u
    E=[]
    for m in range(k+1):
        for pos in itertools.combinations(range(1,slots+1),m):
            for us in itertools.product((0,1),repeat=m) if ku else [None]:
                for vs in itertools.product((0,1),repeat=m) if kv else [None]:
                    e=[]
                    for s in CAR:
                        D=collections.Counter()
                        for uu in [us] if ku else itertools.product((0,1),repeat=m):
                            for vv in [vs] if kv else itertools.product((0,1),repeat=m):
                                w=F(1) if kv else F(1,2**m)
                                if not ku:
                                    for a in uu: w*=(1+b)/2 if a==0 else (1-b)/2
                                if w: D[shoot(s,list(zip(pos,uu,vv)))]+=w
                        e.append(D)
                    E.append(e)
    return E
def shape(E):
    keys=[(i,k) for i,e in enumerate(E) for k in {k for D in e for k in D}]
    V=[tuple([F(1)]+[E[i][s][k] for i,k in keys]) for s in range(16)]; W=sorted(set(V)); G=[[sum(a*b for a,b in zip(r,q)) for q in W] for r in W]
    return len(W),rank(G)-1
fs={"h":lambda s:s[2],"x":lambda s:s[0],"p":lambda s:s[1],"xp":lambda s:s[:2],"g":lambda s:s[3]}
def att(E,f): return any(all(f(CAR[i])==f(CAR[j]) or not set(e[i])&set(e[j]) for i in range(16) for j in range(i)) for e in E)
res={}
for name,a in {"none":(2,0,1,1),"blind<=2of3":(3,2,0,0),"known1of2":(2,1,1,1),"known1,v?":(2,1,1,0),"known2of3":(3,2,1,1),"2of3,v?":(3,2,1,0)}.items():
    E=table(*a); res[name]=(len(E)," ".join(k for k in fs if att(E,fs[k])),shape(E))
print("1. table of law L: experiments, attainable, (classes, dimension)")
expect("all six rows",res,{"none":(1,"",(1,0)),"blind<=2of3":(7,"h",(2,1)),"known1of2":(9,"h x p",(8,5)),"known1,v?":(5,"h x p",(8,5)),"known2of3":(61,"h x p xp",(8,7)),"2of3,v?":(19,"h x p xp",(8,7))})
# ---------- knob ----------
print("2. noise knob in L")
def knob(b):
    E=table(2,1,0,1,b); I=np.eye(2); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); bad=0
    for e,pos in zip(E[1:],[1]*2+[2]*2):
        for i,(x,p,h,g) in enumerate(CAR):
            r=(I+float(b)*((-1)**x*X+(-1)**p*Z))/2
            for (d,a,hh),w in [(k[0],w) for k,w in e[i].items()]:
                q=np.trace(r@(I+(-1)**a*(X if d%2==0 else Z))/2)*(hh==h); bad=max(bad,abs(q-float(w)))
    mean=lambda x,p,d:sum((-1)**k[0][1]*w for k,w in E[1 if d==1 else 3][CAR.index((x,p,0,0))].items())
    B=mean(0,0,2)-mean(1,0,2)+mean(0,0,1)-mean(0,1,1)
    return shape(E),B,bool(bad<1e-12),bool(np.linalg.eigvalsh((I+float(b)*(X+Z))/2)[0]>-1e-12)
expect("b=1/2, 5/8, 3/4: (classes,dim), B, table = qubit x digit h, are the matrices states",[knob(b) for b in (F(1,2),F(5,8),F(3,4))],[((8,5),2,True,True),((8,5),F(5,2),True,True),((8,5),3,True,False)])
expect("with a second probe the same contents form a simplex, b=5/8",shape(table(3,2,0,1,F(5,8))),(8,7))
def looks(b,k): return sum(comb(k,j)*((1-b)/2)**j*((1+b)/2)**(k-j) for j in range(k//2+1,k+1))
def x_error(b,k):             # from the law: k probes at even ticks, majority of the answers, x=0
    e=F(0)
    for uu in itertools.product((0,1),repeat=k):
        w=F(1)
        for a in uu: w*=(1+b)/2 if a==0 else (1-b)/2
        if sum(a for _,a,_ in shoot((0,1,0,0),[(2*i+2,a,0) for i,a in enumerate(uu)]))*2>k: e+=w
    return e
expect("k probes on x: the law gives majority error of k independent looks (k=1,3,5)",[x_error(F(5,8),k)==looks(F(5,8),k) for k in (1,3,5)],[True]*3)
expect("   error below 1/1000 with 21 looks",looks(F(5,8),21)<F(1,1000),True)
# ---------- parity-oblivious game ----------
print("3. the two-question test is the 2->1 parity-oblivious game")
rng=random.Random(3); good=True
for _ in range(500):
    u=[F(rng.randint(-9,9),9) for _ in range(3)]; v=[F(rng.randint(-9,9),9) for _ in range(3)]
    u.append(u[0]+u[1]-u[2]); v.append(v[0]+v[1]-v[2])     # states 1,2,3,4 = bits 00,11,10,01
    B=u[0]-u[2]+v[0]-v[3]; bits=[(0,0),(1,1),(1,0),(0,1)]
    P=sum((1+(-1)**bits[i][0]*u[i])/2+(1+(-1)**bits[i][1]*v[i])/2 for i in range(4))/8
    good&=P==F(1,2)+B/8
expect("P(success)=1/2+B/8 whenever the parity is hidden; so 2, 2sqrt2, 4 = 3/4, 0.854, 1",good,True)
# ---------- robust exclusion ----------
nr=np.random.default_rng(1); worst=9
def rnd(d,k): a=nr.normal(size=(d,k))+1j*nr.normal(size=(d,k)); r=a @ a.conj().T; return r/np.trace(r).real
def tests(rs):  # pairwise minimal worst-of-two error is at least the Helstrom average error
    return lambda i,j:(1-np.abs(np.linalg.eigvalsh(rs[i]-rs[j])).sum()/2)/2
for _ in range(300):           # random affine relations: sum l_i rho_i = sum m_j rho_j from two ensembles of one state
    d=nr.integers(2,5); R=rnd(d,d); L=np.linalg.cholesky(R); ens=[]
    for _ in range(2):
        q,_r=np.linalg.qr(nr.normal(size=(d,d))+1j*nr.normal(size=(d,d))); A=L@q; w=[np.vdot(A[:,i],A[:,i]).real for i in range(d)]
        ens.append((w,[np.outer(A[:,i],A[:,i].conj())/w[i] for i in range(d)]))
    s=0
    for a,ra in zip(*ens[0]):
        for b,rb in zip(*ens[1]):
            e=max(0,(1-np.abs(np.linalg.eigvalsh(ra-rb)).sum()/2)/2); s+=sqrt(a*b)*2*sqrt(e*(1-e))
    worst=min(worst,s)
print("4. robust exclusion"); expect("sum sqrt(l m) 2 sqrt(e(1-e)) >= 1 in 300 random quantum relations",bool(worst>=1-1e-9),True)
expect("two bits, only one of them read per run: four orthogonal states give the square table",[[int(k[0]==0) for k in itertools.product((0,1),repeat=2)],[int(k[1]==0) for k in itertools.product((0,1),repeat=2)]],[[1,1,0,0],[1,0,1,0]])
# separable, not attainable, but a coin that picks the device errs with 1/3 only
al=F(2,3); succ=[F(1,2)+F(1,2)*(1-al),al,F(1,2)+F(1,2)*(1-al)]
expect("three contents, questions {0|12},{01|2} picked by a coin: worst error",1-min(succ),F(1,3))
# ---------- full access needs every kind of packet ----------
print("5. full access")
sN=[[3,3,4,3,4,5],[3,4,3,3,4,5]]; sO=[[0,1,1,2,2,2],[1,1,0,2,2,2]]
part={(s,a):(sN[a][s],3*a+sO[a][s]) for a in (0,1) for s in range(6)}; free=[z for z in itertools.product(range(6),range(6)) if z not in part.values()]
rr=random.Random(5); rr.shuffle(free); full=dict(part)
for a in range(2,6):
    for s in range(6): full[s,a]=free.pop()
expect("completed contact is one to one on 6 contents x 6 kinds",len(set(full.values())),36)
def classes(A):
    c=[0]*6
    while True:
        k=[(c[s],)+tuple((full[s,a][1],c[full[s,a][0]]) for a in A) for s in range(6)]; m={v:i for i,v in enumerate(sorted(set(k)))}
        if len(m)==len(set(c)): return [m[v] for v in k]
        c=[m[v] for v in k]
def single(A):
    c=classes(A); st={(tuple([0]*6),tuple(range(6)))}; seen=set(st)
    while st:
        for b,_ in st:
            if len(set(zip(b,c)))==len(set(b)): return True
        nx=set()
        for b,pos in st:
            for a in A:
                k=[(b[s],full[pos[s],a][1]) for s in range(6)]; m={}; z=(tuple(m.setdefault(v,len(m)) for v in k),tuple(full[pos[s],a][0] for s in range(6)))
                if z not in seen: seen.add(z); nx.add(z)
        st=nx
    return False
expect("same one-to-one contact: one experiment tells all, if 2 kinds / all 6 kinds can be sent",(single([0,1]),single(range(6))),(False,True))
# ---------- rule census ----------
print("6. elementary rules, room of three cells")
def parts(r,T):
    """surroundings: all patterns of 2T cells on each side (nothing further out can matter); record: all cells within t of the room, room left out"""
    w=2*T; n=4*T+3+2; o=np.arange(4**w,dtype=np.int64); out=set(); full=(1<<n)-1
    C=np.stack([((o&(2**w-1))<<1)|((o>>w)<<(w+4))|(q<<(w+1)) for q in range(8)])
    for t in range(1,T+1):
        L,M,R=C>>1,C,(C<<1)&full; z=np.zeros_like(C)            # left neighbour = higher digit
        for k in range(8):
            if r>>k&1: z|=(L if k&4 else ~L)&(M if k&2 else ~M)&(R if k&1 else ~R)
        C=z&full; keep=((1<<(t+3+t))-1)<<(w+1-t)&~(7<<(w+1)); S=C&keep
        code=np.zeros(len(o),np.int64)
        for q in range(8):                                      # first content with the same record
            f=np.full(len(o),q)
            for u in range(q-1,-1,-1): f=np.where(S[u]==S[q],u,f)
            code|=f<<(3*q)
        out|={tuple(int(c)>>(3*q)&7 for q in range(8)) for c in np.unique(code)}
    return out
def an(P):
    P=sorted(P); lab=[tuple(p[q] for p in P) for q in range(8)]; rep=[lab.index(x) for x in sorted(set(lab))]
    V=[[1]+[int(p[q]==v) for p in P for v in range(8)] for q in rep]; G=[[sum(a*b for a,b in zip(x,y)) for y in V] for x in V]
    return len(rep),any(len({p[q] for q in rep})==len(rep) for p in P),rank(G)-1
expect("rule 10, deadline 1..4: classes, one device tells all, dimension",[an(parts(10,T)) for T in (1,2,3,4)],[(4,True,3),(8,False,5),(8,False,6),(8,False,6)])
P5=parts(10,5); expect("rule 10, deadline 5",an(P5),(8,True,7))
cen={r:an(parts(r,3)) for r in range(256)}
expect("deadline 3: rules without a simplex",[r for r in cen if cen[r][2]+1<cen[r][0]],[10,80,175,245])
# ---------- depth: a reversible law with a noise floor ----------
print("7. world M: reversible contact, every probe carries fair hidden digits, unread")
N=lambda n:(n&1)&(n>>1&1)&(1-((n>>2&1)&(n>>3&1)))      # 1 for 3 of the 16 values
def meet(q,k,w,v,n):            # carrier q=x+2p ; probe: kind k (0 asks x, 1 asks p, 2 writes), visible w (2 digits), hidden v (4 values), n (16 values)
    if k==2: return w,k,v,q,n
    return v,k,w^(q>>k&1)^N(n),q,n
Zs=list(itertools.product(range(4),range(3),range(4),range(4),range(16)))
expect("contact one to one on 3072 pairs",len({meet(*z) for z in Zs}),3072)
def kernel(k,w):                 # exact law of (new content, visible digits) given the content, hidden digits fair
    K=[collections.Counter() for _ in range(4)]
    for q in range(4):
        for v in range(4):
            for n in range(16): a=meet(q,k,w,v,n); K[q][a[0],a[2]]+=F(1,64)
    return K
good=True
for w in range(4):
    for k in (0,1):
        K=kernel(k,w)
        for q in range(4):
            for q2 in range(4):
                for o in range(4):
                    want=F(1,4)*(F(13,16) if o==w^(q>>k&1) else F(3,16) if o==w^(q>>k&1)^1 else 0); good&=K[q][q2,o]==want
    K=kernel(2,w); good&=all(K[q]=={(w,o):F(1,4) for o in range(4)} for q in range(4))
expect("a question answers with error 3/16 and leaves a fresh fair content; writing leaves the written content and tells nothing",good,True)
b=F(5,8); expect("so for every sequence of fresh probes B = 4b lies in (2, 2sqrt2]; score",(4*b,F(1,2)+4*b/8,2<4*b and (4*b)**2<=8),(F(5,2),F(13,16),True))
def two_in_a_row():              # the asking probe goes on to a second carrier with known content c
    s=set()
    for q in range(4):
        for c in range(4):
            for v in range(4):
                for n in range(16):
                    q1,k,w,v1,n1=meet(q,0,0,v,n); c1,k,w2,v2,n2=meet(c,k,w,v1,n1); s.add((w2^(c&1)==(q&1),c1==q))
    return s
expect("the used probe meets a second, known carrier: x is then read without error, and the content sits in that carrier",two_in_a_row(),{(True,True)})
def both():
    s=set()
    for q in range(4):
        for v,n,v2,n2 in itertools.product(range(4),range(16),range(4),range(16)):
            _,k,w,a,m=meet(q,0,0,v,n); c,k,x,_,_=meet(0,k,w,a,m)
            _,k,w,a,m=meet(c,1,0,v2,n2); _,k,p,_,_=meet(0,k,w,a,m); s.add((x&1)+2*(p&1)==q)
    return s
expect("two used probes and two known carriers: x and p both without error",both(),{True})
z=(2,0,1,3,7); y=z; order=0
while True:
    y=meet(*y); order+=1
    if y==z: break
def full_order():
    m=0
    for z in Zs:
        y=meet(*z); c=1
        while y!=z: y=meet(*y); c+=1
        m=max(m,c)
    return m
expect("undo: repeating the same meeting returns everything after at most this many meetings",full_order(),4)
# ---------- search ----------
print("8. search for a gate that keeps its noise although used probes can be used again")
import explore2  # explore.py and explore2.py lie beside this file
tot=collections.Counter(); kept=0
for m,n in (("gates",700),("swaps",400),("random",400)):
    H,k=explore2.go(11,n,m); kept+=len([1 for x in k if x[2][1]+x[2][2]<=1.7072])
    for a,c in H.items(): tot[a[0]]+=c
expect("3000 cases: gates with hidden parity and score in (3/4, 0.854]",(sum(tot.values()),kept),(3000,0))
print("   outcomes:",dict(tot))
print("all as expected" if ok else "MISMATCH")
