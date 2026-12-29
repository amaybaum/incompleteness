nb=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(a,b):
    S={}
    for (x,y,z),v in b.items():
        for e in nb:
            p=(x+e[0],y+e[1],z+e[2]);S[p]=S.get(p,0)+v
    o={}
    for p in set(S)|set(a):
        v=(S.get(p,0)+1)//3-a.get(p,0)
        if v:o[p]=v
    return b,o
def split(a,b,T):
    G=[[{p:v},{}] for p,v in a.items()]+[[{},{p:v}] for p,v in b.items()]
    while len(G)>1:
        A,B=a,b;H=[(g[0],g[1]) for g in G];bad=None
        for t in range(2*T):
            infl={}
            for i,(x,y) in enumerate(H):
                for p in y:
                    for e in nb: infl.setdefault((p[0]+e[0],p[1]+e[1],p[2]+e[2]),set()).add(i)
            A,B=step(A,B);H=[step(*h) for h in H]
            tot={}
            for h in H:
                for p,v in h[1].items(): tot[p]=tot.get(p,0)+v
            ms=[infl[p] for p in set(tot)|set(B) if tot.get(p,0)!=B.get(p,0)]
            if ms: bad=ms;break
        if not bad: return G
        par=list(range(len(G)))
        def f(i):
            while par[i]!=i:i=par[i]
            return i
        # only the smallest group sets, to avoid over-merging
        k=min(map(len,bad))
        for m in bad:
            if len(m)==k:
                m=list(m)
                for j in m[1:]: par[f(j)]=f(m[0])
        N={}
        for i,g in enumerate(G):
            n=N.setdefault(f(i),[{},{}]);n[0].update(g[0]);n[1].update(g[1])
        G=list(N.values())
    return G
if __name__=="__main__":
    rows=[]
    for i,l in enumerate(open('m2.txt')):
        h,c=l.split('|');h=h.split();c=list(map(int,c.split()));a={};b={}
        for g in range(0,len(c),5):(b if c[g] else a)[tuple(c[g+1:g+4])]=c[g+4]
        T=int(h[0]);d=list(map(int,h[11:14]));G=split(a,b,T)
        par=(sum(next(iter(a or b)))+(0 if a else 1))&1
        with open(f'mv{i}.txt','w') as f:
            f.write(f'{T} {d[0]} {d[1]} {d[2]} 1 0 0\n')
            for t,u in((0,a),(1,b)):
                for p,v in sorted(u.items()): f.write(f'{t} {p[0]} {p[1]} {p[2]} {v}\n')
        rows.append((len(G),i,h[0],h[1:4],h[4]+'-'+h[5],h[6],h[7]+'-'+h[8],h[9],sorted(len(g[0])+len(g[1]) for g in G)))
    rows.sort(key=lambda r:(r[0],float(r[6].split('-')[0])))
    for r in rows:print(*r)
    print('single',[r[1] for r in rows if r[0]==1])
