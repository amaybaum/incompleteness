"""Terminal observations on finite H,C orbits. Exact enumeration."""
from collections import deque
from fractions import Fraction

def exchange(w, i):
    delta = ((w >> (2*i)) ^ (w >> (2*i+1))) & 1
    return w ^ ((delta * 3) << (2*i))

def reciprocal(w, i, j):
    q = (w >> (2*i)) & 1
    p = (w >> (2*j+1)) & 1
    return w ^ (q << (2*j)) ^ (p << (2*i+1))

def mask(n, choice):
    return sum(1 << (2*i + ((choice >> i) & 1)) for i in range(n))

def orbit(n):
    # Interleaved bits. Initial q = 0, all p available.
    start = frozenset(w for w in range(1 << (2*n)) if not w & mask(n, 0))
    seen = {start}
    todo = deque([start])
    actions = [(i,j) for i in range(n) for j in range(n)]
    while todo:
        L = todo.popleft()
        for i,j in actions:
            if i == j:
                K = frozenset(exchange(w,i) for w in L)
            else:
                K = frozenset(reciprocal(w,i,j) for w in L)
            if K not in seen:
                todo.append(K)
                seen.add(K)
    return start, seen

def classes(directions, read):
    return len({w & read for w in directions})

orbits = [orbit(n) for n in range(5)]
assert [len(o[1]) for o in orbits] == [1,2,6,30,270]
print("n t e directions settings trials maximum-frozen maximum-delayed")
total, probes = 0, 0
for n in range(1,5):
    for t in range(1,n+1):
        e = n-t
        untouched, obs = orbits[e]
        bestF, bestD = 0,0
        trials = 0
        for L in orbits[n][1]:
            # Each exterior readout is classified by its invisible subspace.
            # The inverse word runs through the same orbit.
            residual = {R: [w for w in L if (w >> (2*t)) in R] for R in obs}
            K = [w for w in L if (w >> (2*t)) == 0]
            k = len(K).bit_length()-1
            assert (1 << k) == len(K) and k >= t-e
            f,d = 0,0
            for c in range(1 << t):
                read = mask(t,c)
                frozen = classes(residual[untouched],read)
                delayed = min(classes(xs,read) for xs in residual.values())
                full = classes(K,read)
                assert delayed == full <= frozen
                f += (1 << t)//frozen
                d += (1 << t)//delayed
                trials += 1
                probes += len(obs)
            F,D = Fraction(f,4**t), Fraction(d,4**t)
            assert F <= Fraction(3,4)**t
            assert D <= Fraction(3,4)**k
            bestF,bestD = max(F,bestF),max(D,bestD)
        total += trials
        assert bestF == Fraction(3,4)**t
        assert bestD == Fraction(3,4)**max(t-e,0)
        print(n,t,e,len(orbits[n][1]),1 << t,trials,bestF,bestD)
print("direction, cut and setting triples",total)
print("exterior kernel comparisons",probes)
