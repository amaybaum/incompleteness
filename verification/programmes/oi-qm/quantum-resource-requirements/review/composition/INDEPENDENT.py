"""Independent exact small checks and simple power estimates. Standard library only."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import ceil, log, sqrt
from resource import getrusage, RUSAGE_SELF

if not __debug__:
    raise ValueError("Assertions must be enabled.")


def test_faces():
    for d in range(2, 258):
        slots = list(product(range(d), range(2)))
        for i in range(d):
            # Fix (i,0), send the other bit-zero slots to bit one.
            w = [(j, b ^ (i != j)) for j, b in slots]
            assert len(set(w)) == 2*d
            assert [j for j in range(d) if w[2*j][1] == 0] == [i]
        # Determine saturated c_m by the proven two closure rules only.
        known = {1}
        while 2*d not in known:
            more = known | {2*k for k in known if k <= d}
            more = set(range(1, max(more)+1))
            assert len(more) > len(known)
            known = more
        assert known == set(range(1, 2*d+1))
    print("Slot permutations and saturation recurrence verified for d=2..257.")
    for m in range(2, 14):
        n = m*m
        e = [[int(i == j) for i in range(n)] for j in range(n)]
        columns = [v[:] for v in e[:m]]
        labels = [(i,j,s) for i,j in combinations(range(m),2) for s in range(2)]
        for c,(i,j,s) in enumerate(labels, start=m):
            # Double the physical equal-population column for integer arithmetic.
            col = [a+b+2*z for a,b,z in zip(e[i], e[j], e[c])]
            columns.append(col)
        for r in range(1,m+1):
            keep = set(range(r)) | {c for c,(i,j,s) in enumerate(labels,start=m) if j < r}
            assert len(keep) == r*r
            for c in keep:
                col = columns[c][:]
                assert all(col[u] == 0 for u in range(n) if u not in keep)
                if c >= m:
                    i,j,s = labels[c-m]
                    col[i] -= 1
                    col[j] -= 1
                assert col == [int(c == u)*(1+(c >= m)) for u in range(n)]
    print("Integer pair tables and nested coordinate supports verified through m=13.")


def times(a,b):
    h,j,k,l = a
    p,q,r,s = b
    return h*p+j*r,h*q+j*s,k*p+l*r,k*q+l*s


def tr(a):
    return a[0],a[2],a[1],a[3]


def neg(a):
    return tuple(-v for v in a)


def test_plane_lifts():
    # Exhaust all directed X blocks in the eight symmetries of a square.
    # For each X solve for Y in the same finite set by the X,Y zero anticommutator.
    ortho = [(a,0,0,b) for a,b in product((-1,1),repeat=2)]
    ortho += [(0,a,b,0) for a,b in product((-1,1),repeat=2)]
    possible = {o:[v for v in ortho if times(v,tr(o)) == neg(times(o,tr(v)))] for o in ortho}
    assert all(len(v) == 2 for v in possible.values())
    for n in (2,3):
        pairs = list(combinations(range(n),2))
        triples = list(permutations(range(n),3))
        nx = nxy = 0
        for assignment in product(ortho, repeat=len(pairs)):
            x = dict(zip(pairs,assignment))
            x.update({(j,i):tr(x[i,j]) for i,j in pairs})
            if any(times(x[i,j],x[j,k]) != x[i,k] for i,j,k in triples):
                continue
            nx += 1
            for choices in product(*(possible[o] for o in assignment)):
                y = dict(zip(pairs,choices))
                y.update({(j,i):neg(tr(y[i,j])) for i,j in pairs})
                if any(times(y[i,j],x[j,k]) != y[i,k] for i,j,k in triples):
                    continue
                nxy += 1
                gauge = [(1,0,0,1)] + [x[0,i] for i in range(1,n)]
                aligned = {times(gauge[i],times(y[i,j],tr(gauge[j]))) for i,j in pairs}
                assert len(aligned) == 1
                assert aligned <= {(0,-1,1,0),(0,1,-1,0)}
        assert nx == 8**(n-1) and nxy == 2*nx
        print("Plane lift checks for n=%d: %d X assignments, %d compatible X,Y choices." % (n,nx,nxy))


def test_product_phases():
    # A single exactly represented angle assignment. Unit angle is 2π/10007.
    # Path consistency checks use assigned integer angle differences modulo 10007.
    # Finite checks do not prove the assertion for arbitrary phases.
    for dims in ((2,2,2),(3,3)):
        vertices = list(product(*map(range,dims)))
        def phase(x):
            return sum(2**(sum(dims[:i])+u) for i,u in enumerate(x))
        edges = []
        for u,v in combinations(range(len(vertices)),2):
            diff = [k for k,(a,b) in enumerate(zip(vertices[u],vertices[v])) if a != b]
            if len(diff) == 1:
                edges.append((u,v,phase(vertices[v])-phase(vertices[u]),diff[0]))
        accepted = 0
        for signs in product((1,-1), repeat=len(edges)):
            angles = [0]+[None]*(len(vertices)-1)
            for (u,v,a,k),s in zip(edges,signs):
                value = (angles[u]+s*a)%10007
                if angles[v] is not None and value != angles[v]:
                    break
                angles[v] = value
            else:
                assert None not in angles
                accepted += 1
                for k in range(len(dims)):
                    assert len({s for (u,v,a,i),s in zip(edges,signs) if k == i}) == 1
        assert accepted == 2**len(dims)
        print("Tensor signs",dims,accepted,"compatible choices of",2**len(edges))


def image(i,j):
    # Image under 5P of E_ij in M8 as a sparse dictionary.
    if i < 3 and j < 3:
        return {(i,j):5}
    if 3 <= i < 6 and 3 <= j < 6:
        if i == j:
            return {(k,k):2-(k == i-3) for k in range(3)}
        return {(i-3,j-3):-1}
    if i == j:
        return {(0,0):5}
    return {}


def test_projection():
    for i,j in product(range(8),repeat=2):
        y = image(i,j)
        assert sum(v for (a,b),v in y.items() if a == b) == 5*(i == j)
        assert all(image(a,b) == {(a,b):5} for a,b in y)
    for r in range(1,4):
        # Test P on the maximally entangled r-state within the second three-block.
        # The output ray tested is the matching state within the first block.
        score = F(sum(image(3+i,3+j).get((i,j),0) for i,j in product(range(r),repeat=2)),5*r*r)
        assert score == [F(1,5),F(0),F(-1,15)][r-1]
        print("Projection on M8. Schmidt rank",r,"expectation",score)
    print("TP and idempotence on all 64 units. General 2-positivity requires the argument in REVIEW.md.")


def test_approximate():
    # Restrict the qubit depolarizing example to diagonal entries.
    # Embedding and decoding after padding give the same dual product at every size.
    for k in range(1,9):
        t = F(1,2**k)
        def depol(x):
            return [(1-t)*u+t*sum(x)/2 for u in x]
        def star(x,y):
            return [u*v for u,v in zip(depol(x),depol(y))]
        x = [1,-1]
        one = [1,1]
        diff = [u-v for u,v in zip(star(star(x,x),one),star(x,star(x,one)))]
        assert diff == [t*(1-t)**2]*2
    print("Depolarizing decoder, padding sizes 2^k, k=1..8. Final associator coefficient",diff[0])


def rank_witness():
    # Dimension A <= c, D=6, K=30. Contrast rigorous thresholds with finite shot examples.
    k = 30
    for c in (3,5,6):
        r = 4*c
        threshold = 1/(1+sqrt(r*(k-1)/(k-r)))
        eta = F(int(1000*threshold),1000)
        assert F(k)/(1+(k-1)*(eta/(1-eta))**2) > r
        print("c=%d pair-only threshold %.8f, strict inequality at %s verified." % (c,threshold,eta))
    # Illustrative independent shots per bounded signed entry. Hoeffding + union.
    for k,delta in [(36,F(1,144)),(30,F(1,25))]:
        N = ceil(2*log(2*k*k/0.05)/float(delta)**2)
        print("Table side", k,"confidence margin",delta,"N per entry",N,"total individual shots",N*k*k)


if __name__ == "__main__":
    test_faces()
    test_plane_lifts()
    test_product_phases()
    test_projection()
    test_approximate()
    rank_witness()
    print("PASS")
    t = getrusage(RUSAGE_SELF)
    print("CPU seconds (upper next millisecond)",ceil(1000*(t.ru_utime+t.ru_stime))/1000)
