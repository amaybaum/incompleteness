"""Exact enumerations for A1. Ends with 'all as expected'."""
import itertools, random, collections
from fractions import Fraction as Fr
import numpy as np
from census import partitions, analyse, rank, rule
ok=True
def expect(name,got,want):
    global ok; good=got==want; ok&=good; print(("  " if good else "XX"),name,":",got if len(str(got))<150 else "...", "" if good else f"expected {want}")
# ---------- 1. Law L: one line of cells, next value = function of the cell and its left neighbour ----------
# cell = (carrier or None, probe or None); carrier=(x,p,h,g), probe=(u,v)
CAR=list(itertools.product((0,1),repeat=4)); PRO=[(u,v) for u in (0,1) for v in (0,1)]
def contact(c,q):
    (x,p,h,g),(u,v)=c,q
    return (x,p^v,v,g^x),(u^x,h)
def local(left,me):
    """new value of a cell"""
    cl,ql=left; c,q=me
    out=contact(cl,ql)[1] if cl and ql else ql            # the probe that comes from the left
    if c:
        if q: c=contact(c,q)[0]
        c=(c[1],c[0],c[2],c[3])                           # the carrier turns: x and p change places
    return (c,out)
vals=[(c,q) for c in [None]+CAR for q in [None]+PRO]
expect("values per cell",len(vals),85)
expect("contact is one to one",len({contact(c,q) for c in CAR for q in PRO}),64)
def run(content,train,T):
    """carrier at cell 0, train = {distance to the left: probe}; reader = all cells except cell 0 at tick T"""
    n=max(train,default=0)+T+2; off=max(train,default=0)+1
    w=[(None,None)]*(off+T+1); w[off]=(content,None)
    for d,q in train.items(): w[off-d]=(None,q)
    for _ in range(T): w=[local(w[i-1] if i else (None,None),w[i]) for i in range(len(w))]
    return tuple(w[i] for i in range(len(w)) if i!=off)
def experiments(slots,maxprobes,known_u,known_v,T,bias=None):
    """each experiment: function content -> exact distribution of the snapshot. Unknown digits are fair, or 'bias' for u."""
    E=[]
    for k in range(maxprobes+1):
        for pos in itertools.combinations(range(1,slots+1),k):
            for us in itertools.product((0,1),repeat=k) if known_u else [None]:
                for vs in itertools.product((0,1),repeat=k) if known_v else [None]:
                    e={}
                    for s in CAR:
                        D=collections.Counter()
                        for uu in [us] if us is not None else itertools.product((0,1),repeat=k):
                            for vv in [vs] if vs is not None else itertools.product((0,1),repeat=k):
                                w=Fr(1)
                                if us is None:
                                    for a in uu: w*= Fr(1,2) if bias is None else ((1+bias)/2 if a==0 else (1-bias)/2)
                                if vs is None: w*=Fr(1,2**k)
                                D[run(s,{d:(a,b) for d,a,b in zip(pos,uu,vv)},T)]+=w
                        e[s]={k_:v for k_,v in D.items() if v}
                    E.append(e)
    return E
Q={"g":lambda s:s[3],"h":lambda s:s[2],"x":lambda s:s[0],"p":lambda s:s[1],"(x,p)":lambda s:(s[0],s[1]),"x+p":lambda s:s[0]^s[1]}
def attain(E,f):
    """one device whose record determines f without error"""
    return any(all(f(s)==f(t) or not set(e[s])&set(e[t]) for s in CAR for t in CAR) for e in E)
def separable(E,f): return all(any(not set(e[s])&set(e[t]) for e in E) for s in CAR for t in CAR if f(s)!=f(t))
def informative(E,f): # some experiment has chances that depend on f at all
    return any(e[s]!=e[t] for e in E for s in CAR for t in CAR if f(s)!=f(t) and all(Q[k](s)==Q[k](t) for k in ("g","h","x","p") if Q[k] is not f))
def space(E):
    lab=[tuple(tuple(sorted(e[s].items(),key=repr)) for e in E) for s in CAR]; cl=sorted(set(lab),key=repr)
    rows=[]
    keys=[(i,k) for i,e in enumerate(E) for k in {k for s in CAR for k in e[s]}]
    for c in cl: s=CAR[lab.index(c)]; rows.append([Fr(1)]+[E[i][s].get(k,Fr(0)) for i,k in keys])
    G=[[sum(a*b for a,b in zip(r,q)) for q in rows] for r in rows]
    return len(cl),rank_fr(G)-1        # classes, dimension of the state space; simplex iff classes = dimension+1
def rank_fr(M):
    M=[list(r) for r in M]; r=0
    for c in range(len(M[0])):
        p=next((i for i in range(r,len(M)) if M[i][c]!=0),None)
        if p is None: continue
        M[r],M[p]=M[p],M[r]
        for i in range(r+1,len(M)):
            q=M[i][c]/M[r][c]
            if q: M[i]=[x-q*y for x,y in zip(M[i],M[r])]
        r+=1
    return r
classes={"no probe":(2,0,True,True,4),"blind, <=2 probes (u,v never known)":(3,2,False,False,5),"one known probe":(2,1,True,True,4),
 "one probe, v unknown":(2,1,True,False,4),"two known probes":(3,2,True,True,5),"two probes, v unknown":(3,2,True,False,5)}
want={"no probe":(1,"",(1,0)),"blind, <=2 probes (u,v never known)":(7,"h",(2,1)),"one known probe":(9,"h x p",(8,5)),
 "one probe, v unknown":(5,"h x p",(8,5)),"two known probes":(61,"h x p (x,p) x+p",(8,7)),"two probes, v unknown":(19,"h x p (x,p) x+p",(8,7))}
print("law L: class | number of experiments | attainable by one device | (classes, dimension)")
EE={}
for n,(sl,mp,ku,kv,T) in classes.items():
    E=EE[n]=experiments(sl,mp,ku,kv,T)
    expect(n,(len(E)," ".join(k for k in Q if attain(E,Q[k])),space(E)),want[n])
E1=EE["one known probe"]; EB=EE["blind, <=2 probes (u,v never known)"]; E2=EE["two known probes"]
expect("(x,p): each pair of cases separable with one probe / one device",(separable(E1,Q["(x,p)"]),attain(E1,Q["(x,p)"])),(True,False))
expect("kind 1: g changes the chances of any experiment, any class",any(informative(E,Q["g"]) for E in EE.values()),False)
pairs=[(s,t) for s in CAR for t in CAR if s[1:]==t[1:] and s[0]!=t[0]]
expect("kind 2: x changes what a definite probe carries away",all(run(s,{2:(0,0)},4)!=run(t,{2:(0,0)},4) for s,t in pairs),True)
expect("        yet no chance of any blind experiment depends on x",informative(EB,Q["x"]),False)
expect("kind 4: h is read by every one-probe experiment, together with x or with p",
  all(all(Q["h"](s)==Q["h"](t) or not set(e[s])&set(e[t]) for s in CAR for t in CAR) for e in E1[1:]),True)
expect("kind 3: with one probe no device gives x and also p",attain(E1,Q["(x,p)"]),False)
expect("kind 5: two probes give both",attain(E2,Q["(x,p)"]) and attain(EE["two probes, v unknown"],Q["(x,p)"]),True)
# variant in which the digit v is used up and h untouched (irreversible): the loss stays
def outcomes_loss(k,known):
    E=[]
    for types in itertools.product("XP",repeat=k):
        for vs0 in itertools.product((0,1),repeat=k) if known else [None]:
            e={}
            for s in itertools.product((0,1),repeat=2):
                D=collections.Counter()
                for vs in [vs0] if known else itertools.product((0,1),repeat=k):
                    x,p=s; r=[]
                    for t,v in zip(types,vs):
                        if t=="X": r.append(x); p^=v
                        else: r.append(p); x^=v
                    D[tuple(r)]+=1
                e[s]=set(D)
            E.append(e)
    return any(all(s==t or not e[s]&e[t] for s in e for t in e) for e in E)
expect("variant 'v used up': both known / v unknown, up to 6 probes",([outcomes_loss(k,True) for k in (1,2)],[outcomes_loss(k,False) for k in range(1,7)]),([False,True],[False]*6))
# ---------- 2. same record, different abilities ----------
def after(first_known,second):
    """contents still possible after the first X-probe with record x=0,h=0, and the partition the second kit allows"""
    left=[s for s in CAR if s[0]==0 and s[2]==0]
    E=[e for e in second]
    cl={tuple(tuple(sorted(e[s].items(),key=repr)) for e in E) for s in left}
    return len(left),len(cl)
def kit(d2s):  # first probe at distance 2 (x is up when it arrives); second probe at distance d2 or none
    return [{s:{run(s,{2:(0,0),**({d:(0,0)} if d else {})},6):Fr(1)} for s in CAR} for d in d2s]
expect("record x=0,h=0: possible contents, classes for kit {second probe later by one}, {by two}, {none}",[after(0,kit([d])) for d in (3,4,None)],[(4,2),(4,1),(4,1)])
# ---------- 3. knob: probe digit u wrong with chance (1-b)/2 ----------
def square_value(b):
    e=lambda s,which: (1 if s[which]==0 else -1)*b
    st={0:(0,0),1:(1,1),2:(1,0),3:(0,1)}   # contents (x,p); question U reads x, V reads p
    mixed=all(e(st[0],w)+e(st[1],w)==e(st[2],w)+e(st[3],w) for w in (0,1))
    return mixed,(e(st[0],0)-e(st[2],0))+(e(st[0],1)-e(st[3],1))
expect("square value for b=1/2, 7/10, 1",[square_value(b) for b in (Fr(1,2),Fr(7,10),Fr(1))],[(True,2),(True,Fr(14,5)),(True,4)])
def law_mean(b,which,s):   # the same from the law itself, one probe whose u is 0 with chance (1+b)/2
    d=2 if which==0 else 1; T=4; tot=Fr(0)
    for u in (0,1):
        r=run(s,{d:(u,0)},T); q=[c[1] for c in r if c[1]][0]; tot+=(1+b)/2*(1-2*q[0]) if u==0 else (1-b)/2*(1-2*q[0])
    return tot
b=Fr(7,10); expect("the law gives these means",all(law_mean(b,w,s)==(1-2*s[w])*b for w in (0,1) for s in CAR),True)
expect("ordinary description for b=1/2: all weights (1+sx+tp)/4 >= 0",min((1+s*x*Fr(1,2)+t*y*Fr(1,2))/4 for s in (1,-1) for t in (1,-1) for x in (1,-1) for y in (1,-1)),0)
c=1/2**.5; X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1])
rho={k:(np.eye(2)+c*(a*X+d*Z))/2 for k,(a,d) in {0:(1,1),1:(-1,-1),2:(-1,1),3:(1,-1)}.items()}
tr=lambda A,B: float(np.trace(A@B))
expect("two-level quantum states at b=1/sqrt2: smallest eigenvalue 0, value 2 sqrt2",(bool(abs(min(np.linalg.eigvalsh(r)[0] for r in rho.values()))<1e-12),abs(tr(rho[0]-rho[2],X)+tr(rho[0]-rho[3],Z)-8**.5)<1e-12),(True,True))
# ---------- 4. full access for random reversible contacts; the loss-free counterexample ----------
rng=random.Random(1)
def words(nS,nA,nx,ou,L):
    """twin classes and shortest single experiment that separates them (breadth first over record partitions)"""
    cls=[0]*nS
    while True:
        sig=[(cls[s],)+tuple((ou[a][s],cls[nx[a][s]]) for a in range(nA)) for s in range(nS)]; m={v:i for i,v in enumerate(sorted(set(sig)))}; new=[m[v] for v in sig]
        if len(m)==len(set(cls)): break
        cls=new
    goal=len(set(cls)); st={(tuple([0]*nS),tuple(range(nS)))}; seen=set(st)
    for l in range(L+1):
        if any(len(set(b))==goal or len(set(zip(b,cls)))==len(set(b)) for b,_ in st): return goal,l
        nxt=set()
        for b,pos in st:
            for a in range(nA):
                k=[(b[s],ou[a][pos[s]]) for s in range(nS)]; m={}; b2=tuple(m.setdefault(v,len(m)) for v in k); q=(b2,tuple(nx[a][pos[s]] for s in range(nS)))
                if q not in seen: seen.add(q); nxt.add(q)
        st=nxt
        if not st: return goal,None
    return goal,None
hist=collections.Counter()
for _ in range(400):
    nS,nA=rng.choice(((3,2),(4,2),(5,2),(6,2),(4,3))); P=list(range(nS*nA)); rng.shuffle(P)
    if rng.random()<.5: # force a silent bit
        nS=2*rng.choice((2,3)); half=list(range(nS//2*nA)); rng.shuffle(half); P=[0]*(nS*nA)
        for s in range(nS):
            for a in range(nA):
                q=half[(s//2)*nA+a]; P[s*nA+a]=(2*(q//nA)+((s&1)^(a&1)))*nA+q%nA
    nx=[[P[s*nA+a]//nA for s in range(nS)] for a in range(nA)]; ou=[[P[s*nA+a]%nA for s in range(nS)] for a in range(nA)]
    g,l=words(nS,nA,nx,ou,40); hist[l is not None, g<nS]+=1
expect("400 random reversible contacts: always one experiment tells all classes; with hidden classes too",(all(k[0] for k in hist),hist[True,True]>50),(True,True))
nx=[[3,3,4,3,4,5],[3,4,3,3,4,5]]; ou=[[0,1,1,2,2,2],[1,1,0,2,2,2]]
expect("loss-free per packet, silent copies: classes, single experiment",words(6,2,nx,ou,40),(4,None))
# ---------- 5. elementary rules ----------
C=collections.Counter(); bad=[]
for r in range(256):
    k,o,s=analyse(partitions(rule(r),3,3)); C[k==8,o,s]+=1
    if not s: bad.append(r)
expect("256 rules, room 3, deadline <=3: (all separable, one device, simplex)",dict(C),{(True,True,True):160,(False,True,True):40,(True,False,True):36,(False,False,True):16,(True,False,False):4})
expect("not a simplex",bad,[10,80,175,245])
P=partitions(rule(10),3,4); lab=lambda s:tuple(p[s] for p in P)
V=[[1]+[int(p[s]==v) for p in P for v in range(8)] for s in range(8)]
expect("rule 10, deadline <=4: classes, one device, simplex; dimension",(analyse(P),rank([[sum(a*b for a,b in zip(r,q)) for q in V] for r in V])-1),((8,False,False),6))
expect("rule 10 by deadline 1..5: (classes, one device, simplex)",[analyse(partitions(rule(10),3,T)) for T in range(1,6)],[(4,True,True)]+[(8,False,False)]*3+[(8,True,True)])
w=[0,-1,0,1,0,1,0,-1]
expect("rule 10: the one relation (contents 110+101 against 100+111, cells left to right)",all(sum(a*x[j] for a,x in zip(w,V))==0 for j in range(len(V[0]))),True)
one=[r for r in range(256) if all(((r>>(0+2*b+d))&1)!=((r>>(4+2*b+d))&1) for b in (0,1) for d in (0,1))]
expect("16 rules with always readable outward influence: one quiet device suffices",(len(one),all(analyse(partitions(rule(r),3,3,exact=True))[1:]==(True,True) for r in one)),(16,True))
print("all as expected" if ok else "MISMATCH")
