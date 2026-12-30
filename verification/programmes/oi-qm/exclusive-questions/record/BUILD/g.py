# task 2: (1) one known combination, cubic lattice, additive; (2) room, additive and rounded
import itertools, sys
sys.path.insert(0,'BUILD')
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
ad=lambda a,b:tuple(i+j for i,j in zip(a,b))
# response of the infinite lattice to x at the origin; response to p is minus the same, one step later
G=[{},{(0,0,0):1}]
for t in range(1,12):
    n={}
    for c,v in G[-1].items():
        for e in E: n[ad(c,e)]=n.get(ad(c,e),0)+v
    for c,v in G[-2].items(): n[c]=n.get(c,0)-v
    G.append(n)
g=lambda t,c:G[t+1].get(c,0) if t>=-1 else 0
for q in (2,3,4,5):
    for name in 'xp':
        hit=None
        for t in range(0,11):
            for c in sorted(G[t+1].keys()|G[t].keys()):
                X=(g(t,c)%q,g(t-1,c)%q); P=(-g(t-1,c)%q,-g(t-2,c)%q)
                me,ot=(X,P) if name=='x' else (P,X)
                import math
                if ot==(0,0) and any(math.gcd(v,q)==1 for v in me): hit=(t,c);break
            if hit: break
        print('q',q,name,'one known combination, free copy elsewhere: first (time, second cell)',hit)
# split version for p at time 2, explicit linear algebra
def step(now,bef,q):
    return {c:comb([now[ad(c,e)] for e in E],[bef[c]],q) for c in now if all(ad(c,e) in now for e in E)}
def comb(pl,mi,q):
    r={}
    for s,l in ((1,pl),(-1,mi)):
        for d in l:
            for k,v in d.items(): r[k]=(r.get(k,0)+s*v)%q
    return {k:v for k,v in r.items() if v}
S=[c for c in itertools.product(range(-5,6),repeat=3) if sum(map(abs,c))<=5]
for q in (3,5,7,9):
    now={c:{(c,'n'):1} for c in S}; bef={c:{(c,'b'):1} for c in S}
    n1=step(now,bef,q); n2=step(n1,now,q)   # time 2: now n2, before n1
    o=(0,0,0)
    def part(cells_e,with_r):
        r={}
        def acc(d,w):
            for k,v in d.items(): r[k]=(r.get(k,0)+w*v)%q
        for e in cells_e:
            acc(n2[e],-1)
            for f in E:
                k=ad(e,f)
                if k!=o: acc(n1[k],1)
        if with_r: acc(n1[o],5)
        return {k:v for k,v in r.items() if v}
    # give each distance-2 cell to one side: move terms of shared cells into A's part
    A,B=E[:4],E[4:]
    PA=part(A,True)
    PB=part(B,False)
    # shared distance-2 cells: terms coming from B's part but owned by A
    own=lambda k:'B' if any(ad(e,e)==k for e in B) else 'A'
    PB2=PB; PA2=PA
    for e in B:
        for f in E:
            k=ad(e,f)
            if k!=o and own(k)=='A':
                PB2=comb([PB2],[n1[k]],q); PA2=comb([PA2,n1[k]],[],q)
    p=(o,'b');x=(o,'n')
    tot=comb([PA2,PB2],[],q)
    a,b=PA2.get(p,0),PB2.get(p,0); ia,ib=pow(a,-1,q),pow(b,-1,q)
    ka={k:v*ia%q for k,v in PA2.items() if k!=p}; kb={k:v*ib%q for k,v in PB2.items() if k!=p}
    k0=next(k for k in ka if ka[k]%q and math.gcd(ka[k],q)==1); lam=kb.get(k0,0)*pow(ka[k0],-1,q)%q
    prop=all((kb.get(k,0)-lam*ka.get(k,0))%q==0 for k in set(ka)|set(kb))
    print('q',q,'p split at time 2: sum of parts = p',tot=={p:1},'weights',a,b,'x absent',x not in PA2 and x not in PB2,'both need the SAME one combination',prop,'terms',len(ka))
def rank(rows,q):
    rows=[r[:] for r in rows];rk=0
    if not rows:return 0
    for c in range(len(rows[0])):
        p=next((i for i in range(rk,len(rows)) if rows[i][c]%q),None)
        if p is None:continue
        rows[rk],rows[p]=rows[p],rows[rk];i0=pow(rows[rk][c],-1,q);rows[rk]=[v*i0%q for v in rows[rk]]
        for i in range(len(rows)):
            if i!=rk and rows[i][c]%q:
                f=rows[i][c];rows[i]=[(u-f*w)%q for u,w in zip(rows[i],rows[rk])]
        rk+=1
    return rk
def ringlaw(N,w,q,R,T,chords=()):
    nb=[[(i+1)%N,(i-1)%N] for i in range(N)]
    e=lambda i:[int(j==i) for j in range(2*R)]
    now=[e(i) if i<R else [0]*2*R for i in range(N)];bef=[e(R+i) if i<R else [0]*2*R for i in range(N)]
    X=[e(i) for i in range(R)];P=[e(R+i) for i in range(R)];hx=hp=hj=None
    for t in range(1,T+1):
        now,bef=[[(w*a+sum(now[j][k] for j in nb[i])-b)%q for k,(a,b) in enumerate(zip(now[i],bef[i]))] for i in range(N)],now
        for m in range(2**(N-1)):
            Y=[[now[i] for i in range(N) if (m>>i&1)==s]+[bef[i] for i in range(N) if (m>>i&1)==s] for s in (0,1)]
            rk=[rank(y,q) for y in Y]
            fx=all(rank(y+X,q)==r for y,r in zip(Y,rk));fp=all(rank(y+P,q)==r for y,r in zip(Y,rk))
            if fx and not hx:hx=(t,m)
            if fp and not hp:hp=(t,m)
            if fx and fp and not hj:hj=(t,m)
    return hx,hp,hj
for N,R in ((3,2),(4,2),(5,3),(6,3),(6,4)):
    for q in (2,3,5,7):
        for w in (0,1,2,4):
            T=24 if N<6 else 10
            r=ringlaw(N,w,q,R,T)
            if r[0] or r[1]: print('room: ring',N,'own weight',w,'q',q,'record cells',R,'X,P,pair first (time,regions):',r)
