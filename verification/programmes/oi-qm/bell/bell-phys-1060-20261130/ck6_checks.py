#!/usr/bin/env python3
"""BELL-PHYS CK-6: exact checks for the milestone-5 reduction (PLAN rev 1.2, §4.3).

The object is the K-OIPR instance of CK-2 (the class OI_resp): states (c1, b, rA, rB),
prior c1 uniform, b = c1, registers 0; setting interventions XOR-write x into rA and y into rB;
phi flips b iff rA = rB = 1; Alice's outcome q = c1, Bob's outcome b.
Exact rationals only, standard library only (OQ-6).

Run:  python3 -I -B ck6_checks.py
Expected: one PASS line per predicate, then "ck6_checks: ALL PASS", exit 0.
"""
import itertools
import sys
from fractions import Fraction as F

RESULTS = []


def check(name, ok, detail=""):
    RESULTS.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name + ((" : " + detail) if detail else ""))


S01 = (0, 1)


def phi(s):
    c1, b, rA, rB = s
    return (c1, b ^ (rA & rB), rA, rB)


def run(c1, x, y):
    s = (c1, c1, 0, 0)
    s = (s[0], s[1], s[2] ^ x, s[3] ^ y)
    return phi(s)


def is_function_of(pairs):
    """pairs: list of (key, value); True iff equal keys always have equal values."""
    seen = {}
    for k, v in pairs:
        if k in seen and seen[k] != v:
            return False
        seen[k] = v
    return True


def determines_uniform_bit(pairs, prob):
    """Exact test that I(X : Y) = 1 bit for a uniform bit X = target and Y = observed:
    X uniform and X a function of Y. pairs: list of (observed, target, weight)."""
    px = {0: F(0), 1: F(0)}
    for _, t, w in pairs:
        px[t] += w
    return px == {0: F(1, 2), 1: F(1, 2)} and is_function_of([(o, t) for o, t, _ in pairs])


def independent(pairs):
    """pairs: list of (u, v, weight). Exact independence test of U and V."""
    joint, pu, pv = {}, {}, {}
    for u, v, w in pairs:
        joint[(u, v)] = joint.get((u, v), F(0)) + w
        pu[u] = pu.get(u, F(0)) + w
        pv[v] = pv.get(v, F(0)) + w
    return all(joint.get((u, v), F(0)) == pu[u] * pv[v] for u in pu for v in pv)


# Alice's data a = (a0, a1) uniform; c1 uniform; Alice writes x = a0 ^ a1; Bob writes y = K.
W = F(1, 8)
cases = [(a0, a1, c1) for a0 in S01 for a1 in S01 for c1 in S01]

# (1) Bob's local pre-update state (b, rB) is independent of Alice's data, for each K.
pre_indep = all(independent([((a0, a1), (c1, K), W) for a0, a1, c1 in cases]) for K in S01)
check("M5-1 Bob's local state before the update, (b, rB) = (c1, K), is independent of Alice's data (the source's step I(a:B) = 0 holds for it)",
      pre_indep)

# (2) Bob's post-update card is not a function of Bob's local pre-state and K: it reads rA.
post_local = is_function_of([((c1, K), run(c1, a0 ^ a1, K)[1]) for a0, a1, c1 in cases for K in S01])
check("M5-2 Bob's post-update outcome is not a function of his own pre-update state and input: the update reads Alice's register, so Bob's processing is not local",
      not post_local)

# (3) Operational no-signalling: Bob's outcome alone, for each K, is independent of Alice's data.
ns = all(independent([((a0, a1), run(c1, a0 ^ a1, K)[1], W) for a0, a1, c1 in cases]) for K in S01)
check("M5-3 operationally, Bob's outcome alone is independent of Alice's data for each K",
      ns)

# (4) Response-complete family: (b_0, b_1), Bob's outcomes for K = 0 and K = 1 at the same
# microstate, determines Alice's x = a0 ^ a1: I(x : (b_0, b_1)) = 1 bit.
fam = [((run(c1, a0 ^ a1, 0)[1], run(c1, a0 ^ a1, 1)[1]), a0 ^ a1, W) for a0, a1, c1 in cases]
check("M5-4 Bob's response-complete family (b_0, b_1) carries Alice's input x = a0^a1 exactly: I(x : (b_0, b_1)) = 1 bit",
      determines_uniform_bit(fam, W))

# (5) van Dam's protocol on this realization: message m = a0 ^ q, guess beta = m ^ b gives a_K
# exactly, so I(a_K : m, b | K) = 1 for both K and the IC sum is 2 > 1.
ic = all(determines_uniform_bit([((a0 ^ run(c1, a0 ^ a1, K)[0], run(c1, a0 ^ a1, K)[1]), (a0, a1)[K], W)
                                 for a0, a1, c1 in cases], W) for K in S01)
check("M5-5 on this OI_resp realization van Dam's protocol gives I(a_K : m, b | K) = 1 for both K: the IC sum is 2 > m = 1",
      ic)

# (6) Two copies of the realization: still a bijection of the product state space with classical
# configuration records (so classicality of records does not by itself give macroscopic locality).
STATES = list(itertools.product(S01, repeat=4))
two = [(s, t) for s in STATES for t in STATES]
check("M5-6 two independent copies of the realization form a bijection of the 256 product states; every record is a classical configuration",
      len({(phi(s), phi(t)) for s, t in two}) == 256)


failed = [n for n, ok in RESULTS if not ok]
if failed:
    print(f"ck6_checks: {len(failed)} FAILURE(S): {failed}")
    sys.exit(1)
print("ck6_checks: ALL PASS")
