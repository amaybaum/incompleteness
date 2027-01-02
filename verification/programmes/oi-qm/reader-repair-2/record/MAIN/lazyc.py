"""lazy.py box T o sym rep [name] : surroundings E, contents A != B; faults and exchanges are added only when a proposal breaks them. Two rounds.
opts env: START=k  number of starting faults per value; SAVE=1 writes the clauses of an 'impossible' to MAIN/<name>.cnf"""
import sys,os,subprocess,time,json,random,bisect,itertools as I
Q=''; sys.path.insert(0,Q+'py')
from pysat.solvers import Solver
a=tuple(map(int,sys.argv[1].split('x'))); T,o=int(sys.argv[2]),int(sys.argv[3]); G=sys.argv[4]; rep_=int(sys.argv[5]); n=int(os.environ.get("R","2")); N=n*T; name=sys.argv[6] if len(sys.argv)>6 else '_'.join(sys.argv[1:6])+'_R%d'%n+('two' if os.environ.get('TWO','0')!='0' else '')
random.seed(1); t00=time.time()
g=lambda i,j,k,sx,sy,sz:(lambda u:(sx*u[i],sy*u[j],sz*u[k]))
M,C2,F_,C3=g(1,0,2,1,1,1),g(0,1,2,-1,-1,1),g(0,1,2,1,1,-1),g(1,2,0,1,1,1)
gen={'e':[],'M':[M],'F':[F_],'C2':[C2],'MM':[M,C2],'FF':[M,C2,F_],'C3':[C3],'T':[C3,C2],'Td':[C3,C2,M],'Oh':[C3,C2,M,F_],'I':[g(0,1,2,-1,-1,-1)],'F2':[F_,C2],'X':[g(0,1,2,-1,1,1)],'XF':[g(0,1,2,-1,1,1),F_],'XYF':[g(0,1,2,-1,1,1),g(0,1,2,1,-1,1),F_],'S3':[C3,M]}[G]
dist=lambda p:sum(max(0,-x,x-k+1) for x,k in zip(p,a))
ball=sorted((p for p in I.product(*[range(-N,k+N) for k in a]) if dist(p)<=N),key=dist); dd=[dist(p) for p in ball]; ix={p:i for i,p in enumerate(ball)}
cnt=[bisect.bisect_right(dd,r) for r in range(N+1)]; par=[(sum(p)+o)%2 for p in ball]; nb=cnt[0]; box=range(nb); KB=int(os.environ.get('K','0')); FULL=os.environ.get('REST','full')=='full'; big=range(cnt[KB]); name+='_K%d%s'%(KB,'' if FULL else 's')
NB=[[ix[q] for q in ((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1))] if dd[i]<N else None for i,(x,y,z) in enumerate(ball)]
_c={}
def orb(p):
    if p not in _c:
        u=tuple(2*x-(k-1) for x,k in zip(p,a)); S={u}; q=[u]
        while q:
            v=q.pop()
            for h in gen:
                z=h(v)
                if z not in S: S.add(z); q.append(z)
        m=min(S); assert all((sum((v+k-1)//2 for v,k in zip(s,a))-sum(p))%2==0 for s in S),'symmetry mixes the halves'
        for s in S: _c[tuple((v+k-1)//2 for v,k in zip(s,a))]=m
    return _c[p]
nv=0; sol=Solver(name='cadical195'); ncl=0; save=os.environ.get('SAVE'); allc=[]
def add(c):
    global ncl; ncl+=1; sol.add_clause(c)
    if save: allc.append(c)
def new():
    global nv; nv+=1; return nv
ONE=new(); add([ONE]); memo={}; mx={}
C5=list(I.combinations(range(6),5)); C2p=[(S,U) for S in I.combinations(range(6),2) for U in I.combinations([i for i in range(6) if i not in S],2)]
def upd(p,xs):
    k=tuple(sorted(xs)); f=memo.get(k)
    if f is None:
        f=memo[k]=new()
        for S in C5: q=[k[i] for i in S]; add(q+[-f]); add([-x for x in q]+[-f])
        for (s,t),(u,v) in C2p: add([-k[s],-k[t],k[u],k[v],f])
    if p<0: r=mx.get((-p,f)); 
    else: r=mx.get((p,f))
    if r is None:
        q=abs(p); r=mx[q,f]=new()
        for c in ([-r,q,f],[-r,-q,-f],[r,-q,f],[r,q,-f]): add(c)
    return r if p>0 else -r
def tick(st,t):
    up=[(i,upd(st[i],[st[j] for j in NB[i]])) for i in range(cnt[N-1-t]) if (par[i]+t)%2]
    for i,v in up: st[i]=v
def eq(x,y):
    if x!=y: add([-x,y]); add([x,-y])
CR=tuple(map(int,os.environ['CR'].split(','))) if os.environ.get('CR') else None; ov={}; _o={}; name+=('_L%d%d%d'%CR if CR else '')
def corb(p):
    q0=tuple(x%l for x,l in zip(p,CR))
    if q0 not in _o:
        S={q0}; st=[q0]
        while st:
            v=st.pop(); u=tuple(2*x-(k-1) for x,k in zip(v,a))
            for h in gen:
                z=tuple(((y+k-1)//2)%l for y,k,l in zip(h(u),a,CR))
                if z not in S: S.add(z); st.append(z)
        m=min(S)
        for z in S: _o[z]=m
    return _o[q0]
def var(tag,i):
    k=(tag,orb(ball[i])) if tag=='B' or not CR else ('C',corb(ball[i]))
    if k not in ov: ov[k]=new()
    return ov[k]
ONEV=os.environ.get('ONEV'); name+=('_one' if ONEV else '')+('_no'+os.environ['SKIP'] if os.environ.get('SKIP') else ''); E=[None if i<nb else var('E',i) for i in range(cnt[N])]; W=[[var(q,i) for i in box] for q in 'AB']; HI=[]
for w in (W[:1] if ONEV else W):
    st=w+E[nb:]; h=[list(st)]
    for t in range(N):
        tick(st,t); h.append(list(st))
        if (t+1)%T==0:
            for i in box: eq(st[i],w[i])
        if (t+1)%T==0 and t+1<N and rep_:
            for i in range(nb,cnt[N-t-1]): eq(st[i],E[i])
    HI.append(h)
if CR and rep_:   # the whole crystal returns after one round, on the torus
    tor=list(I.product(*map(range,CR))); tv={}
    for p in tor:
        k=('C',corb(p))
        if k not in ov: ov[k]=new()
        tv[p]=ov[k]
    c0=dict(tv)
    for t in range(T):
        up={p:upd(tv[p],[tv[tuple((x+e)%l for x,e,l in zip(p,h,CR))] for h in ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))]) for p in tor if (sum(p)+t+o)%2}
        tv.update(up)
    for p in tor: eq(tv[p],c0[p])
df=[]
for i in box:
    if ball[i]==min(p for p in (ball[j] for j in box) if orb(p)==orb(ball[i])): d=new(); df.append(d); (add([-d,W[0][i]]),add([-d,-W[1][i]])) if not CR else (add([-d,W[0][i],W[1][i]]),add([-d,-W[0][i],-W[1][i]]))

if not ONEV: add(df)
done=set()
def case(k):
    if k in done: raise SystemExit('PROGRAM ERROR: case repeated '+k)
    done.add(k); f=k.split(); q,t=int(f[1]),int(f[2])
    if f[0] in 'FD': z=list(HI[q][t]); i=ix[tuple(map(int,f[3:6]))]; assert (par[i]+t)%2==0; z[i]=-z[i]
    else: c_=nb if t%T==0 else cnt[min(KB,N-t)]; z=HI[q][t][:c_]+HI[1-q][t][c_:]
    first=(t//T+2)*T if f[0] in 'FD' else (((t-1)//T)+2)*T
    if f[0]=='D': t2,i2=int(f[6]),ix[tuple(map(int,f[7:]))]; first2=(t2//T+2)*T
    for u in range(t,N):
        if f[0]=='D' and u==t2: z[i2]=-z[i2]
        tick(z,u)
        if (u+1)%T==0 and u+1>=first and not(f[0]=='D' and t2<u+1<first2):
            for j in (big if FULL else box):
                if dd[j]<=N-u-1: eq(z[j],HI[q][u+1][j])
allf=['F %d %d %d %d %d'%((q,t)+ball[i]) for q in((0,) if ONEV else (0,1)) for t in range(N-T) for i in big if (par[i]+t)%2==0]
_s=set(); REP=set()
for i in big:
    if orb(ball[i]) not in _s: _s.add(orb(ball[i])); REP.add(i)
allf=[k for k in allf if ix[tuple(map(int,k.split()[3:6]))] in REP]
for k in [] if 'F' in os.environ.get('SKIP','') else random.sample(allf,min(len(allf),int(os.environ.get('START','4')))): case(k)
it=0; tb=time.time()-t00; res=None; add_n=int(os.environ.get('ADD','4'))
while True:
    it+=1
    if not sol.solve(): res='impossible'; break
    m=set(x for x in sol.get_model() if x>0)
    cells=lambda L:[ball[i] for i,v in L if (v in m if v>0 else -v not in m)]
    d=[cells([(i,E[i]) for i in range(nb,cnt[N])]),cells(list(enumerate(W[0]))),cells(list(enumerate(W[1])))]
    inp=' '.join(map(str,a+(T,o,rep_,n,int(os.environ.get('TWO','0')),KB,int(FULL))))+'\n'+'\n'.join(str(len(c))+' '+' '.join(str(v) for p in c for v in p) for c in d)+'\n'
    out=subprocess.run([Q+'MAIN/oraclek'],input=inp,capture_output=True,text=True).stdout.split('\n')[:-1]
    if ONEV: out=[k for k in out if k[0] in 'FDU' and k.split()[1]=='0' or k[0]=='P' and k.split()[1]=='0'] or ['OK']
    SK=os.environ.get('SKIP','')
    if SK: out=[k for k in out if k[0] not in SK] or ['OK']
    if out==['OK']: res='found'; break
    if not out or out[0][0] in 'UP': raise SystemExit('PROGRAM ERROR: simulator disagrees '+str(out[:3]))
    fs=[k for k in out if k[0]=='F' and ix[tuple(map(int,k.split()[3:6]))] in REP] or [k for k in out if k[0]=='D']; xs=[k for k in out if k[0]=='X']
    for k in random.sample(fs,min(add_n,len(fs)))+random.sample(xs,min(1,len(xs))): case(k)
    if it%10==0: print('  %s it %d cases %d broken %d vars %d %.0fs'%(name,it,len(done),len(out),nv,time.time()-t00),flush=True)
print('%-22s -> %s | proposals %d, cases used %d of %d, variables %d, clauses %d, %.1fs'%(name,res,it,len(done),len(allf)+2*(N-T),nv,ncl,time.time()-t00),flush=True)
if res=='found': json.dump(dict(CELL=[p for p in I.product(*map(range,CR)) if (lambda v:(v in m if v>0 else -v not in m))(ov[('C',corb(p))])] if CR and rep_ else None,CR=CR,K=KB,full=FULL,R=n,a=a,T=T,o=o,sym=G,rep=rep_,E=d[0],A=d[1],B=d[2]),open(Q+'MAIN/'+name+'.json','w')); print('   A',d[1],'B',d[2],'surrounding ones',len(d[0]))
elif save: open(Q+'MAIN/'+name+'.cnf','w').write('p cnf %d %d\n'%(nv,len(allc))+''.join(' '.join(map(str,c))+' 0\n' for c in allc))
