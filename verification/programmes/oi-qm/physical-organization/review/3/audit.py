"""Independent checks for the physical organization packet. Run under Python 3."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import log2, prod
from random import Random

def entropy_identity():
    # Store H of each subset as 2^(total_weight * H), exactly.
    ix = tuple(product(range(2),repeat=2))
    wrong = 0
    tested = 0
    for maps in product(ix,repeat=4):
        rows = [z+y for z,y in zip(ix,maps)]
        for w in ((1,1,1,1),(4,2,1,3),(5,0,0,5),(2,0,1,2)):
            n = sum(w)
            def H(columns):
                c = Counter()
                for row,mass in zip(rows,w):
                    c[tuple(row[i] for i in columns)] += mass
                return F(n**n,prod(k**k for k in c.values()))
            lhs = H([3])*H([0,1])/(H([1])*H([0,3]))
            base = H([3])/H([1])
            disturbance = H([0,2,3])/H([0,3])
            loss = H(range(4))/H([0,2,3])
            assert lhs == base*disturbance*loss
            assert (lhs==base) == (disturbance==1 and loss==1)
            if lhs != base*disturbance/loss:
                wrong += 1
                assert loss>1
            tested += 1
    print('Lossy balance exact checks',tested,'printed-sign failures',wrong)

def capacities():
    # All subspaces on two sites, interleaved current/previous bits.
    def subspaces():
        seen = {frozenset([0])}
        todo = list(seen)
        while todo:
            basis = todo.pop()
            yield basis
            for j in range(16):
                expanded = basis.union(i^j for i in basis)
                if expanded not in seen:
                    seen.add(expanded)
                    todo.append(expanded)
    def pairing(i,j):
        return ((i & (((j&5)<<1)|((j&10)>>1))).bit_count() % 2)
    def K(words,n):
        radical = sum(all(not pairing(i,j) for i in words) for j in words)
        rank = (len(words)//radical).bit_length()-1
        assert rank%2==0
        return 1<<(n+rank//2)
    count = 0
    for words in subspaces():
        k = K(words,2)
        assert len(words)<=k
        for shift in (0,2):
            fibres = Counter((v>>shift)&3 for v in words)
            reduced = K(set(fibres),1)
            assert max(fibres.values())*reduced<=k
            count+=1
    print('Two-site binary subspace projections',count)

def entropy(ws):
    n = sum(ws)
    return sum(x*log2(n/x) for x in ws if x)/n if n else 0

def machines():
    rng = Random(90266)
    words = tuple(product(range(4),repeat=3))
    c = tight = tails_bad = 0
    for q,r in product((2,3,4,8),range(1,13)):
        N = (1+r%3)*q
        sites = range(N)
        w = [rng.randrange(8) for _ in sites]
        w[0] = 12
        def perm():
            return rng.sample(sites,N)
        take = [[perm() for d in range(4)] for i in range(3)]
        # Output permutations depend on next data word. Its unused bit
        # is independent even when the physical valid sets overlap.
        emit = [[(perm(),perm()) for e in range(4)] for i in range(3)]
        for requests in product(range(2),repeat=3):
            c+=1
            record = []
            unique = set()
            for u in sites:
                for ds in words:
                    z = u
                    correct,valid,err = [],[],[]
                    for i,d in enumerate(ds):
                        a = take[i][d][z]
                        e = ds[i+1] if i<2 else 0
                        outputs = emit[i][e]
                        for j in range(2):
                            digit = outputs[j][a]%q
                            target = (d>>j)&1
                            correct.append(digit==target)
                            valid.append(digit<2)
                            err.append(int(digit==1)^target)
                        z = outputs[requests[i]][a]
                    unique.add((z,tuple(err)))
                    record.append((u,ds[-1],sum(correct),correct,valid,a))
            assert len(unique)==64*N
            # Conditional quantile bound using integer populations.
            comp = []
            for d in range(4):
                S = [sum(emit[2][0][j][a]%q==((d>>j)&1) for j in range(2)) for a in sites]
                for i in (1,0):
                    later = [d] if i==1 else range(4)
                    K = [sum(emit[i][e][j][a]%q<2 for j in range(2)) for a in sites for e in later]
                    assert len(S)==len(K)
                    S = [v+(b&((1<<k)-1)).bit_count()
                         for v,k in zip(sorted(S),sorted(K)) for b in range(4)]
                actual = [h for u,f,h,*_ in record if f==d]
                assert len(actual)==len(S) and sum(actual)==sum(S)
                for t in range(7):
                    assert sum(max(0,h-t) for h in actual) <= sum(max(0,h-t) for h in S)
                comp.append(sum(x*y for x,y in zip(sorted(w*16),sorted(S))))
            rough = [b.bit_count() if a%q<2 else 0 for a in sites for b in range(64)]
            actual = sum(w[u]*h for u,d,h,*_ in record)
            cap = sum(x*y for x,y in zip(sorted(w*64),sorted(rough)))
            assert actual<=sum(comp)<=cap
            tight += int(sum(comp)<cap)
            tails_bad += int(any(sum(h>=t for u,d,h,*_ in record)>sum(h>=t for h in rough)
                                 for t in range(1,7)))
            # Numerical entropy test including the terminal acquired state.
            final = [0]*N
            for u,d,h,hits,valid,a in record:
                final[a] += w[u]
            cost = log2(N)-entropy(final)
            for i in range(6):
                bins = [0,0]
                for u,d,h,hits,valid,a in record:
                    if valid[i]:
                        bins[int(hits[i])]+=w[u]
                cost += sum(bins)*(1-entropy(bins))/(64*sum(w))
            assert cost<=log2(N)-entropy(w)+1e-10
    print('Three-step weighted schedules',c,'strict refinements',tight,'failed tail extrapolations',tails_bad)

def access():
    def law(kind):
        data = Counter()
        for h,x,y,z in product(range(2),repeat=4):
            r = (z,h,h^x,h^y)[kind]
            for ref in (0,1):
                if ref==r:
                    for extra,j in product(range(2),repeat=2):
                        answer = (h if extra else 1)*(x,y)[j]
                        data[r,extra,j,answer]+=1
        return data
    p = law(0)
    for kind in range(1,4):
        d = law(kind)
        assert all(p[r,0,j,a]==d[r,0,j,a] for r,j,a in product(range(2),repeat=3))
        expected = [{0,1},{0},{1}][kind-1]
        assert {j for j in range(2) if p[1,1,j,1]!=d[1,1,j,1]}==expected
    print('Joint reference examples verified')

entropy_identity()
capacities()
machines()
access()
