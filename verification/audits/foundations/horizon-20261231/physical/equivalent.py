"""Small direct tests of the gate, single-bit experiment, and finite K-center bound."""
from itertools import combinations, permutations, product
from collections import Counter


def gate(s, c):
    p, y = s
    x, w, a, h = c
    p ^= w & x
    if a:
        y ^= p
        p, h = h, p
    return (p, y), (x, w, a, h)


def trial(x, j, mark=1, fire=1):
    # Cyclic shift of the entire ring, so a used slot is retained.
    ring = [(b, mark * int(i == j), 0, 0) for i, b in enumerate(x)]
    ring.append((0, 0, fire, 0))
    s = (0, 0)
    for t in range(len(ring)):
        s, c = gate(s, ring[0])
        if t < len(x):
            assert s == (mark*x[j]*int(t >= j), 0)
        ring = ring[1:] + [c]
    assert ring[-1][3] == x[j]*mark*fire
    return s


def station():
    images = {gate(s, c) for s in product((0,1),repeat=2) for c in product((0,1),repeat=4)}
    assert len(images) == 64
    ntests = 0
    for n in range(1,9):
        for x in product((0,1), repeat=n):
            for j in range(n):
                assert trial(x,j) == (0,x[j])
                assert trial(x,j,mark=0) == (0,0)
                assert trial(x,j,fire=0) == (x[j],0)
                ntests += 1
    print("reversible inputs",len(images),"queries and two ablations each",ntests)


def centres():
    # Exact minimum total Hamming distance over all lists of K distinct centres.
    cases = []
    for n in range(1,5):
        u = range(2**n)
        for k in range(1,min(len(u),4)+1):
            loss, best = min((sum(min((x^z).bit_count() for z in cand) for x in u),cand)
                              for cand in combinations(u,k))
            cases.append((n,k,loss))
            for a,b in ((1,0),(2,1),(3,2),(7,3)):
                values = [sum(a**(n-(x^z).bit_count())*b**(x^z).bit_count()
                              for z in best) for x in u]
                assert sum(values) == k*(a+b)**n
                assert 2**n * min(values) <= k*(a+b)**n
            if n == 3 and k == 2:
                # One retained index bit with an independent shared setup.
                errors = Counter()
                for x in u:
                    for mask in u:
                        for perm in permutations(range(n)):
                            w = sum((((x^mask)>>s)&1) << t for t,s in enumerate(perm))
                            z = min(best,key=lambda v:(v^w).bit_count())
                            for t,s in enumerate(perm):
                                errors[x,s] += ((z^w)>>t)&1
                assert loss == 6 and set(errors.values()) == {12} and len(errors) == 24
    assert len(cases) == 14 and (4,4,12) in cases
    print("K-center total distances",cases)
    print("n=3, K=2, 24 tests x 48 shared settings each, 12 misses per test")


def weak_bias():
    # K=N+1 construction, integer counts over 2N(N+1) equiprobable seeds.
    checked = 0
    for n in range(1,11):
        den = 2*n*(n+1)
        for x in product((0,1),repeat=n):
            signs = [2*j-1 for j in x]
            w0 = 2*n-sum(signs)
            w = [w0+(n+1)*s for s in signs]
            assert min(w+[w0]) >= 0 and sum(w)+w0 == den
            for j,s in enumerate(signs):
                assert sum(w)+w[j] == den+s*(n+1)
                checked += 1
    print("K=N+1, bias 1/(4N) coordinate checks", checked)


if __name__ == "__main__":
    station()
    centres()
    weak_bias()
