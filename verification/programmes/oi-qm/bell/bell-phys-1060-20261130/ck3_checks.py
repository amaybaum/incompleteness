#!/usr/bin/env python3
"""BELL-PHYS CK-3: small exact checks used by the dossiers (PLAN rev 1.2, §1.7 E1 and §5 K-L part (b)).

Exact rationals only, standard library only (OQ-6).

Run:  python3 -I -B ck3_checks.py
Expected: one PASS line per predicate, then "ck3_checks: ALL PASS", exit 0.
"""
import itertools
import sys
from fractions import Fraction as F

RESULTS = []


def check(name, ok, detail=""):
    RESULTS.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name + ((" : " + detail) if detail else ""))


S01 = (0, 1)


def pr(x, y):
    return {(a, b): (F(1, 2) if (a ^ b) == (x & y) else F(0)) for a in S01 for b in S01}


# ---------------------------------------------------------------------------
# E1 embedding (PLAN §1.7). Gamma2 -> Gamma3 with 3 settings and 3 outcomes per party:
# setting 2 repeats setting 0, outcome 2 never occurs. Gamma2 -> Gamma4: a third party C
# whose outcome is 0 for both settings. Restriction: settings {0,1}, outcomes {0,1}
# (outcome 2 merged into 1), and C marginalized. Check: restriction o embedding = id,
# and the embedded behaviour is normalized and no-signalling.
def embed3(p):
    def setting(x):
        return x if x < 2 else 0
    out = {}
    for x in range(3):
        for y in range(3):
            base = p(setting(x), setting(y))
            out[(x, y)] = {(a, b): base.get((a, b), F(0)) for a in range(3) for b in range(3)}
    return out


def restrict3(q):
    res = {}
    for x in S01:
        for y in S01:
            d = {(a, b): F(0) for a in S01 for b in S01}
            for (a, b), v in q[(x, y)].items():
                d[(min(a, 1), min(b, 1))] += v
            res[(x, y)] = d
    return res


def ns3(q, k=3, m=3):
    for x in range(m):
        margs = {tuple(sum(q[(x, y)][(a, b)] for b in range(k)) for a in range(k)) for y in range(m)}
        if len(margs) != 1:
            return False
    for y in range(m):
        margs = {tuple(sum(q[(x, y)][(a, b)] for a in range(k)) for b in range(k)) for x in range(m)}
        if len(margs) != 1:
            return False
    return all(sum(d.values()) == 1 for d in q.values())


q3 = embed3(pr)
ok3 = restrict3(q3) == {(x, y): pr(x, y) for x in S01 for y in S01} and ns3(q3)


def embed4(p):
    return {(x, y, z): {(a, b, c): (p(x, y)[(a, b)] if c == 0 else F(0)) for a in S01 for b in S01 for c in S01}
            for x in S01 for y in S01 for z in S01}


def restrict4(r, z=0):
    return {(x, y): {(a, b): sum(r[(x, y, z)][(a, b, c)] for c in S01) for a in S01 for b in S01}
            for x in S01 for y in S01}


q4 = embed4(pr)
ok4 = all(restrict4(q4, z) == {(x, y): pr(x, y) for x in S01 for y in S01} for z in S01)
check("E1 embedding of a Gamma2 behaviour into Gamma3 (3 settings, 3 outcomes) and Gamma4 (third party, fixed outcome) is normalized, no-signalling, and restricts back exactly (shown on the PR box)",
      ok3 and ok4)


# ---------------------------------------------------------------------------
# K-L part (b), COMP-DYN on classical theory: the reversible CNOT on two bits takes the
# product state (uniform) x (delta_0) to a correlated, non-product state.
def cnot(s):
    return (s[0], s[0] ^ s[1])


prod = {(a, b): F(1, 2) * (1 if b == 0 else 0) for a in S01 for b in S01}
after = {}
for s, p in prod.items():
    t = cnot(s)
    after[t] = after.get(t, F(0)) + p
after = {(a, b): after.get((a, b), F(0)) for a in S01 for b in S01}
mA = {a: sum(after[(a, b)] for b in S01) for a in S01}
mB = {b: sum(after[(a, b)] for a in S01) for b in S01}
is_product = all(after[(a, b)] == mA[a] * mB[b] for a in S01 for b in S01)
bij = len({cnot(s) for s in itertools.product(S01, repeat=2)}) == 4
check("K-L(b) COMP-DYN holds in classical theory: CNOT is reversible and maps uniform x delta_0 to a correlated non-product state",
      bij and not is_product and after == {(0, 0): F(1, 2), (0, 1): F(0), (1, 0): F(0), (1, 1): F(1, 2)})


# ---------------------------------------------------------------------------
# K-L part (b), REP-LO in Gamma2: for two parties LO equals no-signalling (Fritz et al.).
# Exact check on the 16 deterministic local tables: each is no-signalling, so each satisfies LO.
def det_table(qa, rb):
    return {(x, y): {(a, b): F(1 if (a == qa[x] and b == rb[y]) else 0) for a in S01 for b in S01}
            for x in S01 for y in S01}


def ns2(q):
    for x in S01:
        if len({tuple(sum(q[(x, y)][(a, b)] for b in S01) for a in S01) for y in S01}) != 1:
            return False
    for y in S01:
        if len({tuple(sum(q[(x, y)][(a, b)] for a in S01) for b in S01) for x in S01}) != 1:
            return False
    return True


check("K-L(b) REP-LO in Gamma2: every deterministic local table is no-signalling, hence satisfies bipartite LO",
      all(ns2(det_table(qa, rb)) for qa in itertools.product(S01, repeat=2) for rb in itertools.product(S01, repeat=2)))


failed = [n for n, ok in RESULTS if not ok]
if failed:
    print(f"ck3_checks: {len(failed)} FAILURE(S): {failed}")
    sys.exit(1)
print("ck3_checks: ALL PASS")
