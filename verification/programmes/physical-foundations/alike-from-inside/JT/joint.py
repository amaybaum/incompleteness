"""Joint tests. Exact counts with fractions, except the part marked sample."""
from fractions import Fraction as F
from itertools import product
import random, sys
from joint_laws import yes,st,R,Ag
sys.path.insert(0,'../NR')
def rank(rows):
    rows=[list(map(F,r)) for r in rows]; r=0
    for c in range(len(rows[0]) if rows else 0):
        p=next((i for i in range(r,len(rows)) if rows[i][c]!=0),None)
        if p is None: continue
        rows[r],rows[p]=rows[p],rows[r]; a=rows[r][c]; rows[r]=[x/a for x in rows[r]]
        for i in range(len(rows)):
            if i!=r and rows[i][c]!=0: b=rows[i][c]; rows[i]=[x-b*y for x,y in zip(rows[i],rows[r])]
        r+=1
    return r,rows[:r]
def closure(start,acts):           # acts: lists g[z] = image; functions pulled back
    _,B=rank(start)
    while True:
        new=[[f[g[z]] for z in range(len(g))] for f in B for g in acts]
        r,C=rank(B+new)
        if r==len(B): return B
        B=C
def inv(g):
    h=[0]*len(g)
    for i,x in enumerate(g): h[x]=i
    return h
def spans(nb,nr,acts,L0,L,S,Q):
    """(dim preparable, dim testable, dim of both together) for a body with nb contents beside a rest with nr contents; total z = b*nr + r"""
    ten=lambda b,k:[x*y for x in b for y in k]
    allg=acts+[inv(g) for g in acts]
    T=[[sum(s[r]*f[b*nr+r] for r in range(nr)) for b in range(nb)] for f in closure([ten(b,k) for b in L for k in Q],allg) for s in S]
    P=[[sum(k[r]*f[b*nr+r] for r in range(nr)) for b in range(nb)] for f in closure([ten(b,s) for b in L0 for s in S],allg) for k in Q]
    return rank(P)[0],rank(T)[0],rank(P+T)[0]
print("## 1 mirror: dimensions (preparable, testable, both)")
# reciprocal matter, x=(q,p) -> 2q+p; contacts: CNOT between any two, turns q<->p
def bodies(n,step,k):
    tu=list(product(range(k),repeat=n)); ix={t:i for i,t in enumerate(tu)}; return [ix[tuple(step(t))] for t in tu]
def cn(i,j):
    def f(t):
        t=list(t); qi,pi=divmod(t[i],2); qj,pj=divmod(t[j],2); t[j]=2*((qj+qi)%2)+pj; t[i]=2*qi+(pi+pj)%2; return t
    return f
def turn(i):
    def f(t): t=list(t); a,b=divmod(t[i],2); t[i]=2*b+a; return t
    return f
def kron(*v):
    r=[1]
    for a in v: r=[x*y for x in r for y in a]
    return r
q0,q1=[1,1,0,0],[0,0,1,1]
acts=[bodies(2,cn(0,1),4),bodies(2,cn(1,0),4),bodies(2,turn(0),4),bodies(2,turn(1),4)]
print("reciprocal matter, blank helper, start = look:",spans(4,4,acts,[q0,q1],[q0,q1],[q0,q1],[q0,q1]))
half=[1,0,0,1]                      # {q = p}
print("the same, and a body with q = p for sure is supplied:",spans(4,4,acts,[q0,q1,half],[q0,q1],[q0,q1],[q0,q1]))
print("the same, such bodies also supplied as helpers:",spans(4,4,acts,[q0,q1,half],[q0,q1],[q0,q1,half],[q0,q1]))
rnd=random.Random(5); ok=tot=small=0
for _ in range(60):
    g=list(range(9)); rnd.shuffle(g); sw=[3*(z%3)+z//3 for z in range(9)]; a=[1,0,0]; b=[0,1,1]
    d=spans(3,3,[g,sw],[a,b],[a,b],[a,b],[a,b]); tot+=1; ok+=d[0]==d[1]==d[2]; small+=d[1]<3
print("random one-to-one laws for bodies with three contents, start = look: equal spans in",ok,"of",tot,"; fewer than all functions in",small)
def mk(t):                         # total = m*12 + (d*2+ptr): one-to-one mark world
    g=[0]*72
    for m in range(6):
        for d in range(6):
            for p in(0,1): a=0 if yes(m,t) else 1; g[m*12+d*2+p]=((d+3*a)%6)*12+m*2+(p^a)
    return g
Gm=[mk(t) for t in range(3)]; assert all(sorted(g)==list(range(72)) for g in Gm)
sd=lambda t:[1 if yes(m,t) else -1 for m in range(6)]
cls=lambda t,n=0:[{0:2,1:1,5:1}.get((m-t-3*n)%6,0) for m in range(6)]; un=[1]*6
ptr=[[1,0],[0,1]]
looksB=[un]+[sd(t) for t in range(3)]
stock=[cls(t,n) for t in range(3) for n in(0,1)]; found=[[1+x for x in sd(t)] for t in range(3)]+[[1-x for x in sd(t)] for t in range(3)]
def one(S0):                        # body alone, fresh device each time, used devices lost
    S=[kron(s,ptr[0]) for s in S0]; P=list(S0); T=list(looksB)
    while True:
        P2=P+[[sum(f[m]*s[d*2] for m in range(6) for d in range(6) if Gm[t][m*12+d*2]//12==x and Gm[t][m*12+d*2]%2==a) for x in range(6)] for f in P for s in S for t in range(3) for a in(0,1)]
        T2=T+[[sum(s[d*2]*f[Gm[t][m*12+d*2]//12]*(Gm[t][m*12+d*2]%2==a) for d in range(6)) for m in range(6)] for f in T for s in S for t in range(3) for a in(0,1)]
        rp,P3=rank(P2); rt,T3=rank(T2)
        if rp==rank(P)[0] and rt==rank(T)[0]: return rp,rt,rank(P3+T3)[0]
        P,T=P3,T3
print("one-to-one marks (also the locks), body alone: supplied stock 1/4,1/2,1/4:",one(stock),"; stock as found by a look, 1/3,1/3,1/3:",one(found))
ch=lambda S,u:sum(F(S[m],sum(S)) for m in range(6) if not yes(m,u))
print("   changes of answer 0-60, 60-120, 0-120: supplied",[str(x) for x in(ch(cls(0),1),ch(cls(1),2),ch(cls(0),2))],"found",[str(x) for x in(ch(found[0],1),ch(found[1],2),ch(found[0],2))])
v=[F(x*3,2) for x in cls(0)]; od=[(v[m]-v[(m+3)%6])/2+1 for m in range(6)]
print("   the part of the supplied stock that looks can see (balance = 1):",[str(x) for x in od])
print("## 2 lossy worlds: joint counts of N bodies stay products of single counts")
def closed(k,hid,cnts,acts,n):
    """every act, every product count: pulled back, summed over a hidden direction in any slot, gives 0"""
    tu=list(product(range(k),repeat=n)); c=0
    for fs in product(cnts,repeat=n):
        for g in acts:
            d={}
            for t in tu:
                w=1
                for a,y in zip(fs,g(t)): w*=a[y]
                d[t]=w
            c+=1
            for s in range(n):
                for h in hid:
                    for t in tu:
                        if t[s]==0 and sum(w*d[t[:s]+(x,)+t[s+1:]] for x,w in enumerate(h))!=0: return False,c
    return True,c
def J(i,j):
    def f(t): t=list(t); q=t[i]//2; p=t[j]%2; t[i]=t[j]=2*q+p; return t
    return f
def Dt(c,i):
    def f(t): t=list(t); t[i]=t[i] if t[c]<2 else 2*(t[i]%2)+t[i]//2; t[c]=2*(t[c]//2); return t
    return f
cn4=[[1]*4,[1,1,-1,-1],[1,-1,1,-1]]; hid4=[[1,-1,-1,1]]; pr=[(i,j) for i in range(3) for j in range(3) if i!=j]
A4=[J(i,j) for i,j in pr]+[turn(i) for i in range(3)]+[Dt(i,j) for i,j in pr]
print("L4, 3 bodies, contacts, turns, decisions by a body:",closed(4,hid4,cn4,A4,3),"; 27 of 64 functions can show at most")
hid6=[[1,-1,0,1,-1,0],[0,1,-1,0,1,-1]]
A6=[R(t,i,j) for t in range(3) for i,j in pr]; D6=[R(t,0,1,2,u) for t in range(3) for u in range(3) if t!=u]
print("M6, 3 balls, contacts, decisions by a ball:",closed(6,hid6,looksB,A6+D6,3),"; 64 of 216 functions can show at most")
print("   if the deciding ball keeps its mark:",closed(6,hid6,looksB,[R(0,0,1,2,1,True)],3)[0])
print("## 3 first test in M6, the record is a ball")
ev=lambda t:{t%6:F(1,4),(t+1)%6:F(1,8),(t-1)%6:F(1,8),(t+3)%6:F(1,4),(t+4)%6:F(1,8),(t+2)%6:F(1,8)}
fair={m:F(1,6) for m in range(6)}
def run(body,plan,devs):
    sp={}
    for m,w in body.items():
        for ds in product(*[d.items() for d in devs]):
            s=[m]+[d[0] for d in ds]; x=w
            for d in ds: x*=d[1]
            for g in plan: s=g(s)
            sp[tuple(s)]=sp.get(tuple(s),0)+x
    return sp
off=lambda sp,a,t,b,u:str(sum(w for s,w in sp.items() if yes(s[a],t)!=yes(s[b],u)))
print("changes 0-60, 60-120, 0-120, 0-0, read off the device balls:",[off(run(fair,[R(a,0,1),R(b,0,2)],[st(a),st(b)]),1,a,2,b) for a,b in((0,1),(1,2),(0,2),(0,0))])
def body0(sp): return {m:sum(w for s,w in sp.items() if s[0]==m) for m in range(6)}
ur=lambda t:body0(run(fair,[R(t,0,1)],[st(t)]))
tv=lambda a,b:str(sum(abs(a.get(m,0)-b.get(m,0)) for m in range(6))/2)
print("fair body: an unused reading along 0 moves its spread by",tv(ur(0),fair),"; unused 0 against unused 60:",tv(ur(0),ur(1)))
print("an old record, copied into a third ball, is wrong in old and new ball:",off(run(fair,[R(0,0,1),lambda s:s],[st(0),st(0)]),1,0,1,0),off(run(fair,[R(0,0,1),R(0,1,2)],[st(0),st(0)]),1,0,2,0))
sharp=run(fair,[R(1,0,1)],[st(1)]); s1={s:w*2 for s,w in sharp.items() if yes(s[1],1)}
print("a record ball 'yes along 60': chance of yes along 0, 60, 120:",[str(sum(w for s,w in s1.items() if yes(s[1],u))) for u in range(3)],"(a quantum body: 3/4, 1, 3/4)")
print("## 4 uncopied reading (own contents at most 2)")
def e(a,H):
    if H: sp=run(st(0),[R(1,0,1),R(1,2,1)],[st(1),st(0)]); k=(2,0)
    else: sp=run(st(0),[R(1,0,1)],[st(1),st(0)]); k=(1,1)
    return sum(w*(1 if yes(s[0],a) else -1)*(1 if yes(s[k[0]],k[1]) else -1) for s,w in sp.items())
x=[e(0,0),e(2,0),e(0,1),e(2,1)]; print("M6:",[str(y) for y in x],"together",str(x[0]+x[1]+abs(x[2]-x[3])))
sys.path.insert(0,'../B2'); import bell
z=[bell.E(a,k) for k in'ZH' for a in(0,2)]; print("quantum theory:",[str(y) for y in z],"together",str(z[0]+z[1]+abs(z[2]-z[3])))
print("## 5 reciprocal matter without the third question: looks (a|b) that can show")
for n in(1,2,3):
    seen={(tuple(m>>i&1 for i in range(n)),(0,)*n) for m in range(2**n)}; todo=list(seen)
    while todo:
        a,b=todo.pop()
        for i in range(n):
            for j in range(n):
                a2,b2=list(a),list(b)
                if i==j: a2[i],b2[i]=b[i],a[i]
                else: a2[i]=(a[i]+a[j])%2; b2[j]=(b[j]+b[i])%2
                y=(tuple(a2),tuple(b2))
                if y not in seen: seen.add(y); todo.append(y)
    print("  ",n,"bodies:",len(seen),"of",4**n,"; a.b even in all:",all(sum(x*y for x,y in zip(a,b))%2==0 for a,b in seen))
print("## 6 world of locks, 5 balls, sample of random plans (45 % of the steps try to undo)")
import locks
def sample(n,plans,length,forge):
    rr=random.Random(11); G=locks.contacts(n,pairs=locks.FEW); worst=F(0); und=0
    w=[[ev(t)[m] for m in range(6)] for t in range(3)]; r=rr.randrange
    for _ in range(plans):
        hs=[(r(6),r(n+1),r(2),r(2),r(n+1),r(n+1),rr.choice([0,1,2,9]),0) if forge else (r(6),)+(0,)*7 for _ in range(n-1)]
        ss=[tuple([(m,)+(0,)*7]+hs) for m in range(6)]; hist=[]
        for _ in range(length):
            back=bool(hist) and rr.random()<.45; g=hist.pop() if back else rr.choice(G)
            n2=[g(s) for s in ss]
            if n2!=ss: und+=back; hist+=[] if back else [g]
            ss=n2; d={}
            for m,s in enumerate(ss): d.setdefault(tuple((b[2],b[3]) for b in s),[]).append(m)
            for a,b in((0,1),(0,2),(1,2)): worst=max(worst,sum(abs(sum(w[a][m]-w[b][m] for m in ms)) for ms in d.values())/2)
    return str(worst),und
print("known helper marks (largest difference, successful undoings):",sample(5,2500,14,False))
print("helpers with arbitrary keys, pointers and stores:",sample(5,2500,14,True))
print("## 7 ageing law (BX): a ball counts how often it has served; contact acts on marks only if neither has served")
def aged(n,plans,length,S):
    """every answer is glanced at and remembered outside; random plans; helpers from stock S"""
    rr=random.Random(3); worst=F(0)
    for _ in range(plans):
        plan=[(rr.randrange(3),)+tuple(rr.sample(range(n),2)) for _ in range(length)]; d={}
        for m in range(6):
            for hs in product(S,repeat=n-1):
                s=[(m,0)]+[(h[0],0) for h in hs]; w=F(1); rec=[]
                for h in hs: w*=h[1]
                for a in plan: g=Ag(*a); s=g(s); rec.append(g.ans)
                x=d.setdefault(tuple(rec),[F(0)]*3)
                for t in range(3): x[t]+=w*ev(t)[m]
        for a,b in((0,1),(0,2),(1,2)): worst=max(worst,sum(abs(x[a]-x[b]) for x in d.values())/2)
    return str(worst)
print("4 balls, 300 plans of 6 contacts, all answers glanced at: largest difference",aged(4,300,6,list(st(1).items())))
def ea(a,H):
    r=F(0)
    for (b,w),(d,x),(c,y) in product(st(0).items(),st(1).items(),st(0).items()):
        g=Ag(1,0,1); s=g([(b,0),(d,0),(c,0)]); z=1 if g.ans==0 else -1
        if H: s=Ag(1,2,1)(s); z=1 if yes(s[2][0],0) else -1
        r+=w*x*y*z*(1 if yes(s[0][0],a) else -1)
    return r
x=[ea(0,0),ea(2,0),ea(0,1),ea(2,1)]; print("uncopied reading:",[str(y) for y in x],"together",str(x[0]+x[1]+abs(x[2]-x[3])))
