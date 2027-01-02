"""med.py box T o sym L1,L2,L3 tc D nval [seed]: search a medium (periodic, returns exactly after T ticks) and nval contents of the box (rest of the state equal at tick 0),
each returning exactly; every single flip of a box cell, any tick of a round of max(T,2) ticks, any content: everything within distance D normal again at tick tc of the flip's clock (tc counted from tick 0), box right at ticks 8,12,..<tc.
All flips are asked at once. env TW=s: medium and each content are inverted after 2 ticks (T=4); TW=x: medium is inverted after 2 ticks and B(t) = inverse of A(t+2). Prints and stores the design as JSON for leave.py."""
import sys,os,json,time,random,itertools as I
Q=''; sys.path.insert(0,Q+'py')
from pysat.solvers import Solver
bx,T,o,G,L,tc,D,nval=sys.argv[1:9]; a=tuple(map(int,bx.split('x'))); L=tuple(map(int,L.split(','))); T,o,tc,D,nval=int(T),int(o),int(tc),int(D),int(nval); seed=int(sys.argv[9]) if len(sys.argv)>9 else 0; TW=os.environ.get('TW','s'); assert T==4; P=2 if TW=='s' else 4; t00=time.time(); random.seed(seed)
g=lambda i,j,k,sx,sy,sz:(lambda u:(sx*u[i],sy*u[j],sz*u[k]))
M,C2,F_,C3=g(1,0,2,1,1,1),g(0,1,2,-1,-1,1),g(0,1,2,1,1,-1),g(1,2,0,1,1,1); C2x=g(0,1,2,1,-1,-1); MX=g(0,1,2,-1,1,1); MY=g(0,1,2,1,-1,1); INV=g(0,1,2,-1,-1,-1)
gen={'e':[],'M':[M],'F':[F_],'C2':[C2],'C2x':[C2x],'MM':[M,C2],'FF':[M,C2,F_],'CF':[C2,F_],'T':[C3,C2],'C3':[C3],'X':[MX],'Y':[MY],'YF':[MY,F_],'XYF':[MX,MY,F_],'I':[INV],'D2':[C2,C2x]}[G]
dist=lambda p:sum(max(0,-x,x-k+1) for x,k in zip(p,a)); m3=lambda p:tuple(x%l for x,l in zip(p,L))
nb=lambda p:[(p[0]+1,p[1],p[2]),(p[0]-1,p[1],p[2]),(p[0],p[1]+1,p[2]),(p[0],p[1]-1,p[2]),(p[0],p[1],p[2]+1),(p[0],p[1],p[2]-1)]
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
    sg=(p<0)^(f<0); p,f=abs(p),abs(f); k=(p,f)
    if k not in mx:
        x=mx[k]=new()
        for c in ([-x,p,f],[-x,-p,-f],[x,-p,f],[x,p,-f]): add(c)
    return -mx[k] if sg else mx[k]
def eq(A,B):
    if A!=B: add([-A,B]); add([A,-B])
def closure(p,red):
    S={p}; st=[p]
    while st:
        v=st.pop(); u=tuple(2*x-(k-1) for x,k in zip(v,a))
        for h in gen:
            z=tuple((y+k-1)//2 for y,k in zip(h(u),a)); z=m3(z) if red else z
            if z not in S: S.add(z); st.append(z)
    return S
tor=list(I.product(*map(range,L))); cv={}
for p in tor:
    if p not in cv:
        v=new()
        for z in closure(p,True): assert (sum(z)-sum(p))%2==0,'parity'; cv[z]=v
CH=[cv]
def ret(H,cells,nbv):   # advance T ticks and demand exact return
    for t in range(T):
        h=H[-1]; n=dict(h)
        for p in cells:
            if (sum(p)+t+o)%2:
                f=F([nbv(h,t,q) for q in nb(p)])
                if T==1: add([-f])          # at rest: no cell ever flips
                else: n[p]=xor(h[p],f)
        H.append(n)
T=2; ret(CH,tor,lambda h,t,q:h[m3(q)])
for p in tor: eq(CH[2][p],-CH[0][p])
CH=[CH[0],CH[1],{p:-v for p,v in CH[0].items()},{p:-v for p,v in CH[1].items()}]; T=4
box=list(I.product(*map(range,a))); V=[None]
def ref(H,p,t):
    t%=T
    return H[t][p] if H and p in H[t] else CH[t][m3(p)]
def content():
    b={}
    for p in box:
        if p not in b:
            v=new()
            for z in closure(p,False): b[z]=v
    return b
def run(b,k,near):
    global T
    H=[{p:b.get(p) or cv[m3(p)] for p in near}]; T0=T; T=k; ret(H,near,lambda h,t,q:h[q] if q in h else CH[t][m3(q)]); T=T0; return H
near=[p for p in I.product(*[range(-6,k+6) for k in a]) if dist(p)<=5]; bs=set(box); V=[]
def differ(a_,b_):
    df=[]
    for p in box: z=new(); add([-z,a_[p],b_[p]]); add([-z,-a_[p],-b_[p]]); df.append(z)
    add(df)
if TW=='s':
    cs=[]
    for q in range(nval):
        b=content() if q or nval>1 else {p:cv[m3(p)] for p in box}; H=run(b,2,near)
        for p in near: eq(H[2][p],-H[0][p])
        V.append([H[0],H[1],{p:-v for p,v in H[0].items()},{p:-v for p,v in H[1].items()}]); cs.append(b)
    if nval>1: differ(*cs)
    AA,BB=cs[0],cs[-1]
else:
    b=content(); H=run(b,4,near)
    for p in near:
        eq(H[4][p],H[0][p])
        if p not in bs: eq(H[2][p],CH[2][m3(p)])
    AA=b; BB={p:-H[2][p] for p in box}; differ(AA,BB); V=[H[:4]]
nc=0
for H in V:
    seen=set()
    for p0 in box:
        if p0 in seen: continue
        seen|=closure(p0,False)
        for t0 in range(P):
            if (sum(p0)+t0+o)%2: continue
            nc+=1; dd={p0:-ref(H,p0,t0)}
            for u in range(t0,tc):
                cand=set(dd)
                for p in dd:
                    if (sum(p)+u+o)%2==0: cand.update(nb(p))
                n={}
                for p in cand:
                    if dist(p)>tc-u-1+D: continue
                    old=dd.get(p) or ref(H,p,u)
                    v=xor(old,F([dd.get(q) or ref(H,q,u) for q in nb(p)])) if (sum(p)+u+o)%2 else old
                    if v!=ref(H,p,u+1): n[p]=v
                dd=n
                if u+1==tc or ((u+1)%4==0 and u+1>=8):
                    for p in list(dd):
                        if dist(p)==0 or u+1==tc: eq(dd[p],ref(H,p,u+1)); del dd[p]
name=TW+'_%s_T%do%d_%s_L%d-%d-%d_c%dD%d_v%d'%(bx,T,o,G,*L,tc,D,nval); tb=time.time()-t00
if seed: s.set_phases([v if random.random()<.5 else -v for v in set(cv.values())])
print('  %s flips %d variables %d clauses %d build %.1f'%(name,nc,nv,ncl,tb),flush=True)
res=s.solve(); print('%-44s -> %s | %.1fs'%(name,'found' if res else 'impossible',time.time()-t00),flush=True)
if res:
    m=set(v for v in s.get_model() if v>0); tr=lambda v:(v in m) if v>0 else (-v not in m)
    A=[p for p in box if tr(AA[p])]; B=[p for p in box if tr(BB[p])]; C=[p for p in tor if tr(cv[p])]
    json.dump(dict(a=a,T=T,o=o,CR=L,CELL=C,A=A,B=B),open(Q+'MAIN/'+name+'.json','w')); print('   A',A,'B',B,'ones',len(C),'of',len(tor))
