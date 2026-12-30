# closed value lists ("CNC") on real Pauli questions, n halves. Is the product of n halfway states a mixture of them?
import numpy as np, itertools as I, sys, time
sys.path.insert(0,'BUILD'); from lp import solve
n=int(sys.argv[1]); t0=time.process_time()
X=np.array([[1,0],[0,-1]]);P=np.array([[0,1],[1,0]]);E=np.eye(2,dtype=int);Y=X @ P   # real antisymmetric; YY real
S={'I':E,'X':X,'P':P,'Y':Y}
names=[''.join(w) for w in I.product('IXPY',repeat=n) if w.count('Y')%2==0]
mats=[]
for w in names:
    m=np.ones((1,1),int)
    for c in w: m=np.kron(m,S[c])
    if w.count('Y')%4==2: m=-m   # (iY)(iY) = -Y Y : use hermitian Y=i*XP
    mats.append(m)
L=len(names); key={m.tobytes():(i,1) for i,m in enumerate(mats)}; key.update({(-m).tobytes():(i,-1) for i,m in enumerate(mats)})
mul=np.full((L,L),-1); sg=np.zeros((L,L),int)
for i in range(L):
    for j in range(L):
        if (mats[i] @ mats[j]==mats[j] @ mats[i]).all(): mul[i,j],sg[i,j]=key[(mats[i] @ mats[j]).tobytes()]
com=mul>=0
# isotropic subgroups with signs handled later
subs={frozenset([0]):()}; fr=dict(subs)
while fr:
    nx={}
    for s,gen in fr.items():
        for a in range(1,L):
            if a in s or not all(com[a,b] for b in s): continue
            z=frozenset(s|{mul[a,b] for b in s})
            if z not in subs and z not in nx: nx[z]=gen+(a,)
    subs.update(nx); fr=nx
def cliques(V,adj):
    out=[]
    def bk(R,Pp,Xx):
        if not Pp and not Xx: out.append(R); return
        u=max(Pp|Xx,key=lambda v:len(Pp&adj[v]))
        for v in list(Pp-adj[u]): bk(R|{v},Pp&adj[v],Xx&adj[v]); Pp=Pp-{v}; Xx=Xx|{v}
    bk(frozenset(),frozenset(V),frozenset()); return out
fam=[]
for s,gen in subs.items():
    C=[a for a in range(L) if a not in s and all(com[a,b] for b in s)]
    co={frozenset(mul[a,b] for b in s) for a in C}; rep=[min(c) for c in co]
    adj={a:frozenset(b for b in rep if b!=a and not com[a,b]) for a in rep}
    for c in (cliques(rep,adj) if rep else [frozenset()]):
        if len(c)==1: continue  # same as bigger subgroup
        fam.append((s,gen,tuple(c)))
from collections import Counter
print('n',n,'questions',L,'lists by (known group size, number of clashing extras)',Counter((len(s),len(c)) for s,g,c in fam))
def vecs(f):
    s,gen,c=f
    base=[{0:1}]
    for g in gen: base=[ {**d,**{mul[g,b]:v*z*sg[g,b] for b,v in d.items()}} for d in base for z in(1,-1)]
    for d in base:
        for zs in I.product((1,-1),repeat=len(c)):
            v=np.zeros(L,int)
            for b,u in d.items(): v[b]=u
            for a,z in zip(c,zs):
                for b,u in d.items(): v[mul[a,b]]=z*u*sg[a,b]
            yield v
if __name__=='__main__':
    H=np.array([0. if 'Y' in w else 2**(-.5*sum(c!='I' for c in w)) for w in names])
    cls=[np.array([('Y' not in w) and sum(c!='I' for c in w)==k for w in names]) for k in range(1,n+1)]
    pts={}
    for f in fam:
        for v in vecs(f):
            q=tuple(round(v[c].mean(),9) for c in cls)
            if q not in pts: pts[q]=(f,v)
    Pt=np.array(list(pts)); tgt=np.array([2**(-.5*k) for k in range(1,n+1)])
    # scale: largest lam such that lam*(target) stays inside
    x,val,inf,du=solve(np.vstack([np.c_[Pt.T,-tgt],np.r_[np.ones(len(Pt)),0]]),np.r_[np.zeros(n),1],np.r_[np.zeros(len(Pt)),-1])
    print('points',len(Pt),'largest scale',x[-1],'residual',inf,'cpu',time.process_time()-t0)
    for q,w in zip(pts,x):
        if w>1e-9:
            f,v=pts[q]; print(round(w,4),q,len(f[0]),len(f[2]),{names[i]:int(v[i]) for i in range(1,L) if v[i]})
