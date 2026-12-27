#!/usr/bin/env python3
"""NGK2 checker: the DIM-1 native gates of two copies of eball 3 and their K2 labels.

Run from the repository root, after replay_ngk2.py (control C8 compares the two outputs):

    python3 verification/programmes/oi-qm/reconstruction/native-gate-k2-865-20261210/replay_ngk2.py
    python3 verification/programmes/oi-qm/reconstruction/native-gate-k2-865-20261210/check_ngk2.py

Writes results/ngk2.json (canonical: sorted keys, rationals as strings, no floats) and prints the
control table and the verdict generated from that file and the proof flags below. With
`--check-result` it also diffs the printed verdict block against RESULT.md.

Standard library only; exact rational arithmetic throughout. Reads two Lean sources at the base
commit through `git show` to resolve the cited kernel names and the cnot tables.
"""
import hashlib
import json
import os
import re
import subprocess
import sys
import time
from fractions import Fraction as Fr

BASE = "38e8460358ac91c4408cd7b5dde82321aad001bb"
HERE = os.path.dirname(os.path.abspath(__file__))
LEAN = "verification/lean-mathlib/OIBridge/"

# ----------------------------------------------------------------------------------------------
# Kernel names cited by the plan and the result (resolved at BASE by grep, with blob hashes).
CITED = {
    "CompositeDimension.lean": [
        "corner_form", "gate_corner", "gate_corner_symm", "Mfwd_Minv", "Minv_Mfwd", "Mfwd_homMap",
        "lor_cornerMap", "lor_Minv", "gate_corner_neg", "gt_center", "gt_tangent_corners",
        "gt_sphere", "gt_sphere_corner", "Phi_sphere", "Phi_center", "Phi_center_all",
        "blockData_of_nativeGate", "nativeGate_cnot", "entangling_cnot", "not_entangling_one",
        "nativeGate_cnot1", "isNot_nflip", "cnot_frame", "cnot_relT", "cnot_relC",
    ],
    "K2Guard.lean": ["chain_eq", "chain_value", "no_candidateCone_cnot_reflY"],
    "EqvK2MaxCone.lean": ["pairCone_eq_Q3_of_drive_maxCone", "pairCone_eq_Q3_of_block_maxCone"],
    "EqvK2Generation.lean": ["Q3_cnot", "conjInv_cnot", "conjInv_idle", "blockInvariant_of_drive",
                             "dict_cnot_block"],
    "EqvK2Converse.lean": ["Q3_aMiss"],
}


def git(*args):
    return subprocess.run(["git", *args], check=True, capture_output=True, text=True).stdout


def resolve_kernel_names():
    out = {}
    for fname, names in sorted(CITED.items()):
        src = git("show", f"{BASE}:{LEAN}{fname}")
        blob = git("rev-parse", f"{BASE}:{LEAN}{fname}").strip()
        found = {n: bool(re.search(rf"^(theorem|lemma|def|noncomputable def) {re.escape(n)}\b",
                                   src, re.M)) for n in names}
        out[fname] = {"blob": blob, "names": found}
    return out


def lean_cnot_tables():
    """Parse sgn, pc, pt of CompositeDimension.lean §K at BASE."""
    src = git("show", f"{BASE}:{LEAN}CompositeDimension.lean")
    tabs = {}
    for name in ("pc", "pt"):
        m = re.search(rf"^def {name} : Fin 4 → Fin 4 → Fin 4\n((?:  \|.*\n){{4}})", src, re.M)
        cells = re.findall(r"\| (\d), (\d) => (\d)", m.group(1))
        t = [[None] * 4 for _ in range(4)]
        for a, b, v in cells:
            t[int(a)][int(b)] = int(v)
        tabs[name] = t
    m = re.search(r"^def sgn \(μ ν : Fin 4\) : ℝ := if \(μ = 1 ∧ ν = 3\) ∨ \(μ = 2 ∧ ν = 2\) then -1 else 1",
                  src, re.M)
    tabs["sgn_neg_cells"] = [[1, 3], [2, 2]] if m else None
    return tabs


# ----------------------------------------------------------------------------------------------
# Exact linear algebra on W 3 = R^4 (control) ⊗ R^4 (target); index 4*mu + nu.
D = 16
ONE, ZERO = Fr(1), Fr(0)


def ix(m, n):
    return 4 * m + n


def mat_id(n=D):
    return [[ONE if i == j else ZERO for j in range(n)] for i in range(n)]


def mat_mul(A, B):
    n, k, m = len(A), len(B), len(B[0])
    out = [[ZERO] * m for _ in range(n)]
    for i in range(n):
        Ai = A[i]
        oi = out[i]
        for t in range(k):
            a = Ai[t]
            if a:
                Bt = B[t]
                for j in range(m):
                    if Bt[j]:
                        oi[j] += a * Bt[j]
    return out


def mat_vec(A, v):
    return [sum((A[i][j] * v[j] for j in range(len(v)) if A[i][j] and v[j]), ZERO)
            for i in range(len(A))]


def mat_inv(A):
    n = len(A)
    M = [list(A[i]) + [ONE if i == j else ZERO for j in range(n)] for i in range(n)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0)
        M[c], M[p] = M[p], M[c]
        pv = M[c][c]
        M[c] = [x / pv for x in M[c]]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c]
                M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    return [row[n:] for row in M]


def hom4(N3):
    """Homogenized 4x4 form diag-block(1, N) of a 3x3 linear map."""
    H = [[ZERO] * 4 for _ in range(4)]
    H[0][0] = ONE
    for i in range(3):
        for j in range(3):
            H[i + 1][j + 1] = Fr(N3[i][j])
    return H


def kron_map(A4, B4):
    """(A ⊗ B) on W: omega -> A omega B^T, as a 16x16 matrix."""
    M = [[ZERO] * D for _ in range(D)]
    for m in range(4):
        for n in range(4):
            for a in range(4):
                if A4[m][a] == 0:
                    continue
                for b in range(4):
                    if B4[n][b]:
                        M[ix(m, n)][ix(a, b)] = A4[m][a] * B4[n][b]
    return M


I3 = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
I4 = hom4(I3)


def diag3(a, b, c):
    return [[a, 0, 0], [0, b, 0], [0, 0, c]]


V4 = [("I", diag3(1, 1, 1)), ("rotPi", diag3(-1, -1, 1)), ("reflX", diag3(-1, 1, 1)),
      ("reflY", diag3(1, -1, 1))]
V4D = dict(V4)
DET = {"I": 1, "rotPi": 1, "reflX": -1, "reflY": -1}
NFLIP = diag3(1, -1, -1)
NH = hom4(NFLIP)


def actT(N3):
    return kron_map(I4, hom4(N3))


def actC(N3):
    return kron_map(hom4(N3), I4)


def cnot_matrix(tabs):
    pc, pt = tabs["pc"], tabs["pt"]
    neg = {tuple(c) for c in tabs["sgn_neg_cells"]}
    M = [[ZERO] * D for _ in range(D)]
    for m in range(4):
        for n in range(4):
            M[ix(m, n)][ix(pc[m][n], pt[m][n])] = Fr(-1) if (m, n) in neg else ONE
    return M


def hom(x):
    return [ONE] + [Fr(v) for v in x]


def tens(X, Y):
    return [X[m] * Y[n] for m in range(4) for n in range(4)]


def prod_state(x, y):
    return tens(hom(x), hom(y))


def pair_val(a, b, w):
    return sum(a[m] * w[ix(m, n)] * b[n] for m in range(4) for n in range(4))


def ehom_sharp(nvec):
    """Homogenized coefficients of the sharp effect (1 + n.x)/2."""
    return [Fr(1, 2)] + [Fr(v) / 2 for v in nvec]


def canon(M):
    """Canonical string of a signed permutation matrix (column i -> 'row sign')."""
    toks = []
    for i in range(D):
        nz = [(o, M[o][i]) for o in range(D) if M[o][i] != 0]
        assert len(nz) == 1 and abs(nz[0][1]) == 1, "not a signed permutation"
        o, s = nz[0]
        toks.append(f"{o:02d}{'+' if s > 0 else '-'}")
    return ",".join(toks)


def fs(x):
    x = Fr(x)
    return f"{x.numerator}/{x.denominator}" if x.denominator != 1 else f"{x.numerator}"


# ----------------------------------------------------------------------------------------------
# Laurent polynomials in (a1, b1, a2, b2) for the parametric family.
class LP:
    __slots__ = ("t",)

    def __init__(self, t=None):
        self.t = {k: v for k, v in (t or {}).items() if v != 0}

    @staticmethod
    def c(v):
        return LP({(0, 0, 0, 0): Fr(v)})

    @staticmethod
    def var(i, e=1, coef=1):
        k = [0, 0, 0, 0]
        k[i] = e
        return LP({tuple(k): Fr(coef)})

    def __add__(self, o):
        o = o if isinstance(o, LP) else LP.c(o)
        t = dict(self.t)
        for k, v in o.t.items():
            t[k] = t.get(k, ZERO) + v
        return LP(t)

    __radd__ = __add__

    def __mul__(self, o):
        o = o if isinstance(o, LP) else LP.c(o)
        t = {}
        for k1, v1 in self.t.items():
            for k2, v2 in o.t.items():
                k = tuple(a + b for a, b in zip(k1, k2))
                t[k] = t.get(k, ZERO) + v1 * v2
        return LP(t)

    __rmul__ = __mul__

    def __bool__(self):
        return bool(self.t)

    def __neg__(self):
        return LP({k: -v for k, v in self.t.items()})

    def __sub__(self, o):
        return self + (-(o if isinstance(o, LP) else LP.c(o)))

    def iszero(self):
        return not self.t


PARAM = ["a1", "b1", "a2", "b2"]


def lp_mat_mul(A, B):
    n = len(A)
    out = [[LP() for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for t in range(n):
            if A[i][t]:
                for j in range(n):
                    if B[t][j]:
                        out[i][j] = out[i][j] + A[i][t] * B[t][j]
    return out


def family(params):
    """F_I(a1, b1, a2, b2): the normalized family (target corner map M0 = I).

    params: four LP or Fraction entries.  Columns are inputs e_c ⊗ e_t.
    """
    a1, b1, a2, b2 = params
    Z = LP() if isinstance(a1, LP) else ZERO
    O = LP.c(1) if isinstance(a1, LP) else ONE
    F = [[Z for _ in range(D)] for _ in range(D)]

    def put(c, t, m, n, v):
        F[ix(m, n)][ix(c, t)] = v

    for t in range(4):
        if t in (0, 1):
            put(0, t, 0, t, O)
            put(3, t, 3, t, O)
        else:
            put(0, t, 3, t, O)
            put(3, t, 0, t, O)
    put(1, 0, 1, 1, a1); put(1, 1, 1, 0, a1); put(1, 2, 2, 3, -b1); put(1, 3, 2, 2, b1)
    put(2, 0, 2, 1, a2); put(2, 1, 2, 0, a2); put(2, 2, 1, 3, -b2); put(2, 3, 1, 2, b2)
    return F


def lp_family_symbolic():
    return family([LP.var(i) for i in range(4)])


# ----------------------------------------------------------------------------------------------
# Linear constraints as lists of (row, col, coef) with constant rhs; entries G[out][in].
CORNERS = {0: [0, 0, 1], 1: [0, 0, -1]}


def eqs_frame_relT_relC():
    eqs = []
    for a in (0, 1):
        for b in (0, 1):
            v = prod_state(CORNERS[a], CORNERS[b])
            w = prod_state(CORNERS[a], CORNERS[(a + b) % 2])
            for o in range(D):
                eqs.append(([(o, i, v[i]) for i in range(D) if v[i]], w[o]))
    T = [NH[n][n] for m in range(4) for n in range(4)]   # I ⊗ N (diagonal)
    C = [NH[m][m] for m in range(4) for n in range(4)]   # N ⊗ I (diagonal)
    for o in range(D):
        for i in range(D):
            ct = T[o] * T[i] - 1
            if ct:
                eqs.append(([(o, i, ct)], ZERO))
            cc = C[o] * C[i] - T[o]
            if cc:
                eqs.append(([(o, i, cc)], ZERO))
    return eqs


def eqs_kernel(m0name):
    """Node 1 and node 2 consequences (kernel theorems of DIM-1 §Q) for target corner map M0."""
    M = hom4(V4D[m0name])
    mt = [M[t][t] for t in range(4)]
    eqs = []
    for c in (0, 3):
        for t in range(4):
            w = [ZERO] * D
            # G(e0 ⊗ Y) = e0 ⊗ P+ M0 Y + e3 ⊗ P- M0 Y ; G(e3 ⊗ Y) = e3 ⊗ P+ M0 Y + e0 ⊗ P- M0 Y
            row = c if t in (0, 1) else 3 - c
            w[ix(row, t)] = mt[t]
            for o in range(D):
                eqs.append(([(o, ix(c, t), ONE)], w[o]))
    for c in (1, 2):
        for t in range(4):
            for m in (0, 3):
                for n in range(4):
                    eqs.append(([(ix(m, n), ix(c, t), ONE)], ZERO))
        for m in range(4):
            # B[n][t] = m_t * G[(m,n)][(c,t)] ; B00 = 0 ; spatial block antisymmetric ; B0j = Bj0
            def B(n, t):
                return (ix(m, n), ix(c, t), mt[t])
            eqs.append(([B(0, 0)], ZERO))
            for n in range(1, 4):
                for t in range(n, 4):
                    if n == t:
                        eqs.append(([B(n, n)], ZERO))
                    else:
                        eqs.append(([B(n, t), B(t, n)], ZERO))
            for j in range(1, 4):
                r, cc, f = B(j, 0)
                eqs.append(([B(0, j), (r, cc, -f)], ZERO))
    return eqs


def solve_dim(eqs, nvar=D * D):
    """Exact RREF; returns (consistent, affine dimension of the solution set, one solution)."""
    rows = []
    for terms, rhs in eqs:
        r = {}
        for o, i, cf in terms:
            k = o * D + i
            r[k] = r.get(k, ZERO) + Fr(cf)
        r = {k: v for k, v in r.items() if v != 0}
        rows.append((r, Fr(rhs)))
    pivots = {}
    for r, rhs in rows:
        r = dict(r)
        # reduce by existing pivots
        changed = True
        while changed:
            changed = False
            for k in list(r):
                if k in pivots and r.get(k, 0) != 0:
                    pr, prhs = pivots[k]
                    f = r[k]
                    for kk, vv in pr.items():
                        r[kk] = r.get(kk, ZERO) - f * vv
                        if r[kk] == 0:
                            del r[kk]
                    rhs = rhs - f * prhs
                    changed = True
        if not r:
            if rhs != 0:
                return False, None, None
            continue
        k0 = min(r)
        f = r[k0]
        r = {k: v / f for k, v in r.items()}
        rhs = rhs / f
        # back-substitute into existing pivots
        for pk in list(pivots):
            pr, prhs = pivots[pk]
            if k0 in pr:
                g = pr[k0]
                npr = dict(pr)
                for kk, vv in r.items():
                    npr[kk] = npr.get(kk, ZERO) - g * vv
                    if npr[kk] == 0:
                        del npr[kk]
                pivots[pk] = (npr, prhs - g * rhs)
        pivots[k0] = (r, rhs)
    sol = [ZERO] * nvar
    for k, (r, rhs) in pivots.items():
        sol[k] = rhs   # free variables set to zero
    return True, nvar - len(pivots), sol


def check_eqs(eqs, G):
    """Evaluate every equation on a concrete matrix (Fraction or LP entries)."""
    for terms, rhs in eqs:
        acc = None
        for o, i, cf in terms:
            term = G[o][i] * Fr(cf)
            acc = term if acc is None else acc + term
        diff = acc - rhs if acc is not None else -rhs
        if isinstance(diff, LP):
            if not diff.iszero():
                return False
        elif diff != 0:
            return False
    return True


def lp_eval(G, vals):
    def ev(p):
        s = ZERO
        for k, v in p.t.items():
            term = v
            for e, x in zip(k, vals):
                term *= Fr(x) ** e
            s += term
        return s
    return [[ev(p) if isinstance(p, LP) else p for p in row] for row in G]


def lp_to_dict(p):
    return {",".join(f"{PARAM[i]}^{e}" for i, e in enumerate(k) if e) or "1": fs(v)
            for k, v in sorted(p.t.items())}


# ----------------------------------------------------------------------------------------------
AXIS = [[1, 0, 0], [-1, 0, 0], [0, 1, 0], [0, -1, 0], [0, 0, 1], [0, 0, -1]]
PYTH = []
for (p, q) in ((3, 4), (4, 3)):
    for sp in (1, -1):
        for sq in (1, -1):
            PYTH.append([Fr(sp * p, 5), Fr(sq * q, 5), 0])
            PYTH.append([Fr(sp * p, 5), 0, Fr(sq * q, 5)])
            PYTH.append([0, Fr(sp * p, 5), Fr(sq * q, 5)])
EXT = AXIS + PYTH


def vjson(v):
    return [fs(x) for x in v]


def first_neg_witness(G, kmax, points, dirs):
    """First (k, x, y, n_control, n_target, value) with value < 0, in the fixed search order."""
    Gk = mat_id()
    for k in range(1, kmax + 1):
        Gk = mat_mul(G, Gk)
        for x in points:
            for y in points:
                w = mat_vec(Gk, prod_state(x, y))
                for na in dirs:
                    a = ehom_sharp(na)
                    for nb in dirs:
                        val = pair_val(a, ehom_sharp(nb), w)
                        if val < 0:
                            return {"k": k, "x": vjson(x), "y": vjson(y), "n_control": vjson(na),
                                    "n_target": vjson(nb), "value": fs(val)}
    return None


def lp_value(G, x, y, na, nb):
    v = prod_state(x, y)
    w = [LP() for _ in range(D)]
    for o in range(D):
        acc = LP()
        for i in range(D):
            if v[i] and G[o][i]:
                acc = acc + G[o][i] * v[i]
        w[o] = acc
    a, b = ehom_sharp(na), ehom_sharp(nb)
    acc = LP()
    for m in range(4):
        for n in range(4):
            if a[m] * b[n]:
                acc = acc + w[ix(m, n)] * (a[m] * b[n])
    return acc


def bound_witnesses(F):
    """For each parameter p and sign s, the first axis witness with value c(1 + s p), c > 0."""
    want = {(i, s): None for i in range(4) for s in (1, -1)}
    for x in AXIS:
        for y in AXIS:
            for na in AXIS:
                for nb in AXIS:
                    val = lp_value(F, x, y, na, nb)
                    t = val.t
                    if len(t) != 2 or (0, 0, 0, 0) not in t:
                        continue
                    c = t[(0, 0, 0, 0)]
                    (k, cf), = [(k, v) for k, v in t.items() if k != (0, 0, 0, 0)]
                    if c <= 0 or sorted(k) != [0, 0, 0, 1] or abs(cf) != c:
                        continue
                    i = k.index(1)
                    s = 1 if cf > 0 else -1
                    if want[(i, s)] is None:
                        want[(i, s)] = {"param": PARAM[i], "bound": (f"{PARAM[i]} >= -1" if s > 0
                                                                      else f"{PARAM[i]} <= 1"),
                                        "x": vjson(x), "y": vjson(y), "n_control": vjson(na),
                                        "n_target": vjson(nb), "value": lp_to_dict(val)}
    return [want[(i, s)] for i in range(4) for s in (1, -1)]


# ----------------------------------------------------------------------------------------------
def main():
    t0 = time.process_time()
    out = {"base": BASE}
    plan = os.path.join(HERE, "PLAN.md")
    out["plan_sha256"] = hashlib.sha256(open(plan, "rb").read()).hexdigest()
    out["kernel_names"] = resolve_kernel_names()
    tabs = lean_cnot_tables()
    CN = cnot_matrix(tabs)
    out["cnot_tables_from_lean"] = {"pc": tabs["pc"], "pt": tabs["pt"],
                                    "sgn_neg_cells": tabs["sgn_neg_cells"]}
    J = kron_map(hom4(V4D["reflY"]), hom4(V4D["reflY"]))

    # ---------------- node 1: target corner map candidates (exact part (b))
    # R in O(3), R e_z = e_z, R nflip = nflip R.  The linear conditions leave exactly the
    # entries listed in "free_entries"; orthogonality then fixes them (see RESULT.md, node 1).
    lin = []
    for i in range(3):
        for j in range(3):
            if NFLIP[j][j] - NFLIP[i][i]:
                lin.append(([(i, j, NFLIP[j][j] - NFLIP[i][i])], ZERO))
    for i in range(3):
        lin.append(([(i, 2, ONE)], ONE if i == 2 else ZERO))
    okR, dimR, _ = solve_dim(lin, nvar=D * D)
    constrained = {(t[0][0], t[0][1]) for t, _ in lin}
    free = [[i, j] for i in range(3) for j in range(3) if (i, j) not in constrained]
    # the 9 entries are embedded among D*D unknowns; subtract the unused ones
    out["node1"] = {"linear_solution_dim": dimR - (D * D - 9) if okR else None,
                    "free_entries": free,
                    "V4": [n for n, _ in V4]}

    # ---------------- node 2: linear solution spaces
    base_eqs = eqs_frame_relT_relC()
    ok0, dim0, sol0 = solve_dim(base_eqs)
    out["node2"] = {"dim_frame_relT_relC": dim0, "consistent": ok0}
    Fsym = lp_family_symbolic()
    per = {}
    for name, R in V4:
        eqs = base_eqs + eqs_kernel(name)
        ok, dim, _ = solve_dim(eqs)
        Msym = kron_map(I4, hom4(R))
        Fm = lp_mat_mul(Fsym, [[LP.c(v) for v in row] for row in Msym])
        contained = check_eqs(eqs, Fm)
        # affine independence: differences F(e_i) - F(0) are linearly independent (4 vectors)
        P0 = lp_eval(Fm, [0, 0, 0, 0])
        diffs = []
        for i in range(4):
            e = [0, 0, 0, 0]
            e[i] = 1
            Pi = lp_eval(Fm, e)
            diffs.append([Pi[o][c] - P0[o][c] for o in range(D) for c in range(D)])
        rank_eqs = [([(0, k, d[k]) for k in range(D * D) if d[k]], ZERO) for d in diffs]
        # rank of the 4 difference vectors via solve_dim on their span (count pivots)
        _, dd, _ = solve_dim([(t, ZERO) for t, _ in rank_eqs], nvar=D * D)
        rank = D * D - dd
        per[name] = {"consistent": ok, "dim_with_kernel_constraints": dim,
                     "family_contained": contained, "family_affine_rank": rank,
                     "family_equals_solution_set": bool(ok and contained and rank == dim)}
    out["node2"]["per_M0"] = per

    # inverse of the normalized family: F(a1,b1,a2,b2) F(1/a1, -1/b2, 1/a2, -1/b1) = Id
    Finv = family([LP.var(0, -1), LP.var(3, -1, -1), LP.var(2, -1), LP.var(1, -1, -1)])
    prodI = lp_mat_mul(Fsym, Finv)
    prodI2 = lp_mat_mul(Finv, Fsym)
    idok = all((prodI[o][c] - (1 if o == c else 0)).iszero() and
               (prodI2[o][c] - (1 if o == c else 0)).iszero() for o in range(D) for c in range(D))
    out["node2"]["inverse_parameter_map"] = {"map": "(a1,b1,a2,b2) -> (1/a1, -1/b2, 1/a2, -1/b1)",
                                            "two_sided_identity_exact": idok}
    out["node2"]["bound_witnesses"] = bound_witnesses(Fsym)
    out["node2"]["cnot_is_family_point"] = canon(family([ONE, -ONE, ONE, ONE])) == canon(CN)

    # sign combinations
    combos = []
    survivors = []
    for s in [(a, b, c, d) for a in (1, -1) for b in (1, -1) for c in (1, -1) for d in (1, -1)]:
        a1, b1, a2, b2 = s
        sigma = a1 * b2 + b1 * a2
        F = family([Fr(v) for v in s])
        wit = None
        if sigma != 0:
            wit = first_neg_witness(F, 1, EXT, EXT)
        else:
            survivors.append(s)
        combos.append({"signs": list(s), "sigma": sigma, "witness": wit})
    out["node2"]["sign_combinations"] = combos

    # G1: survivors composed with I ⊗ M0, M0 in V4
    G1 = {}
    for s in survivors:
        F = family([Fr(v) for v in s])
        for name, R in V4:
            G = mat_mul(F, kron_map(I4, hom4(R)))
            G1[canon(G)] = G
    # G0': (A ⊗ B) cnot (A' ⊗ B')
    G0p = {}
    dec = {}
    for nA, A in V4:
        for nB, B in V4:
            for nA2, A2 in V4:
                for nB2, B2 in V4:
                    G = mat_mul(kron_map(hom4(A), hom4(B)), mat_mul(CN, kron_map(hom4(A2), hom4(B2))))
                    k = canon(G)
                    if k not in G0p:
                        G0p[k] = G
                        dec[k] = [nA, nB, nA2, nB2]
    out["node3"] = {"G1_count": len(G1), "G0prime_count": len(G0p),
                    "G1_equals_G0prime": sorted(G1) == sorted(G0p)}
    keys = sorted(G0p)
    members = {}
    fr_eqs = eqs_frame_relT_relC()
    for n, k in enumerate(keys):
        members[k] = {"id": f"M{n:02d}", "canon": k, "two_sided_form": dec[k],
                      "frame_relT_relC_exact": check_eqs(fr_eqs, G0p[k])}

    # ---------------- node 4: labels
    Rs = [("I", V4D["I"]), ("rotPi", V4D["rotPi"])]
    cores = [("cnot", CN), ("cnot_J", mat_mul(CN, J))]
    for k in keys:
        G = G0p[k]
        certs = []
        for nA, A in V4:
            Al = kron_map(hom4(A), I4)
            Gc = mat_mul(mat_inv(Al), mat_mul(G, Al))
            for ncore, core in cores:
                for n1, R1 in Rs:
                    for n2, R2 in Rs:
                        H = mat_mul(actT(R1), mat_mul(core, actT(R2)))
                        if H == Gc:
                            certs.append({"A": nA, "core": ncore, "R1": n1, "R2": n2,
                                          "route": "semigroup" if ncore == "cnot" else "block",
                                          "label": "ii+" if DET[nA] > 0 else "ii-"})
        wit = first_neg_witness(G, 4, AXIS, AXIS)
        m = members[k]
        m["ii_certificates"] = certs
        m["i_witness"] = wit
        labs = set()
        if wit is not None:
            labs.add("i")
        for c in certs:
            labs.add(c["label"])
        m["labels_found"] = sorted(labs)
        m["label"] = sorted(labs)[0] if len(labs) == 1 else ("undecided" if not labs else "conflict")
        if certs:
            m["ii_certificate"] = certs[0]
    # determinant product of the four local factors, over every two-sided decomposition
    detprod = {}
    consistent = True
    for nA, A in V4:
        for nB, B in V4:
            for nA2, A2 in V4:
                for nB2, B2 in V4:
                    G = mat_mul(kron_map(hom4(A), hom4(B)), mat_mul(CN, kron_map(hom4(A2), hom4(B2))))
                    dp = DET[nA] * DET[nB] * DET[nA2] * DET[nB2]
                    k = canon(G)
                    if detprod.setdefault(k, dp) != dp:
                        consistent = False
    for k in keys:
        members[k]["local_det_product"] = detprod[k]
    out["members"] = [members[k] for k in keys]
    labels = [members[k]["label"] for k in keys]
    out["label_counts"] = {lab: labels.count(lab) for lab in sorted(set(labels))}
    out["partition_ok"] = all(members[k]["label"] in ("i", "ii+", "ii-", "i'", "iii", "undecided")
                              for k in keys)
    # node 5: condition "G∘G maps every ball product into maxCone": (i) members fail at k = 2
    rotQ = [[Fr(3, 5), Fr(-4, 5), 0], [Fr(4, 5), Fr(3, 5), 0], [0, 0, 1]]
    cyc = [[0, 0, 1], [1, 0, 0], [0, 1, 0]]
    rY = V4D["reflY"]

    def conjY(R):
        return [[sum(rY[i][a] * R[a][b] * rY[b][j] for a in range(3) for b in range(3))
                 for j in range(3)] for i in range(3)]
    CJ = mat_mul(CN, J)
    out["block_route_identities"] = {
        "J_commutes_with_cnot": mat_mul(J, CN) == mat_mul(CN, J),
        "cnotJ_R_cnotJ_equals_cnot_RY_cnot": all(
            mat_mul(CJ, mat_mul(actT(R), CJ)) == mat_mul(CN, mat_mul(actT(conjY(R)), CN))
            for R in (rotQ, cyc)),
        "reflY_rotQ_reflY_is_inverse_rotation": conjY(rotQ) == [[Fr(3, 5), Fr(4, 5), 0],
                                                               [Fr(-4, 5), Fr(3, 5), 0], [0, 0, 1]]}
    out["node5"] = {
                    "local_det_product_well_defined": consistent,
                    "ii_iff_local_det_product_plus": all(
                        (members[k]["label"] in ("ii+", "ii-")) == (members[k]["local_det_product"] == 1)
                        for k in keys),"i_members_witness_power": sorted({members[k]["i_witness"]["k"]
                                                       for k in keys if members[k]["label"] == "i"}),
                    "ii_members_route_counts": {r: sum(1 for k in keys if members[k]["label"]
                                                       in ("ii+", "ii-") and
                                                       members[k]["ii_certificate"]["route"] == r)
                                                for r in ("semigroup", "block")}}

    # ---------------- controls
    ctrl = {}
    # C1
    ctrl["C1"] = first_neg_witness(CN, 4, AXIS, AXIS) is None
    # C2
    xplus, z3 = [1, 0, 0], [0, 0, 1]
    chain = mat_mul(CN, mat_mul(actT(V4D["reflY"]), CN))
    w = mat_vec(chain, prod_state(xplus, z3))
    v_pos = pair_val(ehom_sharp([-1, 0, 0]), ehom_sharp([0, 0, -1]), w)
    Gm = mat_mul(CN, actT(V4D["rotPi"]))
    Gm2 = mat_mul(Gm, Gm)
    w2 = mat_vec(Gm2, prod_state(xplus, z3))
    # on this input G∘G acts as cnot, actT (rotLin π), cnot (rotLin π fixes z3)
    same = w2 == mat_vec(mat_mul(CN, mat_mul(actT(V4D["rotPi"]), CN)), prod_state(xplus, z3))
    nonneg = all(pair_val(ehom_sharp(na), ehom_sharp(nb), w2) >= 0 for na in EXT for nb in EXT)
    ctrl["C2"] = (v_pos == Fr(-1, 2)) and same and nonneg
    out["C2_chain_value"] = fs(v_pos)
    # C2'
    kGm = canon(Gm)
    c2p = members.get(kGm, {})
    ctrl["C2prime"] = (c2p.get("label") == "ii+" and c2p.get("ii_certificate", {}).get("A") == "I")
    # C3: d = 1 known answer
    ctrl["C3"], out["C3"] = control_d1()
    # C4: (iii) certificate schema with the cited quarter-turn cone
    ctrl["C4"] = control_c4()
    # C6 closure of the node-3 output
    Gset = set(keys)
    clos = True
    locs = [kron_map(hom4(A), hom4(B)) for _, A in V4 for _, B in V4]
    for k in keys:
        G = G0p[k]
        if canon(mat_inv(G)) not in Gset:
            clos = False
        for L in locs:
            Li = mat_inv(L)
            for H in (mat_mul(L, mat_mul(G, Li)), mat_mul(L, G), mat_mul(G, L)):
                if canon(H) not in Gset:
                    clos = False
    ctrl["C6"] = clos
    # C7 mutation
    Rq = [[Fr(3, 5), Fr(-4, 5), 0], [Fr(4, 5), Fr(3, 5), 0], [0, 0, 1]]
    Gmut = mat_mul(CN, actC(Rq))
    C = [NH[m][m] for m in range(4) for n in range(4)]
    T = [NH[n][n] for m in range(4) for n in range(4)]
    relC_fail = any((C[o] * C[i] - T[o]) * Gmut[o][i] != 0 for o in range(D) for i in range(D))
    first_i = next(members[k] for k in keys if members[k]["label"] == "i")
    wi = first_i["i_witness"]
    G_i = G0p[first_i["canon"]]
    Gk = mat_id()
    for _ in range(wi["k"]):
        Gk = mat_mul(G_i, Gk)
    ww = mat_vec(Gk, prod_state([Fr(t) for t in wi["x"]], [Fr(t) for t in wi["y"]]))
    flipped = [-Fr(t) for t in wi["n_control"]]
    vflip = pair_val(ehom_sharp(flipped), ehom_sharp([Fr(t) for t in wi["n_target"]]), ww)
    ctrl["C7"] = relC_fail and vflip >= 0
    out["C7_flipped_value"] = fs(vflip)
    # C9 Lemma S0
    ctrl["C9"] = control_s0()
    # node-level structural assertions folded into the record
    out["controls_part1"] = ctrl
    out["cpu_seconds_bucket"] = None  # timing is printed, not recorded (replay identity)
    return out, t0


# ----------------------------------------------------------------------------------------------
def control_d1():
    """d = 1: frame/relT/relC solver against a direct linear solve; cnot1 contained."""
    n = 2
    DD = 4

    def ixx(m, k):
        return 2 * m + k

    def h(x):
        return [ONE, Fr(x)]

    def pst(x, y):
        X, Y = h(x), h(y)
        return [X[m] * Y[k] for m in range(2) for k in range(2)]

    corner = {0: 1, 1: -1}
    eqs = []
    for a in (0, 1):
        for b in (0, 1):
            v = pst(corner[a], corner[b])
            w = pst(corner[a], corner[(a + b) % 2])
            for o in range(DD):
                eqs.append(([(o, i, v[i]) for i in range(DD) if v[i]], w[o]))
    Nh = [ONE, Fr(-1)]
    T = [Nh[k] for m in range(2) for k in range(2)]
    C = [Nh[m] for m in range(2) for k in range(2)]
    for o in range(DD):
        for i in range(DD):
            if T[o] * T[i] - 1:
                eqs.append(([(o, i, T[o] * T[i] - 1)], ZERO))
            if C[o] * C[i] - T[o]:
                eqs.append(([(o, i, C[o] * C[i] - T[o])], ZERO))
    # solver (reuse the generic RREF on a 4x4 unknown embedded with stride D)
    eqsD = [([(o, i, c) for o, i, c in terms], rhs) for terms, rhs in eqs]
    ok, dim, sol = solve_dim(eqsD, nvar=D * D)
    dim_eff = dim - (D * D - DD * DD)   # unused unknowns are free in the embedding
    Gs = [[sol[o * D + i] for i in range(DD)] for o in range(DD)]
    # direct linear solve: G = F B^{-1} from the frame alone
    Bc, Fc = [], []
    for a in (0, 1):
        for b in (0, 1):
            Bc.append(pst(corner[a], corner[b]))
            Fc.append(pst(corner[a], corner[(a + b) % 2]))
    Bm = [[Bc[j][i] for j in range(4)] for i in range(4)]
    Fm = [[Fc[j][i] for j in range(4)] for i in range(4)]
    Gd = mat_mul(Fm, mat_inv(Bm))
    rel_ok = all((T[o] * T[i] - 1) * Gd[o][i] == 0 and (C[o] * C[i] - T[o]) * Gd[o][i] == 0
                 for o in range(4) for i in range(4))
    # cnot1: (cnot1 w)(mu, nu) = w(mu + nu, nu)
    G1 = [[ZERO] * 4 for _ in range(4)]
    for m in range(2):
        for k in range(2):
            G1[ixx(m, k)][ixx((m + k) % 2, k)] = ONE
    res = {"solver_dim": dim_eff, "direct_solution_satisfies_relations": rel_ok,
           "solver_equals_direct": Gs == Gd, "contains_cnot1": Gd == G1}
    return bool(ok and dim_eff == 0 and rel_ok and Gs == Gd and Gd == G1), res


def control_c4():
    cert = {
        "label": "iii",
        "menu": {"gate": "cnot", "target_ops": ["cycEquiv", "rotLin(pi/2)"]},
        "cone": {"kind": "closed_conic_hull_of_orbit", "seed": "ball product states",
                 "group": "finite group generated by the menu (signed Pauli permutations)"},
        "invariance": {"layer": "paper", "source": "k2-finite-gates-868-20261209/RESULT.md"},
        "not_form_ii": {"layer": "paper", "witness": "rank-one projector outside the orbit hull"},
        "executed": False,
    }
    txt = json.dumps(cert, sort_keys=True)
    back = json.loads(txt)
    required = {"label", "menu", "cone", "invariance", "not_form_ii", "executed"}
    return set(back) == required and back["label"] == "iii" and back["executed"] is False


def control_s0():
    """diag(I, V_z) conjugation fixes the tables (0,0), (0,3), (3,0), (3,3) exactly."""
    # Gaussian rationals as pairs
    def cm(a, b):
        return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])

    def ca(a, b):
        return (a[0] + b[0], a[1] + b[1])

    def cc(a):
        return (a[0], -a[1])

    z0, o1, mi, pi_ = (ZERO, ZERO), (ONE, ZERO), (ZERO, -ONE), (ZERO, ONE)
    pauli = [[[o1, z0], [z0, o1]], [[z0, o1], [o1, z0]], [[z0, mi], [pi_, z0]],
             [[o1, z0], [z0, (-ONE, ZERO)]]]

    def kron(A, B):
        return [[cm(A[i // 2][j // 2], B[i % 2][j % 2]) for j in range(4)] for i in range(4)]

    def mm(A, B):
        out = [[z0] * 4 for _ in range(4)]
        for i in range(4):
            for j in range(4):
                s = z0
                for t in range(4):
                    s = ca(s, cm(A[i][t], B[t][j]))
                out[i][j] = s
        return out

    def dag(A):
        return [[cc(A[j][i]) for j in range(4)] for i in range(4)]

    ph = (Fr(3, 5), Fr(4, 5))
    U = [[z0] * 4 for _ in range(4)]
    U[0][0], U[1][1], U[2][2], U[3][3] = o1, o1, o1, ph   # diag(I, V_z), V_z = diag(1, phase)
    ok = True
    for (m, n) in ((0, 0), (0, 3), (3, 0), (3, 3)):
        Hm = kron(pauli[m], pauli[n])
        Hc = mm(mm(U, Hm), dag(U))
        ok = ok and Hc == Hm
    return ok


# ----------------------------------------------------------------------------------------------
# Proof flags: paper steps of the classification and of the labels.  Each is an author proof
# written out in RESULT.md; "review" records whether the independent result review has accepted
# it.  The verdict is generated over these flags; review outcomes are recorded in RESULT-REVIEW.md.
PROOF_FLAGS = {
    "node1a_M0_isometry": {"layer": "paper", "review": "accepted"},
    "node2_linear_transfer_of_kernel_identities": {"layer": "paper", "review": "accepted"},
    "L1_positivity_of_two_sided_family": {"layer": "paper", "review": "accepted"},
    "L1_general_closure_of_G": {"layer": "paper", "review": "accepted"},
    "inversion_closure_of_clauses": {"layer": "paper", "review": "accepted"},
    "entangling_byproduct": {"layer": "paper", "review": "accepted"},
    "ii_semigroup_route": {"layer": "paper over kernel pairCone_eq_Q3_of_drive_maxCone",
                           "review": "accepted"},
    "ii_block_route": {"layer": "paper over kernel pairCone_eq_Q3_of_block_maxCone",
                       "review": "accepted"},
    "node5_condition_necessity": {"layer": "paper", "review": "accepted"},
}
PROOF_FLAGS_SOURCE = "RESULT-REVIEW.md (independent result review, ACCEPT WITH CHANGES)"


def canonical_json(obj):
    return json.dumps(obj, sort_keys=True, indent=1, ensure_ascii=False) + "\n"


def no_floats(obj):
    if isinstance(obj, float):
        return False
    if isinstance(obj, dict):
        return all(no_floats(v) for v in obj.values())
    if isinstance(obj, list):
        return all(no_floats(v) for v in obj)
    return True


def verdict(data, c8):
    c = dict(data["controls_part1"])
    c["C5"] = data["controls_C5"]
    c["C8"] = c8
    lines = []
    green = all(c.values())
    kn = all(all(v["names"].values()) for v in data["kernel_names"].values())
    green = green and kn
    if not green:
        return ["VERDICT: VOID (red control: " +
                ", ".join(k for k, v in sorted(c.items()) if not v) + ")"]
    n2 = data["node2"]
    classified = (n2["consistent"] and all(p["family_equals_solution_set"] for p in n2["per_M0"].values())
                  and n2["inverse_parameter_map"]["two_sided_identity_exact"]
                  and all(w is not None for w in n2["bound_witnesses"])
                  and all(cmb["sigma"] == 0 or cmb["witness"] is not None
                          for cmb in n2["sign_combinations"])
                  and data["node3"]["G1_equals_G0prime"]
                  and all(m["frame_relT_relC_exact"] for m in data["members"]))
    axisA = "CLASSIFIED" if classified else "PARTIAL"
    nonrigid = False   # every member exhibited is of the two-sided V4 form (node 3)
    bri = data["block_route_identities"]
    block_ok = (all(bri.values()) and PROOF_FLAGS["ii_block_route"]["review"] == "accepted")
    semi_ok = PROOF_FLAGS["ii_semigroup_route"]["review"] == "accepted"
    labels = []
    for m in data["members"]:
        lab = m["label"]
        if lab in ("ii+", "ii-"):
            route = m["ii_certificate"]["route"]
            if (route == "block" and not block_ok) or (route == "semigroup" and not semi_ok):
                lab = "undecided"
        labels.append(lab)
    cnt = {lab: labels.count(lab) for lab in sorted(set(labels))}
    if any(l in ("undecided", "conflict") for l in labels):
        axisB = "INCOMPLETE"
    elif len(set(l if l in ("i", "i'", "iii") else "ii" for l in labels)) == 1 and \
            all(l in ("ii+", "ii-") for l in labels):
        axisB = "ALL-COMPATIBLE"
    else:
        cond = (data["node5"]["i_members_witness_power"] == [2])
        axisB = "SPLIT-WITH-CONDITION" if cond else "SPLIT-UNCHARACTERIZED"
    lines.append(f"VERDICT Axis A: {axisA} — |G| = {data['node3']['G0prime_count']}, "
                 f"G = G0' : {data['node3']['G1_equals_G0prime']}")
    lines.append(f"VERDICT rigidity flag: {'NONRIGID' if nonrigid else 'not set'}")
    lines.append(f"VERDICT Axis B: {axisB} — labels " +
                 ", ".join(f"({k}) {v}" for k, v in sorted(cnt.items())))
    if axisB == "SPLIT-WITH-CONDITION":
        lines.append("VERDICT condition (relative to G): label (ii) holds iff G∘G maps every "
                     "product state of eball 3 into maxCone (eball 3)")
        n5 = data["node5"]
        if n5["local_det_product_well_defined"] and n5["ii_iff_local_det_product_plus"]:
            lines.append("VERDICT equivalent exact form within G: label (ii) iff the product of the "
                         "determinants of the four V4 factors of a two-sided decomposition is +1")
    if axisB != "INCOMPLETE":
        nblock = data["node5"]["ii_members_route_counts"]["block"]
        if nblock:
            lines.append(f"READING NOTE: if label (ii) is certified only by node 4's semigroup route, "
                         f"{nblock} members are undecided and Axis B reads INCOMPLETE")
    pend = sorted(k for k, v in PROOF_FLAGS.items() if v["review"] != "accepted")
    if pend:
        lines.append("VERDICT conditional on result review of paper steps: " + ", ".join(pend))
    return lines


if __name__ == "__main__":
    data, t0 = main()
    data["controls_C5"] = no_floats(data)
    data.pop("cpu_seconds_bucket", None)
    txt = canonical_json(data)
    os.makedirs(os.path.join(HERE, "results"), exist_ok=True)
    with open(os.path.join(HERE, "results", "ngk2.json"), "w", encoding="utf-8") as f:
        f.write(txt)
    cpu = time.process_time() - t0
    rp = os.path.join(HERE, "results", "replay.json")
    c8 = os.path.exists(rp) and open(rp, "rb").read() == txt.encode("utf-8")
    print("plan sha256:", data["plan_sha256"])
    print("controls:", {**data["controls_part1"], "C5": data["controls_C5"], "C8": c8})
    print("kernel names resolved:",
          all(all(v["names"].values()) for v in data["kernel_names"].values()))
    vl = verdict(data, c8)
    print("----- verdict -----")
    for line in vl:
        print(line)
    print("----- end verdict -----")
    print(f"cpu seconds: {cpu:.1f}")
    if "--check-result" in sys.argv:
        res = open(os.path.join(HERE, "RESULT.md"), encoding="utf-8").read()
        missing = [line for line in vl if line not in res]
        print("RESULT.md verdict diff:", "identical" if not missing else f"MISSING {missing}")
        sys.exit(1 if missing else 0)
