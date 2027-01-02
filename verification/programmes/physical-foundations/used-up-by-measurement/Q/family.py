"""Complete search of family F (FAMILY.md): all 4^9 local turning rules; and F2, unlike carriers (solved as equations mod 4)."""
import itertools, numpy as np, sys, collections
TH={(1,2):3,(2,1):3,(1,3):2,(3,1):2,(2,3):1,(3,2):1}
mul=lambda a,b: b if a==0 else a if b==0 else 0 if a==b else TH[a,b]
cl=lambda a,b:bool(a and b and a!=b)
ex=lambda p,q:sum(cl(a,b) for a,b in zip(p,q))%2==1
add=lambda p,q:tuple(mul(a,b) for a,b in zip(p,q))
def vec(p,q,unlike,sgn,v):
    for j,(a,b) in enumerate(zip(p,q)):
        if a and b: v[(9*j if unlike else 0)+3*(a-1)+(b-1)]+=sgn
def equations(ns,unlike=False):
    """rows = linear conditions (mod 4) on the numbers f"""
    N=18 if unlike else 9; E=collections.defaultdict(set)
    def put(kind,*t):
        v=[0]*N
        for p,q,s in t: vec(p,q,unlike,s,v)
        v=tuple(x%4 for x in v)
        if any(v): E[kind].add(v)
    for n in ns:
        W=list(itertools.product(range(4),repeat=n))
        for p in W:
            put('self',(p,p,1))
            for q in W:
                if ex(p,q): continue
                put('even',(p,q,2)); put('order',(p,q,1),(q,p,-1))
                if n<3 or (sum(map(bool,p))<=3):
                    pq=add(p,q)
                    for r in W:
                        if not ex(p,r) and not ex(q,r): put('group',(p,q,1),(pq,r,1),(q,r,-1),(p,add(q,r),-1))
    return E
E=equations((1,2,3))
A=np.array(sorted(set().union(*E.values())),dtype=np.int64)
R=np.array(list(itertools.product(range(4),repeat=9)),dtype=np.int64)
ok=np.ones(len(R),bool)
for i in range(0,len(A),64):
    idx=np.nonzero(ok)[0]; ok[idx]=((R[idx]@A[i:i+64].T)%4==0).all(1)
S=R[ok]
print("rules",len(R),"; different conditions",len(A),"; consistent rules",len(S))
off=[i for i in range(9) if i//3!=i%3]
par=collections.Counter(tuple(s[off]%2) for s in S); print("parity of the six unlike entries among consistent rules:",dict(par))
for n in ((1,),(1,2)):
    e=equations(n); a=np.array(sorted(set().union(*e.values()))); k=((R@a.T)%4==0).all(1) if len(a) else np.ones(len(R),bool)
    print("   with carriers up to",n[-1],"only: consistent",int(k.sum()),"parities",len(set(tuple(s) for s in (R[k][:,off]%2))))
def sign(f,p,q):
    t=sum(int(f[3*(a-1)+b-1]) for a,b in zip(p,q) if a and b)%4; assert t%2==0; return t//2
W2=list(itertools.product(range(4),repeat=2))
def square(f):   # XX+ZZ+YY and ZX+XZ+YY, single answers as names
    return sign(f,(1,1),(2,2))^sign(f,(2,1),(1,2))
def exchanges(f,n=2):
    im={0:0,1:2,2:1,3:3}; out=[]
    for sX,sZ in itertools.product((0,1),repeat=2):
        t={0:0,1:sX,2:sZ,3:0}; g=lambda p:(im[p[0]],)+p[1:]; W=list(itertools.product(range(4),repeat=n))
        if all(t[p[0]]^t[q[0]]^t[add(p,q)[0]]==sign(f,p,q)^sign(f,g(p),g(q)) for p in W for q in W if not ex(p,q)): out.append((sX,sZ))
    return out
tab=collections.Counter()
for f in S:
    odd=bool(f[off][0]%2); x2=tuple(exchanges(f,2)); x3=tuple(exchanges(f,3)); tab[("odd" if odd else "even","square sum",square(f),"exchanges (sX,sZ), 2 carriers",x2,"3 carriers",x3)]+=1
for k,v in sorted(tab.items(),key=str): print(v,"rules:",k)
# same rule up to names of answers?  compare sign functions on two carriers modulo t(p)+t(q)+t(p+q)
def classes(S):
    pairs=[(p,q) for p in W2 for q in W2 if p<q and not ex(p,q)]; ix={p:i for i,p in enumerate(W2)}
    M=[]
    for p,q in pairs:
        r=0
        for w in (p,q,add(p,q)): r^=1<<ix[w]
        M.append(r)
    # kernel tests: combinations of pairs whose t-part cancels
    rows=[(m,1<<i) for i,m in enumerate(M)]; ker=[]; piv={}
    for m,c in rows:
        while m:
            h=m.bit_length()-1
            if h in piv: m^=piv[h][0]; c^=piv[h][1]
            else: piv[h]=(m,c); break
        if not m: ker.append(c)
    cnt=collections.Counter()
    for f in S:
        s=sum(sign(f,p,q)<<i for i,(p,q) in enumerate(pairs)); cnt[tuple(bin(s&c).count('1')%2 for c in ker)]+=1
    return cnt
c=classes(S); print("rules that differ by more than names of answers (two carriers):",sorted(c.values()))
# F2: unlike carriers
E2=equations((2,),True); A2=sorted(set().union(*E2.values()))
def gens(A,N):
    """solutions mod 4 by adding one condition after another to a generating set"""
    G=[[int(i==j) for j in range(N)] for i in range(N)]
    dot=lambda a,g:sum(x*y for x,y in zip(a,g))%4
    for a in A:
        v=[dot(a,g) for g in G]
        u=next((i for i,x in enumerate(v) if x%2),None)
        if u is None: u=next((i for i,x in enumerate(v) if x==2),None)
        if u is None: continue
        o=v[u]; inv={1:1,3:3,2:None}[o]; H=[]
        for i,g in enumerate(G):
            if i==u: continue
            k=(v[i]*inv)%4 if inv else v[i]//2
            H.append([(x-k*y)%4 for x,y in zip(g,G[u])])
        H.append([(4 if inv else 2)*y%4 for y in G[u]]); G=[g for g in H if any(g)]
    return G
def span(G,N):
    S={tuple([0]*N)}
    for g in G: S|={tuple((x+k*y)%4 for x,y in zip(s,g)) for s in S for k in range(1,4)}
    return S
assert span(gens([tuple(int(x) for x in a) for a in A],9),9)==set(tuple(int(x) for x in s) for s in S); print("equation solver agrees with the full count for F")
T=span(gens(A2,18),18); p2=collections.Counter((tuple(s[i]%2 for i in off),tuple(s[9+i]%2 for i in off)) for s in T)
print("F2: consistent pairs of rules",len(T),"; parities (carrier 1, carrier 2):",dict(p2))
