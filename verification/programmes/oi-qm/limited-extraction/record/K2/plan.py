import itertools,math,collections,random
# loose particles only (no hooks): z += r+l, then r,l change places. own code from the text of RF
class Q:
    def __init__(s,z,v,x,p,q): s.z=list(z);s.r=[a//2 for a in v];s.l=[a-a//2 for a in v];s.x=x;s.p=p;s.q=q
def turn(T,C):
    s=C.x
    for k in range(3):
        if k!=1: C.p=(C.p-s*T.p**2)%4;T.x=(T.x+s*s*T.p)%4
        else: C.p=(C.p-s*T.x**2)%4;T.p=(T.p-s*s*T.x)%4
def step(W,log=None,t=0):
    S=collections.defaultdict(list)
    for a in W:S[tuple(a.z)].append(a)
    for L in S.values():
        if len(L)!=2: continue
        A,B=L;ua=[A.r[k]+A.l[k] for k in(0,1)];ub=[B.r[k]+B.l[k] for k in(0,1)];fa,fb=(max(map(abs,u))==4 for u in(ua,ub))
        if log is not None: log.append((t,W.index(A),W.index(B)))
        if fa!=fb:
            F,C=(A,B) if fa else (B,A);F.x=(F.x+C.x)%4;C.p=(C.p-F.p)%4;C.q^=1;continue
        push=True
        if A.q!=B.q: turn(A,B) if A.q else turn(B,A)
        elif not A.q: push=A.x%2==1 and B.x%2==1
        if push:
            d=[ub[k]-ua[k] for k in(0,1)]
            if d[0]%2 or d[1]%2: continue
            e=[v//2 for v in d]
            if any(abs(v[k]+e[k])>2 for v in(A.r,A.l) for k in(0,1)) or any(abs(v[k]-e[k])>2 for v in(B.r,B.l) for k in(0,1)): continue
            for k in(0,1):A.r[k]+=e[k];A.l[k]+=e[k];B.r[k]-=e[k];B.l[k]-=e[k]
    for a in W:
        for k in(0,1):a.z[k]+=a.r[k]+a.l[k]
        a.r,a.l=a.l,a.r
vis=lambda W:tuple((*a.z,*a.r,*a.l,a.q,a.x%2,a.p%2) for a in W)
def H(l):
    t=len(l);return -sum(c/t*math.log2(c/t) for c in collections.Counter(l).values())
def plan(known,coarse=(1,0),T=6):
    # 0 carrier at rest; 1 report R1, 2 helper D (fast, columns up), 3 turner from the left, 4 report R2 in column 2
    rows=[];V=set();log=[]
    for xf,pf in itertools.product((0,1),repeat=2):
        for f in itertools.product((0,1),repeat=4):
            g=[0 if i+1 in known else b for i,b in enumerate(f)]
            if any(i+1 in known and b for i,b in enumerate(f)): continue
            W=[Q((0,0),(0,0),coarse[0]+2*xf,coarse[1]+2*pf,1),Q((0,-4),(0,4),0,2*g[0],0),Q((0,-8),(0,4),0,2*g[1],0),Q((-6,0),(2,0),1,2*g[2],0),Q((2,-16),(0,4),0,2*g[3],0)]
            h=[];lg=[]
            for t in range(T): h.append(vis(W));step(W,lg,t)
            h.append(vis(W));V.add(tuple(h));log=lg;rows.append(((xf,pf),[(a.x,a.p) for a in W]))
    best=[]
    for A in range(32):
        c=[tuple(r[1][i] for i in range(5) if A>>i&1) for r in rows];u=[r[0] for r in rows];best.append(H(u)+H(c)-H(list(zip(u,c))))
    s=[(best[A]+best[31^A],best[A],best[31^A],A) for A in range(32)];m=max(s)
    return dict(meetings=log,max_sum=m[0],both=max(min(a[1],a[2]) for a in s),reports_hold=best[0b10010],rest_holds=best[31^0b10010],visible_histories=len(V))
for name,k in(('all fine p unknown (theorem)',()),('one known: R1',(1,)),('R1,R2 known',(1,4)),('R1,D,R2 known',(1,2,4))): print(name,plan(k),flush=True)
print('all coarse contents, R1,D,R2 known: both sides hold',{plan((1,2,4),c)['both'] for c in itertools.product((0,1),repeat=2)},' unknown:',{plan((),c)['max_sum'] for c in itertools.product((0,1),repeat=2)})
r=random.Random(1);bad=n=0
for U in itertools.product(itertools.product(range(4),repeat=2),repeat=2):
    U=list(U)+[(r.randrange(4),r.randrange(4)) for _ in range(2)];m0=r.randrange(4);W=[Q((0,0),(0,0),m0,r.randrange(4),0)];rep=[]
    for j,(x,p) in enumerate(U):
        t=2+16*j;W.append(Q((-2*t,0),(2,0),x,p,1));rep.append(Q((0,-4*(t+3)),(0,4),0,r.randrange(4),0));W.append(rep[-1])
    for t in range(2+16*4): step(W)
    m=m0
    for j,(x,p) in enumerate(U):
        y=p if m%2 else x;bad+=rep[j].x!=(y if m%2==0 else p);m=y;n+=1
print('question part, 4 runs, all contents of first two: runs',n,'errors',bad)
