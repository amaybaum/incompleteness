import itertools,sys
# 4x4 matrices over F2 as 4 row bitmasks acting on column vectors v=(xa,pa,xb,pb) bits 0..3
def app(M,v): return sum((bin(M[i]&v).count('1')&1)<<i for i in range(4))
def mul(A,B): # A after B : rows
    r=[]
    for i in range(4):
        x=0
        for j in range(4):
            if A[i]>>j&1: x^=B[j]
        r.append(x)
    return tuple(r)
I=(1,2,4,8)
T=lambda c:tuple({0:(2,1,4,8),1:(1,2,8,4)}[c])          # turn x<->p
S=lambda c:(1,3,4,8) if c==0 else (1,2,4,12)              # p+=x
LLg=[T(0),S(0),T(1),S(1)]
def close(gens):
    seen={I};fr=[I]
    while fr:
        n=[]
        for a in fr:
            for g in gens:
                b=mul(g,a)
                if b not in seen: seen.add(b);n.append(b)
        fr=n
    return frozenset(seen)
LL=close(LLg);GL=close(LLg+[(1,2,5,8),(5,2,4,8)])
print("local",len(LL),"all",len(GL))
groups={LL:LLg};left=set(GL)-LL
while left:
    g=next(iter(left)); dc={mul(mul(a,g),b) for a in LL for b in LL}; left-=dc
    G=close(LLg+[g]); groups.setdefault(G,LLg+[g])
ch=True
while ch:
    ch=False
    for A,B in itertools.combinations(list(groups),2):
        if A<=B or B<=A: continue
        G=close(groups[A]+groups[B][4:])
        if G not in groups: groups[G]=groups[A]+groups[B][4:];ch=True;break
def inv_t(M): # functional f (mask on v) known -> after v'=Mv the functional f' with f'.v'=f.v : f'=f M^-1
    X=M
    while mul(X,M)!=I: X=mul(X,M)
    return X
def fmul(f,M):
    r=0
    for i in range(4):
        if f>>i&1: r^=M[i]
    return r
def span(b):
    s={0}
    for v in b:
        if v not in s: s|={v^w for w in s}
    return frozenset(s)
def broken(gens,known=False):  # masks: bits0-3 current v, bits 4,5 start content of cell a
    inv=[inv_t(g) for g in gens]
    st=span([1|16,2|32,4]+([8] if known else []));seen={st};fr=[st]
    while fr:
        n=[]
        for K in fr:
            if {16,32}<=K: return True,len(seen)
            nx=[frozenset(fmul(f&15,X)|(f&48) for f in K) for X in inv]
            for c in (0,1): nx.append(frozenset(f for f in span(list(K)+[1<<(2*c)]) if not f>>(2*c+1)&1))
            for k in nx:
                if k not in seen: seen.add(k);n.append(k)
        fr=n
    return False,len(seen)
def om(u,v): return (u&1)*(v>>1&1)^(u>>1&1)*(v&1)^(u>>2&1)*(v>>3&1)^(u>>3&1)*(v>>2&1)
def local(M): return (M[0]|M[1])<4 and (M[2]|M[3])&3==0 or ((M[0]|M[1])&3==0 and (M[2]|M[3])<4)
for G in sorted(groups,key=len):
    p=all(om(app(g,1<<i),app(g,1<<j))==om(1<<i,1<<j) for g in groups[G] for i in range(4) for j in range(i))
    b=broken(groups[G]);print("order",len(G),"contact",not all(map(local,G)),"keeps pairing",p,"limit",("broken" if b[0] else "kept"),"; CONTROL helper wholly known:","broken" if broken(groups[G],True)[0] else "kept")
# SM line 110: who influences whom (change of x_j changes x_i(t+1)), all states q=3
for L in (4,5,6):
    inf={};onedir=0;tot=0
    R=lambda i,x:(i+2)%L if x[(i+1)%L]==0 else (i+1)%L
    add=lambda x:[(x[(i-1)%L]+x[R(i,x)])%3 for i in range(L)]
    pairs=set()
    for x in itertools.product(range(3),repeat=L):
        f=add(x);M=set()
        for j in range(L):
            for d in (1,2):
                y=list(x);y[j]=(y[j]+d)%3;h=add(y)
                for i in range(L):
                    if h[i]!=f[i]: M.add((i,j))
        tot+=1
        if any((j,i) not in M for i,j in M if i!=j): onedir+=1
        pairs|=M
    print("SM110 L",L,": pairs i<-j ever:",sorted((i,j) for i,j in pairs if i==0),"never returned at all:",sorted((i,j) for i,j in pairs if (j,i) not in pairs and i==0),"; states with some influence not returned in that state:",onedir,"of",tot)
