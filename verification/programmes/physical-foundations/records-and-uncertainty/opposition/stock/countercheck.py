"""Independent exact controls. Standard library, no input files."""
from functools import cache
from fractions import Fraction
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Run without Python optimization")

def dot(a, b):
    return (a & b).bit_count() & 1

def span(forms):
    space = {0}
    for f in forms:
        space.update([v ^ f for v in space])
    return frozenset(space)

def closure(n):
    # Full 2n by 2n matrix on inputs in order q followed by p.
    identity = tuple(1 << i for i in range(2*n))
    pending, seen = [identity], {identity}
    while pending:
        m = pending.pop()
        yield m
        for i, j in product(range(n), repeat=2):
            a = list(m)
            if i == j:
                a[i], a[n+i] = a[n+i], a[i]
            else:
                a[j] ^= a[i]
                a[n+i] ^= a[n+j]
            u = tuple(a)
            if u not in seen:
                seen.add(u)
                pending.append(u)

def events(n, q, t):
    # Candidate maximal success sets for a specified physical target.
    P = range(1 << n)
    bits = range(1, 1 << n)
    if not q and t == 3:
        for b, d in combinations(bits, 2):
            yield frozenset(x for x in P if dot(x, b) and dot(x, d))
    else:
        for v in bits:
            if not q:
                parities = [int(t != 0)]
            elif v == q:
                parities = [int(t == 3)] if t else []
            else:
                parities = [0, 1]
            for e in parities:
                yield frozenset(x for x in P if dot(v, x) == e)

def admissible(n, q, t, x, z):
    # x wins, z loses, and their exterior readings agree.
    if not q:
        return bool(z if t == 0 else x if t != 3 else x and z)
    if n == 1:
        return t == 3 if x else t in (1, 2)
    return not (n == 2 and t == 3 and not dot(q, x ^ z) and (not x or not z))

def physical(n):
    P = range(1 << n)
    M = (1 << n) - 1
    frames, total = set(), 0
    codim = [set() for _ in range(n)]
    for u in closure(n):
        total += 1
        for a in u:
            assert not dot(a & M, a >> n)
        for k in range(1, n+1):
            exterior = span(i >> n for i in u[k:n])
            joint = span([*exterior, *(i >> n for i in u[:k]+u[n:n+k])])
            assert len(joint) == (len(exterior) << k)
            if len(exterior) == 1 << (n-k):
                codim[k-1].add(exterior)
            if k == 1:
                frames.add((u[0], u[n], exterior))
    assert total == [0, 2, 72, 40320][n]
    @cache
    def cells(E):
        residues = {}
        for x in P:
            residues.setdefault(tuple(dot(v,x) for v in E), set()).add(x)
        return tuple(frozenset(xs) for xs in residues.values())
    rows, pairs = 0, 0
    for q in P:
        exact, branches = [set() for _ in range(4)], [set() for _ in range(4)]
        for a,b,E in frames:
            possible = {}
            for x in P:
                w = q + (x << n)
                t = 2*dot(w,a) + dot(w,b)
                possible.setdefault(t,set()).add(x)
            for t, accepted in possible.items():
                good = frozenset(accepted)
                exact[t].add(good)
                for cell in cells(E):
                    wins = cell & good
                    if wins:
                        assert len(cell) == 2*len(wins)
                        branches[t].add((wins,cell-good))
        for t in range(4):
            theoretical = set(events(n,q,t))
            assert theoretical <= exact[t]
            assert all(any(a <= b for b in theoretical) for a in exact[t])
            witnesses = {(next(iter(w)), next(iter(l))) for w,l in branches[t] if len(w)==1}
            assert witnesses == {(x,z) for x in P for z in P if x!=z and admissible(n,q,t,x,z)}
            for w,l in branches[t]:
                assert any(all((x^d) in l and (x,x^d) in witnesses for x in w)
                           for d in range(1,1<<n))
            rows += len(branches[t])
            pairs += len(witnesses)
    print("n",n,"full matrices",total,"single-site frames modulo exterior basis and offsets",
          len(frames),"maximal exterior spans by k",list(map(len,codim)))
    print("all q and prescribed targets, distinct nonempty scored branches",rows,
          "of which oriented pairs",pairs)

def affine_cells():
    # Scan all nonempty subsets. Translating an affine set gives a subspace.
    layers = {j: [] for j in (1,2,4,8,16)}
    for mask in range(1,1<<16):
        n = mask.bit_count()
        if n not in layers:
            continue
        base = (mask & -mask).bit_length()-1
        translated = {x ^ base for x in range(16) if mask >> x & 1}
        if all(a ^ b in translated for a,b in combinations(translated,2)):
            layers[n].append(mask)
    cuts = {m:[(h,m^h) for h in layers[k//2] if h & m == h and h < (m^h)]
            for k in (2,4,8,16) for m in layers[k]}
    assert all(len(cuts[m])==m.bit_count()-1 for m in cuts)
    return layers,cuts

def run(word, q, p):
    for i,j in word:
        if i==j:
            h = ((q ^ p)>>i)&1
            q ^= h<<i
            p ^= h<<i
        else:
            q ^= ((q>>i)&1)<<j
            p ^= ((p>>j)&1)<<i
    return q,p

def adaptive():
    layers, cuts = affine_cells()
    assert list(map(len,layers.values())) == [16,120,140,30,1]
    def mass(m, w):
        return sum(v for x,v in enumerate(w) if m>>x & 1)
    iid = [1<<(4-x.bit_count()) for x in range(16)]
    for j,k in enumerate((16,8,4,2)):
        score = max(Fraction(mass(h,iid),mass(m,iid)) for m in layers[k]
                    for split in cuts[m] for h in split)
        assert score == Fraction(2**(j+1),1+2**(j+1))
        print("flag rank",j,"cells",len(layers[k]),"splits",
              sum(len(cuts[m]) for m in layers[k]),"maximum",score)
    for heavy in ({0,2,5,10,11,13,14},{0,2,4,5,8,11,12,14}):
        w = [1+int(x in heavy) for x in range(16)]
        best = {m: max(mass(h,w) for h in cuts[m][0]) for m in layers[2]}
        for k in (4,8,16):
            for m in layers[k]:
                best[m] = max(best[a]+best[b] for a,b in cuts[m])
        mean = max(sum(max(w[x],w[x^d]) for x in range(16) if x < (x^d)) for d in range(1,16))
        print("law mass",sum(w),"fixed",mean,"adaptive",best[65535])
        assert (sum(w),mean,best[65535]) in ((23,14,15),(24,15,16))
    versions = ([],[(0,1),(1,0),(0,1)],[(0,1)],[])
    recovered = set()
    for x in range(16):
        for u,word in enumerate(versions):
            q,p = run([(2,2),(3,3)]+word,0,x)
            assert q == x&12
            if q>>2 == u and not (p&1):
                recovered.add(x)
    assert recovered == heavy
    print("protected switch succeeds on",sorted(recovered))
    for n in range(1,5):
        count, strict = 0, 0
        for top in combinations(range(1<<n),1<<(n-1)):
            count += 1
            if len({a^b for a,b in combinations(top,2)}) == (1<<n)-1:
                strict += 1
            if n == 4:
                mask = sum(1<<x for x in top)
                assert any((mask & h).bit_count()==4 for h,_ in cuts[65535])
        assert bool(strict)==(n==4)
        print("n",n,"top halves",count,"no separating shift",strict)
    # The eligible event is one visible parity, with three more input differences.
    weight = ok = 0
    for x in range(32):
        q,p = run([g for i in range(1,5) for g in ((i,0),(i,i))],0,x)
        if not q & 2:
            weight += 1<<(5-x.bit_count())
            if (p&1) == (q & 28 == 28):
                ok += 1<<(5-x.bit_count())
    assert Fraction(ok,weight)==Fraction(112,135)
    print("one physical flag plus nonlinear decoder",Fraction(ok,weight))

def boundary():
    for x in range(4):
        q,p = run([(0,0),(0,1),(0,0)],0,x)
        assert (q & 1,p & 1,q>>1,p>>1) == (x>>1,x&1,x&1,x>>1)
    counts = [0,0]
    for x in range(16):
        q,p = run([(0,0),(0,1)],8,x)
        branch = (q>>1)&1
        counts[branch] += 1
        for forced in range(2):
            end,hid = run(([(3,2)] if forced else [])+[(0,1),(0,0)],q,p)
            assert end == 8+4*forced
            assert int((hid&1)==forced) == int(branch==forced)
            assert (hid&1) == (x&1)
    assert counts==[8,8]
    print("copy correction 4 starts, unrestricted meter switch 16 starts, 2 forced paths")
    for n in (2,3):
        def D(a):
            x,y,z = (a>>i&1 for i in range(3))
            if n==2:
                return x^y^(y<<1)
            return (x^y^z^(y*z)) + 2*(y^z^(z*x)) + 4*(z^(x*y))
        def charge(w):
            return dot(w & ((1<<n)-1), w>>n)
        V = range(1<<(2*n))
        F = [w ^ (D(w)<<n) for w in V]
        assert len(set(F)) == len(V)
        for x,y in product(V, repeat=2):
            delta = charge(x^y) ^ charge(F[x]^F[y])
            assert delta == int(bool((x^y)&((1<<n)-1)))
        print("one-use OR defect",n,"sites",len(V)**2,"ordered pairs")
    # A bare visible addition has a nontransitive zero-defect relation.
    def bare(w):
        return w ^ ((w & 1)<<1)
    def Q(w):
        return dot(w & 3,w>>2)
    assert [Q(x^y)^Q(bare(x)^bare(y)) for x,y in ((0,1),(0,8),(1,8))] == [0,0,1]
    print("bare write fails transitivity on labels 0, 1, 8")

if __name__=="__main__":
    for n in (1,2,3):
        physical(n)
    adaptive()
    boundary()
