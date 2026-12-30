"""Chances w[s,a][x,p] of one linked pair, B's separate answers silent. Is det W ever <= 0 with S > 2? (rows and columns ordered by the target of each row)"""
import itertools,numpy as np
U=[(0,0),(1,1),(0,1),(1,0)]            # targets of rows (s,a)=(0,0),(0,1),(1,0),(1,1)
rows=[(0,0),(0,1),(1,0),(1,1)]
sg=lambda b:1-2*b
def S(W): return sum(sg(a)*W[i][j]*(sg(u[0])+sg(s)*sg(u[1])) for i,(s,a) in enumerate(rows) for j,u in enumerate(U))
V=[]
for a0,a1,x,p in itertools.product((0,1),repeat=4):
    W=np.zeros((4,4)); W[rows.index((0,a0)),U.index((x,p))]=1; W[rows.index((1,a1)),U.index((x,p))]=1; V.append(W)
for c in(0,1):
  for f in itertools.product((0,1),repeat=4):
    W=np.zeros((4,4))
    for s in(0,1):
      for x in(0,1): W[rows.index((s,f[2*s+x])),U.index((x,x^c^s))]+=.5
    V.append(W)
V=np.array(V); s=np.array([S(W) for W in V]); print(len(V),'points, S from',s.min(),'to',s.max())
rng=np.random.default_rng(1); best=(9,None); nneg=0; tot=0
pr=[i for i in range(len(V)) if s[i]==4]; print('S=4 members',len(pr),'det there',[np.linalg.det(V[i]) for i in pr])
for size in(1,2,3,4,6):
  for rep in range(12):
    n=20000; idx=rng.integers(0,len(V),(n,size)); w=rng.dirichlet(np.ones(size)*.5,n)
    M=np.einsum('ns,nsij->nij',w,V[idx]); sm=(w*s[idx]).sum(1)
    t=np.clip((2.0001-sm)/(4-sm+1e-12),0,1); W=(1-t)[:,None,None]*M+t[:,None,None]*V[pr[0]]
    d=np.linalg.det(W); k=d.argmin(); tot+=n; nneg+=(d<-1e-12).sum()
    if d[k]<best[0]: best=(d[k],W[k])
print('tried',tot,'negative det',nneg,'least det',best[0]); print(np.round(best[1],4),'S',S(best[1]))
