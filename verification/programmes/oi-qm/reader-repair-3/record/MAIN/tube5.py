"""tube.py wx wy o pz h tc D nval mode [seed]: inside of a tube (cross-section wx x wy, unlimited along z) whose side walls are layered columns (always known digits, phase f of each wall column chosen by the solver so that the walls can be built).
Medium inside: period pz along z, returns after 4 ticks (mode s: inverted after 2 ticks). Store: all inside cells with 0 <= z < h. nval contents, equal outside the store at tick 0, each returning like the medium.
env SYM=4 (four-fold turn and mirrors of a square tube), 4z (also top-bottom mirror about the store's middle); env SUB=x0,y0,sx,sy: the store uses only this part of the cross-section; EXT=e: outside the store the contents may differ (from each other and the medium) in all inside cells with -e <= z < h+e; content A is always free.
Every single flip of a store cell, every tick of a round: everything inside with -D <= z < h+D normal at tick tc."""
import os,sys,json,time,random,itertools as I
Q=''; sys.path.insert(0,Q+'py')
from pysat.solvers import Solver
wx,wy,o,pz,h,tc,D,nval=map(int,sys.argv[1:9]); mode=sys.argv[9]; seed=int(sys.argv[10]) if len(sys.argv)>10 else 0; t00=time.time(); random.seed(seed); FL=int(os.environ.get('FL',nval))  # flips asked only for the first FL contents
s=Solver(name='cadical195'); nv=0; ncl=0
def add(c):
    global ncl; ncl+=1; s.add_clause(c)
def new():
    global nv; nv+=1; return nv
memo={}; mx={}
C5=list(I.combinations(range(6),5)); C2p=[(S,U) for S in I.combinations(range(6),2) for U in I.combinations([i for i in range(6) if i not in S],2)]
def F(xs):
    k=tuple(sorted(xs))
    if k not in memo:
        f=memo[k]=new()
        for S in C5: q=[k[i] for i in S]; add(q+[-f]); add([-x for x in q]+[-f])
        for (i,j),(u,w) in C2p: add([-k[i],-k[j],k[u],k[w],f])
    return memo[k]
def xor(p,f):
    sg=(p<0)^(f<0); p,f=abs(p),abs(f)
    if (p,f) not in mx:
        x=mx[p,f]=new()
        for c in ([-x,p,f],[-x,-p,-f],[x,-p,f],[x,p,-f]): add(c)
    return -mx[p,f] if sg else mx[p,f]
def eq(A,B):
    if A!=B: add([-A,B]); add([A,-B])
X=list(I.product(range(wx),range(wy))); inside=set(X)
# wall columns: the four edges in pinwheel order, first one of each edge can pair round its own corner, the others need an equal neighbour on the edge
edges=[[(wx,y) for y in range(wy)],[(x,wy) for x in reversed(range(wx))],[(-1,y) for y in reversed(range(wy))],[(x,-1) for x in range(wx)]]; f={}
for e in edges:
    for w in e: f[w]=new()
    for i in range(1,len(e)):
        nbr=[e[j] for j in (i-1,i+1) if 0<=j<len(e)]; eqs=[]
        for n_ in nbr: z=new(); a_,b_=f[e[i]],f[n_]; add([-z,-a_,b_]); add([-z,a_,-b_]); eqs.append(z)
        add(eqs)
def wall(x,y,z,t):
    fl=sum((x+y+z+u+o)%2 for u in range(t%4)); return f[x,y] if (z+fl)%2==0 else -f[x,y]
nb=lambda p:[(p[0]+1,p[1],p[2]),(p[0]-1,p[1],p[2]),(p[0],p[1]+1,p[2]),(p[0],p[1]-1,p[2]),(p[0],p[1],p[2]+1),(p[0],p[1],p[2]-1)]
SY=os.environ.get('SYM','')
def can(p):
    x,y,z=p
    if '4' in SY: u,v=2*x-wx+1,2*y-wy+1; u,v=sorted((abs(u),abs(v))); x,y=(u+wx-1)//2,(v+wy-1)//2
    if 'z' in SY: z=max(z,h-1-z)
    return x,y,z
def canm(p):
    x,y,z=can(p); z%=pz; return (x,y,min(z,(h-1-z)%pz) if 'z' in SY else z)
if SY:
    assert wx==wy and wx%2 and ('z' not in SY or h%2)
    for w in f.values(): eq(w,f[(wx,0)])
_m={}; med=[{}]
for x,y in X:
    for z in range(pz):
        k=canm((x,y,z))
        if k not in _m: _m[k]=new()
        med[0][x,y,z]=_m[k]
def val(H,p,t):
    if (p[0],p[1]) not in inside: return wall(*p,t)
    if H and p in H[t]: return H[t][p]
    return med[t][p[0],p[1],p[2]%pz]
def upd(H,p,t,old): return xor(old,F([val(H,q,t) for q in nb(p)]))
K=2 if mode=='s' else 4
for t in range(K): n=dict(med[-1]); n.update({p:upd(None,p,t,med[-1][p]) for p in med[-1] if (sum(p)+t+o)%2}); med.append(n)
for p in med[0]: eq(med[K][p],-med[0][p] if mode=='s' else med[0][p])
if mode=='s': med=[med[0],med[1],{p:-v for p,v in med[0].items()},{p:-v for p,v in med[1].items()}]
med=med[:4]; SB=tuple(map(int,os.environ.get('SUB','0,0,%d,%d'%(wx,wy)).split(','))); EX=int(os.environ.get('EXT','0')); store=[(x,y,z) for x,y in X for z in range(h) if SB[0]<=x<SB[0]+SB[2] and SB[1]<=y<SB[1]+SB[3]]; near=[(x,y,z) for x,y in X for z in range(-5-EX,h+5+EX)]; free=set(store) if not EX else {p for p in near if -EX<=p[2]<h+EX}; V=[]; cs=[]
for q in range(nval):
    _c={}; H=[{}]
    for p in near:
        if p in free:
            if can(p) not in _c: _c[can(p)]=new()
            H[0][p]=_c[can(p)]
        else: H[0][p]=med[0][p[0],p[1],p[2]%pz]
    for t in range(K): n=dict(H[-1]); n.update({p:upd(H,p,t,H[-1][p]) for p in near if (sum(p)+t+o)%2}); H.append(n)
    for p in near: eq(H[K][p],-H[0][p] if mode=='s' else H[0][p])
    if mode=='s': H=[H[0],H[1],{p:-v for p,v in H[0].items()},{p:-v for p,v in H[1].items()}]
    V.append(H[:4]); cs.append(H[0])
for q in range(1,nval):
    df=[]
    for p in store: z=new(); add([-z,cs[0][p],cs[q][p]]); add([-z,-cs[0][p],-cs[q][p]]); df.append(z)
    add(df)
AL=int(os.environ.get('ALL','0'))   # ALL=k: every cell on which contents 0 and 1 differ at some tick must send its damage away; at least k such cells. ALL=-k: at least k such cells that are protected, others free
sel={}
if AL:
    A,B=V[0],V[1]; L=[]
    for p in sorted(free):
        z=new(); sel[p]=z; w=[]
        for t in range(K):
            a,b=A[t][p],B[t][p]
            if a==b: continue
            u=new(); add([-u,a,b]); add([-u,-a,-b]); add([u,-a,b]); add([u,a,-b]); w.append(u)
        if AL>0:
            for u in w: add([z,-u])
        add(w+[-z]); L.append(z)
    from pysat.card import CardEnc,EncType
    c=CardEnc.atleast(L,abs(AL),top_id=nv,encoding=EncType.seqcounter)
    for q in c.clauses: add(q)
    nv=max(nv,c.nv); store=sorted(free) if AL>0 or 'SUB' not in os.environ else [p for p in sorted(free)]
MD=int(os.environ.get('MAXD','0'))
if MD:   # at most MD cells differ at some tick
    from pysat.card import CardEnc,EncType
    L=[]
    for p in sorted(free):
        z=new(); L.append(z)
        for t in range(K):
            a,b=V[0][t][p],V[1][t][p]
            if a!=b: add([z,a,-b]); add([z,-a,b])
    c=CardEnc.atmost(L,MD,top_id=nv,encoding=EncType.seqcounter)
    for q in c.clauses: add(q)
    nv=max(nv,c.nv)
if os.environ.get('DIFF'):   # every store cell differs between contents 0 and 1 at some tick
    for p in store:
        w=[]
        for t in range(K):
            a,b=V[0][t][p],V[1][t][p]
            if a!=b: u=new(); add([-u,a,b]); add([-u,-a,-b]); w.append(u)
        add(w)
T2=int(os.environ.get('TC2','0')); stset=set(store)   # TC2: at this tick every store cell must already be right
nc=0; dz=lambda p:max(0,-p[2],p[2]-h+1)
for H in V[:FL]:
    for p0 in store:
        if can(p0)!=p0: continue
        for t0 in range(K):
            if (sum(p0)+t0+o)%2: continue
            nc+=1; dd={p0:-val(H,p0,t0%4)}
            for u in range(t0,tc):
                cand=set(dd)
                for p in dd:
                    if (sum(p)+u+o)%2==0: cand.update(q for q in nb(p) if (q[0],q[1]) in inside)
                n={}
                for p in cand:
                    if dz(p)>tc-u-1+D: continue
                    old=dd.get(p) or val(H,p,u%4)
                    v=xor(old,F([dd.get(q) or val(H,q,u%4) for q in nb(p)])) if (sum(p)+u+o)%2 else old
                    if v!=val(H,p,(u+1)%4): n[p]=v
                dd=n
                if u+1==T2:
                    for p in dd:
                        if p in stset: eq(dd[p],val(H,p,u%4+1 if u%4<3 else 0))
            for p in dd:
                a,b=dd[p],val(H,p,tc%4)
                if a!=b:
                    if sel: add([-sel[p0],-a,b]); add([-sel[p0],a,-b])
                    else: eq(a,b)
name=('S'+SY+'_' if SY else '')+'t_%dx%do%d_p%dh%d_c%dD%d_v%d%s'%(wx,wy,o,pz,h,tc,D,nval,mode)+('_s%d%d%d%d'%SB if 'SUB' in os.environ else '')+('_e%d'%EX if EX else '')+('_f%d'%FL if FL<nval else '')+('_all%d'%AL if AL else '')+('_m%d'%MD if MD else '')+('_t%d'%T2 if T2 else '')+('_diff' if os.environ.get('DIFF') else ''); print('  %s flips %d variables %d clauses %d build %.1f'%(name,nc,nv,ncl,time.time()-t00),flush=True)
if seed: s.set_phases([random.choice((1,-1))*v for v in range(1,nv+1)])
res=s.solve(); print('%-30s -> %s | %.1fs'%(name,'found' if res else 'impossible',time.time()-t00),flush=True)
if res:
    m=set(v for v in s.get_model() if v>0); tr=lambda v:(v in m) if v>0 else (-v not in m)
    d=dict(wx=wx,wy=wy,o=o,pz=pz,h=h,phase=[[list(w),int(tr(v))] for w,v in f.items()],medium=[p for p in med[0] if tr(med[0][p])],contents=[[p for p in sorted(free) if tr(c[p])] for c in cs],store=[p for p in store if not sel or tr(sel[p])],h_ext=EX); json.dump(d,open(Q+'MAIN/'+name+'.json','w'))
    print('   walls',''.join(str(int(tr(v))) for v in f.values()),'medium',d['medium'],'contents',d['contents'])
