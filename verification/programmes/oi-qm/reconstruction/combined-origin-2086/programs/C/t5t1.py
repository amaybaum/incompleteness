import itertools, random
random.seed(3)
def om(x,y,n): # coordinates q_i=bit 2i, p_i=bit 2i+1
    return sum((x>>2*i&1)*(y>>2*i+1&1)+(y>>2*i&1)*(x>>2*i+1&1) for i in range(n))&1
def lag(n):
    V=range(1,4**n); L=set()
    def ext(S):
        if len(S)==2**n: L.add(frozenset(S)); return
        for x in V:
            if x not in S and all(om(x,y,n)==0 for y in S): ext(S|{x^y for y in S})
    ext(frozenset([0])); return L
for n in(1,2):
    L=lag(n); T={frozenset(x^z for x in l) for l in L for z in range(4**n)}; N=4**n
    print("cells",n,"sharp balanced states",len(T))
    # all permutations keeping T: backtracking, checking every completed block and every partial block
    by=[[b for b in T if max(b)==i] for i in range(N)]
    sub={frozenset(s) for b in T for k in range(1,2**n+1) for s in itertools.combinations(b,k)}
    part=[[tuple(x for x in b if x<=i) for b in T if i in b] for i in range(N)]
    sols=[];g=[0]*N
    def bt(i,used):
        if i==N: sols.append(tuple(g)); return
        for v in range(N):
            if used>>v&1: continue
            g[i]=v
            if all(frozenset(g[x] for x in p) in sub for p in part[i]): bt(i+1,used|1<<v)
    bt(0,0)
    aff=sum(all(g[x^y]==g[x]^g[y]^g[0] for x in range(N) for y in range(N)) for g in sols)
    sym=sum(all(om(g[x]^g[0],g[y]^g[0],n)==om(x,y,n) for x in range(N) for y in range(N)) for g in sols)
    print("  maps keeping all of them:",len(sols),"additive:",aff,"conserve the form:",sym)
# dropping hypotheses, two cells: keep only states of a smaller family (products of single-cell states)
n=2;N=16;L=lag(2)
prod={frozenset(a|b<<2 for a in A for b in B) for A in({0,1},{0,2},{0,3}) for B in({0,1},{0,2},{0,3})}
def test(g,F): return all(frozenset(g[x] for x in b) in F for b in F)
Tall={frozenset(x^z for x in l) for l in L for z in range(N)}
ctl=[x if not x&1 else x^((x&1)<<2) for x in range(N)]
print("control: controlled shift is not caught by T5 (additive, fails form):",test(ctl,Tall))
# T1: random trials. cells 0..2 + memory cell 3
n=4
def transv(a): return lambda x:x^(a if om(a,x,n) else 0)
def rnd_sp(cells,k=8):
    m=sum(3<<2*c for c in cells); A=[random.getrandbits(8)&m for _ in range(k)]
    def f(x):
        for a in A:
            if om(a,x,n): x^=a
        return x
    return f
def forms_rank(pts,mask):
    fs=[f for f in range(256) if f&~mask==0 and len({bin(f&x).count('1')&1 for x in pts})==1]
    # f acts by dot product; form on functionals: same pairing
    ind=[]
    for f in fs:
        r=f
        for y in ind:r=min(r,r^y)
        if r: ind.append(r)
    M=[sum(om(a,b,n)<<i for i,b in enumerate(ind)) for a in ind];b=[]
    for x in M:
        for y in b:x=min(x,x^y)
        if x:b.append(x)
    return len(b)
import collections
def trial(bad):
    V=[random.getrandbits(8) for _ in range(random.randrange(1,6))]
    pts=[x for x in range(256) if all(bin(v&x).count('1')&1==0 for v in V)]
    r0=forms_rank(pts,255); A=rnd_sp(range(4)); B0,B1=rnd_sp(range(3)),rnd_sp(range(3)); C=rnd_sp(range(4)); C0=rnd_sp(range(3))
    pts=[A(x) for x in pts]; w=-1
    for m in(0,1):
        q=[((B1 if m else B0)(x)) for x in pts if x>>6&1==m]
        if not q: continue
        q=[(C if bad else C0)(x) for x in q]      # bad: the memory cell, p included, is used again
        w=max(w,forms_rank(q,63 if not bad else 255))
    return w-r0
print("T1 random trials, rank change, rule kept:",collections.Counter(trial(False) for _ in range(250)))
print("T1 control, memory used again:",collections.Counter(trial(True) for _ in range(250)))
