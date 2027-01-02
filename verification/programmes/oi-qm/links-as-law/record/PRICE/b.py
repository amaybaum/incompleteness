import numpy as np, math, scipy.sparse as sp, scipy.sparse.linalg as sl
from collections import deque
n=16; N=n**3; idx=lambda x,y,z:(x%n)*n*n+(y%n)*n+z%n
def lap(ed):
    i=[a for a,b in ed];j=[b for a,b in ed];W=sp.coo_matrix((np.ones(len(ed)),(i,j)),(N,N));W=(W+W.T).tocsr()
    return sp.diags(np.asarray(W.sum(1)).ravel())-W
base=[(idx(x,y,z),idx(x+a,y+b,z+c)) for x in range(n) for y in range(n) for z in range(n) for a,b,c in ((1,0,0),(0,1,0),(0,0,1))]
L0=lap(base); k=2*math.pi/n; r=np.random.default_rng(1)
X=np.repeat(np.arange(n),n*n); 
def dist(ed,s):
    adj=[[] for _ in range(N)]
    for a,b in ed: adj[a].append(b);adj[b].append(a)
    d=[-1]*N;d[s]=0;Q=deque([s])
    while Q:
        u=Q.popleft()
        for v in adj[u]:
            if d[v]<0:d[v]=d[u]+1;Q.append(v)
    return np.array(d)
d0=dist(base,0); e=np.zeros(N)
print("control mode: 2-2cos k =",round(2-2*math.cos(k),5),"mean hops",round(d0.mean(),3),"formula",3*n/4)
for D in (2,4,8):
    b=np.zeros(N);b[0]=1;b[idx(D,0,0)]=-1; f=sl.cg(L0,b,rtol=1e-8)[0]; R=f @ b
    for m in (0,8,41,164):
        s=r.choice(N,m,replace=False); add=[(int(a),idx(X[a]+D,(a//n)%n,a%n)) for a in s]
        L=lap(base+add); lam,_=sl.eigsh(L,k=8,sigma=-0.01); lam=np.sort(lam)[1:7]
        # x-modes shift, y,z modes stay: take the top two of the six
        rho=m/N; pr=2*rho*(1-math.cos(k*D))/(1+R)
        dd=np.mean([dist(base+add,int(t)).mean() for t in r.choice(N,6)])
        print(f"D={D} R={R:.3f} edges={m:4d} rho D^2={rho*D*D:.3f} shift measured {lam[4:].mean()-(2-2*math.cos(k)):.5f} predicted {pr:.5f} others {lam[:4].mean()-(2-2*math.cos(k)):.5f} mean hops {dd:.2f}")
