"""CTRL-COH-2 (#865) computation, plan §3 (finite evidence only) and controls K1, K2, K5, K7.

Usage:  nice -n 10 python3 cc2.py OUTDIR
Writes OUTDIR/primary.json. Every verdict-bearing quantity is an integer or a Fraction (as a
string). Conventions follow CTRL-COH comp/ctrlcoh.py: ring of L cells; a second-order state
carries the previous layer in digits 0..L-1 and the current layer in digits L..2L-1 (little
endian); one step is x(t+1) = F(l, c, r) - x(t-1) with the table indexed l*4 + c*2 + r;
block-permutation rules act on even then odd pairs; words are applied left to right.
"""
import itertools
import json
import math
import sys
import time
from fractions import Fraction as Fr

import numpy as np

from groups import (SchreierSims, alt_delta, bfs_elements, compose, displacement, inverse,
                    jordan_cycle, primitivity, primitivity_translations, transitive)

PRIORS = {"hres": None, "1/3": Fr(1, 3), "2/3": Fr(2, 3)}   # q = 2, P(1) = w; rho = 1, 2, 2
WINDOWS_SO = [(2, 1), (2, 2), (2, 3), (3, 1), (3, 2)]
WINDOWS_BP = [(2, 1), (2, 2), (2, 3), (2, 4), (3, 2), (3, 4)]
T_PRIM, T_SS, T_BFS = 300, 60, 60
BFS_MAXLEN = 12
ENUM_MAX = 200000


def so_table(fun):
    return [fun(l, c, r) for l in range(2) for c in range(2) for r in range(2)]


def named_rules():
    # R3: rules() of CTRL-COH at 4361bbee lists 24 q=2 block permutations, then the 256 q=2
    # second-order tables in itertools.product order; so2-43 is table 43 - 24 = 19.
    r3 = list(list(itertools.product(range(2), repeat=8))[43 - 24])
    assert r3 == so_table(lambda l, c, r: c & (l | r))
    return {
        "R1": {"form": "so", "q": 2, "f": so_table(lambda l, c, r: l | r)},
        "R2": {"form": "so", "q": 2, "f": so_table(lambda l, c, r: l & r)},
        "R3": {"form": "so", "q": 2, "f": r3, "ctrlcoh_id": "so2-43"},
        "BP-swap": {"form": "bp", "q": 2, "perm": [0, 2, 1, 3]},
        "LIN": {"form": "so", "q": 2, "f": so_table(lambda l, c, r: l ^ r)},
    }


class Ring:
    def __init__(self, rule, L):
        self.rule, self.L = rule, L
        self.layers = 1 if rule["form"] == "bp" else 2
        self.nbits = self.layers * L
        self.n = 1 << self.nbits
        x = np.arange(self.n, dtype=np.int64)
        self.D = ((x[:, None] >> np.arange(self.nbits)) & 1).astype(np.int64)
        self.pw = (1 << np.arange(self.nbits)).astype(np.int64)

    def enc(self, D):
        return (D * self.pw).sum(1)

    def cur(self, j):
        return (self.layers - 1) * self.L + (j % self.L)

    def phi(self):
        D = self.D.copy()
        L = self.L
        if self.rule["form"] == "bp":
            perm = np.array(self.rule["perm"])
            for par in (0, 1):
                for a in range(par, L, 2):
                    b = (a + 1) % L
                    if L == 1:
                        continue
                    k = perm[D[:, a] * 2 + D[:, b]]
                    D[:, a], D[:, b] = k // 2, k % 2
            return self.enc(D)
        f = np.array(self.rule["f"])
        prev, cur = D[:, :L], D[:, L:]
        left, right = np.roll(cur, 1, axis=1), np.roll(cur, -1, axis=1)
        new = (f[left * 4 + cur * 2 + right] - prev) % 2
        return self.enc(np.concatenate([cur, new], axis=1))

    def flip(self, j):
        return np.arange(self.n, dtype=np.int64) ^ (1 << self.cur(j))

    def gens(self, cls):
        ph = self.phi()
        if cls == "O0":
            return {"p": ph, "i": self.flip(0)}
        g = {"p": ph}
        for j in range(self.L):
            g[f"x{j}"] = self.flip(j)
        return g

    def coarse(self, cg, L0, m):
        C = self.D[:, self.cur(0):self.cur(0) + self.L] if self.layers == 2 else self.D
        y = np.zeros(self.n, dtype=np.int64)
        for j in range(L0):
            blk = C[:, j * m:(j + 1) * m].sum(1)
            y += ((blk > 0) if cg == "occ" else (blk % 2)).astype(np.int64) << j
        return y, 1 << L0

    def weights(self, cls):
        if PRIORS[cls] is None:
            return np.ones(self.n, dtype=np.int64)
        w = PRIORS[cls]
        site = np.array([w.denominator - w.numerator, w.numerator], dtype=np.int64)
        W = np.ones(self.n, dtype=np.int64)
        for b in range(self.nbits):
            W = W * site[self.D[:, b]]
        return W


def is_affine(ring, p):
    z = p[0]
    img = [p[1 << i] ^ z for i in range(ring.nbits)]
    pred = np.zeros(ring.n, dtype=np.int64) ^ z
    for i in range(ring.nbits):
        pred = pred ^ (((np.arange(ring.n) >> i) & 1) * img[i])
    return bool((pred == p).all())


def enumerate_group(ss, n, visit, limit):
    """Visit every element of the group with BSGS ss (order <= limit)."""
    levels = [list(ss.T[i].values()) for i in range(len(ss.B))]
    count = 0

    def rec(i, g):
        nonlocal count
        if i < 0:
            visit(g)
            count += 1
            return
        for t in levels[i]:
            rec(i - 1, compose(g, t))
    rec(len(levels) - 1, np.arange(n, dtype=np.int64))
    return count


def analyse(name, rule, L0, m, cls):
    L = L0 * m
    ring = Ring(rule, L)
    G = ring.gens(cls)
    gl = list(G.values())
    n = ring.n
    rec = {"rule": name, "L0": L0, "m": m, "O": cls, "degree": n}
    rec["affine_generators"] = all(is_affine(ring, g) for g in gl)
    rec["transitive"] = transitive(gl, n)
    t0 = time.time()
    if cls == "O1":
        # O1 contains every translation (current flips; previous ones by the identity of §1)
        prim, wb = primitivity_translations(gl, ring.nbits, T_PRIM)
        rec["primitivity_method"] = "translation-closure"
        if n <= 256:
            rec["primitive_atkinson_check"] = primitivity(gl, n, T_PRIM)[0]
    elif n <= 1024:
        prim, wb = primitivity(gl, n, T_PRIM) if rec["transitive"] else (False, None)
        rec["primitivity_method"] = "atkinson"
    else:
        prim, wb = None, None
        rec["primitivity_method"] = "not computed (degree above 1024, budget)"
    rec["primitive"] = prim
    rec["t_prim"] = round(time.time() - t0, 1)
    t0 = time.time()
    ss = SchreierSims(gl, n, T_SS)
    order = ss.order()
    rec["order"] = None if order is None else str(order)
    rec["t_ss"] = round(time.time() - t0, 1)
    # BFS over words in the generators and phi^-1
    bg = gl + [inverse(G["p"])]
    t0 = time.time()
    cap = 200000 if n <= 256 else 12000
    els, depth = bfs_elements(bg, n, BFS_MAXLEN, cap, time.time() + T_BFS)
    rec["bfs_elements"], rec["bfs_depth_complete"] = len(els), depth
    rec["t_bfs"] = round(time.time() - t0, 1)
    jl = 0
    for _, p in els:
        jl = jordan_cycle(p)
        if jl:
            break
    rec["jordan_prime_cycle"] = jl
    fact = math.factorial(n)
    alt = False
    if prim and jl:
        alt = True
    if order is not None and order in (fact, fact // 2):
        alt = True
    rec["alt_identified"] = alt
    if order is not None and not alt:
        rec["alt_excluded_by_order"] = order < fact // 2
    rec["delta"] = {}
    setups = {}
    for cg in ("occ", "sum"):
        ylab, nY = ring.coarse(cg, L0, m)
        for pc in PRIORS:
            W = ring.weights(pc)
            fW = np.rint(np.bincount(ylab, weights=W.astype(np.float64),
                                     minlength=nY)).astype(np.int64)
            setups[f"{cg}/{pc}"] = (ylab, W, fW)
    if alt:
        for key, (ylab, W, fW) in setups.items():
            rec["delta"][key] = {"value": str(alt_delta(ylab, W, fW)), "method": "alt-formula"}
    elif order is not None and order <= ENUM_MAX:
        best = {k: None for k in setups}

        def visit(g):
            for k, (ylab, W, fW) in setups.items():
                d = displacement(g, ylab, W, fW)
                if d is not None and (best[k] is None or d < best[k]):
                    best[k] = d
        enumerate_group(ss, n, visit, ENUM_MAX)
        for k in setups:
            rec["delta"][k] = {"value": None if best[k] is None else str(best[k]),
                               "method": "enumeration"}
    else:
        for key, (ylab, W, fW) in setups.items():
            best, blen = None, None
            for Lw, p in els:
                d = displacement(p, ylab, W, fW)
                if d is not None and (best is None or d < best):
                    best, blen = d, Lw
            rec["delta"][key] = {"value": None if best is None else str(best),
                                 "method": "word-search-upper-bound", "witness_length": blen}
    return rec


# ---------------------------------------------------------------- controls

def perm_from_cycles(n, cycles):
    p = np.arange(n, dtype=np.int64)
    for c in cycles:
        for i in range(len(c)):
            p[c[i]] = c[(i + 1) % len(c)]
    return p


def k1():
    out = {}
    ok = True
    for L0, m in ((2, 2), (2, 3), (2, 4), (3, 2)):
        n = L0 * m
        shift = np.roll(np.arange(n), 1)         # position x -> x+1
        ylab = np.arange(n) // m
        W = np.ones(n, dtype=np.int64)
        fW = np.bincount(ylab, minlength=L0)
        p = np.arange(n)
        for k in range(1, m + 1):
            p = shift[p]
            d = displacement(p, ylab, W, fW)
            ok &= d == Fr(k, m)
    out["shift_sector"] = ok
    c15 = perm_from_cycles(16, [list(range(15))])
    t3 = perm_from_cycles(16, [[13, 14, 15]])
    prim, _ = primitivity([c15, t3], 16, 60)
    ss = SchreierSims([c15, t3], 16, 60)
    els, _ = bfs_elements([c15, t3, inverse(c15)], 16, 3, 1000, time.time() + 30)
    jl = max((jordan_cycle(p) for _, p in els), default=0)
    out["planted_alt16"] = bool(prim and jl and ss.order() == math.factorial(16) // 2)
    ok2 = True
    for f in (2, 4, 8):
        n = 2 * f
        ylab = np.arange(n) // f
        tr = perm_from_cycles(n, [[0, f]])
        ssx = SchreierSims([tr], n, 10)
        best = [None]
        W = np.ones(n, dtype=np.int64)
        fW = np.bincount(ylab, minlength=2)

        def visit(g):
            d = displacement(g, ylab, W, fW)
            if d is not None and (best[0] is None or d < best[0]):
                best[0] = d
        enumerate_group(ssx, n, visit, 10)
        ok2 &= best[0] == Fr(1, f)
    out["planted_transposition"] = ok2
    out["green"] = out["shift_sector"] and out["planted_alt16"] and out["planted_transposition"]
    return out


def agl_order(M):
    o = 2 ** M
    for i in range(M):
        o *= 2 ** M - 2 ** i
    return o


def lin_perm(A, b, M):
    n = 1 << M
    p = np.zeros(n, dtype=np.int64)
    for x in range(n):
        v = [(x >> i) & 1 for i in range(M)]
        w = [(sum(A[r][c] * v[c] for c in range(M)) + b[r]) % 2 for r in range(M)]
        p[x] = sum(w[i] << i for i in range(M))
    return p


def k2_planted():
    gens = [lin_perm([[1, 1, 0], [0, 1, 0], [0, 0, 1]], [0, 0, 0], 3),
            lin_perm([[0, 1, 0], [0, 0, 1], [1, 0, 0]], [0, 0, 0], 3),
            lin_perm([[1, 0, 0], [0, 1, 0], [0, 0, 1]], [1, 0, 0], 3)]
    prim, _ = primitivity(gens, 8, 10)
    o = SchreierSims(gens, 8, 10).order()
    return {"agl32_primitive": prim, "agl32_order": o,
            "green": bool(prim and o == 1344 and o < math.factorial(8) // 2)}


def k5():
    """T-A' non-vacuity on X = F_2^4, c(x) = (x0 + x1, x2 + x3) (block sum, L0 = 2, m = 2)."""
    M, n = 4, 16
    xs = np.arange(n)
    bit = lambda x, i: (x >> i) & 1
    c = lambda x: (bit(x, 0) ^ bit(x, 1)) | ((bit(x, 2) ^ bit(x, 3)) << 1)
    cx = c(xs)
    # A: x -> x + x0 e2 (linear; maps ker c element e0 + e1? use d = e0 + e1, c(A d) = ...)
    A = lin_perm([[1, 0, 0, 0], [0, 1, 0, 0], [1, 0, 1, 0], [0, 0, 0, 1]], [0, 0, 0, 0], M)
    # pi: fibre-preserving, non-affine: swap 0b0000 and 0b0011 (both in fibre (0,0))
    pi = perm_from_cycles(n, [[0, 3]])
    g = compose(A, pi)            # A then pi
    assert (c(pi) == cx).all()
    ker = [d for d in range(1, n) if c(d) == 0]

    def hyp(gp):
        cg = c(gp)
        for y in range(4):
            Fy = xs[cx == y]
            if (cg[Fy] == y).all():
                continue
            for d in ker:
                v = cg[Fy ^ d] ^ cg[Fy]
                if (v == v[0]).all() and v[0] != 0:
                    return True
        return False
    ring = type("R", (), {"nbits": M, "n": n})()
    W = np.ones(n, dtype=np.int64)
    fW = np.bincount(cx, minlength=4)
    dg = displacement(g, cx, W, fW)
    tr = perm_from_cycles(n, [[0, 1]])    # 0000 (fibre (0,0)) <-> 1000 (fibre (1,0))
    dt = displacement(tr, cx, W, fW)
    out = {"g_nonaffine": not is_affine(ring, g), "g_meets_hypothesis": hyp(g), "g_d0": str(dg),
           "transposition_meets_hypothesis": hyp(tr), "transposition_d0": str(dt)}
    out["green"] = (out["g_nonaffine"] and out["g_meets_hypothesis"] and dg >= Fr(1, 2)
                    and not out["transposition_meets_hypothesis"] and dt == Fr(1, 4))
    return out


def d1_scan(spec):
    """CTRL-COH D1 (comp/ctrlcoh.py at 4361bbee, `d1_scan`), restated: a real parameter,
    trigonometric function, complex number, or orthogonal or unitary matrix classes the
    specification as imported."""
    bad = []

    def walk(v, path):
        if v is None or isinstance(v, bool) or isinstance(v, int) or isinstance(v, Fr):
            return
        if isinstance(v, float) or isinstance(v, complex):
            bad.append(path)
            return
        if isinstance(v, str):
            if any(t in v.lower() for t in ("sin", "cos", "exp(", "unitary", "orthogonal", "sqrt")):
                bad.append(path)
            return
        if isinstance(v, dict):
            for k, x in v.items():
                walk(x, path + "/" + str(k))
            return
        if isinstance(v, (list, tuple)):
            for i, x in enumerate(v):
                walk(x, path + f"[{i}]")
            return
        bad.append(path)
    walk(spec, "")
    return bad


def k7(rules):
    res = {k: d1_scan(v) for k, v in rules.items()}
    res["priors"] = d1_scan({k: v for k, v in PRIORS.items()})
    planted = d1_scan({"f": [0.5, 1]})
    clean = all(not v for v in res.values())
    return {"scan": res, "planted_flagged": bool(planted), "green": clean and bool(planted)}


def r3_crosscheck(rule):
    """Recompute CTRL-COH's quantity for R3: min delta over words of length <= 6 in
    {phi, iota_0}, H-res, block sum, window (2, 2). Must equal 1/16."""
    ring = Ring(rule, 4)
    G = ring.gens("O0")
    words, _ = bfs_elements([G["p"], G["i"]], ring.n, 6, 10 ** 7, time.time() + 300)
    ylab, nY = ring.coarse("sum", 2, 2)
    W = np.ones(ring.n, dtype=np.int64)
    fW = np.bincount(ylab, minlength=nY)
    ds = [displacement(p, ylab, W, fW) for _, p in words]
    return str(min(d for d in ds if d is not None))


def main():
    out_dir = sys.argv[1]
    t00 = time.time()
    rules = named_rules()
    res = {"controls": {}, "cases": []}
    res["r3_crosscheck_min_delta_len6"] = r3_crosscheck(rules["R3"])
    res["controls"]["K1"] = k1()
    res["controls"]["K2_planted"] = k2_planted()
    res["controls"]["K5"] = k5()
    res["controls"]["K7"] = k7(rules)
    for name, rule in rules.items():
        wins = WINDOWS_BP if rule["form"] == "bp" else WINDOWS_SO
        for (L0, m) in wins:
            for cls in ("O0", "O1"):
                t0 = time.time()
                rec = analyse(name, rule, L0, m, cls)
                rec["t_total"] = round(time.time() - t0, 1)
                res["cases"].append(rec)
                print(f"[{time.time() - t00:8.1f}s] {name} {L0},{m} {cls} deg={rec['degree']} "
                      f"prim={rec['primitive']} order={rec['order']} alt={rec['alt_identified']}",
                      flush=True)
    # K2 on the affine controls: group-level delta >= Theorem A bound, |G| divides |AGL|
    k2 = {"cases": [], "green": res["controls"]["K2_planted"]["green"]}
    bound = {"sum/hres": Fr(1, 2), "sum/1/3": Fr(1, 5), "sum/2/3": Fr(1, 5),
             "occ/hres": Fr(1, 2), "occ/1/3": Fr(1, 3), "occ/2/3": Fr(1, 3)}
    for rec in res["cases"]:
        if rec["rule"] not in ("BP-swap", "LIN"):
            continue
        nbits = rec["degree"].bit_length() - 1
        div = None if rec["order"] is None else agl_order(nbits) % int(rec["order"]) == 0
        okd = all(v["value"] is None or Fr(v["value"]) >= bound[k] for k, v in rec["delta"].items())
        k2["cases"].append({"rule": rec["rule"], "L0": rec["L0"], "m": rec["m"], "O": rec["O"],
                            "order_divides_AGL": div, "delta_ge_bound": okd})
        k2["green"] &= okd and div is not False
    res["controls"]["K2"] = k2
    res["seconds"] = round(time.time() - t00, 1)
    with open(f"{out_dir}/primary.json", "w") as fh:
        json.dump(res, fh, indent=1, sort_keys=True)


if __name__ == "__main__":
    main()
