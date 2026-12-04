#!/usr/bin/env python3
"""Native receiver access in arm N: subalgebra test of the record span V, exact T3 and POM.

Executes 02-NATIVE-MECHANISM-REASSESSMENT-PLAN.md of this directory (blob a022d093, frozen
commit 32d3b32d) in its order: K7 freeze digest, controls, step 2 (V and the subalgebra test
at every layout, with parent class A alone at n=7, Sigma=4), step 3 where V is not a
subalgebra, decision rule. Writes results/native-mechanism.json and renders
02-NATIVE-MECHANISM-RESULT.md from that JSON.

Exact arithmetic only: Python integers and Fractions; numpy is used for integer arrays
(dtype asserted integer) and for elimination modulo a prime, whose rank verdicts are
certified exactly (see certified_rank). No floating-point solver is imported.

Reused code, copied with attribution because scratch paths are not durable:
  - the arm N rule, the receiver reduction, the exact row-space class (generalised here
    to any length) and the Q(sqrt2) qubit reference: check_native_contextuality.py
    (verification/programmes/oi-qm/reconstruction/
     contextuality-and-observational-quotient-914-20261204/, on main via merge 111e5128);
  - the two-site receiver step (writes at R={0,1}, read g at each R site): the drafting
    script draft04/joint.py, which extends the reviewer script review03/armN.py;
  - the arm L update and the reflection-commutation check: the reviewer script
    review03/armL.py.

Exit status: 0 = every control green and the decision rule applied; 3 = every control
green, but step 3 was not completed locally at some layout, so no outcome class is
reached; 2 = a control is red (verdict void); 1 = an internal check failed.
Usage: python3 check_native_mechanism.py [--freeze-only]
"""
import ast
import hashlib
import inspect
import itertools
import json
import os
import random
import sys
import time
from fractions import Fraction
from math import comb, gcd, isqrt

import numpy as np

T0 = time.monotonic_ns()
HERE = os.path.dirname(os.path.abspath(__file__))
FAIL, RED = [], []
INT = np.int64


def check(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("  INTERNAL CHECK FAILED:", msg)


def elapsed():
    return (time.monotonic_ns() - T0) // 10**9


def ringd(x, y, n):
    return min((x - y) % n, (y - x) % n)


def dist_to(Rs, s, n):
    return min(ringd(r, s, n) for r in Rs)


# =====================================================================================
# Row rule (frozen at K7). Arm N: rounded rule q=4, cells (previous, current).
# From check_native_contextuality.py (ring_step) and draft04/joint.py (two-site step).
# =====================================================================================
def rnd_native(a, b):
    return (a + b + 1) // 2


def stepN(P, C, n, rnd):
    """One tick of x(t+1) = rnd(x_{i-1}(t), x_{i+1}(t)) - x_i(t-1) mod 4 on a ring."""
    return ([C[s] for s in range(n)],
            [(rnd(C[(s - 1) % n], C[(s + 1) % n]) - P[s]) % 4 for s in range(n)])


def cone_sites(n, Rs, t):
    return [s for s in range(n) if s not in Rs and 1 <= dist_to(Rs, s, n) <= t]


def init_N(n, sites):
    """X = (previous, current) of each listed site; index bits 4j..4j+3 for site j."""
    size = 16 ** len(sites)
    idx = np.arange(size, dtype=INT)
    P = [np.zeros(size, dtype=INT) for _ in range(n)]
    C = [np.zeros(size, dtype=INT) for _ in range(n)]
    for j, s in enumerate(sites):
        P[s] = (idx >> (4 * j)) & 3
        C[s] = (idx >> (4 * j + 2)) & 3
    return P, C, size


def env_records_N(n, Rs, t, rnd=rnd_native):
    """Envelope (class B): at ticks 0..t-1 the receiver overwrites every R cell with
    (previous 0, current w_r); records are the R current values at ticks 1..t.
    Written previous values only shift reads (checked in K2). Returns (sites, size,
    {word: record array})."""
    sites = cone_sites(n, Rs, t)
    P, C, size = init_N(n, sites)
    out = {}
    nl = 4 ** len(Rs)

    def rec(P, C, k, word, r):
        if k == t:
            out[word] = r
            return
        for w in range(nl):
            P2, C2 = list(P), list(C)
            for j, s in enumerate(Rs):
                P2[s] = 0
                C2[s] = (w >> (2 * (len(Rs) - 1 - j))) & 3
            P3, C3 = stepN(P2, C2, n, rnd)
            rd = 0
            for s in Rs:
                rd = rd * 4 + C3[s]
            rec(P3, C3, k + 1, word + (w,), r * nl + rd)
    rec(P, C, 0, (), np.zeros(size, dtype=INT))
    return sites, size, out


def classA_records_N(n, Rs, t, rnd=rnd_native):
    """Parent class A: the tick-0 setting is the whole R configuration (previous and
    current of each R cell, 4^(2|R|) settings), no write after tick 0; the record is
    R's configuration at the readout tick t, i.e. the R current values at ticks 1..t."""
    sites = cone_sites(n, Rs, t)
    P, C, size = init_N(n, sites)
    out = {}
    for setting in range(16 ** len(Rs)):
        P2, C2 = list(P), list(C)
        for j, s in enumerate(Rs):
            P2[s] = (setting >> (4 * j)) & 3
            C2[s] = (setting >> (4 * j + 2)) & 3
        r = np.zeros(size, dtype=INT)
        for _ in range(t):
            P2, C2 = stepN(P2, C2, n, rnd)
            for s in Rs:
                r = r * 4 + C2[s]
        out[(setting,)] = r
    return sites, size, out


# Arm L: Main's F2 update u'_x = u_{x-1}+u_{x+1}+v_x, v'_x = u_x (review03/armL.py).
def stepL(U, Vv, n):
    return [U[(s - 1) % n] ^ U[(s + 1) % n] ^ Vv[s] for s in range(n)], [U[s] for s in range(n)]


def env_records_L(n, Rs, t):
    sites = cone_sites(n, Rs, t)
    size = 4 ** len(sites)
    idx = np.arange(size, dtype=INT)
    U = [np.zeros(size, dtype=INT) for _ in range(n)]
    Vv = [np.zeros(size, dtype=INT) for _ in range(n)]
    for j, s in enumerate(sites):
        U[s] = (idx >> (2 * j)) & 1
        Vv[s] = (idx >> (2 * j + 1)) & 1
    out = {}
    nl = 4 ** len(Rs)

    def rec(U, Vv, k, word, r):
        if k == t:
            out[word] = r
            return
        for w in range(nl):
            U2, V2 = list(U), list(Vv)
            for j, s in enumerate(Rs):
                a = (w >> (2 * j)) & 3
                U2[s], V2[s] = a & 1, a >> 1
            U3, V3 = stepL(U2, V2, n)
            rd = 0
            for s in Rs:
                rd = rd * 4 + U3[s] * 2 + V3[s]
            rec(U3, V3, k + 1, word + (w,), r * nl + rd)
    rec(U, Vv, 0, (), np.zeros(size, dtype=INT))
    return sites, size, out


# =====================================================================================
# Partitions, join J, rows in J coordinates
# =====================================================================================
def canon(labels):
    _, inv = np.unique(labels, return_inverse=True)
    return inv.astype(INT)


def join_and_rows(recs):
    """J = join of all record partitions; distinct record partitions in J coordinates.
    V is the span of the record-class indicators; every one is constant on J blocks."""
    assert all(np.asarray(r).dtype.kind == "i" for r in recs.values())
    words = sorted(recs)
    lab = np.zeros(len(recs[words[0]]), dtype=INT)
    for w in words:
        r = canon(recs[w])
        lab = canon(lab * (int(r.max()) + 1) + r)
    m = int(lab.max()) + 1
    _, rep = np.unique(lab, return_index=True)
    parts, seen = [], {}
    for w in words:
        pj = recs[w][rep]
        key = canon(pj).tobytes()
        if key not in seen:
            seen[key] = w
            parts.append((w, canon(pj)))
    return lab, rep, m, parts


def rows_matrix(parts, m):
    rows = []
    for _, p in parts:
        for v in range(int(p.max()) + 1):
            rows.append((p == v).astype(INT))
    M = np.unique(np.array(rows, dtype=INT), axis=0)
    return M


# =====================================================================================
# Exact linear algebra
# =====================================================================================
class RowSpace:
    """Exact reduced row echelon form over Q (generalised from check_native_contextuality.py)."""

    def __init__(self, m):
        self.m, self.piv, self.R = m, [], []

    def reduce(self, v):
        w = [Fraction(x) for x in v]
        for p, r in zip(self.piv, self.R):
            if w[p]:
                f = w[p]
                w = [x - f * y for x, y in zip(w, r)]
        return w

    def member(self, v):
        return not any(self.reduce(v))

    def add(self, v):
        w = self.reduce(v)
        if not any(w):
            return False
        j = next(i for i, x in enumerate(w) if x)
        w = [x / w[j] for x in w]
        self.R = [[x - r[j] * y for x, y in zip(r, w)] for r in self.R] + [w]
        self.piv.append(j)
        order = sorted(range(len(self.piv)), key=lambda i: self.piv[i])
        self.piv = [self.piv[i] for i in order]
        self.R = [self.R[i] for i in order]
        return True


def is_prime(p):
    if p < 2:
        return False
    i = 2
    while i * i <= p:
        if p % i == 0:
            return False
        i += 1
    return True


PRIMES = []
_q = (1 << 25) - 1
while len(PRIMES) < 4:
    if is_prime(_q):
        PRIMES.append(_q)
    _q -= 2


def rref_mod(M, p):
    """RREF of the integer matrix M modulo p (p < 2^25, so every int64 sum stays exact)."""
    B = np.zeros((0, M.shape[1]), dtype=INT)
    piv = []
    for start in range(0, M.shape[0], 256):
        ch = M[start:start + 256] % p
        if piv:
            ch = (ch - (ch[:, piv] @ B) % p) % p
        for i in range(ch.shape[0]):
            nz = np.nonzero(ch[i])[0]
            if len(nz) == 0:
                continue
            j = int(nz[0])
            row = (ch[i] * pow(int(ch[i, j]), p - 2, p)) % p
            ch[i + 1:] = (ch[i + 1:] - np.outer(ch[i + 1:, j], row) % p) % p
            if B.shape[0]:
                B = (B - np.outer(B[:, j], row) % p) % p
            B = np.vstack([B, row])
            piv.append(j)
            order = np.argsort(piv)
            B, piv = B[order], [piv[k] for k in order]
    return B, piv


def ratrec(a, mod):
    """Rational reconstruction of a mod `mod` with |num|, den <= sqrt(mod/2), or None."""
    a %= mod
    bound = isqrt(mod // 2)
    r0, r1, s0, s1 = mod, a, 0, 1
    while r1 > bound:
        q = r0 // r1
        r0, r1, s0, s1 = r1, r0 - q * r1, s1, s0 - q * s1
    if s1 == 0 or abs(s1) > bound:
        return None
    return Fraction(r1, s1)


def orth_ok(Z, parts):
    """Exact check that every row of Z is orthogonal to every record-class indicator:
    for each partition, the sums of Z over each class vanish (int64 sums, bounded)."""
    for _, p in parts:
        Sm = np.zeros((int(p.max()) + 1, Z.shape[0]), dtype=INT)
        np.add.at(Sm, p, Z.T)
        if np.any(Sm):
            return False
    return True


def certified_rank(M, parts):
    """Exact rank over Q of the integer matrix M (rows = record indicators in J
    coordinates). Lower bound: the rank modulo a prime (a nonzero minor mod p is nonzero
    over Z). Upper bound: m - r integer vectors orthogonal to every row, verified in exact
    integer arithmetic and independent by construction (each has a distinct free unit
    coordinate). Returns (rank, Z) with Z an integer basis of the orthogonal complement."""
    m = M.shape[1]
    for p in PRIMES:
        B, piv = rref_mod(M, p)
        free = [j for j in range(m) if j not in set(piv)]
        if not free:
            return len(piv), np.zeros((0, m), dtype=INT)
        Z, ok = [], True
        for f in free:
            z = [Fraction(0)] * m
            z[f] = Fraction(1)
            for i, pj in enumerate(piv):
                q = ratrec(-int(B[i, f]), p)
                if q is None:
                    ok = False
                    break
                z[pj] = q
            if not ok:
                break
            den = 1
            for x in z:
                den = den * x.denominator // gcd(den, x.denominator)
            zi = [int(x * den) for x in z]
            if max(abs(x) for x in zi) >= 1 << 30:
                ok = False
                break
            Z.append(zi)
        if not ok:
            continue
        Z = np.array(Z, dtype=INT)
        if not orth_ok(Z, parts):
            continue
        return len(piv), Z
    raise RuntimeError("rank not certified with the listed primes")


def subalgebra_test(recs):
    """Step 2. V = span of the record-class indicators. V is contained in Fun(J) and
    contains every row; V is a unital subalgebra iff V = Fun(J), i.e. dim V = |J|.
    When dim V < |J|, an explicit pair of rows whose pointwise product leaves V is
    exhibited (z.(u*v) != 0 for some z orthogonal to V), confirming non-closure."""
    lab, rep, m, parts = join_and_rows(recs)
    res = {"J_blocks": m, "partitions": len(parts)}
    if any(int(p.max()) + 1 == m for _, p in parts):
        res.update(dimV=m, subalgebra=True, method="one procedure's partition equals J")
        return res, lab, rep, parts, None
    M = rows_matrix(parts, m)
    res["rows"] = int(M.shape[0])
    r, Z = certified_rank(M, parts)
    res["dimV"] = r
    if m <= 64:                       # exact rational RREF cross-check
        S = RowSpace(m)
        for v in M.tolist():
            S.add(v)
        check(len(S.piv) == r, "rational RREF rank differs from certified rank")
        res["method"] = "exact rational RREF and certified rank"
    else:
        res["method"] = "certified rank (modular lower bound, exact orthogonal basis)"
    res["subalgebra"] = r == m
    if r < m:
        # z* = fixed integer combination of the orthogonal basis; z*.(u v) != 0 for rows
        # u, v proves u v outside V. Products of class indicators of two partitions are
        # the class indicators of their join, so pairs of partitions are scanned.
        coef = np.array([(7 * k) % 31 + 1 for k in range(Z.shape[0])], dtype=INT)
        check(int(np.abs(Z).max()) * 32 * Z.shape[0] * m < 1 << 62, "z* bound")
        zs = coef @ Z
        wit = None
        for a, b in itertools.combinations(range(len(parts)), 2):
            pa, pb = parts[a][1], parts[b][1]
            jl = pa * (int(pb.max()) + 1) + pb
            acc = np.zeros(int(jl.max()) + 1, dtype=INT)
            np.add.at(acc, jl, zs)
            nz = np.nonzero(acc)[0]
            if len(nz):
                k = int(nz[0])
                wit = {"procedures": [list(parts[a][0]), list(parts[b][0])],
                       "classes": [k // (int(pb.max()) + 1), k % (int(pb.max()) + 1)],
                       "z_star_on_product": int(acc[k])}
                break
        check(wit is not None, "dim V < |J| but no product witness found")
        res["product_witness"] = wit
    return res, lab, rep, parts, (M, Z)


# =====================================================================================
# Step 3 (frozen at K7): exact T3 linear program and POM search
# =====================================================================================
def lp_max(A, b, c):
    """max c.z s.t. A z = b, z >= 0, exact over Q (two-phase dense simplex, Bland's rule).
    Returns ("infeasible", y) with A^T y >= 0, b.y < 0 verified, or
    ("optimal", z, value, y) with A^T y >= c and b.y = value verified."""
    mrows, nv = len(A), len(c)
    sg = [1 if b[i] >= 0 else -1 for i in range(mrows)]
    T = [[Fraction(sg[i] * A[i][j]) for j in range(nv)] + [Fraction(int(i == k)) for k in range(mrows)]
         + [Fraction(sg[i] * b[i])] for i in range(mrows)]
    basis = [nv + i for i in range(mrows)]

    def pivot(r, col):
        f = T[r][col]
        T[r] = [x / f for x in T[r]]
        for i in range(len(T)):
            if i != r and T[i][col]:
                g = T[i][col]
                T[i] = [x - g * y for x, y in zip(T[i], T[r])]
        basis[r] = col

    def run(cost, allowed):
        while True:
            red = [cost[j] - sum(cost[basis[i]] * T[i][j] for i in range(len(T))) for j in allowed]
            ent = next((j for j, rc in zip(allowed, red) if rc > 0), None)
            if ent is None:
                return True
            cand = [(T[i][-1] / T[i][ent], basis[i], i) for i in range(len(T)) if T[i][ent] > 0]
            if not cand:
                return False
            pivot(min(cand)[2], ent)

    cost1 = [Fraction(0)] * nv + [Fraction(-1)] * mrows
    run(cost1, list(range(nv + mrows)))
    phase1 = sum(cost1[basis[i]] * T[i][-1] for i in range(len(T)))

    def dual(cost, cols):
        Bm = [[T0m[i][j] for j in cols] for i in range(len(T0m))]
        n_ = len(Bm)
        aug = [[Bm[i][k] for i in range(n_)] + [cost[k]] for k in range(n_)]
        for k in range(n_):           # solve B^T y = c_B by Gauss-Jordan
            pr = next(i for i in range(k, n_) if aug[i][k])
            aug[k], aug[pr] = aug[pr], aug[k]
            f = aug[k][k]
            aug[k] = [x / f for x in aug[k]]
            for i in range(n_):
                if i != k and aug[i][k]:
                    g = aug[i][k]
                    aug[i] = [x - g * y for x, y in zip(aug[i], aug[k])]
        return [aug[i][-1] for i in range(n_)]

    T0m = [[Fraction(sg[i] * A[i][j]) for j in range(nv)] + [Fraction(int(i == k)) for k in range(mrows)]
           for i in range(mrows)]
    if phase1 < 0:
        y = dual([cost1[j] for j in basis], basis)        # A'^T y >= 0 on z-columns, b'.y = phase1 < 0
        yo = [sg[i] * y[i] for i in range(mrows)]
        okA = all(sum(A[i][j] * yo[i] for i in range(mrows)) >= 0 for j in range(nv))
        okb = sum(b[i] * yo[i] for i in range(mrows)) < 0
        check(okA and okb, "Farkas certificate failed exact verification")
        return ("infeasible", yo)
    for i in range(len(T)):                                # drive zero artificials out
        if basis[i] >= nv:
            j = next((j for j in range(nv) if T[i][j]), None)
            if j is not None:
                pivot(i, j)
    keep = [i for i in range(len(T)) if basis[i] < nv]
    T[:] = [T[i] for i in keep]
    basis[:] = [basis[i] for i in keep]
    T0m = [T0m[i] for i in keep]
    rows_kept = keep
    cost2 = [Fraction(x) for x in c] + [Fraction(0)] * mrows
    bounded = run(cost2, list(range(nv)))
    check(bounded, "LP unbounded")
    z = [Fraction(0)] * nv
    for i, j in enumerate(basis):
        z[j] = T[i][-1]
    val = sum(Fraction(c[j]) * z[j] for j in range(nv))
    yk = dual([cost2[j] for j in basis], basis)
    y = [Fraction(0)] * mrows
    for k, i in enumerate(rows_kept):
        y[i] = sg[i] * yk[k]
    okP = all(x >= 0 for x in z) and all(sum(A[i][j] * z[j] for j in range(nv)) == b[i] for i in range(mrows))
    okD = all(sum(A[i][j] * y[i] for i in range(mrows)) >= c[j] for j in range(nv))
    okV = sum(b[i] * y[i] for i in range(mrows)) == val
    check(okP and okD and okV, "LP optimality certificate failed exact verification")
    return ("optimal", z, val, y)


def extreme_rays(cons, d):
    """Extreme rays of the pointed cone {z in Q^d : a.z >= 0 for a in cons}, exactly,
    by enumerating (d-1)-subsets of constraints with a one-dimensional null space."""
    cons = [list(map(Fraction, a)) for a in cons]
    rays = {}
    for sub in itertools.combinations(range(len(cons)), d - 1):
        S = RowSpace(d)
        for k in sub:
            S.add(cons[k])
        if len(S.piv) != d - 1:
            continue
        f = next(j for j in range(d) if j not in S.piv)
        z = [Fraction(0)] * d
        z[f] = Fraction(1)
        for p, r in zip(S.piv, S.R):
            z[p] = -r[f]
        for sgn in (1, -1):
            zz = [sgn * x for x in z]
            if all(sum(a[i] * zz[i] for i in range(d)) >= 0 for a in cons):
                den = 1
                for x in zz:
                    den = den * x.denominator // gcd(den, x.denominator)
                zi = [int(x * den) for x in zz]
                g = 0
                for x in zi:
                    g = gcd(g, abs(x))
                rays[tuple(x // g for x in zi)] = True
    return [list(r) for r in rays]


T3_LIMIT = 200000            # (d-1)-subsets per cone for the exact local T3 (frozen)
POM_CAP = 10**6              # ordered pairs of deterministic binary tests (frozen)


def step3(parts, m, d):
    """Parent T3 on the point masses on X (J blocks) projected onto V*, rows as effects;
    then, if not embeddable, the POM search over ordered pairs of deterministic binary
    tests, each an exact LP over preparations (arbitrary laws) under E judged on V."""
    rows = []
    for _, p in parts:
        for v in range(int(p.max()) + 1):
            rows.append(tuple(int(x) for x in (p == v)))
    rows = sorted(set(rows))
    out = {"d": d, "states": m, "effects": len(rows)}
    cost = max(comb(len(rows), d - 1), comb(m, d - 1))
    out["subset_count"] = cost
    if cost > T3_LIMIT:              # size guard, decided before any rational elimination
        out["T3"] = "not run locally"
        return out
    S = RowSpace(m)
    for r in rows:
        S.add(r)
    check(len(S.piv) == d, "step 3: dim V differs from step 2")
    states = [[S.R[i][j] for i in range(d)] for j in range(m)]   # pi(delta_j) in V* coords
    effects = [[Fraction(r[p]) for p in S.piv] for r in rows]      # alpha_e in V coords
    G = extreme_rays(effects, d)       # E* (state side)
    H = extreme_rays(states, d)        # Omega* (effect side)
    out["rays"] = [len(G), len(H)]
    pairs = [(g, h) for g in G for h in H]
    A = [[g[i] * h[j] for g, h in pairs] for i in range(d) for j in range(d)]
    bb = [int(i == j) for i in range(d) for j in range(d)]
    res = lp_max(A, bb, [0] * len(pairs))
    if res[0] == "optimal":
        out["T3"] = "embeddable"
        out["certificate"] = "nonnegative rational sigma with sum sigma g h^T = I, verified"
        return out
    out["T3"] = "not embeddable"
    out["certificate"] = "Farkas dual Y with g^T Y h >= 0 on all ray pairs and tr Y < 0, verified"
    # POM search
    tests, seen = [], set()
    for _, p in parts:
        k = int(p.max()) + 1
        for mask in range(1 << k):
            t = tuple((mask >> int(v)) & 1 for v in p)
            if t not in seen:
                seen.add(t)
                tests.append(t)
    best, wit, count = None, None, 0
    labels = [(0, 0), (0, 1), (1, 0), (1, 1)]
    for T0_, T1_ in itertools.product(tests, repeat=2):
        if count >= POM_CAP:
            break
        count += 1
        nv = 4 * m
        c = [Fraction(0)] * nv
        for xi, (a0, a1) in enumerate(labels):
            for j in range(m):
                c[xi * m + j] = Fraction(int(T0_[j] == a0) + int(T1_[j] == a1), 8)
        A, bb = [], []
        for xi in range(4):
            A.append([int(k // m == xi) for k in range(nv)])
            bb.append(1)
        for i in range(d):
            A.append([(1 if labels[k // m][0] == labels[k // m][1] else -1) * S.R[i][k % m]
                      for k in range(nv)])
            bb.append(0)
        r = lp_max(A, bb, c)
        if best is None or r[2] > best:
            best = r[2]
        if r[2] > Fraction(3, 4) and wit is None:
            wit = {"tests": [list(T0_), list(T1_)], "score": str(r[2]),
                   "preparations": [[str(x) for x in r[1][xi * m:(xi + 1) * m]] for xi in range(4)]}
    out["pom_pairs_examined"] = count
    out["pom_tests"] = len(tests)
    out["pom_best"] = str(best)
    out["pom_witness"] = wit
    if wit:
        out["pom"] = "witness under the supplied preparations"
        out["selection_list"] = "not computed locally"
    elif count >= POM_CAP and count < len(tests) ** 2:
        out["pom"] = "POM witness not established"
    else:
        out["pom"] = "no POM witness"
    return out


# =====================================================================================
# K7 freeze: layout class, X, row rule, step-3 code, digested before any test or score
# =====================================================================================
def layouts_N():
    L = []
    for n in (5, 6, 7):
        for S in range(2, n):
            L.append({"n": n, "Sigma": S, "t_R": dist_to([0, 1], S, n) - 1,
                      "X_sites": cone_sites(n, [0, 1], max(dist_to([0, 1], S, n) - 1, 0))})
    return L


def layouts_L():
    L = []
    for n in range(6, 11):
        for size in (1, 2):
            Rs = list(range(size))
            for S in range(n):
                if S not in Rs:
                    L.append({"n": n, "R": Rs, "Sigma": S, "t_R": dist_to(Rs, S, n) - 1})
    return L


FROZEN_SOURCES = [rnd_native, stepN, cone_sites, init_N, env_records_N, classA_records_N,
                  stepL, env_records_L, canon, join_and_rows, rows_matrix, subalgebra_test,
                  lp_max, extreme_rays, step3]


def freeze_spec(rule_src=None):
    src = {f.__name__: inspect.getsource(f) for f in FROZEN_SOURCES}
    if rule_src is not None:
        src["rnd_native"] = rule_src
    spec = {
        "plan": {"file": "02-NATIVE-MECHANISM-REASSESSMENT-PLAN.md", "blob": "a022d093",
                 "commit": "32d3b32d"},
        "arm_N": {"rule": "(p,c) -> (c, (floor((c_{x-1}+c_{x+1}+1)/2) - p) mod 4)", "q": 4,
                  "R": [0, 1], "rings": [5, 6, 7], "deadline": "t_R = d(R,Sigma) - 1",
                  "layouts": layouts_N(),
                  "X": "(previous, current) of every site at ring distance 1..t_R from R",
                  "carriers": {"c_A": "site 2 (adjacent to R site 1)",
                               "c_B": "site n-1 (adjacent to R site 0)"},
                  "envelope_rows": "words of current-value writes at R (16 letters), written "
                                   "previous 0, ticks 0..t_R-1; record = R currents at ticks "
                                   "1..t_R; rows = record-class indicators",
                  "classA": "n=7, Sigma=4: setting = R configuration at tick 0 (256), no "
                            "writes after; record = R configuration at t=2"},
        "arm_L_K4": {"rule": "u'=u_{x-1}+u_{x+1}+v, v'=u over F2", "layouts": layouts_L()},
        "K4_reference": "x1 = high digit of c_A, x0 unused, all else uniform; t_R=1 layouts "
                        "at n=5,6",
        "step3": {"T3": "Selby et al. LP: I = sum sigma_ab g_a h_b^T, g in E*, h in Omega*",
                  "T3_local_limit_subsets": T3_LIMIT, "pom_cap_pairs": POM_CAP,
                  "pom_order": "procedures in sorted word order, masks ascending, ordered "
                               "pairs in product order"},
        "K6_toy": {"X": ["a", "b", "c", "d"], "readouts": ["ab|cd", "bc|da"]},
        "sources_sha256": {k: hashlib.sha256(v.encode()).hexdigest() for k, v in sorted(src.items())},
    }
    blob = json.dumps(spec, sort_keys=True, separators=(",", ":")).encode()
    return spec, hashlib.sha256(blob).hexdigest()


K7_RECORDED = "319827f9d169471e3955b04df0f638ec98d100670c08499b93bc56a511997fc6"   # --freeze-only, before any test
SPEC, K7 = freeze_spec()
print("K7 freeze digest", K7)
if "--freeze-only" in sys.argv:
    sys.exit(0)
OUT = {"K7": {"digest": K7, "recorded": K7_RECORDED, "match": K7 == K7_RECORDED},
       "plan": SPEC["plan"], "controls": {}}
CTRL = OUT["controls"]


def control(name, ok, **info):
    CTRL[name] = dict(status="green" if ok else "red", **info)
    print(f"  {name}: {'green' if ok else 'RED'} {info if info else ''}")
    if not ok:
        RED.append(name)


control("K7 digest before any test or score", K7 == K7_RECORDED, digest=K7)

# =====================================================================================
# Controls
# =====================================================================================
print(f"\n== Controls == [{elapsed()}s]")

# Exactness: import scan of this file (no floating-point solver, no float use), with a
# mutation self-test of the scan itself.
FORBIDDEN = {"scipy", "cvxpy", "cvxopt", "pulp", "ortools", "mosek", "gurobipy", "sympy"}


def float_scan(source):
    tree = ast.parse(source)
    exempt = set()                    # the type argument of isinstance(x, T)
    for node in ast.walk(tree):
        if (isinstance(node, ast.Call) and isinstance(node.func, ast.Name)
                and node.func.id == "isinstance" and len(node.args) == 2
                and isinstance(node.args[1], ast.Name)):
            exempt.add(id(node.args[1]))
    found = []
    for node in ast.walk(tree):
        if isinstance(node, ast.Import):
            for a in node.names:
                if a.name.split(".")[0] in FORBIDDEN or a.name.startswith("numpy.linalg"):
                    found.append(f"import {a.name} line {node.lineno}")
        if isinstance(node, ast.ImportFrom):
            mod = node.module or ""
            if (mod.split(".")[0] in FORBIDDEN or mod.startswith("numpy.linalg")
                    or (mod == "numpy" and any(a.name == "linalg" for a in node.names))):
                found.append(f"from {mod} import line {node.lineno}")
        if isinstance(node, ast.Constant) and isinstance(node.value, float):
            found.append(f"float literal line {node.lineno}")
        if isinstance(node, ast.Name) and node.id in {"float", "double"} and id(node) not in exempt:
            found.append(f"name {node.id} line {node.lineno}")
        if isinstance(node, ast.Attribute) and node.attr in {"linalg", "float64", "float32",
                                                             "double", "lstsq"}:
            found.append(f".{node.attr} line {node.lineno}")
    return found


MUTANTS = ["y = float(1)", "y = 1.0", "y = x.astype(float)", "y = np.zeros(3, dtype=float)",
           "from numpy.linalg import solve", "import numpy.linalg", "from numpy import linalg",
           "y = double(1)", "import scipy"]
mut_ok = all(float_scan(m) for m in MUTANTS) and not float_scan("ok = isinstance(x, float)")
bad = float_scan(open(os.path.abspath(__file__)).read())
control("Exactness import scan", not bad and mut_ok, findings=bad,
        mutation_self_test="all mutants flagged; isinstance type argument exempt" if mut_ok else "FAILED")

# K1: bijectivity. Local inverse on all local configurations (every ring), and
# exhaustive on the n=5 ring (as in check_native_contextuality.py).
loc = all(((rnd_native(l, r) - ((rnd_native(l, r) - p) % 4)) % 4) == p
          for l in range(4) for r in range(4) for p in range(4))
n5 = 4 ** 10
idx = np.arange(n5, dtype=INT)
P5 = [(idx >> (4 * s)) & 3 for s in range(5)]
C5 = [(idx >> (4 * s + 2)) & 3 for s in range(5)]
P5n, C5n = stepN(P5, C5, 5, rnd_native)
img = sum((P5n[s] + 4 * C5n[s]) << (4 * s) for s in range(5))
bij5 = len(np.unique(img)) == n5
del idx, P5, C5, P5n, C5n, img
control("K1 bijectivity", loc and bij5,
        detail="local inverse (c,c') -> p = rnd(neighbours) - c' on all 64 local configurations "
               "(every ring); exhaustive on the 4^10 states of n=5")

# K2a: reduction (cone sites, outside fixed, written previous 0) vs full-ring runs with
# random outside cells, random R initial cells and random written previous values.
rng = random.Random(20261204)


def full_ring_records(n, Rs, cells, writes):
    """Full ring, scalar: writes is a list of per-tick lists of (wp, wc) for R."""
    P = [c[0] for c in cells]
    C = [c[1] for c in cells]
    recs = []
    for wl in writes:
        for (wp, wc), s in zip(wl, Rs):
            P[s], C[s] = wp, wc
        P, C = stepN(P, C, n, rnd_native)
        recs.append([((C[s] + wl[j][0]) % 4, P[s] == wl[j][1]) for j, s in enumerate(Rs)])
    return recs


k2a = True
for lay in layouts_N():
    n, t = lay["n"], lay["t_R"]
    if t < 1:
        continue
    sites, size, recs = env_records_N(n, [0, 1], t)
    for _ in range(400):
        cells = [(rng.randrange(4), rng.randrange(4)) for _ in range(n)]
        x = sum((cells[s][0] + 4 * cells[s][1]) << (4 * j) for j, s in enumerate(sites))
        word = tuple(rng.randrange(16) for _ in range(t))
        writes = [[(rng.randrange(4), w >> 2), (rng.randrange(4), w & 3)] for w in word]
        fr = full_ring_records(n, [0, 1], cells, writes)
        red_r = int(recs[word][x])
        full = 0
        for tick in fr:
            for g, okp in tick:
                full = full * 4 + g
                k2a &= okp
        k2a &= full == red_r
# class A reduction at n=7, Sigma=4
sitesA, sizeA, recsA = classA_records_N(7, [0, 1], 2)
for _ in range(400):
    cells = [(rng.randrange(4), rng.randrange(4)) for _ in range(7)]
    x = sum((cells[s][0] + 4 * cells[s][1]) << (4 * j) for j, s in enumerate(sitesA))
    setting = sum((cells[s][0] + 4 * cells[s][1]) << (4 * j) for j, s in enumerate([0, 1]))
    P = [c[0] for c in cells]
    C = [c[1] for c in cells]
    r = 0
    for _t in range(2):
        P, C = stepN(P, C, 7, rnd_native)
        r = (r * 4 + C[0]) * 4 + C[1]
    k2a &= r == int(recsA[(setting,)][x])
# exhaustive at n=5, Sigma=3: the outside site (Sigma) never changes a record by t_R
sites5, size5, recs5 = env_records_N(5, [0, 1], 1)
for sv in range(16):
    P, C, _ = init_N(5, sites5)
    P[3] = P[3] + (sv & 3)
    C[3] = C[3] + (sv >> 2)
    for w in range(16):
        P2, C2 = list(P), list(C)
        P2[0], C2[0], P2[1], C2[1] = 0, w >> 2, 0, w & 3
        P3, C3 = stepN(P2, C2, 5, rnd_native)
        k2a &= bool(np.all(C3[0] * 4 + C3[1] == recs5[(w,)]))

# K2b: open-loop rows match adaptive search (n=5, t=2): rows of sampled deterministic
# adaptive policies, simulated directly with per-state writes, lie in the open-loop span.
sites52, size52, recs52 = env_records_N(5, [0, 1], 2)
lab52, rep52, m52, parts52 = join_and_rows(recs52)
res52 = subalgebra_test(recs52)
Zp = res52[4][1] if res52[4] is not None else np.zeros((0, m52), dtype=INT)
k2b = True
for _ in range(64):
    w0 = rng.randrange(16)
    pi = [rng.randrange(16) for _ in range(16)]
    P, C, _ = init_N(5, sites52)
    P[0], C[0], P[1], C[1] = 0, w0 >> 2, 0, w0 & 3
    P, C = stepN(P, C, 5, rnd_native)
    r1 = C[0] * 4 + C[1]
    w1 = np.array(pi, dtype=INT)[r1]
    P[0], C[0], P[1], C[1] = 0, w1 >> 2, 0, w1 & 3
    P, C = stepN(P, C, 5, rnd_native)
    rec = r1 * 16 + C[0] * 4 + C[1]
    for v in np.unique(rec):
        ind = (rec == v).astype(INT)
        onJ = ind[rep52]
        k2b &= bool(np.array_equal(onJ[lab52], ind))              # J-measurable
        k2b &= not bool(np.any(Zp @ onJ)) if Zp.shape[0] else True  # in V
control("K2 menu covers C_tR", k2a and k2b,
        detail="reduction = full-ring runs (random outside, R cells, written previous values; "
               "exhaustive over Sigma at n=5); adaptive-policy rows in the open-loop span (n=5, t=2)")

# K9: Lemma S reflection (arm N, R={0}, n=6, Sigma=3, t_R=2) and perturbed-rule digests.
symloc = all(rnd_native(l, r) == rnd_native(r, l) for l in range(4) for r in range(4))
sitesS, sizeS, recsS = env_records_N(6, [0], 2)
idxS = np.arange(sizeS, dtype=INT)
perm = np.zeros(sizeS, dtype=INT)                  # index of sigma(x), sigma: s -> -s mod 6
for j, s in enumerate(sitesS):
    jj = sitesS.index((-s) % 6)
    perm |= ((idxS >> (4 * j)) & 15) << (4 * jj)
inv_ok = all(bool(np.array_equal(r[perm], r)) for r in recsS.values())
hd = (idxS >> (4 * sitesS.index(1) + 3)) & 1      # current high digit of site 1
noRec = all(any(len(np.unique(hd[r == v])) > 1 for v in np.unique(r)) for r in recsS.values())
_, _, r_nat = env_records_N(5, [0, 1], 1)
_, _, r_pert = env_records_N(5, [0, 1], 1, rnd=lambda a, b: (a + b) // 2)


def table_digest(recs):
    h = hashlib.sha256()
    for w in sorted(recs):
        h.update(repr(w).encode() + recs[w].tobytes())
    return h.hexdigest()


dig_nat, dig_pert = table_digest(r_nat), table_digest(r_pert)
_, K7pert = freeze_spec(rule_src="def rnd_native(a, b):\n    return (a + b) // 2\n")
control("K9 symmetry and sign", symloc and inv_ok and noRec and dig_nat != dig_pert and K7pert != K7,
        detail="rule symmetric in neighbours; every record sigma-invariant; current high digit "
               "of site 1 not certainly recoverable; perturbed rule changes row and K7 digests")

# K4: arm L V a subalgebra on every plan-03 layout; native reference attains 3/4 with E.
k4L, nL = True, 0
for lay in layouts_L():
    if lay["t_R"] < 1:
        nL += 1
        continue
    _, _, recsL = env_records_L(lay["n"], lay["R"], lay["t_R"])
    res = subalgebra_test(recsL)[0]
    k4L &= res["subalgebra"]
    nL += 1
print(f"  arm L layouts checked: {nL} [{elapsed()}s]")


def pom_reference(n, S):
    sites, size, recs = env_records_N(n, [0, 1], 1)
    hiA = ((np.arange(size, dtype=INT) >> (4 * sites.index(2) + 3)) & 1)
    labels = [(0, 0), (0, 1), (1, 0), (1, 1)]
    law = {x: [Fraction(int(hiA[i] == x[1]), size // 2) for i in range(size)] for x in labels}
    diff = [law[(0, 0)][i] + law[(1, 1)][i] - law[(0, 1)][i] - law[(1, 0)][i] for i in range(size)]
    E = True
    score = Fraction(0)
    for y in (0, 1):
        best = Fraction(0)
        for w, r in recs.items():
            tot = Fraction(0)
            for v in np.unique(r):
                cls = np.nonzero(r == v)[0]
                E &= sum(diff[i] for i in cls) == 0
                tot += max(sum(law[x][i] for x in labels if x[y] == bit for i in cls) for bit in (0, 1))
            best = max(best, tot / 4)
        score += best / 2
    return score, E


refs = {f"n={n},Sigma={S}": pom_reference(n, S) for n, S in ((5, 3), (6, 3), (6, 4))}
k4N = all(s == Fraction(3, 4) and e for s, e in refs.values())
control("K4 classical positive control", k4L and k4N, arm_L_layouts=nL,
        arm_L_all_subalgebra=k4L,
        native_reference={k: {"score": str(s), "E": e} for k, (s, e) in refs.items()})

# K6: classical four-point toy through the frozen step-3 code; qubit reference in Q(sqrt2).
toy_parts = [(("ab|cd",), np.array([0, 0, 1, 1], dtype=INT)),
             (("bc|da",), np.array([1, 0, 0, 1], dtype=INT))]
toy_recs = {("ab|cd",): toy_parts[0][1], ("bc|da",): toy_parts[1][1]}
toy2 = subalgebra_test(toy_recs)[0]
toy3 = step3(toy_parts, 4, toy2["dimV"])


class Q2:                        # exact a + b*sqrt(2), from check_native_contextuality.py
    def __init__(self, a, b=0):
        self.a, self.b = Fraction(a), Fraction(b)

    def __add__(self, o):
        return Q2(self.a + o.a, self.b + o.b)

    def __mul__(self, o):
        return Q2(self.a * o.a + 2 * self.b * o.b, self.a * o.b + self.b * o.a)

    def __eq__(self, o):
        return self.a == o.a and self.b == o.b

    def __repr__(self):
        return f"{self.a}+{self.b}*sqrt2"


BL = {(0, 0): (1, 0), (0, 1): (0, 1), (1, 0): (0, -1), (1, 1): (-1, 0)}
ISQ = Q2(0, Fraction(1, 2))


def qscore(n0, n1):              # from check_native_contextuality.py
    tot = Q2(0)
    for y, nn in ((0, n0), (1, n1)):
        for a, (z, x) in BL.items():
            dot = nn[0] * Q2(z) + nn[1] * Q2(x)
            pplus = Q2(Fraction(1, 2)) + dot * Q2(Fraction(1, 2))
            tot = tot + (pplus if a[y] == 0 else Q2(1) + pplus * Q2(-1))
    return tot * Q2(Fraction(1, 8))


q_int = qscore((ISQ, ISQ), (ISQ, ISQ * Q2(-1)))
q_zx = qscore((Q2(1), Q2(0)), (Q2(0), Q2(-1)))
k6 = (not toy2["subalgebra"] and toy3.get("T3") == "not embeddable"
      and toy3.get("pom_best") == "1" and q_int == Q2(Fraction(1, 2), Fraction(1, 4))
      and q_zx == Q2(Fraction(3, 4)))
control("K6 test not vacuous", k6, toy_dimV=toy2["dimV"], toy_J=toy2["J_blocks"],
        toy_T3=toy3.get("T3"), toy_pom_best=toy3.get("pom_best"),
        toy_pom_pairs=toy3.get("pom_pairs_examined"),
        qubit=f"{q_int} = cos^2(pi/8); Z/X reads {q_zx}")

# =====================================================================================
# Step 2: V and the subalgebra test at every arm N layout; class A at n=7, Sigma=4
# =====================================================================================
print(f"\n== Step 2 == [{elapsed()}s]")
LAY = []
for lay in layouts_N():
    n, S, t = lay["n"], lay["Sigma"], lay["t_R"]
    t1 = time.monotonic_ns()
    if t < 1:
        rec = dict(lay, X_size=1, J_blocks=1, dimV=1, subalgebra=True,
                   method="no tick before the deadline: the only record is the tick-0 read, "
                          "independent of X")
    else:
        sites, size, recs = env_records_N(n, [0, 1], t)
        res, lab, rep, parts, MZ = subalgebra_test(recs)
        rec = dict(lay, X_size=size, **res)
        if t == 1:                     # K3: V = all functions of (c_A, c_B), dim 16
            i = np.arange(size, dtype=INT)
            cAB = ((i >> (4 * sites.index(2) + 2)) & 3) * 4 + ((i >> (4 * sites.index(n - 1) + 2)) & 3)
            rec["K3"] = bool(res["dimV"] == 16 and res["J_blocks"] == 16
                             and len(np.unique(lab * 16 + cAB)) == 16)
        if not res["subalgebra"]:
            rec["step3"] = step3(parts, res["J_blocks"], res["dimV"])
            # recorded beside the digested step-3 output (not part of it)
            rec["step3"]["T3_local_limit"] = T3_LIMIT
            rec["step3"]["pom_masks_before_pair_cap"] = sum(2 ** (int(p.max()) + 1) for _, p in parts)
            rec["step3"]["max_classes_per_procedure"] = max(int(p.max()) + 1 for _, p in parts)
            wt = res.get("product_witness")
            if wt:
                recw = []
                for wd, k in zip(wt["procedures"], wt["classes"]):
                    v = int(np.unique(recs[tuple(wd)][rep])[k])
                    reads = []
                    for _ in range(t):
                        reads.append(((v % 16) >> 2, v % 4))
                        v //= 16
                    recw.append({"word": list(wd), "reads": [list(x) for x in reversed(reads)]})
                rec["product_witness_records"] = recw
    LAY.append(rec)
    print(f"  n={n} Sigma={S} t_R={t}: |X|={rec['X_size']} |J|={rec['J_blocks']} "
          f"dim V={rec['dimV']} subalgebra={rec['subalgebra']} [{elapsed()}s]")

k3 = all(r["K3"] for r in LAY if r["t_R"] == 1)
control("K3 prediction reproduced", k3,
        layouts=[f"n={r['n']},Sigma={r['Sigma']}" for r in LAY if r["t_R"] == 1])

resA = subalgebra_test(recsA)[0]
OUT["classA_n7_Sigma4"] = dict(X_size=sizeA, settings=256, **resA)
recsA16 = {k: v for k, v in recsA.items() if k[0] & 0b00110011 == 0}   # previous values 0
check(len(recsA16) == 16, "class A: 16 settings with previous values 0")
resA16 = subalgebra_test(recsA16)[0]
OUT["classA16_n7_Sigma4"] = dict(X_size=sizeA, settings=16, **resA16)
print(f"  class A (16 settings) n=7 Sigma=4: |J|={resA16['J_blocks']} dim V={resA16['dimV']} "
      f"subalgebra={resA16['subalgebra']}")
print(f"  class A n=7 Sigma=4: |J|={resA['J_blocks']} dim V={resA['dimV']} "
      f"subalgebra={resA['subalgebra']}")
OUT["layouts"] = LAY

# Type check: verdict quantities are integers or exact rationals
typed = all(isinstance(r["dimV"], int) and isinstance(r["J_blocks"], int) for r in LAY)
control("Exactness type check", typed and all(isinstance(s, Fraction) for s, _ in refs.values()))

# =====================================================================================
# Decision rule
# =====================================================================================
lay_name = (lambda r: f"n={r['n']}, Sigma={r['Sigma']}")
status = {}
for r in LAY:
    if r["subalgebra"]:
        status[lay_name(r)] = "subalgebra"
    else:
        s3 = r["step3"]
        if s3["T3"] == "embeddable":
            status[lay_name(r)] = "embeddable"
        elif s3["T3"] == "not run locally":
            status[lay_name(r)] = ("step 3 not executable under the frozen step-3 code at "
                                   f"n={r['n']}, Sigma={r['Sigma']}")
        elif s3.get("pom_witness"):
            status[lay_name(r)] = "step 3 incomplete (selection-list recomputation)"
        else:
            status[lay_name(r)] = f"not embeddable; {s3['pom']}"
if RED:
    outcome = "none: verdict void (red control: " + ", ".join(RED) + ")"
elif all(v in ("subalgebra", "embeddable") for v in status.values()):
    outcome = "Negative"
elif any(v.startswith("not embeddable") for v in status.values()):
    outcome = "Partial"
else:
    outcome = "none: " + "; ".join(v for v in status.values() if v.startswith("step 3"))
OUT["layout_status"] = status
OUT["outcome"] = outcome
t1lay = [r for r in LAY if r["t_R"] == 1]
OUT["expectation"] = {
    "t_R=1": "held" if all(r["K3"] and r["subalgebra"] for r in t1lay) else "did not hold",
    "n=7,Sigma=4": status.get("n=7, Sigma=4"),
}
print(f"\nOUTCOME: {outcome}")
for k, v in status.items():
    print(f"  {k}: {v}")

# =====================================================================================
# JSON and generated note
# =====================================================================================


def jsonable(o):
    if isinstance(o, dict):
        return {str(k): jsonable(v) for k, v in o.items()}
    if isinstance(o, (list, tuple)):
        return [jsonable(v) for v in o]
    if isinstance(o, Fraction):
        return str(o)
    if isinstance(o, (np.integer,)):
        return int(o)
    if isinstance(o, (np.bool_,)):
        return bool(o)
    return o



def _sci2(n):
    """Integer n as 'a.b×10^e', rounded half up to two significant figures (exact)."""
    e = len(str(n)) - 1
    q, r = divmod(n * 10, 10 ** e)  # q has two digits: leading digit and first decimal (truncated)
    if 2 * r >= 10 ** e:
        q += 1
    if q >= 100:
        q //= 10
        e += 1
    return f"{q // 10}.{q % 10}×10^{e}"

def render_note(J):
    """The result note, generated from the JSON record alone."""
    C, L, A = J["controls"], J["layouts"], J["classA_n7_Sigma4"]
    out = J["outcome"]
    neg = out == "Negative"
    title = {"Negative": "a second native readout leaves the receiver's statistics classical on "
                         "every layout",
             "Partial": "the accessible fragment is not simplex-embeddable on some layout, with "
                        "no established POM witness"}.get(
        out, "no outcome class is reached" if out.startswith("none: step 3")
        else "the verdict is void")
    w = [f"# Native receiver access in arm N: {title}", ""]
    w.append("Execution of the frozen plan [02-NATIVE-MECHANISM-REASSESSMENT-PLAN.md]"
             "(02-NATIVE-MECHANISM-REASSESSMENT-PLAN.md) (blob `a022d093`, frozen commit "
             "`32d3b32d`) under #914, as authorized by owner `amaybaum` (recorded at #914 comment "
             "7423251178): \"Authorize freezing and executing both independently accepted #1755 "
             "plans ... Run the native-mechanism investigation in parallel where independent "
             "execution is possible. Obtain one independent result review per investigation.\" "
             "Goal link: §A.29's research target, through C-MENU deliverable 3; the run decides "
             "whether the natively derived readout restriction makes the receiver's statistics "
             "preparation contextual. Physical measurement sourcing remains **NOT PASSED**.")
    w += ["", "## Outcome", ""]
    if neg:
        w.append("**Negative.** On every layout of the model class (arm N, rounded rule, $q=4$, "
                 "$n\\in\\{5,6,7\\}$, $R=\\{0,1\\}$, cone deadline $t_R=d(R,\\Sigma)-1$), the span "
                 "$V$ of the open-loop record rows is a unital subalgebra of $\\mathbb R^X$. By "
                 "Lemma T, operational equivalence then forces equal laws of the partition $Y$ "
                 "with $V=\\mathrm{Fun}(Y)$, every preparation-noncontextuality inequality on the "
                 "menu holds (two-bit POM included), and with point masses as preparations the "
                 "fragment is simplex-embeddable. The mechanism is retired, in the "
                 "preparation-noncontextuality sense, for this model class.")
    elif out.startswith("none: verdict void"):
        w.append(f"**No verdict.** {out}. The stop rule voids the verdict; nothing is revised.")
    else:
        w.append("**No outcome class (Negative, Partial or Positive) is reached** for the model "
                 "class (arm N, rounded rule, $q=4$, $n\\in\\{5,6,7\\}$, $|R|=2$, cone deadline). "
                 f"Recorded outcome: {out}. Negative needs, at every layout where $V$ is not a "
                 "subalgebra, an exact T3 embedding; Partial and Positive need a T3 "
                 "non-embeddability certificate. Neither exists where step 3 did not run.")
    w.append("")
    for k, v in J["layout_status"].items():
        w.append(f"- {k}: {v}.")
    w += ["", "## Execution", "",
          "`python3 check_native_mechanism.py`, run from this directory, recomputes every value "
          "in exact integer and rational arithmetic (numpy integer arrays only, dtype checked), "
          "writes `results/native-mechanism.json` and renders this note from it. Exit 0: every "
          "control green and an outcome class reached; 3: controls green, step 3 incomplete; "
          "2: a control red; 1: an internal check failed. The run is deterministic; runtime is "
          "printed and not recorded.",
          "",
          f"**K7.** The layout class, $X$, the row rule and the step-3 code (function sources "
          f"hashed) are digested before any test or score: `{J['K7']['digest']}`.",
          "",
          "**Rank and subalgebra test.** $V$ lies in $\\mathrm{Fun}(J)$, $J$ the join of all "
          "record partitions, and contains every row; it is a unital subalgebra exactly when "
          "$\\dim V=|J|$. The rank is exact: a lower bound from elimination modulo a prime "
          "(a nonzero minor mod $p$ is nonzero over $\\mathbb Z$), an upper bound from "
          "$|J|-\\dim V$ integer vectors orthogonal to every row, verified exactly. For "
          "$|J|\\le64$ an exact rational RREF gives the same rank. Where $\\dim V<|J|$ the "
          "checker exhibits two record classes whose product lies outside $V$.", "",
          "## Controls", "", "| Checkpoint | Status |", "|---|---|"]
    for k, v in C.items():
        w.append(f"| {k} | {v['status']} |")
    k4 = C.get("K4 classical positive control", {})
    k6 = C.get("K6 test not vacuous", {})
    w += ["", f"K4 checked {k4.get('arm_L_layouts')} arm L layouts ($n=6,\\dots,10$, "
          f"$|R|\\in\\{{1,2\\}}$); the native reference scores "
          + ", ".join(f"{v['score']} (E {'holds' if v['E'] else 'fails'}) at {k}"
                      for k, v in (k4.get("native_reference") or {}).items()) + ". "
          f"K6: the four-point toy has $\\dim V={k6.get('toy_dimV')}$, $|J|={k6.get('toy_J')}$, "
          f"T3 {k6.get('toy_T3')} (Farkas dual verified in $\\mathbb Q$), POM optimum "
          f"{k6.get('toy_pom_best')} with E over {k6.get('toy_pom_pairs')} ordered test pairs; "
          f"qubit reference {k6.get('qubit')}. K8 is not exercised: no verdict in this note depends "
          "on Lemma J or Lemma T.", "",
          "## Step 2: $V$ at $t_R$", "",
          "| $n$ | $\\Sigma$ | $t_R$ | $|X|$ | $|J|$ | $\\dim V$ | subalgebra |",
          "|---|---|---|---|---|---|---|"]
    for r in L:
        w.append(f"| {r['n']} | {r['Sigma']} | {r['t_R']} | {r['X_size']} | {r['J_blocks']} | "
                 f"{r['dimV']} | {'yes' if r['subalgebra'] else 'no'} |")
    w += ["", "At $t_R=0$ the only record is the tick-0 read, independent of $X$. Parent class A "
          f"alone at $n=7$, $\\Sigma=4$ (256 tick-0 settings of the whole $R$ configuration, no "
          f"later write, record $R$'s configuration at $t=2$): $|J|={A['J_blocks']}$, "
          f"$\\dim V={A['dimV']}$, {'a' if A['subalgebra'] else 'not a'} subalgebra. "
          "Reported only, as the plan specifies. With the 16 settings whose previous values "
          f"are 0: $|J|={J['classA16_n7_Sigma4']['J_blocks']}$, "
          f"$\\dim V={J['classA16_n7_Sigma4']['dimV']}$, "
          f"{'a' if J['classA16_n7_Sigma4']['subalgebra'] else 'not a'} subalgebra (reported only)."]
    for r in L:
        if not r["subalgebra"]:
            pr = r.get("product_witness_records") or []
            desc = " and ".join(
                f"word ({','.join(map(str, q['word']))}) with reads "
                + ",".join(f"({a},{b})" for a, b in q["reads"]) for q in pr)
            w.append("")
            w.append(f"At $n={r['n']}$, $\\Sigma={r['Sigma']}$ the product of the record classes "
                     f"{desc} lies outside $V$ (letter = 4·(write at site 0) + (write at site 1), "
                     "one letter per tick; reads are the currents at sites 0 and 1 at ticks "
                     "1, 2), so $V$ is not closed under pointwise product.")
    s3 = [r for r in L if "step3" in r]
    w += ["", "## Step 3", ""]
    if not s3:
        w.append("Not called for: $V$ is a subalgebra on every layout. No T3 or POM search ran "
                 "on a layout (the K6 fixture ran through the same code).")
    for r in s3:
        x = r["step3"]
        line = (f"$n={r['n']}$, $\\Sigma={r['Sigma']}$: $d=\\dim V={x['d']}$, {x['states']} "
                f"distinct point masses, {x['effects']} distinct effects; T3 {x['T3']}")
        if x["T3"] == "not run locally":
            mk = x["pom_masks_before_pair_cap"]
            line += (f". The exact T3 enumerates $(d-1)$-subsets of constraints for the cone "
                     f"extreme rays; here about 10^{len(str(x['subset_count'])) - 1} subsets "
                     f"against the digested limit {x['T3_local_limit']}. The frozen step-3 code "
                     "cannot complete on any host: its T3 size guard is part of the digested "
                     "code, and its POM stage iterates about "
                     f"{_sci2(mk)} test masks (up to "
                     f"{x['max_classes_per_procedure']} classes per procedure) before the pair "
                     "cap applies. Completing step 3 needs an owner-approved amendment of the "
                     "step-3 method. No POM pair was examined.")
        else:
            line += (f"; POM pairs examined {x.get('pom_pairs_examined')} of cap {POM_CAP}, best "
                     f"{x.get('pom_best')}, result: {x.get('pom')}.")
        w.append(line)
    w += ["", "## Deviations from the plan", ""] + [f"- {d}" for d in J.get("deviations", [])]
    exp = J["expectation"]
    w += ["", "## Advance expectation (reported, not evidence)", "",
          f"At $t_R=1$ the expectation (V = all functions of $(c_A,c_B)$, dimension 16) "
          f"{exp['t=1'] if 't=1' in exp else exp['t_R=1']}. At $n=7$, $\\Sigma=4$, which the "
          f"argument did not cover: {exp['n=7,Sigma=4']}.", "",
          "## Scope", "",
          "The result covers arm N's rounded rule, $q=4$, $n\\in\\{5,6,7\\}$, $|R|=2$, the cone "
          "deadline and the open-loop menu (adaptive and randomized policies through choice "
          "probabilities). Parity mixtures assume weight-$1/2$ mixing (C-MIX). It does not "
          "exclude a classical substratum, derive the Born rule or source a measurement; memory "
          "advantage is not tested; no premise or manuscript change is introduced.", "",
          "This note awaits independent result review.", ""]
    return "\n".join(w)


OUT["deviations"] = [
    "Run 1 (same K7 digest) exited 2 and its verdict is void: the exactness import scan, whose "
    "predicate flagged every name float, flagged its own type test isinstance(node.value, "
    "float). The scan now flags every name float or double except the type argument of "
    "isinstance, float literals, forbidden solver imports, numpy.linalg in import and "
    "import-from, and the attributes linalg, float64, float32, double and lstsq; a mutation "
    "self-test confirms it flags float(1), 1.0, .astype(float), dtype=float and from "
    "numpy.linalg import solve. No layout, readout, rule, preparation, cap or K7-digested "
    "source changed; run 1's step-2 values equal this run's.",
    "Class A at n=7, Sigma=4 takes the whole R configuration (previous and current values) as "
    "the tick-0 setting, per plan 01's class-A definition, and is reported only (step 2).",
    "dim V is computed by a certified exact rank (modular lower bound, exactly verified integer "
    "orthogonal basis) for |J| > 64; the rational RREF is computed for |J| <= 64."]
OUT["internal_failures"] = FAIL
os.makedirs(os.path.join(HERE, "results"), exist_ok=True)
with open(os.path.join(HERE, "results", "native-mechanism.json"), "w") as fh:
    json.dump(jsonable(OUT), fh, indent=1, sort_keys=True)
    fh.write("\n")
with open(os.path.join(HERE, "02-NATIVE-MECHANISM-RESULT.md"), "w") as fh:
    fh.write(render_note(json.load(open(os.path.join(HERE, "results", "native-mechanism.json")))))
print(f"\nruntime {elapsed()}s")
if FAIL:
    print("EXIT 1:", FAIL)
    sys.exit(1)
if RED:
    sys.exit(2)
sys.exit(3 if outcome.startswith("none: step 3") else 0)  # step-3 gap: exit 3
