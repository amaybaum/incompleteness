#!/usr/bin/env python3
"""Independent checker for the native-preparation transport test.

Imports nothing from the solver. Rebuilds the update, the twelve scored rows (from
the finite-cone formula), the completed field u_0 and the regions from their
definitions, and verifies every witness and every dual certificate in CERTS.json,
the completeness of the verdict table in TABLE.json, the checkpoints, the controls,
and, for every horizon at which a region passes for all eight loads, the exhaustive
forward simulation over all 256 loads x 9 stock pairs. Prints the verdict generated
from the verified table under the preregistered decision rule.

Standard library only; integer arithmetic mod 3; deterministic.

Usage (from the repository root):
  python3 <dir>/native_preparation_transport_verify.py TABLE.json CERTS.json [--verdict OUT.json]
Exit status 0 iff every check passes.
"""

import hashlib
import json
import sys

N_SITES = 32
DONORS = [-8, -6, -4, -2, 2, 4, 6, 8]
FAIL = []


def fail(msg):
    FAIL.append(msg)


def m32(j):
    return j % N_SITES


def idx(sl, j):
    return sl * N_SITES + m32(j)


# ------------------------------------------------------------- dynamics
def step(state):
    """One update M(p, c) = (c, A c - p) on a list of 64 values."""
    p, c = state[:N_SITES], state[N_SITES:]
    nc = [(c[(j + 1) % N_SITES] + c[(j - 1) % N_SITES] - p[j]) % 3 for j in range(N_SITES)]
    return list(c) + nc


def back(state):
    """M^{-1}(p, c) = (A p - c, p)."""
    p, c = state[:N_SITES], state[N_SITES:]
    np_ = [(p[(j + 1) % N_SITES] + p[(j - 1) % N_SITES] - c[j]) % 3 for j in range(N_SITES)]
    return np_ + list(p)


def e(k):
    v = [0] * (2 * N_SITES)
    v[k] = 1
    return v


# ------------------------------------------- scored rows from the formula
def Q_row(s, j):
    """Linear form a -> (Q_s a)(j), Q_s = sum_{l=0}^{s} E^{s-2l}, (E^m a)_j = a_{j+m}."""
    r = [0] * N_SITES
    for l in range(s + 1):
        r[m32(j + s - 2 * l)] = (r[m32(j + s - 2 * l)] + 1) % 3
    return r


ROW_SPEC = [(-5, s) for s in range(4)] + [(5, s) for s in range(4)] + [(0, s) for s in range(6, 10)]
ROWS = [Q_row(s, j) for (j, s) in ROW_SPEC]


def gauss_rank(vectors):
    mat = [list(v) for v in vectors]
    r = 0
    ncol = len(mat[0]) if mat else 0
    for col in range(ncol):
        pr = next((i for i in range(r, len(mat)) if mat[i][col] % 3), None)
        if pr is None:
            continue
        mat[r], mat[pr] = mat[pr], mat[r]
        inv = mat[r][col] % 3        # 1 or 2, self-inverse mod 3
        mat[r] = [(x * inv) % 3 for x in mat[r]]
        for i in range(len(mat)):
            if i != r and mat[i][col] % 3:
                f = mat[i][col]
                mat[i] = [(x - f * y) % 3 for x, y in zip(mat[i], mat[r])]
        r += 1
    return r


# --------------------------------------------------------- reviewed field
def u0_field(d, km, kp):
    c = [0] * N_SITES
    for bit, j in zip(d, DONORS):
        if bit:
            c[m32(j)] = (c[m32(j)] + bit) % 3
    for j, val in ((-5, km), (-7, -km), (5, kp), (7, -kp)):
        c[m32(j)] = (c[m32(j)] + val) % 3
    return c


def closed_form(d, km, kp):
    """Reference pairs: contacts -5, 5 at cuts 0, 2, 3, 4: (0,k), (r,0), (0,s), (s,0);
    site 0 at cuts 8, 10: (0, s_- + s_+)."""
    load = {j: b for j, b in zip(DONORS, d)}
    def r_(j):
        return (load[j - 1] + load[j + 1]) % 3
    def s_(j):
        return (load[j - 3] + load[j - 1] + load[j + 1] + load[j + 3]) % 3
    vals = {}
    for j, k in ((-5, km), (5, kp)):
        vals[(j, 0)] = (0, k % 3)
        vals[(j, 2)] = (r_(j), 0)
        vals[(j, 3)] = (0, s_(j))
        vals[(j, 4)] = (s_(j), 0)
    tot = (s_(-5) + s_(5)) % 3
    vals[(0, 8)] = (0, tot)
    vals[(0, 10)] = (0, tot)
    return vals


SCORED = [(-5, t) for t in (0, 2, 3, 4)] + [(5, t) for t in (0, 2, 3, 4)] + [(0, 8), (0, 10)]


def all_loads():
    return [[(m >> b) & 1 for b in range(8)] for m in range(256)]


# ---------------------------------------------------------------- regions
def cdist(a, b):
    return min((a - b) % N_SITES, (b - a) % N_SITES)


def sites_region(pred):
    out = []
    for j in range(N_SITES):
        if pred(j):
            out += [idx(0, j), idx(1, j)]
    return sorted(out)


def build_regions():
    H = list(range(-9, 10))
    S3 = [-5, 5, 0]
    reg = {"R_out": sites_region(lambda j: min(cdist(j, x) for x in H) > 0)}
    for g in (0, 1, 2):
        reg["R^J_%d" % g] = sites_region(lambda j, g=g: min(cdist(j, x) for x in DONORS) > g)
    for h in (0, 1):
        reg["R^S_%d" % h] = sites_region(lambda j, h=h: min(cdist(j, x) for x in S3) > h)
    return reg


def build_c2():
    # configuration at T = 1 is (u_{-2}, u_{-1}): slice 0 = u_{-2}, slice 1 = u_{-1}
    rw = set()
    for sg in (-1, 1):
        for h in (1, 3, 7, 9):
            rw.add(idx(1, sg * h))
    for j in (-8, -6, -2, 6, 10, -10):
        rw.add(idx(0, j))
    out = {"C2_Rw": sorted(rw)}
    for j in (-8, -6, -2, 6):
        out["C2_Rw_minus_lag_%d" % j] = sorted(rw - {idx(0, j)})
    out["C2_Rw_minus_u-2_on_J"] = sorted(rw - {idx(0, j) for j in DONORS})
    return out


def mirror(k):
    sl, j = divmod(k, N_SITES)
    return idx(sl, -j)


def as_pairs(cells):
    out = []
    for k in cells:
        sl, j = divmod(k, N_SITES)
        out.append([sl, j if j <= 16 else j - N_SITES])
    return out


def sha(obj):
    return hashlib.sha256(json.dumps(obj, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


# ------------------------------------------------- bit-sliced simulation
NCONF = 2304
ALL = (1 << NCONF) - 1


def b_add(a, b):
    a1, a2 = a
    b1, b2 = b
    za = ALL & ~(a1 | a2)
    zb = ALL & ~(b1 | b2)
    return ((a1 & zb) | (b1 & za) | (a2 & b2), (a2 & zb) | (b2 & za) | (a1 & b1))


def b_neg(a):
    return (a[1], a[0])


def b_scalar(val, mask):
    val %= 3
    return (mask, 0) if val == 1 else ((0, mask) if val == 2 else (0, 0))


def conf_index(km, kp, m):
    return (km * 3 + kp) * 256 + m


LOADS = all_loads()
STOCK_MASK = {}
LOAD_MASK = [0] * 8
for km in range(3):
    for kp in range(3):
        msk = 0
        for m in range(256):
            msk |= 1 << conf_index(km, kp, m)
        STOCK_MASK[(km, kp)] = msk
for i in range(8):
    for km in range(3):
        for kp in range(3):
            for m in range(256):
                if LOADS[m][i]:
                    LOAD_MASK[i] |= 1 << conf_index(km, kp, m)


def sliced_from_function(f):
    """f(km, kp, d) -> value; build (P, N) over all configurations."""
    P = Nn = 0
    for km in range(3):
        for kp in range(3):
            for m in range(256):
                v = f(km, kp, LOADS[m]) % 3
                if v == 1:
                    P |= 1 << conf_index(km, kp, m)
                elif v == 2:
                    Nn |= 1 << conf_index(km, kp, m)
    return (P, Nn)


U0_SLICED = None
REF_SLICED = None


def prepare_reference():
    global U0_SLICED, REF_SLICED
    u0s = {}
    refs = {}
    for km in range(3):
        for kp in range(3):
            for m in range(256):
                u0s[(km, kp, m)] = u0_field(LOADS[m], km, kp)
                refs[(km, kp, m)] = closed_form(LOADS[m], km, kp)
    U0_SLICED = [sliced_from_function(lambda km, kp, d, x=x: u0s[(km, kp, _mi(d))][x])
                 for x in range(N_SITES)]
    REF_SLICED = {}
    for key in SCORED:
        for slot in (0, 1):
            REF_SLICED[(key, slot)] = sliced_from_function(
                lambda km, kp, d, key=key, slot=slot: refs[(km, kp, _mi(d))][key][slot])


def _mi(d):
    return sum(b << i for i, b in enumerate(d))


def simulate_full_support(T, witnesses):
    """witnesses[i]: 64-vector for load i. Builds X(d,k) = b(k) + sum_i d_i w_i with
    b(k) = M^{-T}(0, u_0(0,k)), evolves each configuration T steps and then through cut 10,
    and compares u_0 and all scored pairs with the closed-form values on all 2304 configurations."""
    state = [(0, 0)] * (2 * N_SITES)
    for km in range(3):
        for kp in range(3):
            bk = [0] * N_SITES + u0_field([0] * 8, km, kp)
            for _ in range(T):
                bk = back(bk)
            msk = STOCK_MASK[(km, kp)]
            state = [b_add(state[x], b_scalar(bk[x], msk)) for x in range(2 * N_SITES)]
    for i in range(8):
        w = witnesses[i]
        state = [b_add(state[x], b_scalar(w[x], LOAD_MASK[i])) if w[x] else state[x]
                 for x in range(2 * N_SITES)]

    def sstep(st):
        p, c = st[:N_SITES], st[N_SITES:]
        nc = [b_add(b_add(c[(j + 1) % N_SITES], c[(j - 1) % N_SITES]), b_neg(p[j])) for j in range(N_SITES)]
        return list(c) + nc
    for _ in range(T):
        state = sstep(state)
    ok = all(state[N_SITES + x] == U0_SLICED[x] for x in range(N_SITES))
    traj = [state]
    for _ in range(10):
        traj.append(sstep(traj[-1]))
    for key in SCORED:
        j, t = key
        if traj[t][idx(0, j)] != REF_SLICED[(key, 0)] or traj[t][idx(1, j)] != REF_SLICED[(key, 1)]:
            ok = False
    return ok


# -------------------------------------------------------------- the checks
def main():
    args = sys.argv[1:]
    out_path = None
    if "--verdict" in args:
        k = args.index("--verdict")
        out_path = args[k + 1]
        args = args[:k] + args[k + 2:]
    table_path, certs_path = args
    with open(table_path) as f:
        table = json.load(f)
    with open(certs_path) as f:
        certs = json.load(f)
    if table.get("schema") != "native-preparation-transport-table/1" or \
            certs.get("schema") != "native-preparation-transport-certs/1":
        fail("schema")

    report = {}

    # CP1, CP1a: own propagator against closed form, all 2304 load/stock pairs
    cp1 = cp1a = True
    for km in range(3):
        for kp in range(3):
            blank = u0_field([0] * 8, km, kp)
            for d in LOADS:
                c = u0_field(d, km, kp)
                expect = list(blank)
                for bit, j in zip(d, DONORS):
                    expect[m32(j)] = (expect[m32(j)] + bit) % 3
                if c != expect:
                    cp1a = False
                traj = [[0] * N_SITES + c]
                for _ in range(10):
                    traj.append(step(traj[-1]))
                ref = closed_form(d, km, kp)
                for (j, t) in SCORED:
                    if (traj[t][idx(0, j)], traj[t][idx(1, j)]) != ref[(j, t)]:
                        cp1 = False
    report["CP1"] = cp1
    report["CP1a"] = cp1a
    if not cp1:
        fail("CP1")
    if not cp1a:
        fail("CP1a")

    # CP1b: rank of the twelve rows (own elimination) and dim K = 32 - rank
    rk = gauss_rank(ROWS)
    report["CP1b_rank"] = rk
    report["CP1b_dimK"] = N_SITES - rk
    if table["checkpoints"].get("CP1b_rank_rows") != rk or table["checkpoints"].get("CP1b_dim_K") != N_SITES - rk:
        fail("CP1b mismatch with solver")
    # the formula rows reproduce the a-dependence of the scored fields
    rows_ok = True
    for mpos in range(N_SITES):
        st = [0] * (2 * N_SITES)
        st[idx(0, mpos)] = 1
        traj = [st]
        for _ in range(10):
            traj.append(step(traj[-1]))
        for r, (j, s) in enumerate(ROW_SPEC):
            if (-traj[s + 1][idx(1, j)]) % 3 != ROWS[r][mpos]:
                rows_ok = False
        for (j, t) in SCORED:
            # previous slot u_{t-1}(j): for t = 0 it is a_j = row_{j,0}; else -row_{j,t-2}
            prev = traj[t][idx(0, j)]
            cur = traj[t][idx(1, j)]
            exp_prev = Q_row(0, j)[mpos] if t == 0 else (-Q_row(t - 2, j)[mpos]) % 3
            exp_cur = 0 if t == 0 else (-Q_row(t - 1, j)[mpos]) % 3
            if prev != exp_prev or cur != exp_cur:
                rows_ok = False
    report["rows_formula_matches_dynamics"] = rows_ok
    if not rows_ok:
        fail("rows")

    # CP1c: regions rebuilt from definitions
    regs = build_regions()
    c2 = build_c2()
    mine = {nm: as_pairs(R) for nm, R in regs.items()}
    if {nm: table["regions"][nm]["cells"] for nm in table["regions"]} != mine:
        fail("CP1c regions differ")
    if sha(mine) != table["checkpoints"].get("CP1c_region_list_digest"):
        fail("CP1c digest")
    report["CP1c_digest"] = sha(mine)
    if {nm: table["c2_regions_T1"][nm]["cells"] for nm in table["c2_regions_T1"]} != {nm: as_pairs(R) for nm, R in c2.items()}:
        fail("C2 regions differ")
    region_of = dict(regs)
    region_of["FULL"] = list(range(2 * N_SITES))
    for nm, R in c2.items():
        region_of[nm] = R
        region_of[nm + "_mirror"] = sorted(mirror(k) for k in R)

    # CP2: order of M
    n = table["order_M"]
    cols = [e(k) for k in range(2 * N_SITES)]
    powers_identity = []
    for T in range(1, n + 1):
        cols = [step(v) for v in cols]
        if all(cols[k] == e(k) for k in range(2 * N_SITES)):
            powers_identity.append(T)
    order_ok = powers_identity == [n]
    report["CP2_identity_at_powers_up_to_n"] = powers_identity
    if not order_ok:
        fail("CP2 order")

    # Certificates and witnesses
    by_T = {}
    for ent in certs["entries"]:
        by_T.setdefault(ent["T"], []).append(ent)
    seen = {}
    cols = [e(k) for k in range(2 * N_SITES)]
    n_wit = n_cert = 0
    wit_sets = {}
    for T in range(1, n + 1):
        cols = [step(v) for v in cols]          # cols[k] = M^T e_k
        for ent in by_T.get(T, []):
            mode, nm, load = ent["mode"], ent["region"], ent["load"]
            R = region_of.get(nm)
            if R is None or load not in DONORS:
                fail("unknown entry %s" % ent)
                continue
            i = DONORS.index(load)
            key = (mode, nm, T, load)
            if key in seen:
                fail("duplicate %s" % (key,))
            if ent["kind"] == "witness":
                v = [int(ch) for ch in ent["v"]]
                good = len(v) == 64 and all(v[k] == 0 for k in range(64) if k not in R)
                x = v
                for _ in range(T):
                    x = step(x)
                xp, xc = x[:N_SITES], x[N_SITES:]
                target = e(m32(load))[:N_SITES]
                if mode == "main":
                    good &= xc == target
                    good &= all(sum(r[k] * xp[k] for k in range(N_SITES)) % 3 == 0 for r in ROWS)
                elif mode == "c5":
                    good &= all(xc[m32(j)] == target[m32(j)] for j in DONORS)
                elif mode == "abl":
                    good &= xc == target
                else:
                    good = False
                if not good:
                    fail("witness %s" % (key,))
                seen[key] = True
                n_wit += 1
                wit_sets.setdefault((mode, nm, T), {})[i] = v
            elif ent["kind"] == "certificate":
                y = [int(ch) for ch in ent["y"]]
                good = len(y) == 64
                yp, yc = y[:N_SITES], y[N_SITES:]
                if mode == "main":
                    lam = [int(ch) for ch in ent["lambda"]]
                    good &= len(lam) == 12
                    rebuilt = [sum(lam[r] * ROWS[r][k] for r in range(12)) % 3 for k in range(N_SITES)]
                    good &= rebuilt == yp
                elif mode == "c5":
                    good &= all(t == 0 for t in yp)
                    good &= all(yc[k] == 0 for k in range(N_SITES) if k not in [m32(j) for j in DONORS])
                elif mode == "abl":
                    good &= all(t == 0 for t in yp)
                else:
                    good = False
                good &= yc[m32(load)] != 0
                good &= all(sum(y[m] * cols[k][m] for m in range(64)) % 3 == 0 for k in R)
                if not good:
                    fail("certificate %s" % (key,))
                seen[key] = False
                n_cert += 1
            else:
                fail("kind %s" % (key,))
    report["witnesses_verified"] = n_wit
    report["certificates_verified"] = n_cert

    # Completeness (CP10) and agreement of the table with the verified entries
    pl = table["per_load"]

    def expect_string(mode, nm, T):
        return "".join("1" if seen.get((mode, nm, T, j)) else "0" for j in DONORS)

    def covered(mode, nm, T):
        return all((mode, nm, T, j) in seen for j in DONORS)

    six = ["R_out", "R^J_0", "R^J_1", "R^J_2", "R^S_0", "R^S_1"]
    for nm in six + ["FULL"]:
        lst = pl["main"][nm]
        if len(lst) != n:
            fail("CP10 length %s" % nm)
        for T in range(1, n + 1):
            if not covered("main", nm, T) or lst[T - 1] != expect_string("main", nm, T):
                fail("table/main %s T=%d" % (nm, T))
    for T in range(1, n + 1):
        if not covered("c5", "R_out", T) or pl["c5"]["R_out"][T - 1] != expect_string("c5", "R_out", T):
            fail("table/c5 T=%d" % T)
        for nm in ("R_out", "R^J_1"):
            if not covered("abl", nm, T) or pl["abl"][nm][T - 1] != expect_string("abl", nm, T):
                fail("table/abl %s T=%d" % (nm, T))
    for nm in c2:
        if not covered("main", nm, 1) or pl["c2"][nm] != expect_string("main", nm, 1):
            fail("table/c2 %s" % nm)
        if not covered("main", nm + "_mirror", 1) or pl["c2_mirror"][nm] != expect_string("main", nm + "_mirror", 1):
            fail("table/c2 mirror %s" % nm)

    # Step 5 / CP8: exhaustive forward simulation of every full pass (main mode)
    prepare_reference()
    sim_count = 0
    sim_fail = []
    for (mode, nm, T), ws in sorted(wit_sets.items(), key=lambda kv: (kv[0][0], kv[0][1], kv[0][2])):
        if mode != "main" or len(ws) != 8:
            continue
        sim_count += 1
        if not simulate_full_support(T, [ws[i] for i in range(8)]):
            sim_fail.append((nm, T))
    report["CP8_full_support_simulations"] = sim_count
    report["CP8_failures"] = sim_fail
    if sim_fail:
        fail("CP8 %s" % sim_fail)

    # Controls from verified data
    allp = "1" * 8

    def pass_set(lst):
        return [T + 1 for T, s in enumerate(lst) if s == allp]
    C1 = pass_set(pl["main"]["FULL"]) == list(range(1, n + 1))
    C2 = pl["c2"]["C2_Rw"] == allp and all(pl["c2"][nm] != allp for nm in c2 if nm != "C2_Rw")
    C3 = all(pl["recording"][nm] == pl["main"][nm] for nm in six)
    mi = [DONORS.index(-j) for j in DONORS]

    def mir(s):
        return "".join(s[mi[k]] for k in range(8))
    C4 = (all(sorted(mirror(k) for k in regs[nm]) == regs[nm] for nm in six)
          and all(mir(s) == s for nm in six + ["FULL"] for s in pl["main"][nm])
          and all(mir(pl["c2"][nm]) == pl["c2_mirror"][nm] for nm in c2)
          and all(step([v[mirror(k)] for k in range(64)]) == [step(v)[mirror(k)] for k in range(64)]
                  for v in [e(k) for k in range(64)])
          and all(ROWS[ROW_SPEC.index((-j, s))] == [ROWS[ROW_SPEC.index((j, s))][m32(-k)] for k in range(N_SITES)]
                  for (j, s) in ROW_SPEC))
    C5 = len(pass_set(pl["c5"]["R_out"])) > 0
    C6 = not FAIL
    controls = {"C1": C1, "C2": C2, "C3": C3, "C4": C4, "C5": C5, "C6": C6}
    report["controls"] = controls

    passing = {nm: pass_set(pl["main"][nm]) for nm in six}
    report["passing_horizons"] = passing
    report["c5_passing_horizons"] = pass_set(pl["c5"]["R_out"])
    report["ablation_passing_horizons"] = {nm: pass_set(pl["abl"][nm]) for nm in ("R_out", "R^J_1")}

    # Structural facts used in the paper reading (not part of the decision rule)
    st = {}
    m48 = [e(k) for k in range(64)]
    for _ in range(48):
        m48 = [step(v) for v in m48]
    st["M48_equals_translation_by_16"] = all(
        m48[k] == e(idx(k // N_SITES, (k % N_SITES) + 16)) for k in range(64))

    def omega(x, z):
        return (sum(x[j] * z[N_SITES + j] for j in range(N_SITES))
                - sum(x[N_SITES + j] * z[j] for j in range(N_SITES))) % 3
    basis = [e(k) for k in range(64)]
    st["M_preserves_symplectic_form"] = all(
        omega(step(x), step(z)) == omega(x, z) for x in basis for z in basis)
    # horizons at which y = (0, e_{+8}) (lambda = 0) certifies the failure of load +8 for R_out
    lc = []
    cols = [e(k) for k in range(64)]
    for T in range(1, n + 1):
        cols = [step(v) for v in cols]
        if all(cols[k][idx(1, 8)] == 0 for k in regs["R_out"]):
            lc.append(T)
    st["unit_certificate_load8_R_out_horizons"] = lc
    report["structural"] = st

    # Decision rule (preregistered), applied to verified data only
    if FAIL:
        verdict = "UNDECIDED: independent verification failed (%d defects); completed horizons only." % len(FAIL)
    elif not all(controls.values()):
        verdict = "VOID: control(s) not green: %s." % ", ".join(k for k, v in controls.items() if not v)
    elif passing["R_out"]:
        verdict = ("POSITIVE (transportable): R_out is a loading region at horizons %s of {1,...,%d}; "
                   "minimal horizon %d; witnesses verified on the full support."
                   % (passing["R_out"], n, min(passing["R_out"])))
    else:
        gs = [g for g in (0, 1, 2) if passing["R^J_%d" % g]]
        hs = [h for h in (0, 1) if passing["R^S_%d" % h]]
        verdict = ("NEGATIVE (hull-bound): R_out is a loading region at no horizon T in {1,...,%d}; "
                   "every one of the %d failed load tests carries a dual certificate verified through the "
                   "12 rebuilt rows. Sharpest localization established: R^J_g passes at some horizon for "
                   "g in %s (largest %s); R^S_h passes at some horizon for h in %s (largest %s)."
                   % (n, sum(1 for T in range(1, n + 1) for j in DONORS if seen.get(("main", "R_out", T, j)) is False),
                      gs, max(gs) if gs else "none", hs, max(hs) if hs else "none"))
    report["verdict"] = verdict
    report["defects"] = FAIL
    print(json.dumps(report, indent=1, sort_keys=True))
    if out_path:
        with open(out_path, "w") as f:
            json.dump(report, f, indent=1, sort_keys=True)
            f.write("\n")
    sys.exit(0 if not FAIL else 1)


if __name__ == "__main__":
    main()
