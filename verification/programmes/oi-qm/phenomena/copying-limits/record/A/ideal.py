"""Extra assumption: the cells adjoining a box can be SET freely at every half step (ideal boundary control).
 (a) base of the induction: corner + its 3 neighbours, whose lower neighbours are uncontrolled constants k1,k2,k3 in 0..3;
 (b) direct check of the conclusion for small boxes."""
import itertools,random,math
import numpy as np
F=lambda k:int(2<=k<=4)
def isprime(p): return p>1 and all(p%d for d in range(2,int(p**.5)+1))
def gens(k):
    G=[]
    for d,e in((0,1),(1,2),(0,2),(0,3)):            # corner, three free outer neighbours; controls r1+r2+r3
        G.append(tuple(x^(F(bin(x>>1).count('1')+d)^F(bin(x>>1).count('1')+e)) for x in range(16)))
    for i in(1,2,3):                                 # r_i: two free outer neighbours; controls the corner and k_i
        for d,e in((0,1),(1,2),(0,2)):
            G.append(tuple(x^((F((x&1)+k[i-1]+d)^F((x&1)+k[i-1]+e))<<i) for x in range(16)))
    return G
def orbit(st,act):
    seen={st};s=[st]
    while s:
        a=s.pop()
        for b in act(a):
            if b not in seen: seen.add(b);s.append(b)
    return seen
def big(G,n,rng,tries=4000):
    w=list(range(n))
    for _ in range(tries):
        g=rng.choice(G);w=[g[a] for a in w];seen=[0]*n;m=0
        for s in range(n):
            c=0
            while not seen[s]: seen[s]=1;s=w[s];c+=1
            m=max(m,c)
        if n/2<m<n-2 and isprime(m): return m
    return None
def base():
    cl={}
    for k in itertools.product(range(4),repeat=3): cl.setdefault(tuple(gens(k)),[]).append(k)
    L=list(cl);rng=random.Random(1)
    alt=all(len(orbit(0,lambda x:[g[x] for g in G]))==16 and big(G,16,rng) for G in L)
    pairs=all(len(orbit((0,0),lambda s:[(g[s[0]],h[s[1]]) for g,h in zip(A,B)]))==256 for A,B in itertools.combinations(L,2))
    return len(L),bool(alt),pairs
def box(a,b,c,seed=1,tries=150):
    n=a*b*c;N=1<<n;R=np.random.default_rng(seed);X=np.arange(N);cells=[(x,y,z) for z in range(c) for y in range(b) for x in range(a)];ix={p:i for i,p in enumerate(cells)}
    def half(X,par):
        Y=X.copy()
        for p,i in ix.items():
            if sum(p)%2!=par: continue
            k=np.zeros(len(X),int)
            for ax in range(3):
                for d in(1,-1):
                    q=list(p);q[ax]+=d;q=tuple(q);k=k+((X>>ix[q])&1 if q in ix else int(R.integers(0,2)))
            Y^=((k>=2)&(k<=4)).astype(int)<<i
        return Y
    G=[half(half(X,1),0) for _ in range(40)]
    seen=np.zeros(N,bool);fr=np.array([0]);seen[0]=True
    while len(fr):
        nx=np.unique(np.concatenate([g[fr] for g in G]));fr=nx[~seen[nx]];seen[fr]=True
    w=X.copy();p=None
    for _ in range(tries):
        w=G[R.integers(0,40)][w];s=int(R.integers(0,N));x=int(w[s]);m=1;l=w.tolist() if N<=1<<18 else w
        while x!=s: x=l[x];m+=1
        if N/2<m<N-2 and isprime(m): p=m;break
    return bool(seen.all()),p
if __name__=="__main__":
    print("base (classes, each at least Alt(16), no links between classes):",base())
    for b in((2,2,2),(1,2,3),(2,2,3),(1,3,4),(2,2,4)): print("box",b,"transitive on all states, prime cycle > half:",box(*b))
