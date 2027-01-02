"""Breadth search in the three-tick causal ball and infinite-grid checks."""
from collections import Counter
from itertools import combinations, product
from math import lcm

P, A = (0, 0, 0), (1, 0, 0)
R, Q = (0, -1, 0), (-1, 0, 0)
SEED = {(-1, -1, 0), (1, -1, 0)}
D = (-1, 1, 0)


def adjacent(p):
    x, y, z = p
    return {(x+1, y, z), (x-1, y, z), (x, y+1, z),
            (x, y-1, z), (x, y, z+1), (x, y, z-1)}


def step(old, now):
    seen = Counter(q for p in now for q in adjacent(p))
    return old ^ {p for p, s in seen.items() if ((s+1)//3) % 2}


def forward(seed, t=3):
    past, now = set(), seed
    out = [now]
    for _ in range(t):
        past, now = now, step(past, now)
        out.append(now)
    return out


def first_return(seed, cap=36):
    past, now = set(), seed
    for t in range(1, cap+1):
        past, now = now, step(past, now)
        if not past and now == seed:
            return t
    return None


def distance(p):
    return sum(abs(x-y) for x, y in zip(p, A))


def search():
    domain = sorted(p for p in product(range(-3, 5), repeat=3)
                    if distance(p) <= 3 and p not in (P, A))
    results = Counter()
    pairs = 0
    for pair in combinations(domain, 2):
        pairs += 1
        u = set(pair)
        zero = forward(u)
        if any({P, A} & q for q in zero[:3]) or A in zero[3]:
            continue
        ready = zero[1] & adjacent(P)
        enable = zero[2] & adjacent(A)
        if len(ready) != 1 or len(enable) != 1:
            continue
        for p in domain:
            if p in u or distance(p) != 3:
                continue
            one = forward(u | {p})
            if {P, A} & one[1] or P not in one[2] or A in one[2] or A not in one[3]:
                continue
            if one[2] & adjacent(A) != enable | {P}:
                continue
            if not ready <= one[1] or len(one[1] & adjacent(P)) != 2:
                continue
            a, b = first_return(u), first_return(u | {p})
            results[lcm(a, b) if a and b else None] += 1
    return pairs, results


def check():
    for b in (0, 1):
        seed = SEED | ({D} if b else set())
        t = forward(seed, 12)
        assert t[1] == {R} | ({Q} if b else set())
        assert (P in t[2]) == b and (A in t[3]) == b
        assert A not in t[2] and t[11] == set() and t[12] == seed
        assert first_return(seed) == (12 if b else 4)
        assert all(z == 0 and max(abs(x), abs(y)) <= 1 for q in t for x, y, z in q)
        assert max(map(len, t)) == len(seed)
        assert max(len(q) + len(r) for q, r in zip(t, t[1:])) == (5 if b else 3)
        for v in (0, 1):
            ready = (t[1] - {R}) | ({R} if v else set())
            assert (P in step(t[0], ready)) == (v and b)
            pointer = (t[2] - {P}) | ({P} if v else set())
            assert (A in step(t[1], pointer)) == v
        for missing in SEED:
            assert A not in forward(seed - {missing})[3]
    pairs, results = search()
    assert pairs == 1830 and results == Counter({12: 4, 24: 8, 36: 4})
    print("candidate pairs", pairs, "joint return periods and counts", sorted(results.items()))
    print("zero and one, 12 ticks, interventions and deletions checked")


if __name__ == "__main__":
    check()
