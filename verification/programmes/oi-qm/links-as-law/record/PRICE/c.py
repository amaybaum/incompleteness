import numpy as np, math
from collections import deque
n=12; N=n**3; I=lambda x,y,z:(x%n)*n*n+(y%n)*n+z%n
base=[(I(x,y,z),I(x+a,y+b,z+c)) for x in range(n) for y in range(n) for z in range(n) for a,b,c in ((1,0,0),(0,1,0),(0,0,1))]
def lap(ed):
    L=np.zeros((N,N))
    for a,b in ed: L[a,b]-=1;L[b,a]-=1;L[a,a]+=1;L[b,b]+=1
    return L
def dist(ed,s):
    adj=[[] for _ in range(N)]
    for a,b in ed: adj[a].append(b);adj[b].append(a)
    d=[-1]*N;d[s]=0;Q=deque([s])
    while Q:
        u=Q.popleft()
        for v in adj[u]:
            if d[v]<0:d[v]=d[u]+1;Q.append(v)
    return np.array(d)
k=2*math.pi/n;l1=2-2*math.cos(k);r=np.random.default_rng(1);L0=lap(base);P=np.linalg.inv(L0+1.0/N)
w0=np.linalg.eigvalsh(L0);print("control: slowest six",w0[1:7].round(5),"formula",round(l1,5),"mean hops",dist(base,0).mean(),"formula",3*n/4)
print("two neighbours resistance",round(2*(P[0,0]-P[0,I(1,0,0)]),4),"formula near 1/3")
for D,ms in ((2,(17,86)),(6,(1,17,86))):
    R=2*(P[0,0]-P[0,I(D,0,0)])
    for m in ms:
        s=r.choice(N,m,replace=False);add=[(int(a),I(a//n//n+D,(a//n)%n,a%n)) for a in s];E=base+add
        w=np.linalg.eigvalsh(lap(E))[1:7]; rho=m/N
        print(f"D={D} R={R:.3f} edges={m} rho*D^2={rho*D*D:.3f} relative rise: measured {(w[4:].mean()-l1)/l1:.4f} predicted {2*rho*(1-math.cos(k*D))/(1+R)/l1:.4f}; other modes {(w[:4].mean()-l1)/l1:.4f}; mean hops {np.mean([dist(E,int(t)).mean() for t in r.choice(N,8)]):.2f}, hops between two joined ends {dist(E,add[0][0])[add[0][1]]} instead of {D}")
