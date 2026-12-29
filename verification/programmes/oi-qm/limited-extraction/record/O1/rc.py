import copy, random, itertools, collections
from ri import *
class K(P):
    __slots__=['tok','t','full']
    def __init__(s,z,v=(0,0),x=0,p=0,full=False,tok=False,t=0,tag=''): P.__init__(s,z,v,x,p,tag); s.tok=tok; s.t=t; s.full=full
def ct(W,T=None,rev=False,log=None):
    S=sites(W)
    for z,L in S.items():
        if len(L)!=2: continue
        i,j=L;A,B=W[i],W[j]
        if (A.f and A.f[0]==j) or (B.f and B.f[0]==i) or (A.tok and B.tok): continue
        if A.tok!=B.tok:
            k,m=(A,B) if A.tok else (B,A)
            if rev: k.t=k.t-1 if T is None else (k.t-1)%T
            if k.t==0: k.p,m.p=m.p,k.p; m.full=not m.full
            if not rev: k.t=k.t+1 if T is None else (k.t+1)%T
            if log is not None: log.append((i if A.tok else j,k.t))
            continue
        sa,sb=slots(W,S,i),slots(W,S,j)
        if sa is None or sb is None: continue
        push=True
        if A.full!=B.full:
            F,E=(A,B) if A.full else (B,A)
            if E.x: F.x,F.p=F.p,F.x
        elif not A.full: push=bool(A.x and B.x)
        if push:
            d=[sb[0][k]+sb[1][k]-sa[0][k]-sa[1][k] for k in(0,1)]
            if d[0]%2 or d[1]%2: continue
            e=[d[0]//2,d[1]//2]
            if any(abs(s[k]+e[k])>c for s in sa for k in(0,1)) or any(abs(s[k]-e[k])>c for s in sb for k in(0,1)): continue
            for k in(0,1):
                for s in sa: s[k]+=e[k]
                for s in sb: s[k]-=e[k]
def st(W,T=None,log=None): ct(W,T,log=log); move(W)       # cold matter only here: no bond flips
def bk(W,T=None): unmove(W); ct(W,T,True)
al=lambda W:tuple((q.z,tuple(q.r),tuple(q.l),q.f,q.b,q.x,q.p,q.full,q.t) for q in W)
vis=lambda W:tuple((q.z,tuple(q.r),tuple(q.l),q.t,q.full,(q.x,q.p) if not q.full and not q.tok else None) for q in W)
C=list(itertools.product((0,1),repeat=2))
def machine(U,h=3,N=4,o=10):
    W=[K((0,0))]+[K((o+5*i,0),x=1) for i in range(N)]
    for i in range(N-1): bond(W,1+i,2+i,0)
    W+=[K((o+15+2*k,0),x=1) for k in range(1,len(U)+2)]
    for j,(x,p) in enumerate(U):
        t=2+16*j; W+=[K((-2*t,0),(2,0),x,p,True,tag=f'c{j}'),K((0,-4*(t+h)),(0,4),0,0,tok=True)]
    return W
r=random.Random(6); bad=0
for t in range(100):
    W=[K((2*r.randint(-3,3),2*r.randint(-3,3)),r.choice([(0,0),(2,0),(-2,0),(0,2),(0,-4),(4,0)]),r.randint(0,1),r.randint(0,1),r.random()<.5,r.random()<.4,r.randint(-2,2)) for _ in range(14)]
    f=al(W); e=cons(W)
    for s in range(15): st(W); bad+=cons(W)!=e
    for s in range(15): bk(W)
    bad+=al(W)!=f
print('C1 100 crowds of 14, 15 steps and back: faults',bad)
bad=0;H=collections.Counter()
for U in itertools.product(C,repeat=4):
    W=machine(U);h=[]
    for t in range(80): h.append(vis(W)); st(W)
    m=0;f=[]
    for x,p in U: m=p if m else x; f.append(m)
    bad+=[q.x for q in W if q.tag]!=f or [W[1+i].z for i in range(4)]!=[(10+2*sum(f[:-1])+5*i,0) for i in range(4)]; H[hash(tuple(h))]+=1
print('C2 machine, all 256 contents: wrong',bad,' visible histories',len(H),'of size',set(H.values()))
def k1(T=None,n=0,steps=60):  # catcher ahead + turner + second token (K1's plan); n further resting bare matter particles (x=0) in the light's column
    out=set()
    for x,p in C:
        W=[K((-20,0),(2,0),x,p,True),K((0,-16),(0,2)),K((0,0),(0,1),1),K((0,-40),(0,4),tok=True),K((0,-52),(0,4),tok=True)]+[K((0,40+4*i)) for i in range(n)]; h=[]
        for t in range(steps): h.append(vis(W)); st(W,T)
        h.append(vis(W)); out.add(tuple(h))
    return len(out)
print('C3 K1 plan, unlimited count: histories',k1(),'; with 30 more catchers',k1(None,30,70))
print('C4 K1 plan, control T=1 (always active):',k1(1))
def wake(T,n):   # waste passes n resting bare particles; the last ones may receive p visibly
    out=set()
    for x,p in C:
        W=[K((0,0),x=x,p=p,full=True),K((0,-8),(0,4),tok=True)]+[K((0,4+4*i)) for i in range(n)]
        W+=[K((-2*(3+n+1),4*n),(2,0),1),K((2*3,4*n-4*(3+n+1+3)),(0,4),tok=True)] if n else []   # turner strikes the last one; it moves on right and is emptied by a fresh token
        h=[]
        for t in range(3*n+30): h.append(vis(W)); st(W,T)
        h.append(vis(W)); out.add(tuple(h))
    return len(out)
for T in (2,3,5,8): print('C4 count mod',T,': histories for n=1..10 catchers in line',[wake(T,n) for n in range(1,11)])
res=collections.Counter()
for t in range(700):
    base=[K((2*r.randint(-2,2),2*r.randint(-2,2)),r.choice([(0,0),(0,0),(2,0),(-2,0),(0,2),(0,-2),(4,0),(0,4),(-4,0),(0,-4)]),r.randint(0,1),r.randint(0,1),False,r.random()<.4,r.choice([0,0,0,-1])) for _ in range(12)]
    base.append(K((0,0),(0,0),0,0,True)); H=set(); met=0
    for x,p in C:
        W=copy.deepcopy(base); W[-1].x=x;W[-1].p=p; h=[]; lg=[]
        for s in range(16): h.append(vis(W)); st(W,None,lg)
        h.append(vis(W)); H.add(tuple(h)); met=max(met,max([k for _,k in lg],default=0))
    res[(len(H),'some spent token met again' if met>1 else 'no')]+=1
print('C3 random crowds: (visible histories, waste met):',dict(res))
