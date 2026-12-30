"""second.py design.json r max secs : all patterns within distance r of the store that return exactly (after T) in the given crystal; writes them for multi.cpp"""
import sys,json,time,itertools as I
sys.path.insert(0,'py'); from pysat.solvers import Solver
d=json.load(open(sys.argv[1])); r,mxn=int(sys.argv[2]),int(sys.argv[3]); lim=float(sys.argv[4]); a,T,o,L=d['a'],d['T'],d['o'],d['CR']; C={tuple(p) for p in d['CELL']}; t00=time.time()
dist=lambda p:sum(max(0,-x,x-k+1) for x,k in zip(p,a)); m3=lambda p:tuple(x%l for x,l in zip(p,L))
s=Solver(name='glucose4'); nv=0
def new():
    global nv; nv+=1; return nv
ONE=new(); s.add_clause([ONE]); memo={}
C5=list(I.combinations(range(6),5)); C2p=[(S,U) for S in I.combinations(range(6),2) for U in I.combinations([i for i in range(6) if i not in S],2)]
def F(xs):
    ones=sum(x==ONE for x in xs); v=[x for x in xs if abs(x)!=ONE]
    if not v: return ONE if 2<=ones<=4 else -ONE
    k=tuple(sorted(xs))
    if k not in memo:
        f=memo[k]=new()
        for S in C5: q=[k[i] for i in S]; s.add_clause(q+[-f]); s.add_clause([-x for x in q]+[-f])
        for (i,j),(u,w) in C2p: s.add_clause([-k[i],-k[j],k[u],k[w],f])
    return memo[k]
def xor(p,f):
    if abs(f)==ONE: return -p if f==ONE else p
    if abs(p)==ONE: return -f if p==ONE else f
    x=new()
    for c in ([-x,p,f],[-x,-p,-f],[x,-p,f],[x,p,-f]): s.add_clause(c)
    return x
N=r+T; cells=[p for p in I.product(*[range(-N-1,k+N+1) for k in a]) if dist(p)<=N+1]
cr=[{p:(ONE if m3(p) in C else -ONE) for p in cells}]
tor={p:(p in C) for p in I.product(*map(range,L))}
CR=[tor]
nb=lambda p:[(p[0]+1,p[1],p[2]),(p[0]-1,p[1],p[2]),(p[0],p[1]+1,p[2]),(p[0],p[1]-1,p[2]),(p[0],p[1],p[2]+1),(p[0],p[1],p[2]-1)]
for t in range(T): CR.append({p:(v^(2<=sum(CR[-1][m3(q)] for q in nb(p))<=4) if (sum(p)+t+o)%2 else v) for p,v in CR[-1].items()})
assert CR[T]==CR[0]
x={p:new() for p in cells if dist(p)<=r}; st={p:x.get(p) or cr[0][p] for p in cells}; s0=dict(st)
for t in range(T):
    up={p:xor(st[p],F([st[q] for q in nb(p)])) for p in cells if dist(p)<=r+t+1 and (sum(p)+t+o)%2}
    st={p:(up[p] if p in up else (ONE if CR[t+1][m3(p)] else -ONE) if dist(p)>r+t+1 else st[p]) for p in cells}
for p in cells:
    if dist(p)<=N and st[p]!=s0[p]:
        A,B=st[p],s0[p]; s.add_clause([-A,B]); s.add_clause([A,-B])
import random; random.seed(5); FL=int(sys.argv[5]) if len(sys.argv)>5 else 0; box=[p for p in x if dist(p)==0]; base={p:m3(p) in C for p in x}; s.add_clause([-x[p] if base[p] else x[p] for p in x])
if FL:
    for p in box: s.add_clause([-x[p] if base[p] else x[p]])
out=[]
while len(out)<mxn and time.time()-t00<lim and (s.set_phases([(v if random.random()<.5 else -v) for v in x.values()]) or True) and s.solve():
    m=set(v for v in s.get_model() if v>0); sol=[p for p in x if (x[p] in m)!=base[p]]; out.append(sol); s.add_clause([(-x[p] if x[p] in m else x[p]) for p in x])
sz=sorted(len(q) for q in out); print(sys.argv[1].split('/')[-1],'region cells',len(x),'second patterns',len(out),'sizes',sz[:12],'..',sz[-3:],'%.1fs'%(time.time()-t00),flush=True)
with open((sys.argv[6] if len(sys.argv)>6 else sys.argv[1].replace('.json','.sec')),'w') as f:
    f.write('%d %d %d %d %d %d %d %d\n'%(*a,T,o,*L)); f.write(str(len(C))+' '+' '.join(str(v) for p in C for v in p)+'\n'+str(len(out))+'\n')
    for q in out: f.write(str(len(q))+' '+' '.join(str(v) for p in q for v in p)+'\n')
