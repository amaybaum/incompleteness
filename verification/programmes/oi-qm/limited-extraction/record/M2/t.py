import sys
from collections import defaultdict,deque
def maxflow(edges,s,t):
    g=defaultdict(dict)
    for a,b,c in edges:
        g[a][b]=g[a].get(b,0)+c; g[b].setdefault(a,0)
    f=0
    while 1:
        par={s:None};q=deque([s])
        while q and t not in par:
            u=q.popleft()
            for v,c in g[u].items():
                if c>0 and v not in par: par[v]=u;q.append(v)
        if t not in par: return f,g
        p=[];v=t
        while par[v] is not None: p.append((par[v],v));v=par[v]
        m=min(g[a][b] for a,b in p)
        for a,b in p: g[a][b]-=m;g[b][a]+=m
        f+=m
# nodes (a,b)=(x1-x0,x2-x1). edges e0:a-1, e1:a+1,b-1, e2:b+1
def flow(L,c,m,both,Dn=None,D=None,forceall=False,dmin=1):
    Dn=Dn or L+2; D=Dn+4
    def left(a,b): return 1<=b<=L and dmin<=a<=D
    def right(a,b): return 1<=a<=L and dmin<=b<=D
    def F(a,b): return left(a,b) or (both and right(a,b))
    nodes=[(a,b) for a in range(1,D+1) for b in range(1,D+1) if F(a,b)]
    bal=defaultdict(int); E=[]; need=0
    for (a,b) in nodes+[(D+1,b) for b in range(1,L+1)]+([(a,D+1) for a in range(1,L+1)] if both else []):
        for k,(da,db) in enumerate([(-1,0),(1,-1),(0,1)]):
            A,B=a+da,b+db
            src=F(a,b); dst=F(A,B)
            okS=src or (1<=b<=L and a==D+1) or (both and 1<=a<=L and b==D+1)
            okT=dst or (1<=B<=L and A==D+1) or (both and 1<=A<=L and B==D+1)
            if not(okS and okT) or not(src or dst): continue
            far=None
            if max(a,A)>Dn and 1<=min(b,B) and max(b,B)<=L: far = 1 if k==0 else m      # left channel
            elif max(b,B)>Dn and max(a,A)<=L: far = 1 if k==2 else m
            if far is not None:
                if src: bal[(a,b)]-=far
                if dst: bal[(A,B)]+=far
            else: E.append((('n',a,b),('n',A,B),c))
    tot=0;net=0
    for n in nodes:
        if bal[n]>0: E.append(('S',('n',)+n,bal[n]));tot+=bal[n]
        if bal[n]<0: E.append((('n',)+n,'T',-bal[n]));net-=bal[n]
    f,g=maxflow(E,'S','T')
    return f==tot==net, tot, net, f
print("T1 left only, m=1 (in,out,flow)")
for L in range(1,6): print(L,[flow(L,c,1,False) for c in (1,2,3,4)])
print("T2 joined, m=1, one shape per cut may go through")
for L in range(1,6): print(L,[flow(L,c,1,True)[0] for c in (1,2,3,4)])
print("T3 left only, m=2");
for L in range(1,6): print(L,[flow(L,c,2,False) for c in (1,2,3)])
