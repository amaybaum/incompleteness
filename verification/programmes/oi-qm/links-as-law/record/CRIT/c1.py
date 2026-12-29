# sign tables on commuting triples of n two-valued cells. Written in: which questions can be asked together.
import sys, itertools
def run(n):
    N=4**n; m=(1<<n)-1
    om=lambda u,v:(bin((u>>n)&(v&m)).count('1')+bin((v>>n)&(u&m)).count('1'))&1
    L=sorted({tuple(sorted((u,v,u^v))) for u in range(1,N) for v in range(1,N) if u!=v and om(u,v)==0})
    ix={l:i for i,l in enumerate(L)}
    def reduce_basis(vs):
        B={}
        for v in vs:
            while v:
                h=v.bit_length()
                if h in B: v^=B[h]
                else: B[h]=v; break
        return B
    def red(B,v):
        r=0
        while v:
            h=v.bit_length()
            if h in B: v^=B[h]
            else: r^=1<<(h-1); v^=1<<(h-1)
        return r
    # relabelling of single results
    cob=reduce_basis([sum(1<<i for i,l in enumerate(L) if u in l) for u in range(1,N)])
    # consistency inside every commuting set of 3 generators: signs there must be a relabelling
    cons=[]
    if n>=3:
        planes=set()
        for l in L:
            for w in range(1,N):
                if w not in l and om(l[0],w)==0 and om(l[1],w)==0:
                    planes.add(tuple(sorted(set(l)|{w}|{w^a for a in l})))
        for P in planes:
            ls=[l for l in L if False] 
            pl=sorted({tuple(sorted((a,b,a^b))) for a in P for b in P if a!=b})
            # parity checks = left kernel of 7x7 incidence
            rows=[(sum(1<<P.index(q) for q in l),1<<k) for k,l in enumerate(pl)]
            B={}
            for a,t in rows:
                while a:
                    h=a.bit_length()
                    if h in B: a^=B[h][0]; t^=B[h][1]
                    else: B[h]=(a,t); break
                else: cons.append(sum(1<<ix[pl[k]] for k in range(7) if t>>k&1))
    # solution space of cons
    M=len(L); piv={}
    for c in cons:
        for h in sorted(piv,reverse=True):
            if c>>(h-1)&1: c^=piv[h]
        if c:
            h=c.bit_length()
            for g in piv:
                if piv[g]>>(h-1)&1: piv[g]^=c
            piv[h]=c
    free=[i for i in range(M) if i+1 not in piv]
    sol=[]
    for f in free:
        v=1<<f
        for h,c in piv.items():
            if c>>f&1: v^=1<<(h-1)
        sol.append(v)
    # quotient basis
    Q=dict(cob); reps=[]
    for v in sol:
        r=red(Q,v)
        if r: reps.append(v); Q[r.bit_length()]=r
    # simple contacts as moves of questions: turn, shear, pairing contact
    X=lambda u,i:u>>(n+i)&1
    Z=lambda u,i:u>>i&1
    def mk(xs,zs): return sum(x<<(n+i) for i,x in enumerate(xs))|sum(z<<i for i,z in enumerate(zs))
    gens=[]
    for i in range(n):
        def t(u,i=i): x=[X(u,j) for j in range(n)]; z=[Z(u,j) for j in range(n)]; x[i],z[i]=z[i],x[i]; return mk(x,z)
        def s(u,i=i): x=[X(u,j) for j in range(n)]; z=[Z(u,j) for j in range(n)]; z[i]^=x[i]; return mk(x,z)
        gens+= [t,s]
    for i in range(n):
        for j in range(n):
            if i!=j:
                def c(u,i=i,j=j): x=[X(u,k) for k in range(n)]; z=[Z(u,k) for k in range(n)]; x[j]^=x[i]; z[i]^=z[j]; return mk(x,z)
                gens.append(c)
    perms=[[ix[tuple(sorted(g(a) for a in l))] for l in L] for g in gens]
    def act(p,v): return sum(1<<p[i] for i in range(M) if v>>i&1)
    import collections
    # quantum signs: product of Pauli operators, power of i
    def ph(u,v):
        e=0
        for i in range(n):
            a=(X(u,i),Z(u,i)); b=(X(v,i),Z(v,i))
            T={'XY':1,'YZ':1,'ZX':1,'YX':3,'ZY':3,'XZ':3}
            nm={(1,0):'X',(0,1):'Z',(1,1):'Y',(0,0):'I'}
            e+=T.get(nm[a]+nm[b],0)
        return e%4
    q=0
    for l,i in ix.items():
        p=ph(l[0],l[1]); assert p in(0,2)
        if p: q|=1<<i
    print('cells',n,'questions',N-1,'triples',M,'consistent sign tables 2^',len(sol),'classes 2^',len(reps))
    inv=[]
    for k in range(1<<len(reps)):
        v=0
        for i,r in enumerate(reps):
            if k>>i&1: v^=r
        if all(red(cob,act(p,v)^v)==0 for p in perms): inv.append(v)
    print(' unchanged by all simple contacts:',len(inv),'quantum among them:',any(red(cob,v^q)==0 for v in inv),'additive among them:',any(red(cob,v)==0 for v in inv),'quantum=additive:',red(cob,q)==0)
    # control: only turns and shears of single cells demanded
    inv2=0
    for k in range(1<<len(reps)):
        v=0
        for i,r in enumerate(reps):
            if k>>i&1: v^=r
        inv2+=all(red(cob,act(p,v)^v)==0 for p in perms[:2*n])
    print(' control, only single-cell contacts demanded:',inv2)
    if n==2:
        sq=set()
        for r in itertools.combinations(L,3):
            if len(set(sum(r,())))==9:
                S=set(sum(r,()))
                cs=[l for l in L if set(l)<=S and l not in r]
                if len(cs)==3: sq.add(frozenset(ix[l] for l in list(r)+cs))
        def cnt(v): return sum(sum(v>>i&1 for i in s)&1 for s in sq)
        H=collections.Counter()
        for k in range(1<<len(reps)):
            v=0
            for i,r in enumerate(reps):
                if k>>i&1: v^=r
            H[cnt(v)]+=1
        print(' squares',len(sq),'reversed squares: quantum',cnt(q),' histogram over classes',dict(H))
run(int(sys.argv[1]))
