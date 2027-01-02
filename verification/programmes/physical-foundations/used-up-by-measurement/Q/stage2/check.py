"""Second stage of line Q: the odd ledger spread over parted places; attacks; one history; world Z on the controls.  Exact counts unless marked 'sample'."""
import itertools as it, random, collections, sys, os
from fractions import Fraction as F
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),".."))
from ledger import Ledger, walk
import check_states as cs
R=[]; rng=random.Random(5)
def say(n,ok,x=""): R.append(ok); print(("ok   " if ok else "FAIL ")+n,x)
can=lambda L:frozenset(cs.full(L).items())
# ---- 1. hypotheses of Parted.silent for the ledger with fresh fair pushes
def law(n,splits):
    Ls=cs.ledgers(n); ix={can(L):i for i,L in enumerate(Ls)}; S=[dict(k) for k in ix]
    W=[w for w in it.product(range(4),repeat=n) if any(w)]
    use=set()
    for A in splits:
        for w in W:
            s={j for j in range(n) if w[j]}
            if s<=A or not s&A: use.add(w)
    ask={};turn={}
    for i,L in enumerate(Ls):
        for w in use:
            M=L.copy(); M.turn(w,1); turn[i,w]=ix[can(M)]
            if w in S[i]: a=S[i][w]; M=L.copy(); M.ask(w,0); ask[i,w,a]=(F(1),ix[can(M)]); ask[i,w,1-a]=(F(0),i)
            else:
                for h in (0,1): M=L.copy(); M.ask(w,h); ask[i,w,h]=(F(1,2),ix[can(M)])
    bad=cnt=0
    for A in splits:
        far=[w for w in use if all(j in A for j in range(n) if w[j])]; near=[w for w in use if all(j not in A for j in range(n) if w[j])]
        for i in range(len(S)):
            for m in far:
                for q in near:
                    for b in (0,1):
                        c0,t0=ask[i,q,b]
                        for a in (0,1):
                            cnt+=1
                            w1,s1=ask[i,m,a]; c1,t1=ask[s1,q,b]; w2,t2=ask[t0,m,a]
                            l,r=w1*c1,c0*w2
                            if l!=r or (l and t1!=t2): bad+=1
                        cnt+=1
                        c1,t1=ask[turn[i,m],q,b]
                        if c1!=c0 or (c0 and t1!=turn[t0,m]): bad+=1
                        w1,s1=ask[i,m,b]; w2,s2=ask[turn[i,q],m,b]; cnt+=1          # near half-step, far question
                        if w1!=w2 or (w1 and turn[s1,q]!=s2): bad+=1
                    cnt+=1; bad+= turn[turn[i,m],q]!=turn[turn[i,q],m]                  # two half-steps
    return len(S),cnt,bad
say("far questions and half-steps exchange with near ones, outcome by outcome: 2 carriers (states, cases, faults)",(x:=law(2,[{0}]))[2]==0,x)
say("   3 carriers, far = {1,2} or {3}",(x:=law(3,[{0,1},{2}]))[2]==0,x)
# ---- 2. attacks on a linked pair (carriers 0 far, 1 near; 2 = plain helper of the near side)
X,Z=1,2
e=lambda n,*p:tuple(dict(p).get(j,0) for j in range(n))
def start(n=3):
    L=Ledger(n); L.ask(e(n,(0,X),(1,X)),0); L.ask(e(n,(0,Z),(1,Z)),0)
    for j in range(2,n): L.ask(e(n,(j,Z)),0)
    return L
def is_open(L,p): return L.copy().ask(p,0)[1]
def tv(f):
    """f(setting letter, pushes h, k) -> near record; h = far push, k = near push; exact law for the two settings"""
    d=[]
    for s in (X,Z):
        c=collections.Counter(f(s,h,k) for h in (0,1) for k in (0,1)); d.append(c)
    return F(sum(abs(d[0][r]-d[1][r]) for r in set(d[0])|set(d[1])),8)
q1=e(3,(1,X)); dummy=e(3,(2,X))
def fresh(s,h,k): L=start(); L.ask(e(3,(0,s)),h); return L.ask(q1,k)[0]
def letters(s,h,k): L=start(); L.ask(e(3,(0,s)),h); return tuple(sorted({w[1] for w in cs.full(L) if w[1] and not w[0] and not w[2]}))
def flag(s,h,k): L=start(); L.ask(e(3,(0,s)),h); return L.ask(q1,k)
def copyfar(s,h,k): L=start(); L.ask(e(3,(0,s)),h); return (L.ask(q1,k)[0],h)
def returned(s,h,k): L=start(); L.ask(e(3,(0,s)),h); a=L.ask(q1,k)[0]; return (a,L.ask(dummy,k)[0])
def returned_before(s,h,k): L=start(); L.ask(e(3,(0,s)),h); d=L.ask(dummy,k)[0]; return (d,L.ask(q1,k)[0])
def keeps(s,h,k): L=start(); L.ask(e(3,(0,s)),h); return (L.ask(q1,k)[0],k)
def chosen(s,h,k): L=start(); L.ask(e(3,(0,s)),0); return L.ask(q1,k)[0]
def exported(s,h,k):
    """number of notes that the contact destroyed, counted on the full ledger before and after (no use of the open/settled flag)"""
    L=start(); L.ask(e(3,(0,s)),h); old=can(L); L.ask(q1,k); return len(old-can(L))
tab={"fresh pushes, one question":tv(fresh),"near side reads the noted letters of its own carrier":tv(letters),"near side sees whether its question was open":tv(flag),
 "near side catches the overwritten note of its own contact (same information as the line above, not separate evidence)":tv(exported),"near side holds a copy or twin of the FAR push":tv(copyfar),
 "near push returned, used again on a helper":tv(returned),"twin of the near push used first on a helper":tv(returned_before),"near side keeps a copy of its own push":tv(keeps),
 "far side knows its push and picks it":tv(chosen)}
for k,v in tab.items(): print("     difference between the far settings:",v,"|",k)
say("fresh pushes show nothing; every other item is a message",tab["fresh pushes, one question"]==0 and all(v>0 for k,v in tab.items() if not k.startswith("fresh")))
say("letters, open/settled and caught note: certain message with one near contact; each push attack 1/2",[tab[k] for k in tab][1:]==[1,1,1]+[F(1,2)]*5)
# many-pair strength of the 1/2 attacks: with m pairs at the same far setting the message fails only with chance 2^-m
# ---- 3. one history inside the ledger: carriers 0-2 linked triple, 3-5 answer notes, 6-8 diaries
def copy(L,src,l,dst):
    """note dst (Z settled) takes up the settled answer of letter l on src: three half-steps"""
    n=L.n; L.turn(e(n,(src,l),(dst,X)),1); L.turn(e(n,(src,l)),-1); L.turn(e(n,(dst,X)),-1)
def triple(L,c,push):
    s=[L.ask(e(L.n,*[(c[j],X if j==i else Z) for j in range(3)]),next(push))[0] for i in range(3)]
    return s
def lab(L,i,half,note,diary,push):
    """read diary, choose the letter, ask, copy to the note, read the note twice, ask the half again, read the diary again"""
    n=L.n; d,o=L.ask(e(n,(diary,Z)),next(push)); assert not o
    l=X if d else Z; a,_=L.ask(e(n,(half,l)),next(push)); copy(L,half,l,note)
    m=[L.ask(e(n,(note,Z)),next(push)) for _ in (0,1)]; a2,o2=L.ask(e(n,(half,l)),next(push)); d2,o3=L.ask(e(n,(diary,Z)),next(push))
    assert m==[(a,False)]*2 and (a2,o2)==(a,False) and (d2,o3)==(d,False)
    return d,a
def run(marks,order,push):
    L=Ledger(9)
    for j in range(3): L.ask(e(9,(3+j,Z)),0); L.ask(e(9,(6+j,Z)),marks[j])
    s=triple(L,(0,1,2),push); r={}
    for i in order: r[i]=lab(L,i,i,3+i,6+i,push)
    return s,r
ok=True; near=collections.defaultdict(collections.Counter)
class P:                                           # pushes: first the three of the source, then one per lab question; the others are never used up by open questions
    def __init__(s,b): s.b=list(b); s.i=0
    def __iter__(s): return s
    def __next__(s): s.i+=1; return s.b[(s.i-1)%len(s.b)]
n_=0
for marks in it.product((0,1),repeat=3):
    for src in it.product((0,1),repeat=3):
        for h in it.product((0,1),repeat=3):
            # each lab uses 6 asks; only the second can be open
            push=iter(list(src)+[v for x in h for v in (0,x,0,0,0,0)]); s,r=run(marks,(0,1,2),push); n_+=1
            t=(r[0][1]+r[1][1]+r[2][1])%2
            if sum(marks)==3: ok&= t==(sum(s)+1)%2
            if sum(marks)==1: ok&= t==s[marks.index(1)]
            near[marks[2]][marks[:2],tuple(s),r[2]]+=1
say(f"history, {n_} courses (all marks, all pushes): three-laboratory rule holds, notes read twice, halves and diaries unchanged",ok)
ok=True
for m in (0,1):
    laws=[sorted((k[1:],v) for k,v in near[m].items() if k[0]==x) for x in it.product((0,1),repeat=2)]; ok&=all(l==laws[0] for l in laws)
say("   in it the third laboratory's record (source signs, diary, answer) has the same law for all marks of the other two",ok)
ok=True
for _ in range(150):
    L=Ledger(15); marks=[rng.randrange(2) for _ in range(3)]; push=iter(lambda:rng.randrange(2),None)
    for j in range(3): L.ask(e(15,(3+j,Z)),0); L.ask(e(15,(6+j,Z)),marks[j]); L.ask(e(15,(12+j,Z)),0)
    for c,nt,di in (((0,1,2),3,6),((9,10,11),12,3)):       # second round: the answer notes of the first are the diaries
        s=triple(L,c,push); o=[0,1,2]; rng.shuffle(o); r={i:lab(L,i,c[i],nt+i,di+i,push) for i in o}; k=[r[i][0] for i in range(3)]; t=sum(r[i][1] for i in range(3))%2
        if sum(k)==3: ok&= t==(sum(s)+1)%2
        if sum(k)==1: ok&= t==s[k.index(1)]
say("   second triple, its questions chosen by the first answers, any order of laboratories: 150 histories (sample)",ok)
# ---- 4. world Z
class ZW:
    def __init__(s): s.c={}; s.par={}; s.link={}; s.k=0
    def new(s,q,p): s.k+=1; s.c[s.k]=[q,p]; s.par[s.k]=0; return s.k
    def pair(s,r): a,b=s.new(r,r),s.new(r,r); s.link[a]=b; s.link[b]=a; return a,b
    def H(s,i): s.c[i].reverse(); s.par[i]^=1
    def K(s,i,j):
        for x,pos in ((i,0),(j,1)):
            if x in s.link:
                y=s.link.pop(x); s.link.pop(y)
                if (pos^s.par[x])==1: s.c[y][1^s.par[y]]^=1        # the original p survives: the far original p turns
        q,p=s.c[i][0],s.c[j][1]; s.c[i]=[q,p]; s.c[j]=[q,p]
    def measure(s,i,x):
        if x: s.H(i)
        b=s.new(0,0); s.K(i,b); return s.c[b][0]
def box(r,x,y,first):
    w=ZW(); a,b=w.pair(r)
    if first: u=w.measure(a,x); v=w.measure(b,y)
    else: v=w.measure(b,y); u=w.measure(a,x)
    return u,v
say("world Z: a+b = xy in all 16 cases",all((sum(box(r,x,y,f))%2)==(x&y) for r in (0,1) for x in (0,1) for y in (0,1) for f in (0,1)))
def ghzZ(z,rs,order):
    """letters Z marked 1; one pair for each two laboratories; a laboratory's answer is the sum of its two notes (laboratory 1 adds 1)"""
    w=ZW(); prs={}
    for (i,j),r in zip(((0,1),(0,2),(1,2)),rs): prs[i,j]=w.pair(r)
    a=[1,0,0]
    for i in order:
        for (u,v),(p,q) in prs.items():
            if i==u: a[i]^=w.measure(p,z[i])
            if i==v: a[i]^=w.measure(q,z[i])
    return sum(a)%2
say("world Z: three laboratories pass with three pairs, notes added: XXX=1, XZZ=ZXZ=ZZX=0, every start and order",
    all(ghzZ(z,rs,o)==(1 if z==(0,0,0) else 0) for z in ((0,0,0),(0,1,1),(1,0,1),(1,1,0)) for rs in it.product((0,1),repeat=3) for o in it.permutations(range(3))))
# two-use test: first sign r fixed and carried to both; a from one half, b from the other (plus r for question X)
wins=sum(1 for r in (0,1) for g in (0,1) for x in (0,1) for y in (0,1) for f in (0,1) if (lambda u,v:((u^1^v^(y&r)^1)^(y&r))==(y&(1-x)))(*box(g,1-x,y,f)))
say("world Z: two-use test won in 32 of 32 cases, above the quantum 79 %",wins==32,wins)
def dead(r,x,y,first):
    w=ZW(); a,b=w.new(r,r),w.new(r,r)                          # the same pair without a link
    if first: u=w.measure(a,x); v=w.measure(b,y)
    else: v=w.measure(b,y); u=w.measure(a,x)
    return u,v
def mean(x,y):
    v=[(-1)**(sum(f(r,x,y,o))%2) for f in (box,dead,dead,dead) for r in (0,1) for o in (0,1)]; return F(sum(v),len(v))
E_=[mean(0,0),mean(0,1),mean(1,0),mean(1,1)]
say("world Z: one live pair in four, the rest dead, counted over all starts and orders: comparison values",E_==[1,1,1,F(1,2)],[str(x) for x in E_])
def joint(x,rs):
    """near side holds one half of each of two pairs; far setting 0 on pair 1, x on pair 2; an ADDED contact shows q1+q2 and p1+p2 and spares the rest"""
    w=ZW(); a,b=w.pair(rs[0]); c,d=w.pair(rs[1]); w.measure(a,0); w.measure(c,x); return (w.c[b][0]^w.c[d][0]^w.c[b][1]^w.c[d][1])
say("world Z with an added joint question XX, ZZ: the far setting is read with certainty",all(joint(x,rs)==x for x in (0,1) for rs in it.product((0,1),repeat=2)))
print("all as expected" if all(R) else "NOT as expected")
