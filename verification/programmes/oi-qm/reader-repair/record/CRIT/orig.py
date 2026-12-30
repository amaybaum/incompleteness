"""n rounds of T ticks. One incoming pattern for everything (independent of word and fault). Inner = cube. Intact: inner = word after every round.
Fault: any inner cell of this half of space-time, at any tick of the listed range; inner = word at every round end that is at least `slack` ticks after the fault.
args: cube T n faultticks(lo-hi) slack seconds [fixedwords 0/1]"""
import sys,itertools as I,subprocess,time,json,os
a=tuple(int(x) for x in sys.argv[1].split('x')); T,n=int(sys.argv[2]),int(sys.argv[3]); lo,hi=map(int,sys.argv[4].split('-')); slack=int(sys.argv[5]); lim=int(sys.argv[6]); opt=sys.argv[7] if len(sys.argv)>7 else ''
N=T*n; t00=time.time()
dist=lambda p:sum(max(0,-x,x-k+1) for x,k in zip(p,a))
ball=sorted((p for p in I.product(*[range(-N,k+N) for k in a]) if dist(p)<=N),key=dist); dd=[dist(p) for p in ball]; ix={p:i for i,p in enumerate(ball)}
import bisect
cnt=[bisect.bisect_right(dd,r) for r in range(N+1)]; par=[sum(p)%2 for p in ball]
NB=[[ix[q] for q in ((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1))] if dd[i]<N else None for i,(x,y,z) in enumerate(ball)]
nv=0; cl=[]
def new():
    global nv; nv+=1; return nv
memo={}; mx={}
C5=list(I.combinations(range(6),5)); C2=[(S,U) for S in I.combinations(range(6),2) for U in I.combinations([i for i in range(6) if i not in S],2)]
def upd(p,xs):
    k=tuple(sorted(xs)); f=memo.get(k)
    if f is None:
        f=memo[k]=new()
        for S in C5: q=[k[i] for i in S]; cl.append(q+[-f]); cl.append([-x for x in q]+[-f])
        for (s,t),(u,v) in C2: cl.append([-k[s],-k[t],k[u],k[v],f])
    o=mx.get((p,f))
    if o is None: o=mx[p,f]=new(); cl.extend([[-o,p,f],[-o,-p,-f],[o,-p,f],[o,p,-f]])
    return o
inner=range(cnt[0])
G=opt.split(':')[1] if ':' in opt else 'e'
sg=lambda i,j,k,sx,sy,sz:(lambda u:(sx*u[i],sy*u[j],sz*u[k]))
gen={'e':[],'C3':[sg(1,2,0,1,1,1)],'S3':[sg(1,2,0,1,1,1),sg(1,0,2,1,1,1)],'V4':[sg(0,1,2,-1,-1,1),sg(0,1,2,1,-1,-1)],'T':[sg(1,2,0,1,1,1),sg(0,1,2,-1,-1,1)],
 'C2':[sg(0,1,2,-1,-1,1)],'Td':[sg(1,2,0,1,1,1),sg(1,0,2,1,1,1),sg(0,1,2,-1,-1,1)],'M':[sg(1,0,2,1,1,1)],'I':[sg(0,1,2,-1,-1,-1)],'MM':[sg(1,0,2,1,1,1),sg(0,1,2,-1,-1,1)],'F':[sg(0,1,2,1,1,-1)],'FF':[sg(0,1,2,1,1,-1),sg(1,0,2,1,1,1),sg(0,1,2,-1,-1,1)]}[G]
def rep(p):
    u=tuple(2*x-(k-1) for x,k in zip(p,a)); S={u}; q=[u]
    while q:
        v=q.pop()
        for g in gen:
            z=g(v)
            if z not in S: S.add(z); q.append(z)
    return min(S)
_c={}
_r=rep
def rep(p):
    if p not in _c: _c[p]=_r(p)
    return _c[p]
orb={}
def ov(tag,i):
    k=(tag,rep(ball[i]))
    if k not in orb: orb[k]=new()
    return orb[k]
common=[ov('c',i) for i in range(cnt[N])]
W=[[ov('w%d'%q,i) for i in inner] for q in range(2)]
first=[i for i in inner if rep(ball[i]) not in {rep(ball[j]) for j in range(i)}]
def tick(st,t):
    up=[(i,upd(st[i],[st[j] for j in NB[i]])) for i in range(cnt[N-1-t]) if (par[i]+t)%2]
    for i,o in up: st[i]=o
def eq(x,y):
    if x!=y: cl.extend([[-x,y],[x,-y]])
cases=0; HI=[]; fl=opt.split(':')[0]; kb=int(opt.split(':')[2]) if opt.count(':')>1 else 0; box=range(cnt[kb]); bf=[]; _s=set()
for i in box:
    if rep(ball[i]) not in _s: _s.add(rep(ball[i])); bf.append(i)
for w in W:
    st=list(common); st[:cnt[0]]=w; hist=[list(st)]
    for t in range(N):
        tick(st,t); hist.append(list(st))
        if (t+1)%T==0:
            for i in inner: eq(st[i],w[i])
            if 'p' in fl:
                for i in range(cnt[0],cnt[N-t-1]): eq(st[i],common[i])
    HI.append(hist); cases+=1
    for t0 in range(lo,hi+1):
        for i in bf:   # at time t0 the value "now" and "before" both count: every inner cell holds one of them
            if t0>lo and (par[i]+t0)%2: continue     # a flip of the older value one tick later is the flip of the tick before
            z=list(hist[t0]); z[i]=-z[i]; cases+=1
            for t in range(t0,N):
                tick(z,t)
                if (t+1)%T==0 and t+1-t0>=slack:
                    for j in (inner if 'i' in fl else box):
                        if dd[j]<=N-t-1: eq(z[j],hist[t+1][j])
if 'q' in fl:
    for t in range(1,N+1):
        for i in range(cnt[min(kb,N-t)],cnt[N-t]): eq(HI[0][t][i],HI[1][t][i])
def xo(p,q):
    o=new(); cl.extend([[-o,p,q],[-o,-p,-q],[o,-p,q],[o,p,-q]]); return o
cl.append([xo(W[0][i],W[1][i]) for i in first])
f='/tmp/claude-0/s/656197318611/scratchpad/ob/N23/CRIT/orig_'+opt.replace(':','')+'_'+'_'.join(sys.argv[1:6])+'.cnf'
with open(f,'w') as h: h.write(f'p cnf {nv} {len(cl)}\n'); h.write('\n'.join(' '.join(map(str,c))+' 0' for c in cl)+'\n')
g=time.time()-t00; t0=time.time(); o=subprocess.run(['cadical','-q',*(['--sat'] if 's' in fl else []),'-t',str(lim),f],capture_output=True,text=True).stdout
res='SAT' if 's SATISFIABLE' in o else 'UNSAT' if 's UNSAT' in o else 'no answer'
print(G,*sys.argv[1:6],'cases',cases,'variables',nv,'clauses',len(cl),'->',res,'build %.1fs solve %.1fs'%(g,time.time()-t0),flush=True); os.remove(f)
if res=='SAT':
    m={abs(int(x)):int(x)>0 for l in o.splitlines() if l.startswith('v') for x in l[1:].split()}
    json.dump(dict(kb=kb,a=a,T=T,n=n,incoming=[ball[i] for i in range(cnt[0],cnt[N]) if m.get(common[i])],words=[[ball[i] for i in inner if m.get(w[i])] for w in W]),open(f[:-4]+'.json','w'))
    print('words',[[ball[i] for i in inner if m.get(w[i])] for w in W],'incoming ones',sum(bool(m.get(common[i])) for i in range(cnt[0],cnt[N])))
