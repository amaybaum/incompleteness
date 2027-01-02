"""Independent finite checks for a single fixed readout. Python 3.11+."""
from collections import Counter, deque
from itertools import combinations, product
from math import comb, lcm, log, log2, prod

def sizes(n):
    # Letters per parity, diagonal lower bound rounded up, and book counts.
    m = 2**n
    K = -(-(17**n)//(5**n))
    assert (K-1)*20**n < 4**n*17**n <= K*20**n
    k,r = divmod(K,m)
    assert k and k + int(r>0) <= m
    D = m*lcm(comb(m,k),comb(m,k+1) if r else 1)
    each = {k:(m-r)*(D//(m*comb(m,k)))}
    if r:
        each[k+1] = r*(D//(m*comb(m,k+1)))
    assert sum(c*comb(m,s) for s,c in each.items())==D
    return m,K,D,each

# A supply is a Hamming-weight profile of one random book. A demand is
# the desired total mass of a Hamming shell. Edges mean availability.
# Integral flow on counts yields a rational randomized encoder.
def route(supply,demand):
    src, sink = 'S','T'
    g = {}
    def add(a,b,c):
        g.setdefault(a,{})[b] = c
        g.setdefault(b,{})[a] = 0
    for p,w in supply.items():
        add(src,p,w)
        for h,available in enumerate(p):
            if available:
                add(p,h,w)
    for h,w in enumerate(demand):
        add(h,sink,w)
    total = sum(demand)
    assert total == sum(supply.values())
    while total>0:
        level = {src:0}
        q = deque([src])
        while q:
            a = q.popleft()
            for b,c in g[a].items():
                if c and b not in level:
                    q.append(b)
                    level[b] = level[a]+1
        assert sink in level
        adj = {a:[b for b in g[a] if level.get(b)==level[a]+1] for a in level}
        def push(a,t):
            if a==sink:
                return t
            while adj[a]:
                b = adj[a][-1]
                if g[a][b]:
                    v = push(b,min(t,g[a][b]))
                    if v:
                        g[a][b] -= v
                        g[b][a] += v
                        return v
                adj[a].pop()
            return 0
        while total and (v:=push(src,total)):
            total -= v
    # Verify the resulting nonnegative flows directly.
    for p,w in supply.items():
        assert sum(g[h][p] for h,c in enumerate(p) if c)==w
    for h,w in enumerate(demand):
        assert sum(g[h][p] for p in supply if p[h])==w
        assert all(g[h][p]>=0 for p in supply if p[h])

def primal(n):
    m,K,D,each = sizes(n)
    shells = [comb(n,h) for h in range(n+1)]
    demand = [c*3**h*17**(n-h)*D for h,c in enumerate(shells)]
    supply = {p:each[sum(p)]*20**n*prod(comb(c,j) for c,j in zip(shells,p))
              for p in product(*(range(c+1) for c in shells)) if sum(p) in each}
    route(supply,demand)
    return K,len(supply)

# For fixed subset size t, the incidence probability does not depend
# on its members. The hardest t masks are therefore the t heaviest.
# No conditional-hazard inequalities or order lottery are needed here.
def dual(n):
    m,K,D,each = sizes(n)
    misses = {s:comb(m,s) for s in each}
    remaining = 20**n
    u = m
    strict = 0
    for h in range(n+1):
        mass = 17**(n-h)*3**h
        for _ in range(comb(n,h)):
            remaining -= mass
            for s in misses:
                misses[s],residue = divmod(misses[s]*(u-s),u)
                assert residue==0
            u -= 1
            gap = remaining*D - sum(misses[s]*c for s,c in each.items())*20**n
            assert gap>=0
            strict += gap>0
    assert u==remaining==gap==0
    return m,strict

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def det(a,b,c):
    return sum(a[i]*(b[(i+1)%3]*c[(i+2)%3]-b[(i+2)%3]*c[(i+1)%3])
               for i in range(3))

def qcheck():
    # Split effects across nonorthogonal columns. Each vector is scaled
    # by 1/sqrt(27). Some sampled triples collapse to shorter lists.
    U = [(3,0,0),(0,3,0),(0,0,3),(1,2,2),(2,1,-2),(2,-2,1),
         (-1,2,2),(-2,1,-2),(-2,-2,1)]
    label = [0,1,2,0,3,4,1,3,4]
    rows = list(zip(*U))
    for i,j in product(range(3),repeat=2):
        assert dot(rows[i],rows[j])==27*(i==j)
    lists = Counter()
    for J in combinations(range(9),3):
        d = det(*(U[i] for i in J))
        if d:
            lists[frozenset(label[i] for i in J)] += d*d
    assert sum(lists.values())==27**3
    assert min(map(len,lists))<3
    tests = 0
    for m in range(32):
        T = {i for i in range(5) if m>>i & 1}
        hit = sum(p for L,p in lists.items() if L&T)
        rest = [[sum(u[i]*u[j] for u,l in zip(U,label) if l not in T)
                 for j in range(3)] for i in range(3)]
        assert 27**3-hit == det(*rest)
        for x in product((-1,0,1),repeat=3):
            if any(x):
                p = sum(dot(x,u)**2 for u,l in zip(U,label) if l in T)
                assert p*27**3 <= 27*dot(x,x)*hit
                tests += 1
    print('rank-three example, distinct lists',len(lists),'state/set comparisons',tests)

def oscillation():
    # Odd blocks use one persistent 3/20 mask each. Even blocks are iid.
    # Each distinct draw contributes one independent unit of surprise.
    p = 3/20
    h = -p*log2(p)-(1-p)*log2(1-p)
    variance = p*(1-p)*log2((1-p)/p)**2
    last = draws = 0
    print('end length, draw count, E[Z], Var[Z], log2(B)/n, upper rate')
    for j in range(1,7):
        n = 2**(2**j)
        draws += 1 if j%2 else n-last
        last = n
        peak = 2 + log2(1-p)*draws/n
        upper = min(2.0,peak+log2(4*(2*n+1)*log(2)+2)/n)
        print(n,draws,f'{2-h*draws/n:.7f}',f'{variance*draws/n**2:.3g}',
              f'{peak:.7f}',f'{upper:.7f}')

print('independent shell flow (K, profiles) from n=0 to n=5')
print([primal(i) for i in range(6)])
controls = [dual(i) for i in range(16)]
print('list inequalities n=0..15, total and strict',sum(x for x,_ in controls),
      sum(y for _,y in controls))
qcheck()
oscillation()
