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
med=med[:4]; e=h; CO=tuple(map(int,os.environ['COL'].split(','))); XW=int(os.environ.get('XW','0'))   # cap = all cells 0<=z<e; below it the column CO follows med (content A) or med2 (content B); above it both follow med
M2=[{z:new() for z in range(pz)}]
for x,y in X:
    for z in range(1,pz):
        if z<pz-z: eq(med[0][x,y,z],med[0][x,y,pz-z])
for z in range(1,pz):
    if z<pz-z: eq(M2[0][z],M2[0][pz-z])
def val2(t,p): return M2[t][p[2]%pz] if p[:2]==CO else val(None,p,t)
def rest2():
    for t in range(K):
        n=dict(M2[-1])
        for z in range(pz):
            p=CO+(z,)
            if (sum(p)+t+o)%2: n[z]=xor(M2[-1][z],F([val2(t,q) for q in nb(p)]))
        M2.append(n)
        for p in med[0]:      # neighbours of the column must move the same way in both
            if p[:2]!=CO and (sum(p)+t+o)%2 and any(q[:2]==CO for q in nb(p)): eq(F([val(None,q,t) for q in nb(p)]),F([val2(t,q) for q in nb(p)]))
    for z in range(pz): eq(M2[K][z],-M2[0][z] if mode=='s' else M2[0][z])
rest2()
if mode=='s': M2[2:]=[{z:-v for z,v in M2[0].items()},{z:-v for z,v in M2[1].items()}]
UP=os.environ.get('UP')   # UP=1: above the cap the column follows a third pattern, common to both
def base(q,p,t):
    if q and p[2]<0: return val2(t,p)
    return val(None,p,t)
V=[]
def valq(q,p,t): return V[q][t][p] if p in V[q][t] else base(q,p,t)
near=[(x,y,z) for x,y in X for z in range(-4,e+4)]
for q in range(2):
    V.append([{p:(new() if 0<=p[2]<e else base(q,p,0)) for p in near}])
    for t in range(K):
        n=dict(V[q][-1]); n.update({p:xor(V[q][t][p],F([(V[q][t][r] if r in V[q][t] else base(q,r,t)) for r in nb(p)])) for p in near if (sum(p)+t+o)%2}); V[q].append(n)
    for p in near: eq(V[q][K][p],-V[q][0][p] if mode=='s' else V[q][0][p])
    if mode=='s': V[q]=V[q][:2]+[{p:-v for p,v in V[q][0].items()},{p:-v for p,v in V[q][1].items()}]
    V[q]=V[q][:4]
sel={}; L=[]
for z0 in range(pz):
    z=new(); sel[z0]=z; w=[]
    for t in range(4):
        a_,b_=med[t][CO+(z0,)],M2[t][z0]; u=new(); add([-u,a_,b_]); add([-u,-a_,-b_]); add([u,-a_,b_]); add([u,a_,-b_]); w.append(u); add([z,-u])
    add(w+[-z]); L.append(z)
from pysat.card import CardEnc,EncType
c=CardEnc.atleast(L,int(os.environ.get('MIN','1')),top_id=nv,encoding=EncType.seqcounter)
for q in c.clauses: add(q)
nv=max(nv,c.nv); nc=0; FAR=int(os.environ.get('FAR','4')); LOW=int(os.environ.get('LOW',FAR+D))
if os.environ.get('FLIPS','1')=='1':
  for q in range(2):
    for z0 in range(-FAR,0):
        p0=CO+(z0,)
        for t0 in range(K):
            if (sum(p0)+t0+o)%2: continue
            if os.environ.get('FEW') and (z0,t0) not in ((-6,0),(-6,1),(-5,0),(-5,1)): continue
            nc+=1; dd={p0:-valq(q,p0,t0%4)}
            for u in range(t0,tc):
                cand=set(dd)
                for p in dd:
                    if (sum(p)+u+o)%2==0: cand.update(r for r in nb(p) if (r[0],r[1]) in inside)
                n={}
                for p in cand:
                    if max(-FAR-p[2]-(LOW-FAR-D),p[2]-e+1,0)>tc-u-1+D: continue
                    old=dd.get(p) or valq(q,p,u%4)
                    v=xor(old,F([dd.get(r) or valq(q,r,u%4) for r in nb(p)])) if (sum(p)+u+o)%2 else old
                    if v!=valq(q,p,(u+1)%4): n[p]=v
                dd=n
            for p in dd:
                a_,b_=dd[p],valq(q,p,tc%4)
                if a_!=b_: g=[] if os.environ.get('FEW') and z0==-6 else [-sel[z0%pz]]; add(g+[-a_,b_]); add(g+[a_,-b_])
name='far%s_'%os.environ.get('LOW','')+'cap_%dx%do%d_p%de%d_c%dD%d%s_col%d%d_%s'%(wx,wy,o,pz,e,tc,D,mode,*CO,os.environ.get('FLIPS','1')); print('  %s flips %d variables %d clauses %d build %.1f'%(name,nc,nv,ncl,time.time()-t00),flush=True)
if seed: random.seed(seed); s.set_phases([random.choice((1,-1))*v for v in range(1,nv+1)])
res=s.solve(); print('%-30s -> %s | %.1fs'%(name,'found' if res else 'impossible',time.time()-t00),flush=True)
if res:
    m=set(v for v in s.get_model() if v>0); tr=lambda v:(v in m) if v>0 else (-v not in m)
    d=dict(wx=wx,wy=wy,o=o,pz=pz,e=e,col=CO,phase=[[list(w),int(tr(v))] for w,v in f.items()],medium=[p for p in med[0] if tr(med[0][p])],col2=[z for z in range(pz) if tr(M2[0][z])],caps=[[p for p in near if 0<=p[2]<e and tr(V[q][0][p])] for q in (0,1)],value=[z for z in sel if tr(sel[z])]); json.dump(d,open(Q+'MAIN/'+name+'.json','w')); print('  ',json.dumps(d))
