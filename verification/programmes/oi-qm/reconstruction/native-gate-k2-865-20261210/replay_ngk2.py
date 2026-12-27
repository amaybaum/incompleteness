#!/usr/bin/env python3
"""NGK2 independent replay.  Imports nothing from check_ngk2.py.

Run from the repository root:

    python3 verification/programmes/oi-qm/reconstruction/native-gate-k2-865-20261210/replay_ngk2.py

Recomputes every field of results/ngk2.json by separate code (maps as lists of column tables,
rank by column elimination, monomial arithmetic for the family) and writes results/replay.json
in the same canonical serialization.  Control C8 passes when the two files are byte-identical.
"""
import hashlib
import json
import os
import subprocess
from fractions import Fraction as Q

BASE = "38e8460358ac91c4408cd7b5dde82321aad001bb"
DIR = os.path.dirname(os.path.abspath(__file__))
LEANDIR = "verification/lean-mathlib/OIBridge/"
NAMES = {
    "CompositeDimension.lean": [
        "corner_form", "gate_corner", "gate_corner_symm", "Mfwd_Minv", "Minv_Mfwd", "Mfwd_homMap",
        "lor_cornerMap", "lor_Minv", "gate_corner_neg", "gt_center", "gt_tangent_corners",
        "gt_sphere", "gt_sphere_corner", "Phi_sphere", "Phi_center", "Phi_center_all",
        "blockData_of_nativeGate", "nativeGate_cnot", "entangling_cnot", "not_entangling_one",
        "nativeGate_cnot1", "isNot_nflip", "cnot_frame", "cnot_relT", "cnot_relC"],
    "K2Guard.lean": ["chain_eq", "chain_value", "no_candidateCone_cnot_reflY"],
    "EqvK2MaxCone.lean": ["pairCone_eq_Q3_of_drive_maxCone", "pairCone_eq_Q3_of_block_maxCone"],
    "EqvK2Generation.lean": ["Q3_cnot", "conjInv_cnot", "conjInv_idle", "blockInvariant_of_drive",
                             "dict_cnot_block"],
    "EqvK2Converse.lean": ["Q3_aMiss"],
}


def sh(*a):
    return subprocess.run(["git", *a], capture_output=True, text=True, check=True).stdout


def declared(src, name):
    for line in src.splitlines():
        tk = line.split()
        if len(tk) >= 2 and tk[0] in ("theorem", "lemma", "def") and tk[1].rstrip(":") == name:
            return True
        if len(tk) >= 3 and tk[0] == "noncomputable" and tk[1] == "def" and tk[2] == name:
            return True
    return False


def S(x):
    x = Q(x)
    return str(x.numerator) if x.denominator == 1 else f"{x.numerator}/{x.denominator}"


# ---------------------------------------------------------------- tables and maps
# A table is a 4x4 list [control][target].  A map is the list of the 16 images of the unit
# tables, column c = 4*m + n is the image of the unit table at (m, n).
def zt():
    return [[Q(0)] * 4 for _ in range(4)]


def unit(m, n):
    t = zt()
    t[m][n] = Q(1)
    return t


def apply(M, t):
    r = zt()
    for m in range(4):
        for n in range(4):
            if t[m][n]:
                img = M[4 * m + n]
                for p in range(4):
                    for q in range(4):
                        if img[p][q]:
                            r[p][q] += t[m][n] * img[p][q]
    return r


def comp(A, B):
    return [apply(A, B[c]) for c in range(16)]


def ident():
    return [unit(c // 4, c % 4) for c in range(16)]


def local(A3, B3):
    """(A ⊗ B): t -> hA t hB^T with homogenized 4x4 forms."""
    def h(N):
        return [[Q(1), Q(0), Q(0), Q(0)]] + [[Q(0)] + [Q(N[i][j]) for j in range(3)]
                                              for i in range(3)]
    hA, hB = h(A3), h(B3)
    out = []
    for c in range(16):
        m, n = divmod(c, 4)
        out.append([[hA[p][m] * hB[q][n] for q in range(4)] for p in range(4)])
    return out


def to_rows(M):
    """16x16 matrix rows (out index) from a map."""
    return [[M[c][o // 4][o % 4] for c in range(16)] for o in range(16)]


def inverse(M):
    A = to_rows(M)
    n = 16
    aug = [A[i] + [Q(int(i == j)) for j in range(n)] for i in range(n)]
    for col in range(n):
        piv = next(r for r in range(col, n) if aug[r][col] != 0)
        aug[col], aug[piv] = aug[piv], aug[col]
        d = aug[col][col]
        aug[col] = [v / d for v in aug[col]]
        for r in range(n):
            if r != col and aug[r][col] != 0:
                f = aug[r][col]
                aug[r] = [a - f * b for a, b in zip(aug[r], aug[col])]
    rows = [r[n:] for r in aug]
    return [[[rows[p * 4 + q][c] for q in range(4)] for p in range(4)] for c in range(16)]


def key(M):
    parts = []
    for c in range(16):
        hits = [(p * 4 + q, M[c][p][q]) for p in range(4) for q in range(4) if M[c][p][q] != 0]
        assert len(hits) == 1 and hits[0][1] in (1, -1)
        parts.append("%02d%s" % (hits[0][0], "+" if hits[0][1] == 1 else "-"))
    return ",".join(parts)


ID3 = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
V4N = ["I", "rotPi", "reflX", "reflY"]
V4M = {"I": [[1, 0, 0], [0, 1, 0], [0, 0, 1]], "rotPi": [[-1, 0, 0], [0, -1, 0], [0, 0, 1]],
       "reflX": [[-1, 0, 0], [0, 1, 0], [0, 0, 1]], "reflY": [[1, 0, 0], [0, -1, 0], [0, 0, 1]]}
SIGN = {"I": 1, "rotPi": 1, "reflX": -1, "reflY": -1}
NOT3 = [[1, 0, 0], [0, -1, 0], [0, 0, -1]]
NDIAG = [1, 1, -1, -1]


def T(R):
    return local(ID3, R)


def Cc(R):
    return local(R, ID3)


def hv(x):
    return [Q(1)] + [Q(v) for v in x]


def pstate(x, y):
    X, Y = hv(x), hv(y)
    return [[X[m] * Y[n] for n in range(4)] for m in range(4)]


def eff(nv):
    return [Q(1, 2)] + [Q(v, 1) / 2 for v in nv]


def pv(a, b, t):
    s = Q(0)
    for m in range(4):
        for n in range(4):
            s += a[m] * t[m][n] * b[n]
    return s


def jv(v):
    return [S(x) for x in v]


AX = [[1, 0, 0], [-1, 0, 0], [0, 1, 0], [0, -1, 0], [0, 0, 1], [0, 0, -1]]
PY = []
for (p, q) in ((3, 4), (4, 3)):
    for sp in (1, -1):
        for sq in (1, -1):
            u, v = Q(sp * p, 5), Q(sq * q, 5)
            PY += [[u, v, 0], [u, 0, v], [0, u, v]]
EX = AX + PY


def neg_witness(G, kmax, pts, dirs):
    P = ident()
    for k in range(1, kmax + 1):
        P = comp(G, P)
        for x in pts:
            for y in pts:
                t = apply(P, pstate(x, y))
                for na in dirs:
                    for nb in dirs:
                        val = pv(eff(na), eff(nb), t)
                        if val < 0:
                            return {"k": k, "x": jv(x), "y": jv(y), "n_control": jv(na),
                                    "n_target": jv(nb), "value": S(val)}
    return None


# ---------------------------------------------------------------- rank by column elimination
def rank_and_consistency(rows, nvar):
    """rows: list of (dict var->coef, rhs).  Returns (rank, consistent)."""
    piv = []   # list of (pivot var, row dict, rhs) in elimination order
    for r, b in rows:
        r = dict(r)
        for pvar, pr, pb in piv:
            c = r.get(pvar)
            if c:
                for k2, v2 in pr.items():
                    r[k2] = r.get(k2, Q(0)) - c * v2
                b = b - c * pb
                r = {k2: v2 for k2, v2 in r.items() if v2 != 0}
        if not r:
            if b != 0:
                return None, False
            continue
        pvar = max(r)
        c = r[pvar]
        piv.append((pvar, {k2: v2 / c for k2, v2 in r.items()}, b / c))
    return len(piv), True


def eqs_for(G_entries_constraints):
    return G_entries_constraints


def frame_rel_rows():
    """Constraints on unknown entries g[o][i] (var 16*o + i): frame, relT, relC."""
    rows = []
    cz = {0: [0, 0, 1], 1: [0, 0, -1]}
    for a in (0, 1):
        for b in (0, 1):
            vin, vout = pstate(cz[a], cz[b]), pstate(cz[a], cz[(a + b) % 2])
            for o in range(16):
                r = {}
                for i in range(16):
                    c = vin[i // 4][i % 4]
                    if c:
                        r[16 * o + i] = c
                rows.append((r, vout[o // 4][o % 4]))
    for o in range(16):
        for i in range(16):
            to, ti, co, ci = NDIAG[o % 4], NDIAG[i % 4], NDIAG[o // 4], NDIAG[i // 4]
            if to * ti != 1:
                rows.append(({16 * o + i: Q(to * ti - 1)}, Q(0)))
            if co * ci != to:
                rows.append(({16 * o + i: Q(co * ci - to)}, Q(0)))
    return rows


def kernel_rows(m0):
    d = [1] + [V4M[m0][i][i] for i in range(3)]
    rows = []
    for c in (0, 3):
        for t in range(4):
            target_row = c if t < 2 else 3 - c
            for o in range(16):
                rows.append(({16 * o + 4 * c + t: Q(1)},
                             Q(d[t]) if o == 4 * target_row + t else Q(0)))
    for c in (1, 2):
        for t in range(4):
            for m in (0, 3):
                for n in range(4):
                    rows.append(({16 * (4 * m + n) + 4 * c + t: Q(1)}, Q(0)))
        for m in range(4):
            def var(n, t):
                return 16 * (4 * m + n) + 4 * c + t
            rows.append(({var(0, 0): Q(d[0])}, Q(0)))
            for n in range(1, 4):
                rows.append(({var(n, n): Q(d[n])}, Q(0)))
                for t in range(n + 1, 4):
                    rows.append(({var(n, t): Q(d[t]), var(t, n): Q(d[n])}, Q(0)))
            for j in range(1, 4):
                rows.append(({var(0, j): Q(d[j]), var(j, 0): Q(-d[0])}, Q(0)))
    return rows


def satisfies(rows, M):
    R = to_rows(M)
    for r, b in rows:
        if sum(c * R[v // 16][v % 16] for v, c in r.items()) != b:
            return False
    return True


# ---------------------------------------------------------------- the family by monomials
# entry: dict exponent-tuple -> coefficient  (a1, b1, a2, b2)
def fam_entries(spec):
    """spec(param index) -> (coef, exponent tuple) for a1, b1, a2, b2 slots; returns cells."""
    cells = {}

    def put(m, n, c, t, val):
        cells[(4 * m + n, 4 * c + t)] = val

    one = {(0, 0, 0, 0): Q(1)}
    for t in range(4):
        if t < 2:
            put(0, t, 0, t, one); put(3, t, 3, t, one)
        else:
            put(3, t, 0, t, one); put(0, t, 3, t, one)

    def mono(i, sign=1):
        cf, ex = spec(i)
        return {ex: cf * sign}
    put(1, 1, 1, 0, mono(0)); put(1, 0, 1, 1, mono(0))
    put(2, 3, 1, 2, mono(1, -1)); put(2, 2, 1, 3, mono(1))
    put(2, 1, 2, 0, mono(2)); put(2, 0, 2, 1, mono(2))
    put(1, 3, 2, 2, mono(3, -1)); put(1, 2, 2, 3, mono(3))
    return cells


def fam_numeric(vals):
    cells = fam_entries(lambda i: (Q(vals[i]), (0, 0, 0, 0)))
    M = [zt() for _ in range(16)]
    for (o, c), poly in cells.items():
        M[c][o // 4][o % 4] = sum(poly.values(), Q(0))
    return M


def mono_mul(A, B):
    out = {}
    for (o, k), pa in A.items():
        for (k2, c), pb in B.items():
            if k2 != k:
                continue
            acc = out.setdefault((o, c), {})
            for ea, ca in pa.items():
                for eb, cb in pb.items():
                    e = tuple(x + y for x, y in zip(ea, eb))
                    acc[e] = acc.get(e, Q(0)) + ca * cb
    return {k: {e: v for e, v in p.items() if v != 0} for k, p in out.items()}


def affine_value(x, y, na, nb):
    """value(a1,b1,a2,b2) of the normalized family as (c0, [c1..c4]) by evaluation."""
    def at(vals):
        return pv(eff(na), eff(nb), apply(fam_numeric(vals), pstate(x, y)))
    c0 = at([0, 0, 0, 0])
    cs = []
    for i in range(4):
        e = [0, 0, 0, 0]
        e[i] = 1
        cs.append(at(e) - c0)
    return c0, cs


PN = ["a1", "b1", "a2", "b2"]


def main():
    R = {"base": BASE}
    R["plan_sha256"] = hashlib.sha256(open(os.path.join(DIR, "PLAN.md"), "rb").read()).hexdigest()
    kn = {}
    for f in sorted(NAMES):
        src = sh("show", f"{BASE}:{LEANDIR}{f}")
        kn[f] = {"blob": sh("rev-parse", f"{BASE}:{LEANDIR}{f}").strip(),
                 "names": {n: declared(src, n) for n in NAMES[f]}}
    R["kernel_names"] = kn

    src = sh("show", f"{BASE}:{LEANDIR}CompositeDimension.lean").splitlines()
    tabs = {}
    for nm in ("pc", "pt"):
        start = src.index(f"def {nm} : Fin 4 → Fin 4 → Fin 4")
        tb = [[0] * 4 for _ in range(4)]
        for line in src[start + 1:start + 5]:
            for cell in line.split("|")[1:]:
                lhs, rhs = cell.split("=>")
                a, b = [int(s) for s in lhs.split(",")]
                tb[a][b] = int(rhs)
        tabs[nm] = tb
    sl = next(l for l in src if l.startswith("def sgn (μ ν : Fin 4) : ℝ :="))
    neg = []
    for part in sl.split("if", 1)[1].split("then")[0].split("∨"):
        p = part.replace("(", "").replace(")", "").split("∧")
        neg.append([int(p[0].split("=")[1]), int(p[1].split("=")[1])])
    R["cnot_tables_from_lean"] = {"pc": tabs["pc"], "pt": tabs["pt"], "sgn_neg_cells": neg}
    negs = {tuple(c) for c in neg}
    CN = [zt() for _ in range(16)]
    for m in range(4):
        for n in range(4):
            src_c = 4 * tabs["pc"][m][n] + tabs["pt"][m][n]
            CN[src_c][m][n] = Q(-1) if (m, n) in negs else Q(1)
    J = local(V4M["reflY"], V4M["reflY"])

    # node 1
    rowsR, fixed = [], set()
    nd = [1, -1, -1]
    for i in range(3):
        for j in range(3):
            if nd[i] != nd[j]:
                rowsR.append(({3 * i + j: Q(nd[j] - nd[i])}, Q(0)))
                fixed.add((i, j))
        rowsR.append(({3 * i + 2: Q(1)}, Q(int(i == 2))))
        fixed.add((i, 2))
    rk, okR = rank_and_consistency(rowsR, 9)
    R["node1"] = {"linear_solution_dim": 9 - rk if okR else None,
                  "free_entries": [[i, j] for i in range(3) for j in range(3) if (i, j) not in fixed],
                  "V4": list(V4N)}

    # node 2
    base_rows = frame_rel_rows()
    rk0, ok0 = rank_and_consistency(base_rows, 256)
    n2 = {"dim_frame_relT_relC": 256 - rk0, "consistent": ok0}
    per = {}
    for m0 in V4N:
        rows = base_rows + kernel_rows(m0)
        rk, ok = rank_and_consistency(rows, 256)
        dim = 256 - rk
        # family member at sample points: contained if every affine generator satisfies rows
        Mloc = T(V4M[m0])
        pts = [[0, 0, 0, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]
        mats = [comp(fam_numeric(p), Mloc) for p in pts]
        contained = all(satisfies(rows, M) for M in mats)
        diffs = []
        for M in mats[1:]:
            A, B = to_rows(M), to_rows(mats[0])
            diffs.append(({16 * o + c: A[o][c] - B[o][c] for o in range(16) for c in range(16)
                           if A[o][c] != B[o][c]}, Q(0)))
        frk, _ = rank_and_consistency(diffs, 256)
        per[m0] = {"consistent": ok, "dim_with_kernel_constraints": dim,
                   "family_contained": contained, "family_affine_rank": frk,
                   "family_equals_solution_set": bool(ok and contained and frk == dim)}
    n2["per_M0"] = per
    Fs = fam_entries(lambda i: (Q(1), tuple(int(j == i) for j in range(4))))
    inv_spec = {0: (Q(1), (-1, 0, 0, 0)), 1: (Q(-1), (0, 0, 0, -1)), 2: (Q(1), (0, 0, -1, 0)),
                3: (Q(-1), (0, -1, 0, 0))}
    Fi = fam_entries(lambda i: inv_spec[i])
    ok_id = True
    for P in (mono_mul(Fs, Fi), mono_mul(Fi, Fs)):
        for o in range(16):
            for c in range(16):
                want = {(0, 0, 0, 0): Q(1)} if o == c else {}
                if P.get((o, c), {}) != want:
                    ok_id = False
    n2["inverse_parameter_map"] = {"map": "(a1,b1,a2,b2) -> (1/a1, -1/b2, 1/a2, -1/b1)",
                                   "two_sided_identity_exact": ok_id}
    found = {}
    for x in AX:
        for y in AX:
            for na in AX:
                for nb in AX:
                    c0, cs = affine_value(x, y, na, nb)
                    nz = [i for i in range(4) if cs[i] != 0]
                    if c0 > 0 and len(nz) == 1 and abs(cs[nz[0]]) == c0:
                        i = nz[0]
                        s = 1 if cs[i] > 0 else -1
                        if (i, s) not in found:
                            val = {"1": S(c0), f"{PN[i]}^1": S(cs[i])}
                            found[(i, s)] = {"param": PN[i],
                                             "bound": f"{PN[i]} >= -1" if s > 0 else f"{PN[i]} <= 1",
                                             "x": jv(x), "y": jv(y), "n_control": jv(na),
                                             "n_target": jv(nb), "value": val}
    n2["bound_witnesses"] = [found.get((i, s)) for i in range(4) for s in (1, -1)]
    n2["cnot_is_family_point"] = key(fam_numeric([1, -1, 1, 1])) == key(CN)
    combos, surv = [], []
    for s1 in (1, -1):
        for s2 in (1, -1):
            for s3 in (1, -1):
                for s4 in (1, -1):
                    sg = s1 * s4 + s2 * s3
                    w = None
                    if sg:
                        w = neg_witness(fam_numeric([s1, s2, s3, s4]), 1, EX, EX)
                    else:
                        surv.append([s1, s2, s3, s4])
                    combos.append({"signs": [s1, s2, s3, s4], "sigma": sg, "witness": w})
    n2["sign_combinations"] = combos
    R["node2"] = n2

    # node 3
    G1 = set()
    for s in surv:
        for m0 in V4N:
            G1.add(key(comp(fam_numeric(s), T(V4M[m0]))))
    G0, first, dets = {}, {}, {}
    detok = True
    for a in V4N:
        for b in V4N:
            for a2 in V4N:
                for b2 in V4N:
                    M = comp(local(V4M[a], V4M[b]), comp(CN, local(V4M[a2], V4M[b2])))
                    k = key(M)
                    dp = SIGN[a] * SIGN[b] * SIGN[a2] * SIGN[b2]
                    if k not in G0:
                        G0[k], first[k], dets[k] = M, [a, b, a2, b2], dp
                    elif dets[k] != dp:
                        detok = False
    R["node3"] = {"G1_count": len(G1), "G0prime_count": len(G0),
                  "G1_equals_G0prime": sorted(G1) == sorted(G0)}
    order = sorted(G0)
    fr = frame_rel_rows()
    mem = []
    Rs = ["I", "rotPi"]
    cores = [("cnot", CN), ("cnot_J", comp(CN, J))]
    for idx, k in enumerate(order):
        G = G0[k]
        certs = []
        for a in V4N:
            AL, ALi = Cc(V4M[a]), inverse(Cc(V4M[a]))
            for cn, core in cores:
                for r1 in Rs:
                    for r2 in Rs:
                        rhs = comp(AL, comp(T(V4M[r1]), comp(core, comp(T(V4M[r2]), ALi))))
                        if key(rhs) == k:
                            certs.append({"A": a, "core": cn, "R1": r1, "R2": r2,
                                          "route": "semigroup" if cn == "cnot" else "block",
                                          "label": "ii+" if SIGN[a] == 1 else "ii-"})
        w = neg_witness(G, 4, AX, AX)
        labs = sorted(({"i"} if w else set()) | {c["label"] for c in certs})
        e = {"id": "M%02d" % idx, "canon": k, "two_sided_form": first[k],
             "frame_relT_relC_exact": satisfies(fr, G), "ii_certificates": certs,
             "i_witness": w, "labels_found": labs,
             "label": labs[0] if len(labs) == 1 else ("undecided" if not labs else "conflict"),
             "local_det_product": dets[k]}
        if certs:
            e["ii_certificate"] = certs[0]
        mem.append(e)
    R["members"] = mem
    labels = [e["label"] for e in mem]
    R["label_counts"] = {l: labels.count(l) for l in sorted(set(labels))}
    R["partition_ok"] = all(l in ("i", "ii+", "ii-", "i'", "iii", "undecided") for l in labels)

    rq = [[Q(3, 5), Q(-4, 5), 0], [Q(4, 5), Q(3, 5), 0], [0, 0, 1]]
    rq_inv = [[Q(3, 5), Q(4, 5), 0], [Q(-4, 5), Q(3, 5), 0], [0, 0, 1]]
    cyc = [[0, 0, 1], [1, 0, 0], [0, 1, 0]]
    cyc_y = [[0, 0, 1], [-1, 0, 0], [0, -1, 0]]   # reflY cyc reflY, written out
    CJ = comp(CN, J)
    R["block_route_identities"] = {
        "J_commutes_with_cnot": key(comp(J, CN)) == key(comp(CN, J)),
        "cnotJ_R_cnotJ_equals_cnot_RY_cnot": all(
            to_rows(comp(CJ, comp(T(r), CJ))) == to_rows(comp(CN, comp(T(ry), CN)))
            for r, ry in ((rq, rq_inv), (cyc, cyc_y))),
        "reflY_rotQ_reflY_is_inverse_rotation":
            [[V4M["reflY"][i][i] * rq[i][j] * V4M["reflY"][j][j] for j in range(3)]
             for i in range(3)] == rq_inv}
    R["node5"] = {
        "local_det_product_well_defined": detok,
        "ii_iff_local_det_product_plus": all((e["label"] in ("ii+", "ii-")) ==
                                             (e["local_det_product"] == 1) for e in mem),
        "i_members_witness_power": sorted({e["i_witness"]["k"] for e in mem if e["label"] == "i"}),
        "ii_members_route_counts": {r: sum(1 for e in mem if e["label"] in ("ii+", "ii-")
                                           and e["ii_certificate"]["route"] == r)
                                    for r in ("semigroup", "block")}}

    # controls
    C = {}
    C["C1"] = neg_witness(CN, 4, AX, AX) is None
    xp, z3 = [1, 0, 0], [0, 0, 1]
    t = apply(CN, apply(T(V4M["reflY"]), apply(CN, pstate(xp, z3))))
    v = pv(eff([-1, 0, 0]), eff([0, 0, -1]), t)
    R["C2_chain_value"] = S(v)
    Gm = comp(CN, T(V4M["rotPi"]))
    t2 = apply(Gm, apply(Gm, pstate(xp, z3)))
    t3 = apply(CN, apply(T(V4M["rotPi"]), apply(CN, pstate(xp, z3))))
    C["C2"] = (v == Q(-1, 2) and t2 == t3 and
               all(pv(eff(a), eff(b), t2) >= 0 for a in EX for b in EX))
    e2 = next((e for e in mem if e["canon"] == key(Gm)), {})
    C["C2prime"] = e2.get("label") == "ii+" and e2.get("ii_certificate", {}).get("A") == "I"
    c3ok, c3 = d1_control()
    C["C3"] = c3ok
    R["C3"] = c3
    C["C4"] = c4_control()
    keys = set(order)
    clo = True
    for k in order:
        G = G0[k]
        if key(inverse(G)) not in keys:
            clo = False
        for a in V4N:
            for b in V4N:
                L = local(V4M[a], V4M[b])
                Li = inverse(L)
                for H in (comp(L, comp(G, Li)), comp(L, G), comp(G, L)):
                    if key(H) not in keys:
                        clo = False
    C["C6"] = clo
    Gmut = comp(CN, Cc(rq))
    Rm = to_rows(Gmut)
    C7a = any((NDIAG[o // 4] * NDIAG[i // 4] - NDIAG[o % 4]) * Rm[o][i] != 0
              for o in range(16) for i in range(16))
    e1 = next(e for e in mem if e["label"] == "i")
    w = e1["i_witness"]
    G = G0[e1["canon"]]
    tt = pstate([Q(s) for s in w["x"]], [Q(s) for s in w["y"]])
    for _ in range(w["k"]):
        tt = apply(G, tt)
    vf = pv(eff([-Q(s) for s in w["n_control"]]), eff([Q(s) for s in w["n_target"]]), tt)
    R["C7_flipped_value"] = S(vf)
    C["C7"] = C7a and vf >= 0
    C["C9"] = s0_control()
    R["controls_part1"] = C
    R["controls_C5"] = floatless(R)
    return R


def d1_control():
    def st(x, y):
        X, Y = [Q(1), Q(x)], [Q(1), Q(y)]
        return [X[0] * Y[0], X[0] * Y[1], X[1] * Y[0], X[1] * Y[1]]
    cz = {0: 1, 1: -1}
    rows = []
    for a in (0, 1):
        for b in (0, 1):
            vi, vo = st(cz[a], cz[b]), st(cz[a], cz[(a + b) % 2])
            for o in range(4):
                rows.append(({4 * o + i: vi[i] for i in range(4) if vi[i]}, vo[o]))
    nd = [1, -1]
    for o in range(4):
        for i in range(4):
            to, ti, co, ci = nd[o % 2], nd[i % 2], nd[o // 2], nd[i // 2]
            if to * ti != 1:
                rows.append(({4 * o + i: Q(to * ti - 1)}, Q(0)))
            if co * ci != to:
                rows.append(({4 * o + i: Q(co * ci - to)}, Q(0)))
    rk, ok = rank_and_consistency(rows, 16)
    # direct linear solve from the frame: solve G B = F column by column (4x4, Cramer-free)
    Bc = [st(cz[a], cz[b]) for a in (0, 1) for b in (0, 1)]
    Fc = [st(cz[a], cz[(a + b) % 2]) for a in (0, 1) for b in (0, 1)]
    # B^{-1} via the explicit orthogonality of the corner products: B^T B = 4 I
    Gd = [[sum(Fc[j][o] * Bc[j][i] for j in range(4)) / 4 for i in range(4)] for o in range(4)]
    rel = all((nd[o % 2] * nd[i % 2] - 1) * Gd[o][i] == 0 and
              (nd[o // 2] * nd[i // 2] - nd[o % 2]) * Gd[o][i] == 0
              for o in range(4) for i in range(4))
    # the solver's unique solution: check Gd satisfies all rows (rank 16 => unique)
    sat = all(sum(c * Gd[v // 4][v % 4] for v, c in r.items()) == b for r, b in rows)
    c1 = [[Q(0)] * 4 for _ in range(4)]
    for m in range(2):
        for n in range(2):
            c1[2 * m + n][2 * ((m + n) % 2) + n] = Q(1)
    res = {"solver_dim": 16 - rk, "direct_solution_satisfies_relations": rel,
           "solver_equals_direct": bool(ok and rk == 16 and sat), "contains_cnot1": Gd == c1}
    return bool(ok and rk == 16 and rel and sat and Gd == c1), res


def c4_control():
    c = {"label": "iii", "menu": {"gate": "cnot", "target_ops": ["cycEquiv", "rotLin(pi/2)"]},
         "cone": {"kind": "closed_conic_hull_of_orbit", "seed": "ball product states",
                  "group": "finite group generated by the menu (signed Pauli permutations)"},
         "invariance": {"layer": "paper", "source": "k2-finite-gates-868-20261209/RESULT.md"},
         "not_form_ii": {"layer": "paper", "witness": "rank-one projector outside the orbit hull"},
         "executed": False}
    back = json.loads(json.dumps(c))
    return (sorted(back) == sorted(["label", "menu", "cone", "invariance", "not_form_ii",
                                    "executed"]) and back["label"] == "iii"
            and back["executed"] is False)


def s0_control():
    # 4x4 complex matrices as dicts (i, j) -> (re, im) over Q
    def mul(A, B):
        out = {}
        for (i, k), (ar, ai) in A.items():
            for (k2, j), (br, bi) in B.items():
                if k == k2:
                    r, im = out.get((i, j), (Q(0), Q(0)))
                    out[(i, j)] = (r + ar * br - ai * bi, im + ar * bi + ai * br)
        return {k: v for k, v in out.items() if v != (0, 0)}
    I2 = {(0, 0): (Q(1), Q(0)), (1, 1): (Q(1), Q(0))}
    Z2 = {(0, 0): (Q(1), Q(0)), (1, 1): (Q(-1), Q(0))}

    def kr(A, B):
        return {(2 * i + k, 2 * j + l): (ar * br - ai * bi, ar * bi + ai * br)
                for (i, j), (ar, ai) in A.items() for (k, l), (br, bi) in B.items()}
    U = {(0, 0): (Q(1), Q(0)), (1, 1): (Q(1), Q(0)), (2, 2): (Q(1), Q(0)),
         (3, 3): (Q(3, 5), Q(4, 5))}
    Ud = {k: (v[0], -v[1]) for k, v in U.items()}
    ok = True
    for A in (I2, Z2):
        for B in (I2, Z2):
            H = kr(A, B)
            ok = ok and mul(mul(U, H), Ud) == {k: v for k, v in H.items() if v != (0, 0)}
    return ok


def floatless(o):
    if isinstance(o, float):
        return False
    if isinstance(o, dict):
        return all(floatless(v) for v in o.values())
    if isinstance(o, list):
        return all(floatless(v) for v in o)
    return True


if __name__ == "__main__":
    R = main()
    txt = json.dumps(R, sort_keys=True, indent=1, ensure_ascii=False) + "\n"
    os.makedirs(os.path.join(DIR, "results"), exist_ok=True)
    with open(os.path.join(DIR, "results", "replay.json"), "w", encoding="utf-8") as f:
        f.write(txt)
    other = os.path.join(DIR, "results", "ngk2.json")
    if os.path.exists(other):
        same = open(other, "rb").read() == txt.encode("utf-8")
        print("C8 replay byte-identical:", same)
    print("sha256 replay.json:", hashlib.sha256(txt.encode("utf-8")).hexdigest())
