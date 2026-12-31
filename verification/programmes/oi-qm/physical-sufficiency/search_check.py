"""Independent finite controls for #2092. Python standard library only."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb
import json


def binary_tree(policy, d, word, healthy):
    """Complete adaptive policy with d clean feedback bits supplied by the tape."""
    i = 0
    seen = set()
    for step in range(d):
        w = policy[i]
        if w == word:
            return 1
        seen.add(w)
        i = 2*i + 1 + healthy[step]
    return 0


def controls():
    schedules = trees = wheels = sets = adaptive = coherent = 0
    for n in range(1, 6):
        for t in range(n+2):
            for policy in product(range(n), repeat=t):
                success = [int(h in policy) for h in range(n)]
                assert sum(success) == len(set(policy)) <= min(n, t)
                schedules += 1
            wordsets = [set((s+i) % n for i in range(t)) for s in range(n)]
            for h in range(n):
                assert sum(h in seen for seen in wordsets) == min(n, t)
                wheels += 1
            for k in range(1, n+1):
                for marks in combinations(range(n), k):
                    c = sum(not set(q).isdisjoint(marks)
                            for q in combinations(range(n), min(n,t)))
                    p = F(c, comb(n,min(n,t)))
                    assert p == 1-F(comb(n-min(n,t),k), comb(n,k))
                    sets += 1
        for h in range(n):
            assert sum((h-s) % n+1 for s in range(n))*2 == n*(n+1)

    for n in (2,3,4):
        d = 3
        for f in product(range(n), repeat=2**d-1):
            rates = [0]*n
            for tape in product(range(2), repeat=d):
                weight = 2**sum(tape)
                for i in range(n):
                    rates[i] += weight*binary_tree(f,d,i,tape)
                adaptive += 1
            assert sum(rates) <= min(n,d)*3**d
            assert min(rates)*n <= min(n,d)*3**d
            trees += 1

    # Clean coherent oracle flips exactly one component. Amplitudes are
    # multiples of 1/sqrt(n), so independent exact rational checks suffice.
    for n in [2, 4, 8, 16, 32, 64]:
        for h in range(n):
            z = [F(1)]*n
            for t in range(6):
                assert sum(a*a for a in z)==n
                assert z[h]**2 <= (2*t+1)**2
                if n == 4 and t == 1:
                    assert z[h]**2 == 4
                if t == 1:
                    assert z[h] == 3-F(4,n)
                z[h] = -z[h]
                twice = 2*sum(z)/n
                z = [twice-a for a in z]
                coherent += 1

    # Two equally likely legal observations when viewed separately.
    # The pair can reveal the location if the joint law is left unrestricted.
    for n in [2,4,8,16]:
        for h in range(n):
            pairs = [(a,(a+h)%n) for a in range(n)]
            assert sorted(b for _,b in pairs)==list(range(n))
            assert all((b-a)%n == h for a,b in pairs)
    return dict(passed=True, schedules=schedules, wheels=wheels,
                marked_subsets=sets, adaptive_policies=trees,
                feedback_tapes=adaptive, coherent_states=coherent)


if __name__ == "__main__":
    print(json.dumps(controls(), sort_keys=True))
