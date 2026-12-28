# max flow between labelled states, d=3 rounded reflection with 3 nearest centres
import math,sys
from collections import deque
def g(n,s,K): return round(K*math.exp(-n*n/(2*s*s)))
def run(s,K,E,P,nc):
    R=int(5*s)+3; b=E//3; r=E-3*b
    cs=[(b,b,b)] if r==0 else []
    if r==1: cs=[(b+1,b,b),(b,b+1,b),(b,b,b+1)]
    if r==2: cs=[(b,b+1,b+1),(b+1,b,b+1),(b+1,b+1,b)]
    cs=cs[:nc]; w={}
    for x in range(-2*R,2*R+1):
        if (x-P[0])%2: continue
        for y in range(-2*R,2*R+1):
            if (y-P[1])%2: continue
            z=E-x-y
            if (z-P[2])%2: continue
            v=1
            for A,p in zip((x,y,z),P):
                v*=g((A+p)//2,s,K)*g((A-p)//2,s,K)
                if v==0: break
            if v: w[(x,y,z)]=v
    tot=sum(w.values()); ids={a:i for i,a in enumerate(w)}; n=len(ids); S,T=2*n,2*n+1
    adj=[[] for _ in range(2*n+2)]
    def add(u,v,c): adj[u].append([v,c,len(adj[v])]); adj[v].append([u,0,len(adj[u])-1])
    simple=0
    for a,i in ids.items():
        add(S,i,w[a]); add(n+i,T,w[a])
        for k,c in enumerate(cs):
            t=tuple(2*c[j]-a[j] for j in range(3))
            if t in ids:
                add(i,n+ids[t],min(w[a],w[t]))
                if k==0: simple+=min(w[a],w[t])
    F=0
    while True:
        lv=[-1]*(2*n+2); lv[S]=0; q=deque([S])
        while q:
            u=q.popleft()
            for v,c,_ in adj[u]:
                if c>0 and lv[v]<0: lv[v]=lv[u]+1; q.append(v)
        if lv[T]<0: break
        it=[0]*(2*n+2)
        def dfs(u,f):
            st=[];  # iterative path search
            path=[]; u=S
            while True:
                if u==T:
                    m=min(e[1] for e in path)
                    for e in path: e[1]-=m; adj[e[0]][e[2]][1]+=m
                    return m
                while it[u]<len(adj[u]):
                    e=adj[u][it[u]]
                    if e[1]>0 and lv[e[0]]==lv[u]+1: break
                    it[u]+=1
                if it[u]==len(adj[u]):
                    if u==S: return 0
                    lv[u]=-1; e=path.pop(); u=adj[e[0]][e[2]][0]; it[u]+=1
                else: path.append(adj[u][it[u]]); u=path[-1][0]
        while True:
            f=dfs(S,0)
            if not f: break
            F+=f
    print(f's={s} E={E} P={P} states={n} simple table matched {simple/tot:.5f}  best with {len(cs)} centres {F/tot:.7f}',flush=True)
for s,K in ((1,200),(2,1000),(4,4000)):
    for E,P in ((1,(1,0,0)),(2,(1,0,1)),(int(4*s)//6*6+1,(1,2,0))): run(s,K,E,P,3)
