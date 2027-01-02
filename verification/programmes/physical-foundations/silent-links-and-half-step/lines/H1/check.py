# Token world, toy world, answer-sheet room.  Exact finite checks, own code.
import itertools, random
from fractions import Fraction as Fr
random.seed(5); T0=__import__('time').time(); OK=[]
def chk(name,c): OK.append(bool(c)); print(('ok   ' if c else 'FAIL ')+name,flush=True)
I,X,Y,Z=0,1,2,3
mul1=lambda a,b:a^b if (a and b and a!=b) else (a or b if a!=b else 0)   # 1^2=3,1^3=2,2^3=1
def quarter(s,p):   # right-hand quarter turn of the token (signs as bits) about axis p; s=(x,y,z)
    s=list(s); a,b=[(1,2),(2,0),(0,1)][p-1]; s[a],s[b]=s[b]^1,s[a]; return tuple(s)
def turn(s,p,k):
    for _ in range(k%4): s=quarter(s,p)
    return s
S8=list(itertools.product((0,1),repeat=3)); hand=lambda s:s[0]^s[1]^s[2]
val=lambda s,p:s[p-1] if p else 0
# --- 1 one carrier
chk('T1 quarter turn keeps the asked answer, twice = kick, four times = nothing',all(val(quarter(s,p),p)==val(s,p) and all(val(turn(s,p,2),q)==val(s,q)^(q!=p) for q in (1,2,3)) and turn(s,p,4)==s for s in S8 for p in (1,2,3)))
chk('T1 quarter turn flips the handedness x+y+z, a kick keeps it',all(hand(quarter(s,p))!=hand(s)==hand(turn(s,p,2)) for s in S8 for p in (1,2,3)))
def ring(s,p): return sorted(t for t in S8 if val(t,p)==val(s,p) and sum(a!=b for a,b in zip(s,t))==1)
chk('T1 the quarter turn moves the token to a neighbouring place of the 2x2x2 block, the kick to the opposite place of its ring',all(quarter(s,p) in ring(s,p) for s in S8 for p in (1,2,3)))
G={tuple(S8)}; todo=list(G)
while todo:
    g=todo.pop()
    for p in (1,2,3):
        h=tuple(quarter(s,p) for s in g)
        if h not in G: G.add(h); todo.append(h)
mir=tuple((s[2],s[1],s[0]) for s in S8)
chk('T1 pushes generate 24 motions; the silent mirror X<->Z is not among them',len(G)==24 and mir not in G)
# roots on few contents
def roots(n,K,Yv): return [f for f in itertools.product(range(n),repeat=n) if all(f[f[i]]==K[i] and Yv[f[i]]==Yv[i] for i in range(n))]
chk('T1 plain digit pair (4 contents, y=x+z): the kick has no root that keeps y; with y free to change it has',len(roots(4,[3,2,1,0],[0,1,1,0]))==0 and len(roots(4,[3,2,1,0],[0]*4))>0)
r6=[sum(1 for f in itertools.permutations(range(6)) if all(f[f[i]]==K[i] for i in range(6))) for K in ([1,0,3,2,5,4],)]
chk('T1 6 contents in one Y class: no root (needs a multiple of 4)',r6==[0])
# phase mirror: non-stationary controller, plain digit pair
U=lambda a:((a[1]^a[2],a[0]^a[2],a[2]^1))
A=list(itertools.product((0,1),repeat=3))
chk('T1 opponent: plain pair, controller with a phase: every tick keeps y, two ticks = kick, phase back; half-way = silent mirror, phase changed',all((U(a)[0]^U(a)[1])==(a[0]^a[1]) and U(U(a))==(a[0]^1,a[1]^1,a[2]) for a in A) and all(U((x,z,0))==(z,x,1) for x in (0,1) for z in (0,1)))
# --- 2 several carriers
def comm(p,q): return sum(1 for a,b in zip(p,q) if a and b and a!=b)%2==0
def tests(n): return [p for p in itertools.product(range(4),repeat=n) if any(p)]
add=lambda p,q:tuple(a^b for a,b in zip(p,q))   # labels X=1,Y=2 -> 3=Z; 1^3=2; 2^3=1
V=lambda st,p:sum(val(s,a) for s,a in zip(st,p))
SG=X if quarter((0,0,0),Y)[0] else Z
def push(st,p,k): return tuple(turn(s,a,k) if a else s for s,a in zip(st,p))
def allst(n,full=True): return itertools.product(S8,repeat=n)
for n in (2,3):
    good=True; cnt=0; TT=tests(n)
    sts=list(allst(n)) if n==2 else random.sample(list(allst(n)),24)
    for p in TT:
        for q in TT:
            if p==q or not comm(p,q): continue
            cnt+=1
            for st in sts:
                r=add(p,q); dif=[i for i in range(n) if p[i] and q[i] and p[i]!=q[i]]
                good&=(V(push(st,p,2),q)-V(st,q))%2==0
                good&=(V(st,p)+V(st,q)+V(st,r)-sum(hand(st[i]) for i in dif))%2==0
    chk(f'T2 token world n={n}: {cnt} ordered compatible pairs: a two-tick question keeps compatible answers; product sign = sum of stored handednesses',good)
good=True
for n in (2,3):
    for st in (allst(2) if n==2 else random.sample(list(allst(3)),60)):
        g=(quarter(st[0],Y),)+tuple(st[1:])
        for p in tests(n):
            if p[0]==Y or p[0]==0: good&=V(g,p)%2==V(st,p)%2
            else:
                q=(4-p[0],)+p[1:]; good&=(V(g,p)-V(st,q)-(p[0]==SG))%2==0
chk('T2 half-step on carrier 1 maps every joint test to a joint test with the stated sign, others untouched (n=2 all contents, n=3 sample)',good)
line=lambda st,a,b,c:(V(st,a)+V(st,b)+V(st,c))%2
P2=list(allst(2))
chk('T2 classical: lines XX,ZZ,YY and ZX,XZ,YY always have the same sign (quantum: opposite); one half-step flips both',all(line(st,(X,X),(Z,Z),(Y,Y))==line(st,(Z,X),(X,Z),(Y,Y))!=line((quarter(st[0],Y),st[1]),(X,X),(Z,Z),(Y,Y)) for st in P2))
# --- 3 a real local law: line of sites; block at a site is touched while the mover is at distance 0 or 1 to its left
def world(blocks,movers,ticks):   # blocks {site:[name,s]}, movers list of [site,speed,p,m,h]
    B={k:list(v) for k,v in blocks.items()}; M=[list(m) for m in movers]
    for _ in range(ticks):
        for mv in M:              # movers are kept at least 3 sites apart, so at most one touches a block
            for d in (0,1):
                b=B.get(mv[0]+d)
                if b and mv[2][b[0]]:
                    a=mv[2][b[0]]; mv[3]=(mv[3]+val(b[1],a))%4; b[1]=turn(b[1],a,mv[4])
        for mv in M: mv[0]+=mv[1]
    return B,M
good=True
for s in S8:
    for p in (1,2,3):
        for h in range(4):
            for st in (0,1):
                B,M=world({10:(0,s)},[(st,1,(p,),0,h)],14); good&=B[10][1]==turn(s,p,2*h) and M[0][3]==2*val(s,p)
                B,M=world({10:(0,s)},[(st,2,(p,),0,h)],14); good&=B[10][1]==turn(s,p,h) and M[0][3]==val(s,p) and M[0][4]==h
                B,M=world({10:(0,s)},[(st,2,(p,),0,h),(st-6,2,(p,),0,h)],16); good&=B[10][1]==turn(s,p,2*h)
chk('T3 local law: speed 1 touches two ticks (kick), speed 2 one tick (half-step), at any start parity; two alike fast movers = kick; controller content never changes',good)
good=True
for s1 in S8:
    for s2 in S8:
        B,M=world({10:(0,s1),17:(1,s2)},[(8,2,(Y,0),0,1),(2,1,(X,X),0,1),(-2,1,(Z,Z),0,3),(-6,1,(Y,Y),0,1)],40)
        g=(quarter(s1,Y),s2); r=[M[i][3]//2 for i in (1,2,3)]
        good&=r==[V(g,q)%2 for q in ((X,X),(Z,Z),(Y,Y))] and sum(r)%2==(hand(s1)^hand(s2)^1)
chk('T3 same law, two carriers: half-step, then XX, ZZ, YY by one mover each: stored signs come out',good)
tw=lambda s:tuple(1-a for a in s)
chk('T3 pair opposite on all axes (as a quantum singlet), half-step on carrier 1, then XX, ZZ, YY: token world sum 0 in every run, quantum rule sum 1',all(line((s,tw(s)),(X,X),(Z,Z),(Y,Y))==1 and line((quarter(s,Y),tw(s)),(X,X),(Z,Z),(Y,Y))==0 for s in S8))
# --- 4 exclusiveness and the drive digit
def keep(H,t):  # chance that a certain x survives a t-tick Y question; z, y fair
    c=n=0
    for s in S8:
        for h in H: c+=turn(s,Y,h*t)[0]==s[0]; n+=1
    return Fr(c,n)
chk('T4 drive digit 0/1 fair: two ticks 1/2, ONE tick 3/4 while y is read: gentler than quantum theory allows',(keep((0,1),2),keep((0,1),1))==(Fr(1,2),Fr(3,4)))
chk('T4 drive digit 0..3 fair: 1,2,3 ticks give 1/2; four ticks read nothing and do nothing',[keep(range(4),t) for t in (1,2,3,4)]==[Fr(1,2)]*3+[1])
# random programs: unknown drives, re-use, any number of ticks, copies that hand back the copier's drive
def program(n,k,L):
    pr=[]
    for _ in range(L):
        if random.random()<.72: pr.append(('t',random.randrange(k),random.choice(tests(n)),random.choice((1,1,2,2,3))))
        elif k>1: a,b=random.sample(range(k),2); pr.append(('c',a,b,random.choice((1,2,3))))
    return pr
def guess(n,k,pr,known=()):
    from collections import defaultdict
    D=defaultdict(lambda:defaultdict(int)); tot=0
    for st0 in allst(n):
        for hs in itertools.product(range(4),repeat=k):
            h=[1 if i in known else x for i,x in enumerate(hs)]; m=[0]*k; st=st0
            for op in pr:
                if op[0]=='t': m[op[1]]=(m[op[1]]+op[3]*V(st,op[2]))%4 ; st=push(st,op[2],op[3]*h[op[1]])
                else: _,a,b,t=op; m[b]=(m[b]+t*m[a])%4; h[a]=(h[a]-t*h[b])%4
            D[tuple(m)][st0]+=1; tot+=1
    return Fr(sum(max(d.values()) for d in D.values()),tot)
from collections import defaultdict
def run(n,k,pr,known=()):   # known: movers with drive 1 for sure and start of the dial fair and unknown
    out=[]
    for st0 in allst(n):
        for hs in itertools.product(range(4),repeat=k):
            h=[1 if i in known else x for i,x in enumerate(hs)]; m=[x if i in known else 0 for i,x in enumerate(hs)]; st=st0
            for op in pr:
                if op[0]=='t': m[op[1]]=(m[op[1]]+op[3]*V(st,op[2]))%4; st=push(st,op[2],op[3]*h[op[1]])
                else: _,a,b,t=op; m[b]=(m[b]+t*m[a])%4; h[a]=(h[a]-t*h[b])%4
            out.append((tuple(m),st0[0],st[0]))
    return out
def g(out,f):
    D=defaultdict(lambda:defaultdict(int))
    for m,a,b in out: D[m][f(a,b)]+=1
    return Fr(sum(max(d.values()) for d in D.values()),len(out))
PR=((0,1),(1,2),(0,2))
def excl(o): # mean chance to name two excluded answers of carrier 1, first or last content.  Quantum limit 0.8536
    return max((g(o,lambda *a:a[w][i])+g(o,lambda *a:a[w][j]))/2 for w in (0,1) for i,j in PR)
def once(pr):
    seen=set(); q=[]
    for o in pr:
        if o[0]=='t':
            if o[1] in seen: continue
            seen.add(o[1])
        q.append(o)
    return q
b=max(excl(run(1,k,once(program(1,k,random.choice((3,4,5,6)))))) for k in [2]*250+[3]*60)
chk('T5 unknown drives, any durations, every mover touches the carrier once, copies allowed: exclusiveness kept (3/4), 310 random programs',b==Fr(3,4))
b=max(excl(run(1,2,[o if o[0]=='c' else (*o[:3],2) for o in program(1,2,6)])) for _ in range(300))
chk('T5 unknown drives, two-tick questions only, any re-use: 3/4, 300 random programs',b==Fr(3,4))
def mix(pr): return [o if o[0]=='c' else (*o[:3],2 if o[1]<2 else random.choice((1,2,3))) for o in pr]
b=max(excl(run(1,3,mix(program(1,3,7)),(2,))) for _ in range(120))
chk('T5 plus a known pusher (drive 1, dial unknown) with any duration, re-used, copies: still 3/4, 120 random programs',b==Fr(3,4))
bad=[('t',0,(X,),2),('t',0,(Y,),2),('t',0,(Z,),1),('t',1,(Y,),3),('t',1,(X,),2)]
chk('T5 ATTACK: two movers with unknown drives, re-used unread with different durations, five contacts: two excluded answers both certain',excl(run(1,2,bad))==1)
bad2=[('t',0,(X,),1),('t',0,(Y,),1),('t',0,(X,),1)]
o=run(1,1,bad2); chk('T5 smallest leak found: one mover, X Y X one tick each: names both excluded first answers with chance 5/8 instead of 1/2',max(g(o,lambda a,b,i=i,j=j:(a[i],a[j])) for i,j in PR)==Fr(5,8))

def two(prog):   # movers of the straight line: each meets carrier 1, then carrier 2, once, with one speed for life
    out=[]
    for st0 in P2:
        for hs in itertools.product(range(4),repeat=len(prog)):
            st=st0; m=[]
            for (p,t),h in zip(prog,hs): m.append(t*V(st,p)%4); st=push(st,p,t*h)
            out.append((tuple(m),st0[0],st[0]))
    return out
b=max(excl(two([(random.choice(tests(2)),random.choice((1,2))) for _ in range(3 if i%8==0 else 2)])) for i in range(80))
chk('T5 two carriers in the path of straight-flying movers, one or two ticks, unread between them: still 3/4 for carrier 1, 80 random programs (sample)',b==Fr(3,4))
# --- 5 answer-sheet room: one cell, n carriers, a stored answer for every joint test, a set context, product rule beta applied when a context is set
PH={(X,Y):(Z,1),(Y,Z):(X,1),(Z,X):(Y,1),(Y,X):(Z,3),(Z,Y):(X,3),(X,Z):(Y,3)}
def mul(P,Q):   # exact products of Pauli labels, phase in quarters
    ph=P[1]+Q[1]; l=[]
    for a,b in zip(P[0],Q[0]):
        if a and b and a!=b: c,k=PH[a,b]; l.append(c); ph+=k
        else: l.append(a^b)
    return tuple(l),ph%4
def beta(p,q): r=mul((p,0),(q,0))[1]; assert r%2==0; return r//2
def half(p,q,back=False):  # image of test q under exp(-i pi/4 p) (or its inverse): (label, sign)
    if comm(p,q): return q,0
    l,ph=mul((p,1 if back else 3),(q,0)); assert ph%2==0; return l,ph//2
for n in (2,3):
    good=True; c=0; TT=tests(n)
    for p in TT:
        H={q:half(p,q) for q in TT}
        for q in TT:
            a,sa=H[q]; b,sb=H[a]; good&=(b==q and (sa+sb)%2==(not comm(p,q)))
            for r in TT:
                if q<r and comm(q,r):
                    c+=1; good&=H[add(q,r)]==(add(H[q][0],H[r][0]),(H[q][1]+H[r][1]+beta(H[q][0],H[r][0])+beta(q,r))%2)
    chk(f'T6 quantum rule, n={n}: half-steps about every test keep the product rule for all {c} cases (step, compatible pair), and twice = kick',good)
class Room:
    # answers are affine forms over F2 (bit 0 = constant) in fresh fair digits
    def __init__(s,n,rule):
        s.n=n; s.T=tests(n); s.nv=1; s.rule=rule; s.v={}
        for q in s.T: s.v[q]=s.new()
        s.L=set()
        for i in range(n): s.set(tuple(X if i==j else 0 for j in range(n)))
    def new(s): s.nv+=1; return 1<<(s.nv-1)
    def set(s,p):
        if p in s.L: return
        K=[q for q in s.L if comm(p,q)]
        for q in K: s.v[add(p,q)]=s.v[p]^s.v[q]^(s.rule*beta(p,q))
        s.L=set(K)|{p}|{add(p,q) for q in K}
    def ask(s,p,odd):
        r=s.v[p]; s.set(p); h=s.new()
        if odd: s.step(p)
        for q in s.T:
            if not comm(p,q): s.v[q]^=h
        return r
    def step(s,p):
        new={}
        for q in s.T: l,sg=half(p,q,True); new[q]=s.v[l]^sg
        s.v=new; s.L={half(p,q)[0] for q in s.L}
def indep(basis,x):   # basis: dict leading bit -> form (constants ignored)
    x&=~1
    while x:
        k=x.bit_length()
        if k not in basis: basis[k]=x; return True
        x^=basis[k]
        x&=~1
    return False
def compare(n,ops,rule=1,cls=None):  # exact comparison with quantum theory: certain answers equal, open answers fair given all records
    R=(cls or Room)(n,rule); S={q:R.v[q] for q in R.L}; bas={}
    for q in list(S): indep(bas,S[q])
    for kind,p,odd in ops:
        if kind=='step':
            R.step(p); S2={}
            for q,f in S.items(): l,sg=half(p,q); S2[l]=f^sg
            S=S2
        else:
            r=R.ask(p,odd)
            if p in S:
                if r!=S[p]: return False
            else:
                if not indep(bas,r): return False
                K={q:f for q,f in S.items() if comm(p,q)}; S=dict(K); S[p]=r
                for q,f in K.items(): S[add(p,q)]=f^r^beta(p,q)
    return True
class Pair:
    # token pair with repair: only six stored digits (x,y,z of each carrier) and the set line.  A joint question that sets a line of three joint
    # tests turns, on carrier 2, the stored digit seen by the third test alone, if the sign of the line is not the quantum one.
    def __init__(s,n,rule): s.nv=1; s.d=[[s.new() for _ in range(3)] for _ in range(2)]; s.L={(X,0),(0,X),(X,X)}; s.rule=rule
    def new(s): s.nv+=1; return 1<<(s.nv-1)
    @property
    def v(s): return {p:s.val(p) for p in tests(2)}
    def val(s,p): return (s.d[0][p[0]-1] if p[0] else 0)^(s.d[1][p[1]-1] if p[1] else 0)
    def ask(s,p,odd):
        r=s.val(p)
        if p not in s.L:
            q=[q for q in s.L if comm(p,q)][0]; t=add(p,q); s.L={p,q,t}
            if all(a and b for a,b in s.L): s.d[1][t[1]-1]^=s.val(p)^s.val(q)^s.val(t)^(s.rule*beta(p,q))
        h=s.new()
        for i in (0,1):
            for a in (1,2,3):
                if p[i] and a!=p[i]: s.d[i][a-1]^=h
        return r
    def step(s,p):     # half-step on ONE carrier
        i=0 if p[0] else 1; new=list(s.d[i])
        for a in (1,2,3):
            l,sg=half(p,(a,0) if i==0 else (0,a),True); new[a-1]=s.d[i][l[i]-1]^sg
        s.d[i]=new; s.L={half(p,q)[0] for q in s.L}
rp=lambda n,L:[(random.choice(('ask','ask','step')),random.choice(tests(n)),random.random()<.5) for _ in range(L)]
for n,N,L in ((1,1500,12),(2,1500,14),(3,250,16)):
    chk(f'T6 room n={n}: {N} random programs of {L} questions (one or two ticks, drive digit unknown) and known half-steps: all records exactly as in quantum theory',all(compare(n,rp(n,L)) for _ in range(N)))
sing=[p for p in tests(2) if 0 in p]
r2=lambda L:[('ask',random.choice(tests(2)),0) if random.random()<.65 else ('step',random.choice(sing),0) for _ in range(L)]
chk('T6 token pair with repair (6 digits and the set line): 4000 random programs of 14 questions and half-steps on either carrier: exactly quantum theory',all(compare(2,r2(14),1,Pair) for _ in range(4000)))
chk('T6 the same, all programs ask-step-ask-step-ask with half-steps on single carriers (121500)',all(compare(2,[('ask',p,0),('step',q,0),('ask',r,0),('step',q2,0),('ask',u,0)],1,Pair) for p in tests(2) for q in sing for r in tests(2) for q2 in sing for u in tests(2)))
class Bare(Pair):
    def ask(s,p,odd):
        k,s.rule=s.rule,0; r=s.val(p); h=s.new()
        if p not in s.L: q=[q for q in s.L if comm(p,q)][0]; s.L={p,q,add(p,q)}
        for i in (0,1):
            for a in (1,2,3):
                if p[i] and a!=p[i]: s.d[i][a-1]^=h
        s.rule=k; return r
chk('T6 the same without repair (token world) fails',not all(compare(2,r2(14),1,Bare) for _ in range(50)))
seqs=[[('ask',p,0),('step',q,0),('ask',r,1),('step',q,0),('ask',u,0)] for p in tests(2) for q in tests(2) for r in tests(2) for u in tests(2)]
chk(f'T6 room n=2: all {len(seqs)} programs ask-step-ask-step-ask',all(compare(2,s) for s in seqs))
def sums(rule):
    R=Room(2,rule); R.ask((X,X),0); R.ask((Z,Z),0); R.step((Y,0)); a=R.v[Z,X]^R.v[X,Z]^R.v[Y,Y]
    R=Room(2,rule); R.ask((Z,X),0); R.ask((X,Z),0); b=R.v[Z,X]^R.v[X,Z]^R.v[Y,Y]; return a,b
chk('T6 line ZX,XZ,YY after a half-step from XX,ZZ,YY against asked afresh: same sign with the quantum rule, opposite with the rule without sign',sums(1)[0]==sums(1)[1] and sums(0)[0]^sums(0)[1]==1)
# --- 6 finer division: ring of 4N places
good=True
for N in (1,2,3,5):
    R=4*N; x=lambda a:int((a%R)<2*N); z=lambda a:x(a+N)
    good&=all(x(a+2*N)==1-x(a) and x(a+N)==z(a) and z(a+N)==1-x(a) for a in range(R))
    fam={tuple(x(a+k) for a in range(R)) for k in range(R)}; good&=len(fam)==4*N
chk('T7 ring of 4N places: N small steps are an exact half-step; one small step makes new tests, 2N up to sign',good)
print('seconds',round(__import__('time').time()-T0,1)); print('all as expected' if all(OK) else 'NOT as expected')
