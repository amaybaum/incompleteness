#!/usr/bin/env python3
"""Exact self-imaging in the linear second-order update at q = 2 (PLAN.md, sections 3-9).

Update (Main section 3.2): u'_x = sum_{z~x} u_z + v_x, v'_x = u_x over GF(2) on Z^3.
All arithmetic is GF(2) on bit-packed unsigned integers (bit i of a site word is the
response to basis seed i) or integer arithmetic modulo 2^16 (control C3). The verdict text
is generated from the control table and the subspace data. Deterministic stdout;
timings go to stderr.

Usage: python3 self_imaging.py
"""
import sys
import time
from fractions import Fraction

import numpy as np

KMAX = 6
DIRS = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
DNAME = ["+x", "-x", "+y", "-y", "+z", "-z"]
PAR = np.array([bin(w).count("1") & 1 for w in range(1 << 16)], dtype=np.uint8)
T0 = time.time()


def log(msg):
    print(f"[{time.time() - T0:7.1f}s] {msg}", file=sys.stderr, flush=True)


def assert_exact(*arrs):
    for a in arrs:
        assert a.dtype in (np.uint8, np.uint16, np.int64), a.dtype


# ---------------------------------------------------------------- GF(2) linear algebra
class Span:
    """Row space over GF(2) of linear functionals (ints) on the seed space."""

    def __init__(self, nb):
        self.nb = nb
        self.piv = {}

    def copy(self):
        s = Span(self.nb)
        s.piv = dict(self.piv)
        return s

    def add(self, w):
        w = int(w)
        while w:
            h = w.bit_length() - 1
            if h in self.piv:
                w ^= self.piv[h]
            else:
                self.piv[h] = w
                return True
        return False

    def add_many(self, ws):
        for w in ws:
            self.add(w)

    def rank(self):
        return len(self.piv)

    def kdim(self):
        return self.nb - self.rank()

    def canon(self):
        rows = dict(self.piv)
        for h in sorted(rows):
            for g in sorted(rows):
                if g != h and (rows[g] >> h) & 1:
                    rows[g] ^= rows[h]
        return tuple(sorted(rows.values()))

    def union(self, other):
        s = self.copy()
        s.add_many(other.piv.values())
        return s

    def members(self, seeds):
        ok = np.ones(seeds.shape, dtype=bool)
        for w in self.piv.values():
            ok &= PAR[seeds & w] == 0
        return ok


# ---------------------------------------------------------------- lattice dynamics
def nsum(a):
    s = np.zeros_like(a)
    for ax in range(3):
        s ^= np.roll(a, 1, axis=ax)
        s ^= np.roll(a, -1, axis=ax)
    return s


def step2(state):
    u, v = state
    return (nsum(u) ^ v, u)


def back2(state):
    u, v = state
    return (v, u ^ nsum(v))


def step1(state):
    return (nsum(state[0]),)


def init_state(nslices, L, o):
    st = [np.zeros((L, L, L), dtype=np.uint16) for _ in range(nslices)]
    for s in range(nslices):
        for b in range(8):
            bx, by, bz = b & 1, (b >> 1) & 1, (b >> 2) & 1
            st[s][o + bx, o + by, o + bz] |= np.uint16(1 << (8 * s + b))
    return tuple(st)


def cube(arr, o, lo, hi, off=(0, 0, 0)):
    return arr[o + lo + off[0]:o + hi + 1 + off[0],
               o + lo + off[1]:o + hi + 1 + off[1],
               o + lo + off[2]:o + hi + 1 + off[2]]


def distmask(r, rad):
    c = np.arange(-r, 2 + r)
    d1 = np.maximum(0, np.maximum(-c, c - 1))
    d = d1[:, None, None] + d1[None, :, None] + d1[None, None, :]
    return d <= rad


def margin_zero(state):
    for a in state:
        for ax in range(3):
            sl = np.take(a, [0, 1, a.shape[ax] - 2, a.shape[ax] - 1], axis=ax)
            if sl.any():
                return False
    return True


def score(rule, k, extra=0, run_c5=False):
    """Scores one rule at scale k. Returns per-copy constraint spans and control flags."""
    nslices, stepf, nb = (2, step2, 16) if rule == "R2" else (1, step1, 8)
    n = 1 << k
    tmax = n
    T = n + tmax
    o = T + 2 + extra
    L = 2 * T + 6 + 2 * extra
    st = init_state(nslices, L, o)
    st0 = st
    assert_exact(*st)
    stored = {}
    margin_ok = True
    cone = {j: [] for j in range(6)}      # cumulative spans for t = 0..stop
    cur = {j: Span(nb) for j in range(6)}
    alive = {j: True for j in range(6)}
    full = {}
    for tick in range(T + 1):
        if tick > 0:
            st = stepf(st)
        assert_exact(*st)
        margin_ok &= margin_zero(st)
        if tick <= tmax:
            r = tick + 1
            stored[tick] = [cube(a, o, -r, 1 + r).copy() for a in st]
        if tick == n:
            m = distmask(1, 1)
            for j, d in enumerate(DIRS):
                off = tuple(n * x for x in d)
                sp = Span(nb)
                for s in range(nslices):
                    diff = cube(st[s], o, -1, 2, off) ^ stored[0][s][:, :, :]
                    sp.add_many(np.unique(diff[m]))
                full[j] = sp
        if tick >= n:
            t = tick - n
            r = t + 1
            m = distmask(r, t)
            for j, d in enumerate(DIRS):
                if not alive[j]:
                    continue
                off = tuple(n * x for x in d)
                words = []
                for s in range(nslices):
                    diff = cube(st[s], o, -r, 1 + r, off) ^ stored[t][s]
                    words.append(np.unique(diff[m]))
                cur[j].add_many(np.unique(np.concatenate(words)))
                cone[j].append(cur[j].copy())
                if cur[j].kdim() == 0:
                    alive[j] = False
    c5 = None
    if run_c5:
        b = st
        for _ in range(T):
            b = back2(b)
        c5 = all(np.array_equal(x, y) for x, y in zip(b, st0))
    return dict(n=n, tmax=tmax, tP=n - 2, nb=nb, cone=cone, full=full,
                margin_ok=margin_ok, c5=c5, L=L)


def cone_at(res, j, t):
    ch = res["cone"][j]
    if t < len(ch):
        return ch[t]
    return ch[-1]  # chain stopped at K = {0}; it stays {0}


def window(res, j):
    """dim K_cone(j, t) for t = 0 .. stop (the chain is nested, so dims are nonincreasing)."""
    return [c.kdim() for c in res["cone"][j]]


# ---------------------------------------------------------------- controls
def control_c1():
    ok = True
    for k in (1, 2, 3):
        n = 1 << k
        o = n + 2
        L = 2 * n + 6
        st = init_state(2, L, o)
        u0, v0 = st
        for _ in range(n):
            st = step2(st)
        assert_exact(*st)
        # backward-orbit term P M^n P z: forward response of basis P(e_i) = e_{i^8}, then slice swap
        sw = lambda a: ((a >> 8) | (a << 8)).astype(np.uint16)
        bu, bv = sw(st[1]), sw(st[0])
        cu = np.zeros_like(u0)
        cv = np.zeros_like(v0)
        for d in DIRS:
            cu ^= np.roll(u0, tuple(n * x for x in d), axis=(0, 1, 2))
            cv ^= np.roll(v0, tuple(n * x for x in d), axis=(0, 1, 2))
        ok &= np.array_equal(st[0], cu ^ bu) and np.array_equal(st[1], cv ^ bv)
        ok &= margin_zero(st)
    return ok


def control_c2():
    ok = True
    for k in (1, 2):
        n = 1 << k
        N = 2 * n
        st = init_state(2, N, 0)
        for _ in range(n):
            st = step2(st)
        sw = lambda a: ((a >> 8) | (a << 8)).astype(np.uint16)
        bu, bv = sw(st[1]), sw(st[0])
        ok &= np.array_equal(st[0], bu) and np.array_equal(st[1], bv)
    return ok


def control_c3():
    """Rule Q mod 2^16 on background c = 2^15, single-site amplitude 1 in the current slice."""
    c = 1 << 15
    mod = 1 << 16
    R = 2 ** KMAX + 2
    o = R
    L = 2 * R + 2
    cur = np.full((L, L, L), c, dtype=np.int64)
    prev = np.full((L, L, L), c, dtype=np.int64)
    cur[o, o, o] = c + 1
    seed = cur[o - 1:o + 3, o - 1:o + 3, o - 1:o + 3].copy()
    seedp = prev[o - 1:o + 3, o - 1:o + 3, o - 1:o + 3].copy()
    reported = False
    spread = False
    period = []
    for tick in range(1, 2 ** (KMAX + 1) + 1):
        s = np.zeros_like(cur)
        for ax in range(3):
            s += np.roll(cur, 1, axis=ax) + np.roll(cur, -1, axis=ax)
        nxt = ((s + 1) // 3 - prev) % mod
        prev, cur = cur, nxt
        assert_exact(cur, prev)
        dev = cur - c
        dev[o, o, o] = 0
        devp = prev - c
        devp[o, o, o] = 0
        if dev.any() or devp.any():
            spread = True
        if tick <= 4:
            period.append(int(cur[o, o, o] - c))
        for k in range(1, KMAX + 1):
            if tick != (1 << k):
                continue
            n = 1 << k
            for d in DIRS:
                ox, oy, oz = (o + n * d[0], o + n * d[1], o + n * d[2])
                a = cur[ox - 1:ox + 3, oy - 1:oy + 3, oz - 1:oz + 3]
                b = prev[ox - 1:ox + 3, oy - 1:oy + 3, oz - 1:oz + 3]
                if np.array_equal(a[1:3, 1:3, 1:3], seed[1:3, 1:3, 1:3]) and \
                        np.array_equal(b[1:3, 1:3, 1:3], seedp[1:3, 1:3, 1:3]):
                    reported = True
    return (not reported) and (not spread), period


# ---------------------------------------------------------------- cross-check
def cross_check(seed):
    """Unpacked uint8 simulation of single seeds (the given joint seed and the non-member
    seed 0x1); tests G-full and G-cone(tau_P) for every copy and compares with the
    bit-packed scorer's membership (k = 1..4)."""
    if seed is None:
        return False
    return cross_one(seed) and cross_one(1)


def cross_one(seed):
    ok = True
    for k in range(1, 5):
        n = 1 << k
        T = 2 * n
        o = T + 2
        L = 2 * T + 6
        u = np.zeros((L, L, L), dtype=np.uint8)
        v = np.zeros((L, L, L), dtype=np.uint8)
        for b in range(8):
            p_ = (o + (b & 1), o + ((b >> 1) & 1), o + ((b >> 2) & 1))
            u[p_] = (seed >> b) & 1
            v[p_] = (seed >> (8 + b)) & 1
        hist = [(u.copy(), v.copy())]
        for _ in range(T):
            u, v = (nsum(u) ^ v), u
            hist.append((u.copy(), v.copy()))
        res = score("R2", k)
        for j, d in enumerate(DIRS):
            sh = tuple(n * x for x in d)
            # G-full: C_j^(1) at tick n equals the translate of B^(1) at tick 0
            m1 = distmask(1, 1)
            a = [cube(x, o, -1, 2, sh)[m1] for x in hist[n]]
            b = [cube(x, o, -1, 2)[m1] for x in hist[0]]
            gf = all(np.array_equal(p, q) for p, q in zip(a, b))
            gc = True
            for t in range(n - 1):
                mt = distmask(t + 1, t)
                a = [cube(x, o, -t - 1, t + 2, sh)[mt] for x in hist[n + t]]
                b = [cube(x, o, -t - 1, t + 2)[mt] for x in hist[t]]
                gc &= all(np.array_equal(p, q) for p, q in zip(a, b))
            sd = np.array([seed], dtype=np.int64)
            ok &= gf == bool(res["full"][j].members(sd)[0])
            ok &= gc == bool(cone_at(res, j, res["tP"]).members(sd)[0])
    return ok


# ---------------------------------------------------------------- ledger
def ledger(k, copies=range(6)):
    n = 1 << k
    tP = n - 2
    R1, R2 = n + 2 * tP, n + 1
    Rm = max(R1, R2)
    span = n + Rm + 1
    c = np.arange(-span, 2 + span)
    d1 = lambda x: np.maximum(0, np.maximum(-x, x - 1))
    total = 0
    single = 0
    maxd = 0
    bound = 2 * n + 2 * n + 2
    Y = c[:, None]
    Z = c[None, :]
    for x in c:
        uni = np.zeros((c.size, c.size), dtype=bool)
        for j in copies:
            d = DIRS[j]
            dd = d1(x - n * d[0]) + d1(Y - n * d[1]) + d1(Z - n * d[2])
            m = (dd <= R1) | (dd <= R2)
            uni |= m
            if j == copies[0]:
                mb = m & ~((d1(x) == 0) & (d1(Y) == 0) & (d1(Z) == 0))
                single += int(mb.sum())
        inB = (d1(x) == 0) & (d1(Y) == 0) & (d1(Z) == 0)
        uni &= ~inB
        total += int(uni.sum())
        if uni.any():
            db = d1(x) + d1(Y) + d1(Z)
            maxd = max(maxd, int(db[uni].max()))
    assert maxd <= bound
    return dict(R1=R1, R2=R2, total=total, single=single, maxd=maxd, bound=bound)


# ---------------------------------------------------------------- criteria
def criteria(results, nb, ks, seeds=None):
    if seeds is None:
        seeds = np.arange(0, 1 << nb, dtype=np.int64)
    seeds = seeds[seeds != 0]  # criteria are scored on nonzero seeds only
    levels = ["G-site", "G-cone(tau_P)", "G-full"]
    mem = {}
    for lv in levels:
        for k in ks:
            res = results[k]
            for j in range(6):
                if lv == "G-site":
                    sp = cone_at(res, j, 0)
                elif lv == "G-cone(tau_P)":
                    sp = cone_at(res, j, res["tP"])
                else:
                    sp = res["full"][j]
                mem[lv, k, j] = sp.members(seeds)
    pmem = {(k, j): mem["G-cone(tau_P)", k, j] for k in ks for j in range(6)}
    out = {}
    for lv in levels:
        G = {k: any(mem[lv, k, j].any() for j in range(6)) for k in ks}
        S = {k: any((mem[lv, k, j] & mem[lv, k, i]).any()
                    for j in range(6) for i in range(j + 1, 6)) for k in ks}
        cnt = sum(np.logical_or.reduce([mem[lv, k, j] for j in range(6)]).astype(int) for k in ks)
        R = bool((cnt >= 2).any())
        P = {k: any(pmem[k, j].any() for j in range(6)) for k in ks if k >= 2}
        # same seed at every tested k: at least two copies meeting the level and, for k >= 2,
        # the persistence window tau_P on those same copies
        joint = np.ones(seeds.shape, dtype=bool)
        maxcop = {}
        for k in ks:
            ncop = sum((mem[lv, k, j] & (pmem[k, j] if k >= 2 else True)).astype(int)
                       for j in range(6))
            joint &= ncop >= 2
            maxcop[k] = int(sum(mem[lv, k, j].astype(int) for j in range(6)).max()) if seeds.size else 0
        out[lv] = dict(G=G, S=S, R=R, P=P, joint=int(joint.sum()), maxcop=maxcop,
                       jointseeds=[int(x) for x in seeds[joint]])
        if seeds.size == 0:
            out[lv] = dict(G={k: False for k in ks}, S={k: False for k in ks}, R=False,
                           P={k: False for k in ks if k >= 2}, joint=0, maxcop={}, jointseeds=[])
    return out


def first_fail(c, ks):
    if not all(c["G"].values()):
        return "G"
    if not all(c["S"].values()):
        return "S"
    if not c["R"]:
        return "R"
    if not all(c["P"].values()):
        return "P"
    if c["joint"] == 0:
        return "joint (no single seed meets G, S, R, P at every tested k)"
    return None


def main():
    out = []
    p = out.append
    p("# self_imaging.py: exact GF(2) scoring, linear second-order update at q = 2")
    controls = {}
    controls["C1"] = control_c1(); log("C1")
    controls["C2"] = control_c2(); log("C2")
    c3ok, c3per = control_c3(); controls["C3"] = c3ok and c3per == [0, -1, 0, 1]; log("C3")
    p(f"C3 seed amplitude at ticks 1..4: {c3per}")

    ks = list(range(1, KMAX + 1))
    R2 = {}
    P1 = {}
    for k in ks:
        R2[k] = score("R2", k, run_c5=True); log(f"R2 k={k}")
        P1[k] = score("P1", k); log(f"P1 k={k}")
    controls["C5"] = all(R2[k]["c5"] for k in ks)
    # C6: parity rule, full 8-dim at G-site and G-full, window >= 2^k - 2
    c6 = True
    p("## C6 positive control: first-order parity rule")
    for k in ks:
        res = P1[k]
        for j in range(6):
            dims = window(res, j)
            win = max([t for t, dd in enumerate(dims) if dd == 8], default=-1)
            c6 &= dims[0] == 8 and res["full"][j].kdim() == 8 and win >= res["tP"]
        dims0 = window(res, 0)
        win0 = max([t for t, dd in enumerate(dims0) if dd == 8], default=-1)
        p(f"k={k}: G-site dim {dims0[0]}, G-full dim {res['full'][0].kdim()}, "
          f"all-seed G-cone window {win0} (tau_P = {res['tP']}), copy +x; all six copies checked")
    controls["C6"] = c6
    # C7: margins at every tick, and boxes L vs L+2 for k = 1, 2
    c7 = all(R2[k]["margin_ok"] for k in ks) and all(P1[k]["margin_ok"] for k in ks)
    for k in (1, 2):
        alt = score("R2", k, extra=1)
        c7 &= alt["margin_ok"]
        for j in range(6):
            c7 &= alt["full"][j].canon() == R2[k]["full"][j].canon()
            c7 &= len(alt["cone"][j]) == len(R2[k]["cone"][j])
            c7 &= all(a.canon() == b.canon() for a, b in zip(alt["cone"][j], R2[k]["cone"][j]))
    controls["C7"] = c7
    log("C7")
    crit = criteria(R2, 16, ks)
    zc = criteria(R2, 16, ks, seeds=np.array([0], dtype=np.int64))
    controls["C4"] = all(not any(c["G"].values()) and not any(c["S"].values()) and not c["R"]
                         and not any(c["P"].values()) and c["joint"] == 0 for c in zc.values())

    p("## Controls")
    for cid in ["C1", "C2", "C3", "C4", "C5", "C6", "C7"]:
        p(f"{cid}: {'green' if controls[cid] else 'RED'}")
    green = all(controls.values())

    p("## Subspace dimensions, linear second-order update (seed space dim 16)")
    for k in ks:
        res = R2[k]
        p(f"k={k}: n={res['n']}, tau_P={res['tP']}, tau_max={res['tmax']}, box side {res['L']}")
        for j in range(6):
            dims = window(res, j)
            stop = len(dims) - 1
            p(f"  copy {DNAME[j]}: dim K_site={dims[0]}, dim K_full={res['full'][j].kdim()}, "
              f"dim K_cone(t) for t=0..{stop}: {dims}"
              + (" (stopped at K={0})" if dims[-1] == 0 else " (reached tau_max)"))
        sp_site = [(DNAME[j], DNAME[i], cone_at(res, j, 0).union(cone_at(res, i, 0)).kdim())
                   for j in range(6) for i in range(j + 1, 6)]
        sp_full = [(DNAME[j], DNAME[i], res["full"][j].union(res["full"][i]).kdim())
                   for j in range(6) for i in range(j + 1, 6)]
        sp_cone = [(DNAME[j], DNAME[i],
                    cone_at(res, j, res["tP"]).union(cone_at(res, i, res["tP"])).kdim())
                   for j in range(6) for i in range(j + 1, 6)]
        p(f"  pair dims G-site: " + ", ".join(f"{a}&{b}:{d}" for a, b, d in sp_site))
        p(f"  pair dims G-full: " + ", ".join(f"{a}&{b}:{d}" for a, b, d in sp_full))
        p(f"  pair dims G-cone(tau_P): " + ", ".join(f"{a}&{b}:{d}" for a, b, d in sp_cone))
        # canonical constraint rows of +x copy at G-site and G-full
        p(f"  K_site(+x) constraint rows: {[hex(w) for w in cone_at(res, 0, 0).canon()]}")
        p(f"  K_full(+x) constraint rows: {[hex(w) for w in res['full'][0].canon()]}")

    p("## Criteria")
    for lv, c in crit.items():
        p(f"{lv}: G={c['G']} S={c['S']} R={c['R']} P(k>=2, window tau_P)={c['P']} "
          f"nonzero seeds meeting G,S,R,P on the same copies at every k={c['joint']}; "
          f"max copies per seed {c['maxcop']}")
    js = crit["G-full"]["jointseeds"]
    p(f"G-full joint seeds (bit i<8: u0 at site i; bit 8+i: v0 at site i; site i = x+2y+4z): "
      f"{[hex(x) for x in js]}")
    xok = cross_check(js[0] if js else None)
    p(f"X1 independent unpacked single-seed check of seed {hex(js[0]) if js else None}: "
      f"{'agrees' if xok else 'DISAGREES'}")

    sd = np.array([js[0]], dtype=np.int64) if js else None
    cop = [j for j in range(6) if js and R2[KMAX]["full"][j].members(sd)[0]]
    p(f"copies of seed {hex(js[0]) if js else None} at G-full (k={KMAX}): {[DNAME[j] for j in cop]}")
    p("## Resource ledger (Z_k = union over the scored copies of C_j^(n+2 tau_P) and C_j^(n+1), minus B)")
    for k in ks:
        lg = ledger(k, list(range(6)))
        p(f"k={k}: radii {lg['R1']}, {lg['R2']}; six copies: |Z_k| = {lg['total']} blank sites, "
          f"{Fraction(lg['total'], 6)} per copy; single-copy region {lg['single']}; "
          f"max distance from B {lg['maxd']} <= bound {lg['bound']}")
        if cop:
            lg = ledger(k, cop)
            p(f"      copies {[DNAME[j] for j in cop]} of seed {hex(js[0])}: |Z_k| = {lg['total']} "
              f"blank sites, {Fraction(lg['total'], len(cop))} per copy produced")
    log("ledger")

    p("## Verdict")
    if not green:
        p("VOID: a control is red.")
    else:
        pos = [lv for lv in ("G-cone(tau_P)", "G-full") if crit[lv]["joint"] > 0]
        anyG = any(any(c["G"].values()) for c in crit.values())
        link = {"G": "L1", "S": "L2", "R": "L3", "P": "L4"}
        if pos:
            p(f"POSITIVE, scoped (k = 1..{KMAX}): levels {pos}; linear update assumed; "
              f"seed and quiet region supplied; classed relocation (#1147 Q8).")
            p("First unsupported link: L6 (physical source of the seed and the quiet region).")
        elif anyG:
            p("PARTIAL.")
            for lv, c in crit.items():
                ff = first_fail(c, ks)
                p(f"  {lv}: first failing criterion: {ff}; link {link.get(ff, 'L4')}")
        else:
            p(f"NEGATIVE, bounded: every K trivial for k <= {KMAX} at every level.")
            p("First unsupported link: L1.")
    sys.stdout.write("\n".join(out) + "\n")
    log("done")


if __name__ == "__main__":
    main()
