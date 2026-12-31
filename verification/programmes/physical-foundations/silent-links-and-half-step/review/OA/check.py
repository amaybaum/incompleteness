"""Opponent OA: attacks on S4 (world W, twin, list world T) and S2 (spread law). Exact fractions on S4's own cell law
unless marked. Ends 'all as expected' when every finding of REPORT.md is reproduced (including the breaks)."""
import random, time, itertools, sys
import numpy as np
from explore import *
from t4core import *
t0=time.time(); bad=0
def ok(n,c,x=''):
    global bad; bad+=not c; print(('ok   ' if c else 'FAIL ')+n,x,'[%.0fs]'%(time.time()-t0),flush=True)
z,x=(0,0,5),(5,0,0); b1,b2=(3,0,4),(-3,0,4); C=cell.Cells
T0=((1,0,0),(0,-1,0),(0,0,1)); ID=[i for i,b in enumerate(BASES) if T0 in b][0]
# ---- 1 breaks of the coded law
def casc(n,cls):
    r=[]
    for a in (None,('L',)):
        w={i:('d',z) for i in range(1,n+1)}; pl=[[a if i==1 else ('L',)] if i else [] for i in range(n+1)]
        r.append(dist(n+1,pl,w,1,lambda c:bool(c.c[n]),cls))
    return r
ok('1a BREAK: row of 60 carriers told "left": A at place 1 moves or not, seen at place 60 in the same tick',casc(60,C)==[{(True,):1},{(False,):1}])
ok('1b repaired (moves in parallel, judged at the start of the tick): gone',casc(60,Fixed)==[{(True,):1}]*2)
def one(w,pl,T,view,W,depth=5): return dist(W,pl,w,T,view,C,depth)
P=lambda W,**k:[k.get('p%d'%i,[]) for i in range(W)]
r=[one({0:('l',T0,4),4:('d',z)},P(5,p0=a,p4=[None,Q(z)]),2,lambda c:c.rec[4],5) for a in ([],[Q(x)])]
ok('1c start with a one-way link (allowed by "all other cells arbitrary"): far act read in 1/2 of the runs',r==[{(0,2):1},{(0,2):F(1,2),(0,1):F(1,2)}])
def undefined(w,pl,W,depth=5):
    try: one(w,pl,1,lambda c:0,W,depth); return False
    except KeyError: return True
ok('1d start with a link to an empty place: the coded law has no next state',undefined({0:('l',T0,4)},P(5,p0=[Q(x)]),5))
def deep(d,a): return one({0:('d',z),7:('l',T0,3),3:('l',tr(T0),7)},P(9,p0=[None,None,Q(z)],p3=[None,a],p7=[('R',)]),3,lambda c:c.rec[0],9,d)
ok('1e address column of 3 cells: a half walks to place 8, then its partner turns the carrier at place 0: signal; 4 cells: none',deep(3,Q(x))!=deep(3,None) and deep(4,Q(x))==deep(4,None))
def shifted():          # the same cells, everything one place further right
    c=C(4,P(4,p1=[Q(z)]),[[0]]*4,{},4); c.c[1]=cell.CODE['l',T0]; c.c[3]=cell.CODE['l',tr(T0)]; c.setaddr(1,2); c.setaddr(3,0)
    try: c.tick(); return False
    except KeyError: return True
ok('1f addresses are absolute numbers: a world shifted by one place breaks its links',shifted())
# digits run out -> the code uses digit 0
def runout(a):
    c=C(6,P(6,p0=[a],p4=[None,Q(z)]),[[] for _ in range(6)],{},5); load(c,{0:('l',T0,4),4:('l',tr(T0),0)}); c.tick(); c.tick(); return c.rec[4]
ok('1g column of digits ended: records are fixed (always +), nothing is random any more',runout(None)==runout(Q(z))==2)
# ---- 2 two prohibitions carry the silence
def agree(a):           # B copies his content before asking: two carriers with the same content
    s=F(0); w={0:('l',T0,1),1:('l',tr(T0),0)}
    for _,p,y in lawtest(w,('s',0,a)):
        y={1:y[1],2:y[1]}
        for o,q,y2 in lawtest(y,('s',1,z)):
            for o2,q2,_ in lawtest(y2,('s',2,z)): s+=p*q*q2*(o==o2)
    return s
ok('2a a command that copies a content (no digit touched): agreement 1 or 1/2 according to the far question',(agree(z),agree(x))==(1,F(1,2)))
# ---- 3 near/far search on the cell law, list model, matrices
rng=random.Random(4); sig=dis=n=m=0
for k in range(110):
    cls=(C,Fixed)[k%2]; occ=rng.sample(range(4),2)+rng.sample(range(5,9),2); w=rworld(rng,9,occ,2 if k%3 else 1); qs=[L.index(d) for d in rng.sample(L,3)]
    PB=prog(rng,9,5,8,3,qs); ref=None
    for j in range(4):
        pl=join(9,{} if j==0 else prog(rng,9,0,3,3,qs),PB); d=dist(9,pl,w,3,see(range(5,9)),cls); n+=1
        ref=ref or d; sig+=d!=ref
        if cls is C: m+=1; dis+=Abstract(9,pl,w,lawtest).run(w,3,range(9))!=dist(9,pl,w,3,see(range(9)))
ok('3a near and far groups with a gap: B sees the same whatever A does; cells = list model',sig==dis==0,f'{n} runs, {m} compared')
g=0
for k in range(60):
    w=rworld(rng,6,rng.sample(range(6),4),rng.choice((1,2))); qs=[L.index(d) for d in rng.sample(L,3)]; pl=join(6,prog(rng,6,0,5,3,qs,.8))
    d=dist(6,pl,w,3,see(range(6))); names,r=rho(w); q={h:p for h,p in Abstract(6,pl,w,matrixtest(names)).run(r,3,range(6)).items() if p>1e-11}
    g+=set(q)==set(d) and all(abs(float(d[h])-q[h])<1e-9 for h in d)
ok('3b cell law with moves, decisions, comparisons = matrices (float)',g==60)
g=n=0
while n<1200:
    k=rng.randint(2,6); w=rworld(rng,8,range(k),rng.randint(1,k//2)); c=list(range(k)); rng.shuffle(c); ops=[]
    for _ in 0,1:
        if len(c)>=2 and rng.random()<.6: ops.append(('c',c.pop(),c.pop(),rng.randrange(6)))
        elif c: ops.append(('s',c.pop(),rng.choice(L)))
    if len(ops)==2: n+=1; g+=ex(w,*ops)
ok('3c any two tests on different carriers, all link patterns: exchangeable with final contents',g==n,n)
far=[0,0]
for T in (1,2):
    for k in range(60):
        w=rworld(rng,6,sorted(rng.sample(range(6),rng.choice((4,5)))),rng.choice((0,1))); qs=[L.index(d) for d in rng.sample(L,2)]
        b=prog(rng,6,0,5,T,qs,.6); a=dict(b); a[0]=[rcmd(rng,0,0,5,qs) for _ in range(T)]
        u,v=[dist(6,join(6,q),w,T,see(range(6)),Fixed) for q in (b,a)]
        for s in range(5,far[T-1],-1):
            f=lambda d:{h:sum(p for hh,p in d.items() if tuple(e[s:] for e in hh)==h) for h in {tuple(e[s:] for e in hh) for hh in d}}
            if f(u)!=f(v): far[T-1]=s; break
ok('3d repaired law, crowded row: news moves at most one place per tick',far[0]<=1 and far[1]<=2,far)
# ---- 4 settings made inside the law, every run counted, S exact
def inside(cls):
    return dist(6,P(6,p1=[Q(x),('if',None,('L',)),None,Q(z)],p2=[('c',ID),None,('L',),Q(x)],p3=[None,None,('R',),Q(b1)],p4=[Q(x),('if',None,('R',)),None,Q(b2)]),
        {i:('d',z) for i in (1,2,3,4)},4,lambda c:tuple(map(tuple,c.log)),cls)
def Sin(cls):
    e={}
    for h,p in inside(cls).items():
        l=h[-1]; v=l[2][0]-3; s=lambda r:1 if r==2 else -1
        a,A=(0,s(l[1][-1])) if len(l[2])==1 else (1,s(l[2][-1])); b,B=(0,s(l[3][-1])) if l[3] else (1,s(l[4][-1]))
        k,sg=next((k,g) for k,q in ((0,b1),(1,b2)) for g in (1,-1) if app(BASES[ID][v],(b1,b2)[b])==tuple(g*i for i in q))
        for key in ((a,k),(a,k,v)): y=e.setdefault(key,[0,0]); y[0]+=p*A*B*sg; y[1]+=p
    f=lambda s:sum((-1 if (a,b)==(1,1) else 1)*e[(a,b)+s][0]/e[(a,b)+s][1] for a in (0,1) for b in (0,1))
    return f(()),[f((v,)) for v in {k[2] for k in e if len(k)==3}],{e[a,b][1] for a in (0,1) for b in (0,1)}
ok('4 settings from other carriers\' records inside the law: S = 14/5 exactly, also for each source record',all(Sin(c)==(F(14,5),[F(14,5)]*2,{F(1,4)}) for c in (C,Fixed)))
# ---- 5 twin world: own coding, all patterns
def twin(f,rng,N):
    def do(w,op):
        out=[]; i=op[1]; c=w[i]
        for s in (1,-1):
            y=dict(w)
            if op[0]=='s':
                p=F(1,2) if c[0]=='l' else (1+s*c[1]*f[c[2]][op[2]])/2
                if c[0]=='l': y[c[2]]=('d',s*c[1],op[2])
                y[i]=('d',s,op[2])
            else:
                j=op[2]; e=w[j]
                if c[0]=='l' and c[2]==j: p=F(int(c[1]==s))
                elif c[0]==e[0]=='d': p=(1+s*c[1]*e[1]*f[c[2]][e[2]])/2
                else:
                    p=F(1,2)
                    if c[0]==e[0]=='l': y[c[2]]=('l',c[1]*s*e[1],e[2]); y[e[2]]=('l',c[1]*s*e[1],c[2])
                    elif c[0]=='l': y[c[2]]=('d',c[1]*s*e[1],e[2])
                    else: y[e[2]]=('d',e[1]*s*c[1],c[2])
                y[i]=('l',s,j); y[j]=('l',s,i)
            if p: out.append((s,p,y))
        return out
    def seq(w,p,q,sw):
        a={}
        for o,u,y in do(w,p):
            for o2,v,y2 in do(y,q): k=((o2,o) if sw else (o,o2),canon(y2)); a[k]=a.get(k,0)+u*v
        return a
    g=0
    for _ in range(N):
        k=rng.randint(4,6); c=list(range(k)); rng.shuffle(c); xs=c[:]; w={}
        for _ in range(rng.randint(1,k//2)): a,b=xs.pop(),xs.pop(); r=rng.choice((1,-1)); w[a]=('l',r,b); w[b]=('l',r,a)
        for a in xs: w[a]=('d',rng.choice((1,-1)),rng.randrange(4))
        rng.shuffle(c); ops=[('c',c.pop(),c.pop()) if rng.random()<.6 else ('s',c.pop(),rng.randrange(4)) for _ in (0,1)]
        g+=seq(w,ops[0],ops[1],0)==seq(w,ops[1],ops[0],1)
    return g==N
f=[[F(int(i==j)) for j in range(4)] for i in range(4)]
for a,b,v in ((0,2,1),(0,3,1),(1,2,1),(1,3,-1)): f[a][b]=f[b][a]=F(v)
ok('5 twin world with S = 4: exchange holds in all patterns, own coding',twin(f,rng,3000))
# ---- 6 S2: spread law
def R(p): u=[int(any(i*i%p==d for i in range(p))) for d in range(p)]; return [[u[(k-s)%p] for k in range(p)] for s in range(p)]
def rank(rows):
    rows=[int(''.join(map(str,r)),2) if len(r) else 0 for r in rows]; k=0
    while rows:
        v=rows.pop()
        if v: k+=1; low=v&-v; rows=[r^v if r&low else r for r in rows]
    return k
M=R(13)
def silent(k,q): return all(rank([[M[s][c] for c in range(13) if c not in K] for s in U])==q for q_ in [q] for K in itertools.combinations(range(13),k) for U in itertools.combinations(range(1,13),q-1) for U in [(0,)+U])
ok('6a ring of 13, one tick, every set of k cells and q places: silent for all k+q = 5, broken for some k+q = 6',all(silent(5-q,q) for q in range(1,6)) and not all(silent(6-q,q) for q in range(1,6)))
# several ticks: k+q = 4 < d = 6 and nothing known, yet not exactly silent (sampled)
nr=np.random.default_rng(1); N=2**16; w=np.array(M[0]); a=[nr.integers(0,2**64,(13,N),dtype=np.uint64) for _ in range(4)]; h,hp,gg,gp=a
h1=hp^np.roll(h,1,0)^np.roll(h,-1,0)^(gg&h); sec=lambda y,s:np.bitwise_xor.reduce(np.array([y[(s+d)%13] for d in range(13) if w[d]]),axis=0)
v=sec(h1,0)^sec(hp,0)^sec(h,1)^sec(h,12); mean=1-2*np.unpackbits(v.view(np.uint8)).mean()
ok('6b BREAK of exactness beyond one tick: 4 uses in 3 ticks, 0 cells held, k+q = 4 < 6: mean sign 1/128',abs(mean-1/128)<.002,round(float(mean),5))
ok('6c both halves of one link in one team: the two rows are equal, so the distance hypothesis fails (least size 2)',rank([M[0],M[0]])==1)
print('all as expected' if not bad else f'{bad} FAILED')
