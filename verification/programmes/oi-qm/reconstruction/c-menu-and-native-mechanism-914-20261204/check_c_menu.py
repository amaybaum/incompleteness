#!/usr/bin/env python3
"""C-MENU execution: freeze checkpoint, K9 digest, then the preregistered controls.

Executes 01-C-MENU-PLAN.md of this directory (git blob 1d7e65779a7a...). Run order:
freeze/digest checkpoint (K9), then the controls in the plan's order (positive,
countercontrol, relabeling, exactness, with K1, K2, K5 and K8). No measurement phase
(T1-T3 on native layouts) is implemented. The plan's stop rule: a red control voids the
verdict, and a halted result is written.

Arithmetic: probabilities, linear algebra, cone enumeration and linear programs use
fractions.Fraction and Python integers only. numpy is used only for integer state
tables and integer index arithmetic (no floating point). No random number enters a
control or a verdict; one seeded sampler cross-checks the arm N rule against the
existing checker's ring_step on sampled states.

Reuse: ring_step is copied from
verification/programmes/oi-qm/reconstruction/contextuality-and-observational-quotient-
914-20261204/check_native_contextuality.py (git blob a782377b, lines 356-357), and the
arm L ranks and arm N reduction are reproduced by running that checker unchanged (its
exit status 0 or 2 means every recorded value is reproduced; 1 means a value differs).

Output: results/c-menu.json (deterministic; no timestamps or durations).
Exit status: 0 = every control green (no measurement phase is implemented; no verdict); 2 = a control is red,
verdict void, halted result written; 1 = an internal check failed.
Usage: python3 check_c_menu.py
"""
import hashlib
import itertools
import json
import os
import random
import subprocess
import sys
import tempfile
import time
from fractions import Fraction
from math import gcd

import numpy as np

T0 = time.time()
HERE = os.path.dirname(os.path.abspath(__file__))
PLAN = os.path.join(HERE, "01-C-MENU-PLAN.md")
PLAN_BLOB = "1d7e65779a7a3aa472748c33dfbf7ed437e13f39"
Q_REL = os.path.join("..", "contextuality-and-observational-quotient-914-20261204",
                     "check_native_contextuality.py")
Q_BLOB = "a782377b1a8eeb4568829857979e389f7d43485e"
FAIL = []
OUT = {"plan": "01-C-MENU-PLAN.md", "controls": {}}


def check(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("  INTERNAL CHECK FAILED:", msg)
    return cond


def git_blob(data):
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def log(msg):
    print(f"[{time.time() - T0:6.1f}s] {msg}", flush=True)


# =====================================================================================
# Phase 0: freeze checkpoint and K9 digest (before any T1-T3 computation)
# =====================================================================================
with open(PLAN, "rb") as fh:
    plan_bytes = fh.read()
OUT["plan_blob"] = git_blob(plan_bytes)
check(OUT["plan_blob"] == PLAN_BLOB, "freeze: plan blob differs from the frozen blob")
log(f"freeze: plan blob {OUT['plan_blob']}")


def m_block(n, O, sigma):
    """Enlarged-region block M: the one site adjacent to O on the side away from Sigma.
    O is a contiguous block starting at 0. On a tie (Sigma equidistant from both sides)
    the two choices are reflections of each other; M is taken on the high side."""
    lo, hi = min(O), max(O)
    d_hi = (sigma - hi) % n          # steps from the high end towards Sigma
    d_lo = (lo - sigma) % n          # steps from the low end towards Sigma
    return [(lo - 1) % n] if d_hi <= d_lo else [(hi + 1) % n]


def layouts():
    out = []
    for arm, ns in (("L", (8,)), ("N", (5, 6, 7))):
        for n in ns:
            for k in (1, 2):
                O = list(range(k))
                seen = set()
                for sigma in range(k, n):
                    refl = (k - 1 - sigma) % n   # reflection fixing the block O
                    key = min(sigma, refl)
                    if key in seen:
                        continue
                    seen.add(key)
                    out.append({"arm": arm, "n": n, "O": O, "Sigma": sigma,
                                "M": m_block(n, O, sigma), "horizon_max": n})
    return out


LAYOUTS = layouts()
K9 = {
    "arm_L": {"rule": "u'_x=u_{x-1}+u_{x+1}+v_x, v'_x=u_x over F2 (Main line 298)", "n": [8]},
    "arm_N": {"rule": "(p_x,c_x)->(c_x,(floor((c_{x-1}+c_{x+1}+1)/2)-p_x) mod 4)",
              "n": [5, 6, 7], "source": "check_native_contextuality.py lines 356-357"},
    "observer": "contiguous block of 1 or 2 sites; Sigma one site outside O; t<=n",
    "class_A": "setting = condition on O's initial configuration under the uniform "
               "posit-(iv) law; no writes after tick 0; record = O's configuration at "
               "one readout tick t<=n",
    "enlarged": "class A on O u M, M = one-site block adjacent to O away from Sigma",
    "class_B": "writes to O at every tick as functions of O's record history "
               "(receiver class C_t; open-loop words)",
    "preparations": "every record value of every procedure of the same class with "
                    "horizon <= h0 = 2, and the unconditioned law; selection rates kept",
    "tests": ["T1 simplex state space", "T2 joint measurability",
              "T3 simplex embeddability, exact LP certificate in Q"],
    "decision_rule": ["Positive", "Partial", "Negative", "Incomplete"],
    "layouts": LAYOUTS,
}
OUT["K9_digest"] = hashlib.sha256(
    json.dumps(K9, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
OUT["layouts"] = LAYOUTS
log(f"K9 digest {OUT['K9_digest']} ({len(LAYOUTS)} layouts)")

# =====================================================================================
# Exact linear algebra, cone enumeration and linear programming over Q
# =====================================================================================
F0, F1 = Fraction(0), Fraction(1)


def rref(rows, ncols):
    R = [[Fraction(x) for x in r] for r in rows]
    piv, i = [], 0
    for j in range(ncols):
        p = next((k for k in range(i, len(R)) if R[k][j] != 0), None)
        if p is None:
            continue
        R[i], R[p] = R[p], R[i]
        f = R[i][j]
        R[i] = [x / f for x in R[i]]
        for k in range(len(R)):
            if k != i and R[k][j] != 0:
                g = R[k][j]
                R[k] = [x - g * y for x, y in zip(R[k], R[i])]
        piv.append(j)
        i += 1
        if i == len(R):
            break
    return piv, R[:i]


def rank(rows, ncols):
    return len(rref(rows, ncols)[0]) if rows else 0


def null_vector(rows, d):
    """A generator of the null space of rows (assumed of rank d-1)."""
    piv, R = rref(rows, d)
    free = [j for j in range(d) if j not in piv]
    assert len(free) == 1
    v = [F0] * d
    v[free[0]] = F1
    for r, p in zip(R, piv):
        v[p] = -r[free[0]]
    return v


def primitive(v):
    D = 1
    for x in v:
        D = D * x.denominator // gcd(D, x.denominator)
    w = [int(x * D) for x in v]
    g = 0
    for x in w:
        g = gcd(g, abs(x))
    return tuple(Fraction(x // g) for x in w)


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def extreme_rays(ineqs, d):
    """Extreme rays of the pointed cone {x in Q^d : a.x >= 0 for every a in ineqs},
    by definition: a feasible x whose tight constraints have rank d-1."""
    check(rank(ineqs, d) == d, "cone not pointed")
    if d == 1:
        return [r for r in ((F1,), (-F1,)) if all(dot(a, r) >= 0 for a in ineqs)]
    rays = set()
    uniq = list({primitive(a) for a in ineqs if any(a)})
    for comb in itertools.combinations(uniq, d - 1):
        if rank(list(comb), d) != d - 1:
            continue
        v = null_vector(list(comb), d)
        for s in (1, -1):
            w = [s * x for x in v]
            if all(dot(a, w) >= 0 for a in uniq):
                rays.add(primitive(w))
    return sorted(rays)


def lp_feasible(A, b):
    """Exact phase-I simplex (Bland's rule): x >= 0 with A x = b, or None."""
    m, n = len(A), len(A[0])
    T = []
    for i in range(m):
        row = [Fraction(x) for x in A[i]] + [F0] * m + [Fraction(b[i])]
        if row[-1] < 0:
            row = [-x for x in row]
        row[n + i] = F1
        T.append(row)
    basis = [n + i for i in range(m)]
    cost = [F0] * n + [F1] * m
    while True:
        red = [cost[j] - sum(cost[basis[i]] * T[i][j] for i in range(m))
               for j in range(n + m)]
        enter = next((j for j in range(n + m) if red[j] < 0), None)
        if enter is None:
            break
        best = None
        for i in range(m):
            if T[i][enter] > 0:
                ratio = T[i][-1] / T[i][enter]
                if best is None or ratio < best[0] or (ratio == best[0] and basis[i] < basis[best[1]]):
                    best = (ratio, i)
        if best is None:          # unbounded direction; phase I is bounded below by 0
            raise RuntimeError("phase I unbounded")
        i = best[1]
        f = T[i][enter]
        T[i] = [x / f for x in T[i]]
        for k in range(m):
            if k != i and T[k][enter] != 0:
                g = T[k][enter]
                T[k] = [x - g * y for x, y in zip(T[k], T[i])]
        basis[i] = enter
    x = [F0] * (n + m)
    for i in range(m):
        x[basis[i]] = T[i][-1]
    if any(x[n:]):
        return None
    return x[:n]


def farkas(A, b):
    """y with A^T y >= 0 and b.y = -1 (certifies infeasibility of A x = b, x >= 0)."""
    m, n = len(A), len(A[0])
    rows = []
    for j in range(n):            # sum_i A_ij (y+_i - y-_i) - s_j = 0
        rows.append([A[i][j] for i in range(m)] + [-A[i][j] for i in range(m)]
                    + [-F1 if k == j else F0 for k in range(n)])
    rows.append([Fraction(x) for x in b] + [-Fraction(x) for x in b] + [F0] * n)
    z = lp_feasible(rows, [F0] * n + [-F1])
    if z is None:
        return None
    return [z[i] - z[m + i] for i in range(m)]


# =====================================================================================
# GPT from a response table; T1 and T3 (Selby et al. 2024 LP) with exact certificates
# =====================================================================================
CERT_LOG = []                     # every T verdict and whether its certificate checked


def gpt(table):
    """table[p][e] = Pr(effect e | preparation p). Returns states, effects, unit, d."""
    P, E = len(table), len(table[0])
    # independent columns of the table
    tcols = [[table[p][e] for e in range(E)] for p in range(P)]
    cpiv, _ = rref(tcols, E)
    d = len(cpiv)
    A = [[table[p][e] for e in cpiv] for p in range(P)]      # state coordinates
    rpiv, _ = rref([list(c) for c in zip(*A)], P)            # d independent rows of A
    check(len(rpiv) == d, "gpt: row/column rank mismatch")
    Asub = [A[p] for p in rpiv]

    def solve(target):            # A b = target, exact, verified on every row
        aug = [Asub[i] + [target[rpiv[i]]] for i in range(d)]
        pv, R = rref(aug, d + 1)
        check(pv == list(range(d)), "gpt: singular basis")
        bvec = [R[i][d] for i in range(d)]
        check(all(dot(A[p], bvec) == target[p] for p in range(P)), "gpt: effect outside span")
        return bvec
    effects = [solve([table[p][e] for p in range(P)]) for e in range(E)]
    unit = solve([F1] * P)
    return A, effects, unit, d


def t1_t3(table, name):
    states, effects, unit, d = gpt(table)
    eff = effects + [[u - x for u, x in zip(unit, b)] for b in effects] + [unit]
    H = extreme_rays(states, d)                 # rays of the dual of the state cone
    G = extreme_rays(eff, d)                    # rays of the dual of the effect cone
    check(all(dot(a, h) >= 0 for a in states for h in H), f"{name}: H ray invalid")
    check(all(dot(b, g) >= 0 for b in eff for g in G), f"{name}: G ray invalid")
    srays = extreme_rays(H, d)                  # extreme rays of the state cone
    t1 = len(srays) == d
    # T3: sigma >= 0 with sum_kj sigma_kj g_k h_j^T = I_d
    idx = [(k, j) for k in range(len(G)) for j in range(len(H))]
    A = [[G[k][r] * H[j][c] for (k, j) in idx] for r in range(d) for c in range(d)]
    b = [F1 if r == c else F0 for r in range(d) for c in range(d)]
    x = lp_feasible(A, b)
    rec = {"d": d, "n_preparations": len(states), "n_effects": len(effects),
           "state_cone_extreme_rays": len(srays), "T1_simplex": t1,
           "dual_rays_states": len(H), "dual_rays_effects": len(G)}
    if x is not None:
        ok = all(v >= 0 for v in x) and all(
            sum(x[i] * A[row][i] for i in range(len(idx))) == b[row] for row in range(d * d))
        rec.update(T3_embeddable=True, certificate="embedding",
                   certificate_checked=ok,
                   embedding={"(" + ",".join(map(str, G[k])) + ")x(" + ",".join(map(str, H[j])) + ")": str(x[i]) for i, (k, j) in enumerate(idx) if x[i]},
                   ontic_states=sum(1 for v in x if v))
    else:
        y = farkas(A, b)
        ok = y is not None and dot(b, y) == -1 and all(
            sum(A[row][i] * y[row] for row in range(d * d)) >= 0 for i in range(len(idx)))
        rec.update(T3_embeddable=False, certificate="Farkas dual",
                   certificate_checked=ok,
                   farkas_Y=[[str(y[r * d + c]) for c in range(d)] for r in range(d)] if y else None,
                   trace_Y=str(sum(y[r * d + r] for r in range(d))) if y else None)
    rec["H_rays"] = [[str(v) for v in h] for h in H]
    rec["G_rays"] = [[str(v) for v in g] for g in G]
    CERT_LOG.append((name, ok))
    check(ok, f"{name}: T3 certificate failed its exact check")
    return rec


# =====================================================================================
# Phase 1: controls, in the plan's order
# =====================================================================================
log("controls")
H2 = Fraction(1, 2)


def carrier_table(policies):
    """Point preparations on the four carrier points (z, x); complete records per policy.
    Repetition returns the bit; a crossed second read has the common fair response."""
    pts = [(z, x) for z in (0, 1) for x in (0, 1)]
    cols = []
    for pol in policies:
        recs = {}
        for s in pts:
            z, x = s
            bit = {"Z": z, "X": x, "S": z ^ x}
            first = bit[pol[0]]
            if len(pol) == 1:
                outs = [((first,), F1)]
            elif pol[1] == pol[0]:
                outs = [((first, first), F1)]
            else:
                outs = [((first, 0), H2), ((first, 1), H2)]
            for r, pr in outs:
                recs.setdefault(r, {})[s] = pr
        for r in sorted(recs):
            cols.append([recs[r].get(s, F0) for s in pts])
    return [list(row) for row in zip(*cols)]


# Positive control (a): the #1721 M0 square, expected T1 fails and T3 holds
M0 = carrier_table(["Z", "X", "ZZ", "ZX", "XZ", "XX"])
sq = t1_t3(M0, "M0 square")
sq_expect = {"T1_simplex": False, "T3_embeddable": True}
sq_green = sq["T1_simplex"] is False and sq["T3_embeddable"] is True
OUT["controls"]["positive_M0_square"] = dict(sq, expected=sq_expect,
                                             status="green" if sq_green else "red")
log(f"  M0 square: d={sq['d']} T1={sq['T1_simplex']} T3={sq['T3_embeddable']} "
    f"-> {'green' if sq_green else 'RED'}")

# Positive control (b): the #1721 M1 tetrahedron, expected T1 holds
M1 = carrier_table(["Z", "X", "ZZ", "ZX", "XZ", "XX", "S"])
te = t1_t3(M1, "M1 tetrahedron")
te_green = te["T1_simplex"] is True
OUT["controls"]["positive_M1_tetrahedron"] = dict(te, expected={"T1_simplex": True},
                                                  status="green" if te_green else "red")
log(f"  M1 tetrahedron: d={te['d']} T1={te['T1_simplex']} T3={te['T3_embeddable']} "
    f"-> {'green' if te_green else 'RED'}")

# Countercontrol: Barrett's gbit (PRA 75, 032304, 2007): deterministic boxes for two
# binary fiducial measurements; effects = all outcomes of both fiducial measurements.
GB = [[F1 if ab[m] == o else F0 for (m, o) in ((0, 0), (0, 1), (1, 0), (1, 1))]
      for ab in itertools.product((0, 1), repeat=2)]
gb = t1_t3(GB, "gbit")
gb_green = gb["T3_embeddable"] is False and gb["certificate_checked"]
OUT["controls"]["countercontrol_gbit"] = dict(gb, expected={"T3_embeddable": False},
                                              status="green" if gb_green else "red")
log(f"  gbit: T3={gb['T3_embeddable']} (Farkas checked {gb['certificate_checked']}) "
    f"-> {'green' if gb_green else 'RED'}")
# Diagnostic: the M0 response table on its single reads Z, X equals the gbit table.
OUT["diagnostic_M0_single_reads_equal_gbit"] = \
    [[r[0], r[1], r[2], r[3]] for r in M0] == [[r[0], r[1], r[2], r[3]] for r in GB]
# Diagnostic: M0's dual cones (hence its state and effect cones) equal the gbit's.
OUT["diagnostic_M0_effect_cone_equals_gbit"] = (sq["G_rays"] == gb["G_rays"]
                                               and sq["H_rays"] == gb["H_rays"])

# ------------------------------------------------------------------------------------
# Native engine: integer state tables (numpy int64, no floating point)
# ------------------------------------------------------------------------------------


def ring_step(cells, n=5):       # copied from check_native_contextuality.py lines 356-357
    return [(cells[i][1], ((cells[i - 1][1] + cells[(i + 1) % n][1] + 1) // 2 - cells[i][0]) % 4)
            for i in range(n)]


QCELL = {"L": 4, "N": 16}        # arm L cell u + 2v; arm N cell p + 4c


def step_digits(arm, D):
    if arm == "L":
        u, v = D & 1, D >> 1
        un = np.roll(u, 1, axis=1) ^ np.roll(u, -1, axis=1) ^ v
        return un + 2 * u
    p, c = D & 3, D >> 2
    cn = ((np.roll(c, 1, axis=1) + np.roll(c, -1, axis=1) + 1) // 2 - p) % 4
    return c + 4 * cn


def digits(codes, n, q):
    return np.stack([((codes // q ** i) % q).astype(np.int16) for i in range(n)], axis=1)


def encode(D, q):
    return sum(D[:, i].astype(np.int64) * q ** i for i in range(D.shape[1]))


STEP = {}


def step_table(arm, n):
    if (arm, n) not in STEP:
        q = QCELL[arm]
        codes = np.arange(q ** n, dtype=np.int64)
        STEP[arm, n] = encode(step_digits(arm, digits(codes, n, q)), q)
    return STEP[arm, n]


# K1: bijectivity per ring, randomness only from native cells
k1 = {}
for arm, n in (("L", 8), ("N", 5), ("N", 6)):
    S = step_table(arm, n)
    k1[f"{arm}{n}_exhaustive_bijective"] = bool(np.unique(S).size == S.size)
    if (arm, n) == ("N", 6):
        del STEP[arm, n]
# local inverse identity, valid on every ring n >= 3: arm N p = g(p'_{x-1},p'_{x+1}) - c'_x,
# c = p'_x; arm L u = v'_x, v = u'_x + v'_{x-1} + v'_{x+1}. Checked on all 3-cell windows.
winN = all(
    (((cl + cr + 1) // 2 - ((((cl + cr + 1) // 2 - p) % 4))) % 4, c) == (p, c)
    for p in range(4) for c in range(4) for cl in range(4) for cr in range(4))
winL = all((((ul ^ ur ^ v) ^ ul ^ ur), u) == (v, u)
           for u in (0, 1) for v in (0, 1) for ul in (0, 1) for ur in (0, 1))
k1["N_local_inverse_all_n"] = winN
k1["L_local_inverse_all_n"] = winL
rng = random.Random(20261204)    # cross-check only: arm N rule against copied ring_step
SN5 = step_table("N", 5)
agree = True
for _ in range(2000):
    cells = [(rng.randrange(4), rng.randrange(4)) for _ in range(5)]
    code = sum((p + 4 * c) * 16 ** i for i, (p, c) in enumerate(cells))
    nxt = ring_step(cells)
    agree &= int(SN5[code]) == sum((p + 4 * c) * 16 ** i for i, (p, c) in enumerate(nxt))
k1["N_rule_matches_existing_ring_step"] = agree
k1["randomness"] = "no coin: class A settings are conditions on O under the uniform law"
k1_green = all(v for k, v in k1.items() if k != "randomness")
OUT["controls"]["K1_native_law"] = dict(k1, status="green" if k1_green else "red")
log(f"  K1: {'green' if k1_green else 'RED'}")

# Menus. The menu functions take only (arm, n, region, horizon) as observer argument.
K2 = {"writes": 0, "violations": 0, "classA_writes": 0}


def write(x, region, w, q, cls):
    K2["writes"] += 1
    if cls == "A":
        K2["classA_writes"] += 1
        K2["violations"] += 1
    if not set(w) <= set(region):
        K2["violations"] += 1
    for site, val in w.items():
        x = x - ((x // q ** site) % q) * q ** site + val * q ** site
    return x


def read(x, region, q):
    r = np.zeros_like(x)
    for j, site in enumerate(region):
        r = r + ((x // q ** site) % q) * q ** j
    return r


def menu_A(arm, n, region, h):
    """Class A: for each setting s of region and tick t <= h, the record (region's
    configuration at t) as a function of the complement's initial configuration."""
    q = QCELL[arm]
    S = step_table(arm, n)
    comp = [i for i in range(n) if i not in region]
    cidx = np.arange(q ** len(comp), dtype=np.int64)
    base = sum(((cidx // q ** j) % q) * q ** site for j, site in enumerate(comp))
    menu, nonneg = {}, True
    for s in itertools.product(range(q), repeat=len(region)):
        x = base + sum(v * q ** site for v, site in zip(s, region))
        for t in range(h + 1):
            menu[s, t] = r = read(x, region, q)
            nonneg &= bool(r.size == x.size and r.min() >= 0 and r.max() < q ** len(region))
            x = S[x]
    return menu, comp, nonneg


def menu_B(arm, n, region, h):
    """Class B: open-loop write words (one region configuration per tick); the record is
    the read sequence (read before each write, and at tick h), as a function of the
    full initial state."""
    q = QCELL[arm]
    S = step_table(arm, n)
    X0 = np.arange(q ** n, dtype=np.int64)
    menu, nonneg = {}, True
    k = len(region)
    for word in itertools.product(itertools.product(range(q), repeat=k), repeat=h):
        x, rec = X0, read(X0, region, q)
        for w in word:
            x = S[write(x, region, dict(zip(region, w)), q, "B")]
            rec = rec * q ** k + read(x, region, q)
        nonneg &= bool(rec.size == X0.size and rec.min() >= 0 and rec.max() < q ** (k * (h + 1)))
        menu[word] = rec
    return menu, nonneg


def sym_maps(n):
    out = []
    for k in range(n):
        out.append((f"t{k}", lambda i, k=k: (i + k) % n))
        out.append((f"r{k}", lambda i, k=k: (k - i) % n))
    return out


def tr_config(vals, region, g, q, k):
    """Transport region-configuration codes (positions in region order) to g(region)."""
    tgt = sorted(g(i) for i in region)
    out = np.zeros_like(vals)
    for j, site in enumerate(region):
        out = out + ((vals // q ** j) % q) * q ** tgt.index(g(site))
    return out


def k8_A(arm, n, region, h):
    q = QCELL[arm]
    m0, comp, nn = menu_A(arm, n, region, h)
    ok = True
    for name, g in sym_maps(n):
        reg2 = sorted(g(i) for i in region)
        m1, comp2, nn2 = menu_A(arm, n, reg2, h)
        nn &= nn2
        cidx = np.arange(q ** len(comp), dtype=np.int64)
        perm = sum(((cidx // q ** j) % q) * q ** comp2.index(g(site)) for j, site in enumerate(comp))
        for (s, t), rec in m0.items():
            s2 = [0] * len(region)
            for j, site in enumerate(region):
                s2[reg2.index(g(site))] = s[j]
            ok &= bool(np.array_equal(m1[tuple(s2), t][perm], tr_config(rec, region, g, q, len(region))))
    return ok, nn, len(m0)


def k8_B(arm, n, region, h):
    q = QCELL[arm]
    k = len(region)
    m0, nn = menu_B(arm, n, region, h)
    ok = True
    D = digits(np.arange(q ** n, dtype=np.int64), n, q)
    for name, g in sym_maps(n):
        reg2 = sorted(g(i) for i in region)
        m1, nn2 = menu_B(arm, n, reg2, h)
        nn &= nn2
        Dg = np.zeros_like(D)
        for i in range(n):
            Dg[:, g(i)] = D[:, i]
        perm = encode(Dg, q)
        for word, rec in m0.items():
            w2 = []
            for w in word:
                ww = [0] * k
                for j, site in enumerate(region):
                    ww[reg2.index(g(site))] = w[j]
                w2.append(tuple(ww))
            # transport each read in the record sequence
            trec = np.zeros_like(rec)
            for pos in range(h + 1):
                part = (rec // q ** (k * (h - pos))) % q ** k
                trec = trec + tr_config(part, region, g, q, k) * q ** (k * (h - pos))
            ok &= bool(np.array_equal(m1[tuple(w2)][perm], trec))
    return ok, nn, len(m0)


k8, nonneg_all, k8_scope = True, True, []
for arm, n, hB in (("L", 8, 2), ("N", 5, 1)):
    for k in (1, 2):
        O = list(range(k))
        Mx = m_block(n, O, k)                      # Sigma adjacent on the high side
        for region, cls in ((O, "A"), (sorted(O + Mx), "A (enlarged O u M)"), (O, "B")):
            if cls == "B":
                ok, nn, cnt = k8_B(arm, n, region, hB)
                hh = hB
            else:
                ok, nn, cnt = k8_A(arm, n, region, n)
                hh = n
            k8 &= ok
            nonneg_all &= nn
            k8_scope.append({"arm": arm, "n": n, "region": region, "class": cls,
                             "horizon": hh, "procedures": cnt, "images": 2 * n,
                             "equal_after_transport": ok})
            log(f"    K8 arm {arm} n={n} region={region} class {cls} h={hh}: {ok}")
OUT["controls"]["relabeling_K8"] = {"scope": k8_scope, "status": "green" if k8 else "red"}
K2_green = K2["violations"] == 0 and K2["classA_writes"] == 0 and K2["writes"] > 0
OUT["controls"]["K2_writes_confined"] = dict(K2, status="green" if K2_green else "red")
OUT["controls"]["positive_nonnegativity_induced_operations"] = {
    "property": "every induced operation of every computed menu procedure is a 0/1 "
                "matrix: each initial state yields exactly one record in range and one "
                "successor state (NonnegBounded, cf. permTheory_nonnegBounded)",
    "scope": "the K8 menus", "status": "green" if nonneg_all else "red"}
log(f"  K8 {'green' if k8 else 'RED'}; K2 {'green' if K2_green else 'RED'}; "
    f"nonnegativity {'green' if nonneg_all else 'RED'}")

# Positive control: arm L ranks at n=8 and arm N reduction of the native-contextuality
# result, reproduced by running the existing checker unchanged.
qpath = os.path.normpath(os.path.join(HERE, Q_REL))
src = None
if os.path.exists(qpath):
    with open(qpath, "rb") as fh:
        src = fh.read()
else:
    try:
        src = subprocess.run(["git", "-C", HERE, "cat-file", "blob", Q_BLOB],
                             capture_output=True, check=True).stdout
    except (subprocess.CalledProcessError, FileNotFoundError):
        src = None
qrec = {"checker_blob": Q_BLOB}
if src is None or git_blob(src) != Q_BLOB:
    qrec.update(status="red", reason="existing checker unreadable or blob differs")
else:
    with tempfile.TemporaryDirectory() as td:
        p = os.path.join(td, "check_native_contextuality.py")
        with open(p, "wb") as fh:
            fh.write(src)
        rc = subprocess.run([sys.executable, "-I", p], cwd=td, capture_output=True,
                            timeout=900).returncode
    qrec.update(exit_status=rc, status="green" if rc in (0, 2) else "red",
                meaning="0 or 2: every recorded value (ranks, reduction, digests) reproduced")
OUT["controls"]["positive_ranks_and_reduction"] = qrec
log(f"  ranks/reduction via existing checker: exit {qrec.get('exit_status')} -> {qrec['status']}")

# Exactness (K4): every T verdict rests on a certificate checked in Q
ex_green = all(ok for _, ok in CERT_LOG) and len(CERT_LOG) == 3
OUT["controls"]["exactness_K4"] = {"certificates": [{"case": n_, "checked_in_Q": ok}
                                                    for n_, ok in CERT_LOG],
                                   "status": "green" if ex_green else "red"}
OUT["controls"]["K10_lemmas_Q_W_review"] = {"status": "pending non-author review"}

# =====================================================================================
# Stop rule, outcome and verdict text generated from the records (K11)
# =====================================================================================
ORDER = ["positive_M0_square", "positive_M1_tetrahedron",
         "positive_nonnegativity_induced_operations", "positive_ranks_and_reduction",
         "countercontrol_gbit", "relabeling_K8", "exactness_K4", "K1_native_law",
         "K2_writes_confined"]
red = [c for c in ORDER if OUT["controls"][c]["status"] != "green"]
OUT["red_controls"] = red
OUT["halted"] = bool(red)
if red:
    OUT["measurements"] = "not executed: stop rule (a red control voids the verdict)"
    OUT["outcome"] = None
    OUT["layouts_without_T3"] = [f"arm {l['arm']} n={l['n']} O={l['O']} Sigma={l['Sigma']}"
                                 for l in LAYOUTS]
    sqr = OUT["controls"]["positive_M0_square"]
    txt = ("No verdict. Red preregistered control(s): " + ", ".join(red) + ". "
           "The plan's stop rule voids the verdict; the decision rule is not applied, "
           "and none of its outcomes (Positive, Partial, Negative) is reported. "
           f"No layout has a computed T3 ({len(LAYOUTS)} layouts listed). ")
    if "positive_M0_square" in red:
        txt += (f"The M0 square gives T1 {'holds' if sqr['T1_simplex'] else 'fails'} and "
                f"T3 {'holds' if sqr['T3_embeddable'] else 'fails'} (certificate: "
                f"{sqr['certificate']}, checked in Q: {sqr['certificate_checked']}); the plan "
                "expected T1 fails and T3 holds. ")
        if OUT["diagnostic_M0_effect_cone_equals_gbit"]:
            txt += ("The M0 square's state and effect cones coincide with the gbit's, so the "
                    "positive control and the countercontrol test one fragment with opposite "
                    "expected T3 values.")
    OUT["verdict_text"] = txt.strip()
else:
    OUT["measurements"] = "not executed: measurement phase not implemented in this run"
    OUT["outcome"] = None
    OUT["verdict_text"] = "Controls green; measurement phase required before any verdict."

os.makedirs(os.path.join(HERE, "results"), exist_ok=True)
with open(os.path.join(HERE, "results", "c-menu.json"), "w") as fh:
    json.dump(OUT, fh, indent=1, sort_keys=True)
    fh.write("\n")
print("\nVERDICT TEXT:", OUT["verdict_text"])
log("done")
if FAIL:
    print("EXIT 1:", FAIL)
    sys.exit(1)
sys.exit(2 if red else 0)
