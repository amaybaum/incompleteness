"""loc.py design.json sx,sy,sz r R D sym box mode secs : inside the known crystal (shifted), two local patterns (cells within distance r of the box) that both return exactly after T;
they differ on the box; every single flip of a box cell in round 1 -> box right at round ends 2..R and everything within distance D normal at the end of round R.
mode A: value A is the crystal itself; mode 2: both patterns are free. Exchange (point 3) is not asked here, it is tested afterwards."""
import sys,json,time,itertools as I
sys.path.insert(0,'py'); from pysat.solvers import Solver
fn,sh,r,R,D,G,bx,mode=sys.argv[1:9]; d=json.load(open(fn)); sh=tuple(map(int,sh.split(','))); r,R,D=int(r),int(R),int(D); a=tuple(map(int,bx.split('x'))); T,L=d['T'],d['CR']; o=d['o']+sum(sh); C={tuple((x-s)%l for x,s,l in zip(p,sh,L)) for p in map(tuple,d['CELL'])}; t00=time.time()
g=lambda i,j,k,sx,sy,sz:(lambda u:(sx*u[i],sy*u[j],sz*u[k]))
M,C2,F_,C3=g(1,0,2,1,1,1),g(0,1,2,-1,-1,1),g(0,1,2,1,1,-1),g(1,2,0,1,1,1)
gen={'e':[],'M':[M],'F':[F_],'C2':[C2],'MM':[M,C2],'FF':[M,C2,F_],'CF':[C2,F_],'T':[C3,C2],'C3':[C3]}[G]
dist=lambda p:sum(max(0,-x,x-k+1) for x,k in zip(p,a)); m3=lambda p:tuple(x%l for x,l in zip(p,L))
nb=lambda p:[(p[0]+1,p[1],p[2]),(p[0]-1,p[1],p[2]),(p[0],p[1]+1,p[2]),(p[0],p[1]-1,p[2]),(p[0],p[1],p[2]+1),(p[0],p[1],p[2]-1)]
tor={p:p in C for p in I.product(*map(range,L))}; CR=[tor]
for t in range(T): CR.append({p:(v^(2<=sum(CR[-1][m3(q)] for q in nb(p))<=4) if (sum(p)+t+o)%2 else v) for p,v in CR[-1].items()})
assert CR[T]==CR[0],'crystal does not return'
s=Solver(name='cadical195'); nv=0; ncl=0
def add(c):
    global ncl; ncl+=1; s.add_clause(c)
def new():
    global nv; nv+=1; return nv
ONE=new(); add([ONE]); memo={}; mx={}
C5=list(I.combinations(range(6),5)); C2p=[(S,U) for S in I.combinations(range(6),2) for U in I.combinations([i for i in range(6) if i not in S],2)]
def F(xs):
    ones=sum(x==ONE for x in xs); fr=sum(abs(x)!=ONE for x in xs)
    if ones>=5 or ones+fr<2: return -ONE
    if ones>=2 and ones+fr<=4: return ONE
    k=tuple(sorted(xs))
    if k not in memo:
        f=memo[k]=new()
        for S in C5: q=[k[i] for i in S]; add(q+[-f]); add([-x for x in q]+[-f])
        for (i,j),(u,w) in C2p: add([-k[i],-k[j],k[u],k[w],f])
    return memo[k]
def xor(p,f):
    if abs(f)==ONE: return -p if f==ONE else p
    if abs(p)==ONE: return -f if p==ONE else f
    if abs(p)==abs(f): return -ONE if p==f else ONE
    sg=(p<0)^(f<0); k=(min(abs(p),abs(f)),max(abs(p),abs(f)))
    if k not in mx:
        x=mx[k]=new(); p,f=k
        for c in ([-x,p,f],[-x,-p,-f],[x,-p,f],[x,p,-f]): add(c)
    return -mx[k] if sg else mx[k]
def eq(A,B):
    if A!=B: add([-A,B]); add([A,-B])
def closure(p):
    S={p}; st=[p]
    while st:
        v=st.pop(); u=tuple(2*x-(k-1) for x,k in zip(v,a))
        for h in gen:
            z=tuple((y+k-1)//2 for y,k in zip(h(u),a))
            if z not in S: S.add(z); st.append(z)
    return S
cells=[p for p in I.product(*[range(-r-T,k+r+T) for k in a]) if dist(p)<=r+T]; box=list(I.product(*map(range,a)))
assert all(tor[m3(p)]==tor[m3(q)] and (sum(p)-sum(q))%2==0 for p in cells for q in closure(p)),'crystal lacks this symmetry here'
def pattern(fixed):
    x={}
    for p in cells:
        if p in x: continue
        v=(ONE if tor[m3(p)] else -ONE) if fixed or dist(p)>r else new()
        for q in closure(p): x[q]=v
    H=[x]
    for t in range(T):
        h=H[-1]; gv=lambda q:h[q] if q in h else (ONE if CR[t][m3(q)] else -ONE)
        H.append({p:xor(h[p],F([gv(q) for q in nb(p)])) if (sum(p)+t+o)%2 else h[p] for p in cells})
    for p in cells: eq(H[T][p],H[0][p])
    return H
V=[pattern(mode=='A'),pattern(False)]
df=[]
for p in box: z=new(); add([-z,V[0][0][p],V[1][0][p]]); add([-z,-V[0][0][p],-V[1][0][p]]); df.append(z)
add(df)
def ref(H,p,t):
    t%=T; return H[t][p] if p in H[t] else (ONE if CR[t][m3(p)] else -ONE)
nc=0
for H in V:
    seen=set()
    for p0 in box:
        if p0 in seen: continue
        seen|=closure(p0)
        for t0 in range(T):
            if (sum(p0)+t0+o)%2: continue
            nc+=1; dd={p0:-ref(H,p0,t0)}
            for u in range(t0,R*T):
                cand=set(dd)
                for p in dd:
                    if (sum(p)+u+o)%2==0: cand.update(nb(p))
                n={}
                for p in cand:
                    if dist(p)>R*T-u-1+D: continue
                    old=dd.get(p) or ref(H,p,u)
                    v=xor(old,F([dd.get(q) or ref(H,q,u) for q in nb(p)])) if (sum(p)+u+o)%2 else old
                    if v!=ref(H,p,u+1): n[p]=v
                dd=n
                if (u+1)%T==0 and u+1>=2*T:
                    for p in list(dd):
                        if dist(p)==0 or (u+1==R*T and dist(p)<=D): eq(dd[p],ref(H,p,u+1)); del dd[p]
name='loc_%s_s%s_r%dR%dD%d_%s_%s'%(bx,'%d-%d-%d'%sh,r,R,D,G,mode); tb=time.time()-t00; res=s.solve(); print('%-44s -> %s | flips %d, variables %d, clauses %d, build %.1fs, total %.1fs'%(name,'found' if res else 'impossible',nc,nv,ncl,tb,time.time()-t00),flush=True)
if res:
    m=set(v for v in s.get_model() if v>0); tr=lambda v:(v in m) if v>0 else (-v not in m)
    vals=[[p for p in cells if tr(H[0][p])!=tor[m3(p)]] for H in V]; print('   store A',[p for p in box if tr(V[0][0][p])],'B',[p for p in box if tr(V[1][0][p])],'changed cells',list(map(len,vals)))
    with open('MAIN/'+name+'.val','w') as f:
        f.write('%d %d %d %d %d %d %d %d\n'%(*a,T,o%2,*L)); f.write(str(len(C))+' '+' '.join(str(v) for p in sorted(C) for v in p)+'\n2\n')
        for v in vals: f.write(str(len(v))+' '+' '.join(str(x) for p in v for x in p)+'\n')
