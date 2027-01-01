"""Fixed-graph tests for one randomly addressed late request."""
from collections import Counter
from itertools import product


def tick(state):
    return tuple((a ^ c ^ p, b) for (a,_),(b,p),(c,_) in zip(
        state[-1:]+state[:-1], state, state[1:]+state[:1]))


def best(rows, port, query):
    count = Counter((obs[port], xy[query]) for obs, xy in rows)
    return sum(max(count[z,0], count[z,1]) for z in product([0,1], repeat=2))


def ring():
    counts = Counter()
    rn = 0
    for orient in product(range(2), repeat=6):
        # At 1..6, code 0 means known current and 1 means known previous.
        rows = []
        for x, y, *h in product(range(2), repeat=8):
            aux = tuple((d*o, d*(1-o)) for d,o in zip(h,orient))
            start = ((x,y),) + aux
            out = tick(tick(start))
            if orient == (1,0,0,0,0,1):
                assert out[1][1] == out[-1][1] == x
            if orient == (0,1,0,0,1,0):
                assert out[1][0] == out[-1][0] == y
            rows.append((out,(x,y)))
            rn += 1
        n = [best(rows,i,j) for j in (0,1) for i in (1,-1)]
        assert sum(n) <= 3*len(rows)
        counts[tuple(n)] += 1
    print("Seven-site ring, two ticks, two assigned sites, starts", rn)
    print("X right, X left, Y right, Y left out of 256", sorted(counts.items()))


def geometry():
    # All abstract crossed-access patterns with 1 to 4 addresses.
    # Scores are centred strengths. Inputs for the two queries have
    # independent labels. Use every address distribution on a quarter grid.
    total = 0
    for n in range(1,5):
        works = []
        for a in range(1<<n):
            for b in range(1<<n):
                if all(i == j or not(a >> i & 1 and b >> j & 1)
                       for i in range(n) for j in range(n)):
                    works.append((a,b))
        def prob(a,w):
            return sum(t for i,t in enumerate(w) if a >> i & 1)
        weights = [w for w in product(range(5), repeat=n) if sum(w)==4]
        for u,v in product(weights, repeat=2):
            bestsum = max(prob(a,u) + prob(b,v) for a,b in works)
            assert bestsum == max([4] + [p+q for p,q in zip(u,v)])
            total += 1
    print("Weighted address comparisons", total)


def nonsymmetric():
    # Two ticks on one directed extra input edge, with known-zero current stock.
    # This tiny control checks the importance of the symmetric operator.
    # Site 1 receives a copy from 0, no return to 0. The time-1 new previous
    # at 0 is X. At 2, current 1 = Y and current 0 = X.
    for x,y,h in product((0,1), repeat=3):
        q0,p0,q1,p1 = (x,y,0,h)
        for _ in range(2):
            q0,p0,q1,p1 = p0,q0,p1^q0,q1
        assert (q0,q1) == (x,y)
    print("Directed two-site starts", 8)


if __name__ == "__main__":
    ring()
    geometry()
    nonsymmetric()
