#!/usr/bin/env python3
"""Solver for the native-preparation transport test on the 32-site F3 ring.

Decides, by exact elimination over F3, for which horizons T a set R of cells of
the pair (u_{-T-1}, u_{-T}) is a loading region for the reviewed completed field
u_0(d, k_-, k_+) and the six reviewed ordered record pairs.

Standard library only; integer arithmetic mod 3 throughout; deterministic.

Usage (from the repository root):
  python3 <dir>/native_preparation_transport.py --table TABLE.json --certs CERTS.json

TABLE.json holds the verdict table (schema native-preparation-transport-table/1).
CERTS.json holds one witness or one dual certificate for every tested
(mode, region, horizon, load) entry (schema native-preparation-transport-certs/1);
it is checked by native_preparation_transport_verify.py, which imports nothing
from this file.
"""

import argparse
import hashlib
import json
import sys

L = 32                       # ring size
DIM = 2 * L                  # cells: slice 0 = previous field, slice 1 = current field
J = [-8, -6, -4, -2, 2, 4, 6, 8]   # donor sites, load order
CONTACT_CUTS = [0, 2, 3, 4]  # contacts -5, 5
TARGET_CUTS = [8, 10]        # site 0
ORDER_CAP = 100000


def site(j):
    return j % L


def cell(slice_, j):
    return slice_ * L + site(j)


# ---------------------------------------------------------------- the update
# M(p, c) = (c, A c - p), A = E + E^{-1}, (E f)_j = f_{j+1}.
# Sparse matrix: row index -> list of (column, coefficient).
def build_M():
    rows = []
    for j in range(L):                       # new previous slice = old current slice
        rows.append([(cell(1, j), 1)])
    for j in range(L):                       # new current slice = A c - p
        rows.append([(cell(1, j + 1), 1), (cell(1, j - 1), 1), (cell(0, j), 2)])
    return rows


def build_Minv():
    # M^{-1}(p, c) = (A p - c, p)
    rows = []
    for j in range(L):
        rows.append([(cell(0, j + 1), 1), (cell(0, j - 1), 1), (cell(1, j), 2)])
    for j in range(L):
        rows.append([(cell(0, j), 1)])
    return rows


def apply(mat, v):
    return [sum(c * v[k] for k, c in r) % 3 for r in mat]


def unit(i, n=DIM):
    v = [0] * n
    v[i] = 1
    return v


# ---------------------------------------------------- bit-sliced F3 vectors
# A vector is (P, N): bit k of P set iff entry k == 1, bit k of N set iff == 2.
def to_bits(lst, offset=0):
    p = n = 0
    for k, x in enumerate(lst):
        x %= 3
        if x == 1:
            p |= 1 << (k + offset)
        elif x == 2:
            n |= 1 << (k + offset)
    return (p, n)


def from_bits(v, length, offset=0):
    return [coef(v, k + offset) for k in range(length)]


def vadd(a, b):
    a1, a2 = a
    b1, b2 = b
    za = ~(a1 | a2)
    zb = ~(b1 | b2)
    return ((a1 & zb) | (b1 & za) | (a2 & b2), (a2 & zb) | (b2 & za) | (a1 & b1))


def vneg(a):
    return (a[1], a[0])


def coef(a, k):
    if (a[0] >> k) & 1:
        return 1
    if (a[1] >> k) & 1:
        return 2
    return 0


def vor(a, b):
    return (a[0] | b[0], a[1] | b[1])


class Echelon:
    """Row echelon form over F3; pivots are chosen among bits [0, space)."""

    def __init__(self, space):
        self.mask = (1 << space) - 1
        self.piv = []          # list of (position, vector), pivot entry 1

    def reduce(self, v):
        for pos, pv in self.piv:
            c = coef(v, pos)
            if c == 1:
                v = vadd(v, vneg(pv))
            elif c == 2:
                v = vadd(v, pv)
        return v

    def add(self, v):
        v = self.reduce(v)
        s = (v[0] | v[1]) & self.mask
        if s:
            pos = (s & -s).bit_length() - 1
            if coef(v, pos) == 2:
                v = vneg(v)
            self.piv.append((pos, v))
            return True
        return False

    def is_zero_space(self, v):
        return ((v[0] | v[1]) & self.mask) == 0

    def full_reduce(self):
        for l in range(len(self.piv)):
            pos_l, pv_l = self.piv[l]
            for k in range(len(self.piv)):
                if k == l:
                    continue
                pos_k, pv_k = self.piv[k]
                c = coef(pv_k, pos_l)
                if c == 1:
                    self.piv[k] = (pos_k, vadd(pv_k, vneg(pv_l)))
                elif c == 2:
                    self.piv[k] = (pos_k, vadd(pv_k, pv_l))


def rank(vectors, length):
    e = Echelon(length)
    return sum(1 for v in vectors if e.add(to_bits(v)))


def null_vector_with(gens, length, k):
    """A vector z of length `length` with z . g = 0 for all g in gens and z[k] != 0,
    or None when e_k lies in the span of gens."""
    e = Echelon(length)
    for g in gens:
        e.add(to_bits(g))
    e.full_reduce()
    pivots = {pos: pv for pos, pv in e.piv}
    z = [0] * length
    if k not in pivots:
        z[k] = 1
        for pos, pv in e.piv:
            z[pos] = (-coef(pv, k)) % 3
        return z
    row = pivots[k]
    free = [f for f in range(length) if f not in pivots and coef(row, f) != 0]
    if not free:
        return None
    f = free[0]
    z[f] = 1
    for pos, pv in e.piv:
        z[pos] = (-coef(pv, f)) % 3
    return z


def nullspace(rows_, length):
    e = Echelon(length)
    for r in rows_:
        e.add(to_bits(r))
    e.full_reduce()
    pivots = {pos for pos, _ in e.piv}
    basis = []
    for f in range(length):
        if f in pivots:
            continue
        z = [0] * length
        z[f] = 1
        for pos, pv in e.piv:
            z[pos] = (-coef(pv, f)) % 3
        basis.append(z)
    return basis


# ----------------------------------------------------- the reviewed objects
def u0(d, km, kp):
    """Completed current field: donors on J plus stock patterns
    k_- (e_{-5} - e_{-7}) + k_+ (e_5 - e_7)."""
    c = [0] * L
    for i, j in enumerate(J):
        c[site(j)] = (c[site(j)] + d[i]) % 3
    c[site(-5)] = (c[site(-5)] + km) % 3
    c[site(-7)] = (c[site(-7)] - km) % 3
    c[site(5)] = (c[site(5)] + kp) % 3
    c[site(7)] = (c[site(7)] - kp) % 3
    return c


def loads():
    for m in range(256):
        yield [(m >> b) & 1 for b in range(8)]


def scored_fields(Mm, state):
    """The twenty scored scalar fields of the trajectory from `state` at time 0.
    Pair at cut t, site j: (u_{t-1}(j), u_t(j))."""
    traj = [state]
    for _ in range(10):
        traj.append(apply(Mm, traj[-1]))
    out = []
    for j in (-5, 5):
        for t in CONTACT_CUTS:
            out.append(traj[t][cell(0, j)])
            out.append(traj[t][cell(1, j)])
    for t in TARGET_CUTS:
        out.append(traj[t][cell(0, 0)])
        out.append(traj[t][cell(1, 0)])
    return out


def reference_table(d, km, kp):
    """Closed-form reference values (COMMON-F3-INTERFACE-NEXT-RESULT, Witness and controls),
    entered from the closed form, in the order of scored_fields."""
    D = dict(zip(J, d))
    r = {j: (D[j - 1] + D[j + 1]) % 3 for j in (-5, 5)}
    s = {j: (D[j - 3] + D[j - 1] + D[j + 1] + D[j + 3]) % 3 for j in (-5, 5)}
    k = {-5: km % 3, 5: kp % 3}
    out = []
    for j in (-5, 5):
        out += [0, k[j], r[j], 0, 0, s[j], s[j], 0]
    stot = (s[-5] + s[5]) % 3
    out += [0, stot, 0, stot]
    return out


# ------------------------------------------------------------------ regions
def dist(a, b):
    return min((a - b) % L, (b - a) % L)


def dist_set(a, S):
    return min(dist(a, x) for x in S)


def region_from_sites(sites):
    return sorted(cell(s, j) for j in sites for s in (0, 1))


def regions():
    H = range(-9, 10)
    allsites = range(L)
    R = {}
    R["R_out"] = region_from_sites([j for j in allsites if dist_set(j, H) > 0])
    for g in (0, 1, 2):
        R["R^J_%d" % g] = region_from_sites([j for j in allsites if dist_set(j, J) > g])
    for h in (0, 1):
        R["R^S_%d" % h] = region_from_sites([j for j in allsites if dist_set(j, [-5, 5, 0]) > h])
    return R


def c2_regions():
    """Regions at T = 1 (configuration (u_{-2}, u_{-1})): slice 1 = u_{-1}, slice 0 = u_{-2}."""
    ports = [cell(1, s * h) for s in (-1, 1) for h in (1, 3, 7, 9)]
    lags = [cell(0, j) for j in (-8, -6, -2, 6)]
    tails = [cell(0, 10), cell(0, -10)]
    Rw = sorted(ports + lags + tails)
    out = {"C2_Rw": Rw}
    for j in (-8, -6, -2, 6):
        out["C2_Rw_minus_lag_%d" % j] = sorted(x for x in Rw if x != cell(0, j))
    out["C2_Rw_minus_u-2_on_J"] = sorted(x for x in Rw if x not in [cell(0, j) for j in J])
    return out


def mirror_cell(x):
    s, j = divmod(x, L)
    return cell(s, -j)


def cells_repr(R):
    return [[x // L, (x % L) if (x % L) <= 16 else (x % L) - L] for x in R]


def digest(obj):
    return hashlib.sha256(json.dumps(obj, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


# -------------------------------------------------------------- the tests
def scored_rows(Mm):
    """The 12 scored rows on a = u_{-1} at fixed u_0, derived by propagation:
    row_{j,s}(a) = (Q_s a)(j) = -u_{s+1}(j) for the trajectory from (a, 0);
    contacts j = -5, 5 with s = 0..3, target j = 0 with s = 6..9."""
    spec = [(-5, s) for s in range(4)] + [(5, s) for s in range(4)] + [(0, s) for s in range(6, 10)]
    rows_ = [[0] * L for _ in spec]
    fields = []
    for m in range(L):
        st = [0] * DIM
        st[cell(0, m)] = 1
        traj = [st]
        for _ in range(10):
            traj.append(apply(Mm, traj[-1]))
        for r, (j, s) in enumerate(spec):
            rows_[r][m] = (-traj[s + 1][cell(1, j)]) % 3
        fields.append(scored_fields(Mm, st))
    # every scored field's dependence on a is +/- one of the 12 rows, or zero
    ok = True
    for f in range(20):
        col = [fields[m][f] for m in range(L)]
        if all(x == 0 for x in col):
            continue
        if not any(col == rw or col == [(-x) % 3 for x in rw] for rw in rows_):
            ok = False
    return spec, rows_, ok


class Problem:
    def __init__(self):
        self.M = build_M()
        self.Minv = build_Minv()
        self.spec, self.rows, self.rows_cover = scored_rows(self.M)
        self.Kbasis = nullspace(self.rows, L)

    def phi(self, mode, x):
        if mode == "main":
            xp = x[:L]
            return [sum(r[m] * xp[m] for m in range(L)) % 3 for r in self.rows] + x[L:]
        if mode == "c5":
            return [x[L + site(j)] for j in J]
        if mode == "abl":
            return x[L:]
        raise ValueError(mode)

    def dual_index(self, mode, i):
        j = J[i]
        return {"main": 12 + site(j), "c5": i, "abl": site(j)}[mode]

    def dual_to_y(self, mode, z):
        y = [0] * DIM
        lam = None
        if mode == "main":
            lam = z[:12]
            for r in range(12):
                for m in range(L):
                    y[m] = (y[m] + lam[r] * self.rows[r][m]) % 3
            for m in range(L):
                y[L + m] = z[12 + m]
        elif mode == "c5":
            for k, j in enumerate(J):
                y[L + site(j)] = z[k]
        else:
            for m in range(L):
                y[L + m] = z[m]
        return y, lam

    def N_basis(self, mode):
        if mode == "main":
            return [kb + [0] * L for kb in self.Kbasis]
        if mode == "c5":
            out = [unit(cell(0, m)) for m in range(L)]
            out += [unit(cell(1, m)) for m in range(L) if m not in [site(j) for j in J]]
            return out
        if mode == "abl":
            return [unit(cell(0, m)) for m in range(L)]
        raise ValueError(mode)

    def test(self, mode, R, cols):
        """cols[c] = M^T e_c. Returns per-load list of (passes, record)."""
        gens = [cols[c] for c in R] + self.N_basis(mode)
        ng = len(gens)
        e = Echelon(DIM)
        for g_idx, g in enumerate(gens):
            e.add(vor(to_bits(g), to_bits(unit(g_idx, ng), DIM)))
        phis = [self.phi(mode, cols[c]) for c in R]
        dlen = len(self.phi(mode, [0] * DIM))
        res = []
        for i, j in enumerate(J):
            tgt = to_bits(unit(cell(1, j)))
            red = e.reduce(tgt)
            primal = e.is_zero_space(red)
            z = null_vector_with(phis, dlen, self.dual_index(mode, i))
            if primal == (z is not None):
                raise SystemExit("primal/dual inconsistency: mode %s load %d" % (mode, j))
            if primal:
                tag = from_bits(red, ng, DIM)
                v = [0] * DIM
                for a, c in enumerate(R):
                    v[c] = (-tag[a]) % 3
                res.append((True, {"v": v}))
            else:
                y, lam = self.dual_to_y(mode, z)
                rec = {"y": y}
                if lam is not None:
                    rec["lambda"] = lam
                res.append((False, rec))
        return res

    def recording_test(self, SR, MK, targets):
        """Recording form: M^T (e_i, 0) in V_{SR} + M^T (0 + K).
        MK = [M^T (0, k) for k in the K basis]; targets = [M^T (e_i, 0)]."""
        gens = [unit(c) for c in SR] + MK
        e = Echelon(DIM)
        for g in gens:
            e.add(to_bits(g))
        return [e.is_zero_space(e.reduce(to_bits(t))) for t in targets]


def loadstr(bits):
    return "".join("1" if b else "0" for b in bits)


def vstr(v):
    return "".join(str(x) for x in v)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--table", required=True)
    ap.add_argument("--certs", required=True)
    args = ap.parse_args()

    P = Problem()
    checkpoints = {}

    # CP1 / CP1a: reference trajectory of (0, u_0(d,k)) against the closed-form table.
    cp1 = cp1a = True
    for km in range(3):
        for kp in range(3):
            base = u0([0] * 8, km, kp)
            for d in loads():
                c = u0(d, km, kp)
                if scored_fields(P.M, [0] * L + c) != reference_table(d, km, kp):
                    cp1 = False
                lin = [(base[m] + sum(d[i] for i, j in enumerate(J) if site(j) == m)) % 3 for m in range(L)]
                if c != lin:
                    cp1a = False
    checkpoints["CP1_reference_trajectory_matches_closed_form_2304"] = cp1
    checkpoints["CP1a_u0_affine_in_loads_2304"] = cp1a
    checkpoints["rows_cover_all_20_scored_fields"] = P.rows_cover
    rk = rank(P.rows, L)
    checkpoints["CP1b_rank_rows"] = rk
    checkpoints["CP1b_dim_K"] = len(P.Kbasis)
    if not (cp1 and cp1a and P.rows_cover and rk + len(P.Kbasis) == L):
        print("STOP: CP1/CP1a/CP1b failed")
        sys.exit(2)

    # CP1c: frozen regions
    REG = regions()
    C2REG = c2_regions()
    FULL = list(range(DIM))
    region_lists = {name: cells_repr(R) for name, R in REG.items()}
    checkpoints["CP1c_region_list_digest"] = digest(region_lists)

    # CP2: order of M
    cols = [unit(c) for c in range(DIM)]
    n = None
    for k in range(1, ORDER_CAP + 1):
        cols = [apply(P.M, v) for v in cols]
        if all(cols[c] == unit(c) for c in range(DIM)):
            n = k
            break
    if n is None:
        print("UNDECIDED: order of M not established within cap")
        sys.exit(3)
    checkpoints["CP2_order_M"] = n
    # S M S = M^{-1}
    def S(v):
        return v[L:] + v[:L]
    checkpoints["SMS_equals_Minv"] = all(S(apply(P.M, S(unit(c)))) == apply(P.Minv, unit(c)) for c in range(DIM))
    checkpoints["M_Minv_identity"] = all(apply(P.M, apply(P.Minv, unit(c))) == unit(c) for c in range(DIM))

    certs = []
    table = {"main": {}, "recording": {}, "c5": {}, "abl": {}, "c2": {}, "c2_mirror": {}}
    names = list(REG.keys())
    for nm in names + ["FULL"]:
        table["main"][nm] = []
    for nm in names:
        table["recording"][nm] = []
    table["c5"]["R_out"] = []
    for nm in ("R_out", "R^J_1"):
        table["abl"][nm] = []

    def record(mode, name, T, res):
        bits = []
        for i, (ok, rec) in enumerate(res):
            bits.append(ok)
            entry = {"mode": mode, "region": name, "T": T, "load": J[i],
                     "kind": "witness" if ok else "certificate"}
            if ok:
                entry["v"] = vstr(rec["v"])
            else:
                entry["y"] = vstr(rec["y"])
                if "lambda" in rec:
                    entry["lambda"] = vstr(rec["lambda"])
            certs.append(entry)
        return loadstr(bits)

    cols = [unit(c) for c in range(DIM)]
    MT_store = {}
    for T in range(1, n + 1):
        cols = [apply(P.M, v) for v in cols]
        if T == 1:
            MT_store[1] = [list(v) for v in cols]

        def MT(v, _cols=cols):
            out = [0] * DIM
            for c in range(DIM):
                if v[c]:
                    for m in range(DIM):
                        out[m] = (out[m] + v[c] * _cols[c][m]) % 3
            return out
        MK = [MT([0] * L + kb) for kb in P.Kbasis]
        rec_targets = [MT(unit(cell(0, j))) for j in J]
        for nm in names:
            table["main"][nm].append(record("main", nm, T, P.test("main", REG[nm], cols)))
            SR = sorted((x + L) % DIM for x in REG[nm])
            table["recording"][nm].append(loadstr(P.recording_test(SR, MK, rec_targets)))
        table["main"]["FULL"].append(record("main", "FULL", T, P.test("main", FULL, cols)))
        table["c5"]["R_out"].append(record("c5", "R_out", T, P.test("c5", REG["R_out"], cols)))
        for nm in ("R_out", "R^J_1"):
            table["abl"][nm].append(record("abl", nm, T, P.test("abl", REG[nm], cols)))

    # C2 at T = 1, and its mirror (C4)
    cols1 = MT_store[1]
    for nm, R in C2REG.items():
        table["c2"][nm] = record("main", nm, 1, P.test("main", R, cols1))
        Rm = sorted(mirror_cell(x) for x in R)
        table["c2_mirror"][nm] = record("main", nm + "_mirror", 1, P.test("main", Rm, cols1))
    c2_lists = {nm: cells_repr(R) for nm, R in C2REG.items()}

    # Controls
    allpass = "1" * 8

    def passing(lst):
        return [T + 1 for T, s in enumerate(lst) if s == allpass]

    C1 = all(s == allpass for s in table["main"]["FULL"])
    C2 = (table["c2"]["C2_Rw"] == allpass and
          all(table["c2"][nm] != allpass for nm in C2REG if nm != "C2_Rw"))
    C3 = all(table["main"][nm] == table["recording"][nm] for nm in names)
    mirror_idx = [J.index(-j) for j in J]

    def mirrored(s):
        return "".join(s[mirror_idx[i]] for i in range(8))
    C4_regions = all(REG[nm] == sorted(mirror_cell(x) for x in REG[nm]) for nm in names)
    C4_loads = all(mirrored(s) == s for nm in names + ["FULL"] for s in table["main"][nm])
    C4_c2 = all(mirrored(table["c2"][nm]) == table["c2_mirror"][nm] for nm in C2REG)
    rows_mirror = all(
        P.rows[P.spec.index((-j, s))] == [P.rows[P.spec.index((j, s))][site(-m)] for m in range(L)]
        for (j, s) in P.spec)
    M_mirror = all(
        [apply(P.M, unit(mirror_cell(c)))[mirror_cell(x)] for x in range(DIM)] == apply(P.M, unit(c))
        for c in range(DIM))
    C4 = C4_regions and C4_loads and C4_c2 and rows_mirror and M_mirror
    C5 = len(passing(table["c5"]["R_out"])) > 0

    out = {
        "schema": "native-preparation-transport-table/1",
        "ring_size": L, "field": 3, "donor_sites_load_order": J,
        "load_string_convention": "character k is 1 iff (0, e_{J[k]}) lies in M^T V_R + N for the mode",
        "order_M": n,
        "checkpoints": checkpoints,
        "regions": {nm: {"cells": region_lists[nm], "size": len(REG[nm])} for nm in names},
        "c2_regions_T1": {nm: {"cells": c2_lists[nm], "size": len(C2REG[nm])} for nm in C2REG},
        "per_load": table,
        "passing_horizons": {
            "main": {nm: passing(table["main"][nm]) for nm in names + ["FULL"]},
            "recording": {nm: passing(table["recording"][nm]) for nm in names},
            "c5": {"R_out": passing(table["c5"]["R_out"])},
            "abl": {nm: passing(table["abl"][nm]) for nm in ("R_out", "R^J_1")},
        },
        "controls": {
            "C1_full_region_all_T": C1,
            "C2_regression_T1": C2,
            "C3_recording_table_equal": C3,
            "C4_mirror": C4,
            "C4_parts": {"regions": C4_regions, "loads": C4_loads, "c2": C4_c2,
                         "rows": rows_mirror, "M": M_mirror},
            "C5_countercontrol_R_out_passes_some_T": C5,
        },
    }
    certs_out = {"schema": "native-preparation-transport-certs/1", "order_M": n,
                 "cell_index": "slice*32 + (site mod 32); slice 0 = previous field, 1 = current field",
                 "entries": certs}
    with open(args.table, "w") as f:
        json.dump(out, f, indent=1, sort_keys=True)
        f.write("\n")
    with open(args.certs, "w") as f:
        json.dump(certs_out, f, sort_keys=True, separators=(",", ":"))
        f.write("\n")
    print("order_M", n)
    print("controls", json.dumps(out["controls"], sort_keys=True))
    for nm in names + ["FULL"]:
        print(nm, out["passing_horizons"]["main"][nm])
    print("c5", out["passing_horizons"]["c5"]["R_out"])
    print("abl", out["passing_horizons"]["abl"])
    print("entries", len(certs))


if __name__ == "__main__":
    main()
