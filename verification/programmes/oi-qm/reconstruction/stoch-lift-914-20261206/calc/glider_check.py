"""Independent checker for glider certificates of RESULT-INTERIM section 8.4 (imports nothing
from glider_search.py). Pure-Python set simulation of the majority rule (at least 4 of 6).

Usage: python3 -I glider_check.py CANDIDATES.json
Each candidate: {"v1": [[x,y,z],...], "v2": [...], "s0": int, "P": int, "w": [a,b,c]}.
Checks (C1)-(C4) exactly and prints one line per candidate. Also runs its own negative control:
a pair and its exact translate pass (C1); the same with one site mutated fails.
"""
import json, sys

NB = [(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]

def step(u, w):
    cnt = {}
    for (a,b,c) in u:
        for (d,e,f) in NB:
            k = (a+d, b+e, c+f); cnt[k] = cnt.get(k, 0) + 1
    trig = {k for k, n in cnt.items() if n >= 4}
    return trig ^ w

def even(j): return all(t % 2 == 0 for t in j)
def shift(u, w): return {(a+w[0], b+w[1], c+w[2]) for (a,b,c) in u}

def c1(pair_a, pair_b, w):
    """pair_b is exactly the translate of pair_a by w."""
    return pair_b[0] == shift(pair_a[0], w) and pair_b[1] == shift(pair_a[1], w)

def check(cand):
    v1 = {tuple(p) for p in cand["v1"]}; v2 = {tuple(p) for p in cand["v2"]}
    s0, P, w = cand["s0"], cand["P"], tuple(cand["w"])
    if s0 < 2 or P < 1 or w == (0,0,0): return "FAIL (s0, P, w out of range)"
    if any(even(j) for j in v1 | v2): return "FAIL (seed has an even bit)"
    v = {1: v1, 2: v2}
    for s in range(3, s0 + P + 1):
        v[s] = step(v[s-1], v[s-2])
    ok1 = c1((v[s0], v[s0-1]), (v[s0+P], v[s0+P-1]), w)
    ok2 = all(not any(even(j) for j in v[s]) for s in range(1, s0 + P + 1))
    ok3 = all(not any(even((j[0]-w[0], j[1]-w[1], j[2]-w[2])) for j in v[s]) for s in range(s0, s0 + P))
    faces = {(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)}
    ok4 = len(faces & v1) >= 4
    return "PASS" if (ok1 and ok2 and ok3 and ok4) else "FAIL (C1 %s, C2 %s, C3 %s, C4 %s)" % (ok1, ok2, ok3, ok4)

def negative_control():
    a = ({(1,0,0),(0,1,1),(2,1,0)}, {(0,0,1),(1,2,0)})
    w = (3,-1,2)
    b = (shift(a[0], w), shift(a[1], w))
    bm = (b[0] ^ {(9,9,9)}, b[1])
    return c1(a, b, w) and not c1(a, bm, w)

if __name__ == "__main__":
    print("checker control (translate passes, mutated translate fails C1):",
          "PASS" if negative_control() else "FAIL")
    cands = json.load(open(sys.argv[1]))
    print("candidates:", len(cands))
    for i, cd in enumerate(cands):
        print("candidate %d (seed %s, s0 %d, P %d, w %s): %s" % (i, cd.get("seed"), cd["s0"], cd["P"], cd["w"], check(cd)))
