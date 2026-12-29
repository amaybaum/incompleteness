import itertools
from collections import Counter
off=[(1,0),(0,1),(1,1),(1,-1),(-1,0),(0,-1),(-1,-1),(-1,1)]
def shapes(W,Hh,nmax):
    P=[(x,y) for x in range(W) for y in range(Hh)];S=set()
    for n in range(2,nmax+1):
        for c in itertools.combinations(P,n):
            mx=min(p[0] for p in c);my=min(p[1] for p in c);S.add(tuple(sorted((x-mx,y-my) for x,y in c)))
    return sorted(S,key=len)
S=shapes(3,3,5)+shapes(4,3,4)
D=[]
for s in S:
    D.append([[ (off.index((a[0]-b[0],a[1]-b[1])) if (a[0]-b[0],a[1]-b[1]) in off else 8) for b in s] for a in s])
sol=Counter();tot=0;ex=[]
for g in itertools.product((0,1,2),repeat=8):
    tot+=1;G=g+(0,);ok=True
    if g==g[4:]+g[:4]: sol['even']+=1;continue
    for d in D:
        n=len(d);R=sorted(sum(G[d[i][j]] for j in range(n) if j!=i) for i in range(n));C=sorted(sum(G[d[j][i]] for j in range(n) if j!=i) for i in range(n))
        if R!=C: ok=False;break
    if ok:
        k=sum(g[i]!=g[i+4] for i in range(4));sol['uneven pairs of offsets: %d'%k]+=1
        if k>1 and len(ex)<5: ex.append(g)
print('shapes',len(S),'tables',tot,dict(sol),ex)
