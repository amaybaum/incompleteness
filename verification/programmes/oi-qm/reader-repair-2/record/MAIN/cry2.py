"""cry.py box T o sym L1,L2,L3 R K D : crystal surroundings (exact return after T on the torus), contents A (crystal) != B, same surroundings.
one flip within distance K of the store in round 1 -> store right at round ends 2..R, and everything within distance D normal at the end of round R. exchange as in PLAN (region K inside a round).
env: ONEV=1 one value only; NOX=1 no exchange; MAXONES=k"""
import sys,os,subprocess,time,json,random,itertools as I
Q=''; sys.path.insert(0,Q+'py')
from pysat.solvers import Solver
a=tuple(map(int,sys.argv[1].split('x'))); T,o=int(sys.argv[2]),int(sys.argv[3]); G=sys.argv[4]; L=tuple(map(int,sys.argv[5].split(','))); R,K,D=map(int,sys.argv[6:9]); ONEV=os.environ.get('ONEV'); NOX=os.environ.get('NOX') or ONEV
TW=os.environ.get('TW','I'); name='w%s_'%TW+'_'.join([sys.argv[1],str(T),str(o),G,'L'+sys.argv[5].replace(',','-'),'R%dK%dD%d'%(R,K,D)])+('_one' if ONEV else '')+('_nox' if NOX and not ONEV else ''); N=R*T; random.seed(int(os.environ.get('SEED','1'))); t00=time.time()
g=lambda i,j,k,sx,sy,sz:(lambda u:(sx*u[i],sy*u[j],sz*u[k]))
M,C2,F_,C3=g(1,0,2,1,1,1),g(0,1,2,-1,-1,1),g(0,1,2,1,1,-1),g(1,2,0,1,1,1)
gen={'e':[],'M':[M],'F':[F_],'C2':[C2],'MM':[M,C2],'FF':[M,C2,F_],'C3':[C3],'T':[C3,C2],'Td':[C3,C2,M],'S3':[C3,M],'MF':[M,F_],'CF':[C2,F_]}[G]
dist=lambda p:sum(max(0,-x,x-k+1) for x,k in zip(p,a))
DV=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)); nbs=lambda p:[(p[0]+d[0],p[1]+d[1],p[2]+d[2]) for d in DV]
nv=0; ncl=0; sol=Solver(name='cadical195')
def add(c):
    global ncl; ncl+=1; sol.add_clause(c)
def new():
    global nv; nv+=1; return nv
memo={}; mx={}
C5=list(I.combinations(range(6),5)); C2p=[(S,U) for S in I.combinations(range(6),2) for U in I.combinations([i for i in range(6) if i not in S],2)]
def upd(p,xs):
    k=tuple(sorted(xs)); f=memo.get(k)
    if f is None:
        f=memo[k]=new()
        for S in C5: q=[k[i] for i in S]; add(q+[-f]); add([-x for x in q]+[-f])
        for (s,t),(u,v) in C2p: add([-k[s],-k[t],k[u],k[v],f])
    q=abs(p); r=mx.get((q,f))
    if r is None:
        r=mx[q,f]=new()
        for c in ([-r,q,f],[-r,-q,-f],[r,-q,f],[r,q,-f]): add(c)
    return r if p>0 else -r
def eq(x,y):
    if x!=y: add([-x,y]); add([x,-y])
tw={'I':g(0,1,2,-1,-1,-1),'C2':g(0,1,2,-1,-1,1),'Mz':g(1,0,2,1,1,-1)}[TW]
def app(h,p,red):
    z=tuple((y+k-1)//2 for y,k in zip(h(tuple(2*x-(k-1) for x,k in zip(p,a))),a)); return tuple(x%l for x,l in zip(z,L)) if red else z
def closure(p,red):
    S={p}; st=[p]
    while st:
        v=st.pop(); u=tuple(2*x-(k-1) for x,k in zip(v,a))
        for h in gen:
            z=tuple((y+k-1)//2 for y,k in zip(h(u),a)); z=tuple(x%l for x,l in zip(z,L)) if red else z
            if z not in S: S.add(z); st.append(z)
    return S
tor=list(I.product(*map(range,L))); cv={}
for p in tor:
    if p not in cv:
        v=new(); S=closure(p,True); S2=closure(app(tw,p,True),True); assert not S&S2,'twist fixes a cell'
        for z in S: assert (sum(z)-sum(p))%2==0; cv[z]=v
        for z in S2: assert (sum(z)-sum(p))%2==0; cv[z]=-v
m3=lambda p:(p[0]%L[0],p[1]%L[1],p[2]%L[2])
CH=[dict(cv)]
for t in range(T):
    s=CH[-1]; n=dict(s)
    for p in tor:
        if (sum(p)+t+o)%2: n[p]=upd(s[p],[s[m3(q)] for q in nbs(p)])
    CH.append(n)
for p in tor: eq(CH[T][p],CH[0][p])
CH[T]=CH[0]
box=list(I.product(*map(range,a))); near=[p for p in I.product(*[range(-max(T,K,D),k+max(T,K,D)) for k in a])]
bv={}
for p in box:
    if p not in bv:
        v=new()
        for z in closure(p,False): bv[z]=v
av=dict(bv); bv={p:-av[app(tw,p,False)] for p in box}
def ref(q,p,t):
    t%=T
    if dist(p)<=T: return (BH if q else AH)[t][p]
    return CH[t][m3(p)]
def runs(w):
    H=[{p:(w[p] if p in w else CH[0][m3(p)]) for p in near if dist(p)<=T}]
    for t in range(T):
        s=H[-1]; n={}
        gv=lambda p:s[p] if p in s else CH[t][m3(p)]
        for p in s: n[p]=upd(s[p],[gv(q) for q in nbs(p)]) if (sum(p)+t+o)%2 else s[p]
        H.append(n)
    for p in H[0]: eq(H[T][p],H[0][p])
    return H
AH=runs(av); BH=runs(bv)
if not ONEV:
    df=[]
    for p in box: d=new(); add([-d,av[p],bv[p]]); add([-d,-av[p],-bv[p]]); df.append(d)
    add(df)
big=[p for p in near if dist(p)<=max(K,D)]
def follow(q,t,d,clean):
    for u in range(t,N):
        cand=set(d)
        for p in d:
            if (sum(p)+u+o)%2==0: cand.update(nbs(p))
        n={}; lim=N-u-1+(D if clean else 0)
        for p in cand:
            if dist(p)>lim: continue
            old=d.get(p) or ref(q,p,u)
            if (sum(p)+u+o)%2: v=upd(old,[d.get(z) or ref(q,z,u) for z in nbs(p)])
            else: v=old
            if v!=ref(q,p,u+1): n[p]=v
        d=n
        if (u+1)%T==0 and u+1>=2*T:
            for p in list(d):
                if dist(p)==0 or (clean and u+1==N and dist(p)<=D): eq(d[p],ref(q,p,u+1)); del d[p]
done=set()
def case(k):
    if k in done: raise SystemExit('PROGRAM ERROR: case repeated '+k)
    done.add(k); f=k.split(); q,t=int(f[1]),int(f[2])
    if f[0]=='F': p=tuple(map(int,f[3:])); follow(q,t,{p:-ref(q,p,t)},True)
    else:
        r=0 if t%T==0 else K; follow(q,t,{p:ref(1-q,p,t) for p in near if r<dist(p)<=T and ref(1-q,p,t)!=ref(q,p,t)},False)
_s=set(); REP=set()
for p in sorted(big,key=lambda p:(dist(p),p)):
    if dist(p)<=K and p not in _s: REP.add(p); _s|=closure(p,False)
QS=(0,); allf=['F %d %d %d %d %d'%((q,t)+p) for q in QS for t in range(T) for p in sorted(REP) if (sum(p)+t+o)%2==0]
for k in random.sample(allf,min(len(allf),4)): case(k)
if os.environ.get('MAXONES'):
    from pysat.card import CardEnc,EncType
    c=CardEnc.atmost(lits=[cv[p] for p in tor],bound=int(os.environ['MAXONES']),top_id=nv,encoding=EncType.seqcounter) if len(set(cv.values()))==len(tor) else None
    if c is None:
        from pysat.pb import PBEnc
    else:
        for x in c.clauses: add(x)
        nv=max(nv,c.nv)
it=0
while True:
    it+=1
    if not sol.solve(): res='impossible'; break
    m=set(x for x in sol.get_model() if x>0); tr=lambda v:(v in m if v>0 else -v not in m)
    des=[[p for p in box if tr(av[p])],[p for p in box if tr(bv[p])],[p for p in tor if tr(cv[p])]]
    inp=' '.join(map(str,a+(T,o,K)+L+(R,D,int(bool(ONEV)))))+'\n'+'\n'.join(str(len(c))+' '+' '.join(str(v) for p in c for v in p) for c in des)+'\n'
    out=subprocess.run([Q+'MAIN/oracy'],input=inp,capture_output=True,text=True).stdout.split('\n')[:-1]
    if NOX: out=[k for k in out if k[0]!='X'] or ['OK']
    if out!=['OK'] and (not out or out[0][0] in 'UPE'): raise SystemExit('PROGRAM ERROR: simulator disagrees '+str(out[:3]))
    fs=[k for k in out if k[0]=='F' and k[2]=='0' and tuple(map(int,k.split()[3:])) in REP]; xs=[k for k in out if k[0]=='X' and k[2]=='0']
    if out==['OK']: res='found'; break
    if not fs and not xs: raise SystemExit('PROGRAM ERROR: only the other value fails '+str(out[:3]))
    for k in random.sample(fs,min(3,len(fs)))+random.sample(xs,min(1,len(xs))): case(k)
    if it%5==0: print('  %s it %d cases %d broken %d/%d vars %d %.0fs'%(name,it,len(done),len(fs),len(xs),nv,time.time()-t00),flush=True)
print('%-46s -> %s | proposals %d, cases used %d of %d, variables %d, clauses %d, %.1fs'%(name,res,it,len(done),len(allf)+(0 if NOX else 2*T),nv,ncl,time.time()-t00),flush=True)
if res=='found': json.dump(dict(a=a,T=T,o=o,sym=G,CR=L,R=R,K=K,D=D,E=[],A=des[0],B=des[1],CELL=des[2]),open(Q+'MAIN/'+name+'.json','w')); print('   A',des[0],'B',des[1],'ones per unit cell',len(des[2]),'of',len(tor))
