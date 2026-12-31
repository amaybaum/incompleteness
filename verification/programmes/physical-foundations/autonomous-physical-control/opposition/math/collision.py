"""Independent small adaptive game and a boundary test for unidentified delivery.
No imports from the research package. q0,q1 are the two low bits, then p0,p1.
"""
from itertools import combinations, product
from collections import Counter

phase = range(16)
nonzero = range(1,16)


def b(x, y):
    return (((x >> 2) & y) ^ ((y >> 2) & x)).bit_count() % 2


def flats():
    dirs = {frozenset((0,a,d,a^d)) for a,d in combinations(nonzero, 2) if not b(a,d)}
    return {frozenset(x^t for x in d) for d in dirs for t in phase}


def drift(f, x):
    p, q = divmod(x,4)
    if ((f >> q) & 1) and (p == 1 or p == 2):
        return x ^ 12
    return x


def welfare(points):
    # A slot at a designated address. Choose any conjugate readout pair and
    # a commuting exterior form, then either abstain or guess per exterior value.
    best = 0
    for costs in decoders:
        counts = [[0]*4 for _ in range(2)]
        for x in points:
            v = costs[x]
            counts[v>>2][v&3] += 1
        best = max(best, sum(max(sum(row), 2*max(row)) for row in counts))
    return best


def lookahead(points):
    # First informative inspection. Every atom on that branch becomes a uniform
    # pair in a coset of <k>. Two different cosets make one affine Lagrangian.
    # Pair distinct cosets greedily here by their maximum possible matching.
    best = 0
    for k in nonzero:
        branches = [[],[]]
        for x in points:
            branches[b(k,x)].append(min(x,x^k))
        if min(map(len,branches)) == 0:
            continue
        bound = 0
        for row in branches:
            n = len(row)
            pairs = min(n//2, n-max(Counter(row).values()))
            for x,y in combinations(set(row),2):
                assert frozenset((x,x^k,y,y^k)) in affine
            bound += 2*pairs + 2*(n-2*pairs)
        best = max(best,bound)
    return best


def game():
    assert len(affine) == 60 and len(decoders) == 360
    values = {}
    for f in phase:
        direct, future = 0,0
        for P in affine:
            pts = {drift(f, x) for x in P}
            assert len(pts) == 4
            direct = max(direct,welfare(pts))
            future = max(future,lookahead(pts))
        values[f] = direct,future
        expected = 4 if not f else (6 if (f & 6 == 0 or f & 9 == 0) else 8)
        assert direct == expected and future <= expected
    print('affine inputs',len(affine),'terminal decoders',len(decoders))
    print('max sum over four equal starts, direct / first informative read upper')
    print(sorted(values.items()))



def unidentified():
    # Both candidates are released. Body tags used only by the scorer.
    laws, wins = 0, Counter()
    for g,t,f in product((0,3),range(2),(1,2,4,8,6,9)):
        laws += 1
        # For this support there is a singleton on some line with q_B=b.
        z,b = next((r,s) for r,s in product(range(2),repeat=2)
                   if (f >> (r+2*s)) & 1)
        sigma = f ^ (15*t)
        # The selected body's q at each potential final address is fixed
        # by the law even though its actual address is not announced.
        known = [1-z,b] if t == 0 else [b,1-z]
        for a,h,u,v,w in product(range(2),repeat=5):
            state = [['A',a,h],['B',b,v],['R',0,u],['D',1,w]]
            def H(i):
                state[i][1],state[i][2] = state[i][2],state[i][1]
            def C(i,j):
                state[i][2] ^= state[j][2]
                state[j][1] ^= state[i][1]
            # Transfer contents by C. The physical specimen stays in A.
            C(0,2)
            C(2,0)
            C(0,2)
            H(2)
            H(0)
            # Filled drift in the original, unnormalised law.
            x,y = state[0][1],state[1][1]
            if (sigma >> (x+2*y)) & 1:
                state[0],state[1] = state[1],state[0]
            state[0][1],state[1][1] = (y,x) if t else (x,y)
            # No operation below reads the address. Both potential lanes get h.
            for i in (0,1):
                if a != known[i]:
                    C(3,i)
                H(i)
                C(2,i)
                H(i)
            which = next(i for i in (0,1) if state[i][0] == 'A')
            assert state[which] == ['A',a,h] and state[2][1] == h
            wins[which] += 1
    print('unidentified release laws',laws,'successes by actual lane',sorted(wins.items()))
    assert laws == 24 and wins == {0:384,1:384}
if __name__ == '__main__':
    affine = flats()
    decoders = [[b(a,x)+2*b(d,x)+4*b(k,x) for x in phase]
                for a,d,k in product(nonzero, repeat=3)
                if b(a,d) and not b(a,k) and not b(d,k)]
    game()
    unidentified()
