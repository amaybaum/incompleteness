#!/usr/bin/env python3
"""H-Bell #1060, state-dependent candidate plan 02-STATE-DEPENDENT-CANDIDATE-PLAN.md (SHA-256 4c7cc2d6...;
commit 5334b7ca), direct route of its Q-3: exact checks for the named conditional hypothesis H-SDC.

H-SDC (plan §3.1): one tick is U = T o X o W on the periodic box, with the field pair of rule Q at each site
and six moving register slots per site, each empty, free ('F') or linked (offset o, partner direction d').
Every equality below is decided in integers (mod 2**16 for the field), integer offsets and Fractions; no
floating-point value decides any statement.

Run from the repository root:
  python3 verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/hsdc_direct_checks.py
Exit status 0 iff every control and checkpoint holds and the chain class is computed. Verdict lines print
only over the controls that protect them (plan §8); the chain class is given by one function (plan §10).
"""
import contextlib
import hashlib
import importlib.util
import io
import os
import random
import sys
from collections import defaultdict
from fractions import Fraction as Fr

import numpy as np

# ============================================================ fixed parameters (plan §3.2, §3.4; C7)
Q16, CB = 2 ** 16, 2 ** 15        # field alphabet Z/2^16; uniform background value 2^15 on both slices
DIMS, DIMS_BIG = (128, 16, 16), (160, 18, 18)   # accepted box; faithfulness rerun box
CX = 40                           # launch centre (c_X, 0, 0)
TP, K = 0, 1                      # preparation cut t_p; window k
M_IP2 = 12                        # IP-2: second launch centred at c_X + 2m
MEDIA = (4, 8, 16)                # G: free registers in all six slots at the sites of mZ^3 within the box
SEED, NRAND = 20261202, 2 ** 14   # O-rev random check on the 4x2x2 box
RN = (1, 2)                       # G: mesoscopic radii r_N at which the R16 diagnostic is reported
TG = 30                           # G: horizon of the W2-packet crossing test (accepted Q0 horizon)
# Implementation readings, fixed before any joint record (C7); none changes a parameter of the plan:
#  - a wing's raw record is both field slices (phi(t_s), phi(t_s+1)) at its readout region, read at t_s+1;
#    the readout reads no slot; the score is (-1)^(phi(t_s+1) mod 2) at the endpoint site of t_s;
#  - wings are tracked along their registers' trajectories (T moves a slot one edge per tick);
#  - second rounds (N, K10, IP-1): first-round settings (x1, y1) and second-round settings (x2, y2) are
#    each uniform and independent; the second-round pre-setting variable is the complete state at t_s';
#  - IP-2: the middle record is both field slices at the meeting site and its six neighbours at the
#    meeting time; its classes are the distinct raw middle records;
#  - IP-4: the settings of A, B and C are uniform and independent; S_AB averages over C's setting and
#    S_AC over B's;
#  - dependence: a field edge j -> i at state s is confirmed by one single-component change of phi_j(t)
#    by +-3 that changes phi_i(t+1); absence of an edge is decided by the reading-set lemma of the result
#    note (an output at i depends only on components at the sites of its reading set R_i(s));
#  - K8: the link P* reaches at t = 2, supplied by hand at t_p.

HERE = os.path.dirname(os.path.abspath(__file__))
RESULTS = []
DIRS = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
DN = ["+x", "-x", "+y", "-y", "+z", "-z"]
Z3 = (0, 0, 0)


def load_accepted(name):
    spec = importlib.util.spec_from_file_location(name, os.path.join(HERE, "hbell_pair_checks.py"))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


ACC = load_accepted("hbell_acc")   # accepted analysis functions (d_check, ns_check, ...), used unchanged


def check(name, ok, info=""):
    RESULTS.append((name, bool(ok)))
    print(f"CHECK {name}: {'PASS' if ok else 'FAIL'}{('  ' + info) if info else ''}", flush=True)
    return bool(ok)


# ============================================================ H-SDC update (plan §3.1)
def vadd(a, b, dims):
    return tuple((x + y) % n for x, y, n in zip(a, b, dims))


def vneg(a, dims):
    return tuple((-x) % n for x, n in zip(a, dims))


def islink(c):
    return isinstance(c, tuple)


def nbsum(a):
    return sum(np.roll(a, sh, ax) for ax in (0, 1, 2) for sh in (1, -1))


def nsum(cu, sl):
    """Sum over d of phi_{n_d(i)}: n_d(i) = i+o for a link with o != 0 in slot (i,d), i+d otherwise."""
    dims = cu.shape
    S = nbsum(cu)
    for (site, d), c in sl.items():
        if islink(c) and c[0] != Z3:
            S[site] += cu[vadd(site, c[0], dims)] - cu[vadd(site, DIRS[d], dims)]
    return S


def W(st, qf):
    p, cu, sl = st
    return cu, (np.floor_divide(nsum(cu, sl) + 1, 3) - p) % qf, sl


def W_inv(st, qf):
    cu, nx, sl = st
    return (np.floor_divide(nsum(cu, sl) + 1, 3) - nx) % qf, cu, sl


def X(sl, dims, variant=False):
    """Pairwise involution sigma on (+d,-d) at every site and axis, with pointer rewrite. variant=True is
    K9's sigma': FF -> MM and MM -> MM."""
    bysite = defaultdict(dict)
    for (site, d), c in sl.items():
        bysite[site][d] = c
    perm, new, ev = {}, {}, []
    for site, ss in bysite.items():
        for ax in range(3):
            pd, md = 2 * ax, 2 * ax + 1
            cp, cm = ss.get(pd), ss.get(md)
            if cp == "F" and cm == "F":
                new[(site, pd)], new[(site, md)] = (Z3, md), (Z3, pd)
                ev.append(("form", site, ax))
            elif cp == (Z3, md) and cm == (Z3, pd):
                if not variant:
                    new[(site, pd)], new[(site, md)] = "F", "F"
                    ev.append(("recombine", site, ax))
            elif islink(cp) and cm == "F" and cp != (Z3, md):
                perm[(site, pd)], perm[(site, md)] = (site, md), (site, pd)
                ev.append(("transfer", site, ax))
            elif cp == "F" and islink(cm) and cm != (Z3, pd):
                perm[(site, pd)], perm[(site, md)] = (site, md), (site, pd)
                ev.append(("transfer", site, ax))
    out = {}
    for s, c in sl.items():
        if s in new:
            continue
        t = perm.get(s, s)
        if c == "F":
            out[t] = "F"
        else:
            P = (vadd(s[0], c[0], dims), c[1])
            out[t] = (c[0], perm.get(P, P)[1])     # transpositions are within a site: offsets unchanged
    out.update(new)
    return out, ev


def T(sl, dims, inverse=False):
    g = -1 if inverse else 1
    out = {}
    for (site, d), c in sl.items():
        ns = vadd(site, tuple(g * v for v in DIRS[d]), dims)
        if c == "F":
            out[(ns, d)] = "F"
        else:
            o, dp = c
            out[(ns, d)] = (tuple((oi + g * (a - b)) % n for oi, a, b, n in zip(o, DIRS[dp], DIRS[d], dims)), dp)
    return out


def symmetric(sl, dims):
    for (site, d), c in sl.items():
        if islink(c):
            P = (vadd(site, c[0], dims), c[1])
            if P == (site, d) or sl.get(P) != (vneg(c[0], dims), d):
                return False
    return True


STATS = {"uinv": 0, "uinv_fail": 0, "sym": 0, "sym_fail": 0}


def U(st, qf=Q16, variant=False, track=False):
    """One tick U = T o X o W. With track=True: checks U^-1 o U = id (C1) and link symmetry after each
    factor (C13), and returns the X events."""
    dims = st[1].shape
    p, cu, sl = W(st, qf)
    sx, ev = X(sl, dims, variant)
    out = (p, cu, T(sx, dims))
    if track:
        for s in (sl, sx, out[2]):
            STATS["sym"] += 1
            STATS["sym_fail"] += not symmetric(s, dims)
        STATS["uinv"] += 1
        STATS["uinv_fail"] += not same(U_inv(out, qf), st)
    return (out, ev) if track else out


def U_inv(st, qf=Q16):
    dims = st[1].shape
    sx, _ = X(T(st[2], dims, inverse=True), dims)
    return W_inv((st[0], st[1], sx), qf)


def same(a, b):
    return np.array_equal(a[0], b[0]) and np.array_equal(a[1], b[1]) and a[2] == b[2]


# ============================================================ reading sets and dependence
def landing(sl, src, d):
    """The slot whose content sigma places in (src, d), or None when sigma writes new content there
    (FF -> MM, MM -> FF). sigma's case is fixed by the pair at src alone."""
    pd, md = 2 * (d // 2), 2 * (d // 2) + 1
    cp, cm = sl.get((src, pd)), sl.get((src, md))
    if (cp == "F" and cm == "F") or (cp == (Z3, md) and cm == (Z3, pd)):
        return None
    if (islink(cp) and cm == "F" and cp != (Z3, md)) or (cp == "F" and islink(cm) and cm != (Z3, pd)):
        return (src, d ^ 1)
    return (src, d)


def reading_set(st, i):
    """R_i(s): sites whose components the outputs at i read under the rule text. Field: i and n_d(i) (slots
    at i give n_d). Slots: output slot (i,d) is the X-image at (i-d,d), transported; the landing content is
    fixed by the pair at i-d, and a landed link's pointer rewrite reads its partner's site."""
    p, cu, sl = st
    dims = cu.shape
    R = {i}
    for d in range(6):
        c = sl.get((i, d))
        R.add(vadd(i, c[0], dims) if (islink(c) and c[0] != Z3) else vadd(i, DIRS[d], dims))
        src = vadd(i, vneg(DIRS[d], dims), dims)
        R.add(src)
        L = landing(sl, src, d)
        if L is not None and islink(sl.get(L)):
            R.add(vadd(src, sl[L][0], dims))
    return R


def field_dep(st, i, j):
    """Single-component change of phi_j(t) by +-3 changes phi_i(t+1)."""
    p, cu, sl = st
    cu2 = cu.copy()
    cu2[j] = (cu2[j] + (3 if cu2[j] + 3 < Q16 else -3)) % Q16
    return W((p, cu, sl), Q16)[1][i] != W((p, cu2, sl), Q16)[1][i]


def gdist(a, b, dims):
    return sum(min((x - y) % n, (y - x) % n) for x, y, n in zip(a, b, dims))


def region(site, dims):
    return [site] + [vadd(site, d, dims) for d in DIRS]


def rdist(A, B, dims):
    return min(gdist(a, b, dims) for a in A for b in B)


def rec(st, sites):
    return tuple(int(v) for s in sites for v in (st[0][s], st[1][s]))


def score(st, site):
    return (-1) ** (int(st[1][site]) % 2)


def add1(st, site):
    cu = st[1].copy()
    cu[site] = (cu[site] + 1) % Q16
    return st[0], cu, st[2]


def lam_of(st):
    h = hashlib.sha256(st[0].tobytes() + st[1].tobytes() + repr(sorted(st[2].items())).encode())
    return h.hexdigest()[:16]


# ============================================================ configurations (plan §3.4)
def background(dims):
    return np.full(dims, CB, np.int64), np.full(dims, CB, np.int64)


def launch(slots, centre, ax, dims):
    """P* registers about centre along axis ax: (centre - e, +e) and (centre + e, -e)."""
    e = DIRS[2 * ax]
    slots[(vadd(centre, vneg(e, dims), dims), 2 * ax)] = "F"
    slots[(vadd(centre, e, dims), 2 * ax + 1)] = "F"


def pstar(sig, dims, sham=False, supplied=False, medium=None):
    p, cu = background(dims)
    c0 = (CX, 0, 0)
    cu[c0] = (cu[c0] + sig) % Q16
    sl = {}
    if supplied:                                          # K8: the t = 2 link of P*, supplied at t_p
        sl[((CX - 1, 0, 0), 1)] = ((2, 0, 0), 0)
        sl[((CX + 1, 0, 0), 0)] = (vneg((2, 0, 0), dims), 1)
    elif sham:                                            # K6: the -x register from c_X + 2
        sl[((CX - 1, 0, 0), 0)] = "F"
        sl[((CX + 2, 0, 0), 1)] = "F"
    else:
        launch(sl, c0, 0, dims)
    if medium:
        for x in range(0, dims[0], medium):
            for y in range(0, dims[1], medium):
                for z in range(0, dims[2], medium):
                    for d in range(6):
                        sl[((x, y, z), d)] = "F"
    return p, cu, sl


def traj(start, d, t, dims):
    return vadd(start, tuple(t * v for v in DIRS[d]), dims)


def wingA(t, dims, sham=False):
    return traj((CX + (2 if sham else 1), 0, 0), 1, t, dims)


def wingB(t, dims):
    return traj((CX - 1, 0, 0), 0, t, dims)


def first_sep(posA, posB, t0, dims, tmax=200):
    for t in range(t0, tmax):
        a, b = posA(t), posB(t)
        if rdist([a], region(b, dims), dims) > K and rdist([b], region(a, dims), dims) > K:
            return t
    return None


def evolve(st, t0, t1, hooks=None, keep=None):
    """Advance from time t0 to t1; hooks[t] is applied to the state at time t before U; keep collects
    (t, state) for every state at which U is applied; returns the state at t1 and the X events by tick."""
    evs = {}
    for t in range(t0, t1):
        if hooks and t in hooks:
            st = hooks[t](st)
        if keep is not None:
            keep.append((t, st))
        st, evs[t] = U(st, track=True)
    return st, evs


# ============================================================ O-rev (plan §3.2)
def slot_states_1cube():
    site = Z3

    def gen(rest):
        if not rest:
            yield {}
            return
        s, r = rest[0], rest[1:]
        yield from gen(r)
        for g in gen(r):
            yield {**g, (site, s): "F"}
        for k, t in enumerate(r):
            for g in gen(r[:k] + r[k + 1:]):
                yield {**g, (site, s): (Z3, t), (site, t): (Z3, s)}
    return list(gen(list(range(6))))


def o_rev():
    S = slot_states_1cube()
    dom = [(np.full((1, 1, 1), a, np.int64), np.full((1, 1, 1), b, np.int64), sl)
           for sl in S for a in (0, 1) for b in (0, 1)]
    key = lambda s: (int(s[0][Z3]), int(s[1][Z3]), frozenset(s[2].items()))
    domk = {key(s) for s in dom}
    out = {}
    for var in (False, True):
        imgs, inv_ok, closed = set(), True, True
        for s in dom:
            o = U(s, qf=2, variant=var)
            imgs.add(key(o))
            closed &= symmetric(o[2], (1, 1, 1))
            if not var:
                inv_ok &= same(U_inv(o, 2), s)
        out[var] = (len(imgs), inv_ok, closed and imgs <= domk)
    check("O-rev exhaustive 1^3 box, field Z/2: 499 link-symmetric slot states x 4 field states, U bijective "
          "onto the domain, U^-1 o U = id", len(S) == 499 and len(dom) == 1996 and out[False] == (1996, True, True),
          f"{len(S)} slot states, {len(dom)} states, {out[False][0]} distinct images")
    k9 = check("K9 reversibility countercontrol: sigma' (FF->MM, MM->MM) is reported non-injective by the "
               "same exhaustive check", out[True][0] < 1996, f"{out[True][0]} distinct images of 1996")
    rng, dims = random.Random(SEED), (4, 2, 2)
    sites = [(x, y, z) for x in range(4) for y in range(2) for z in range(2)]
    ok, tr_ok, nlinks = True, True, 0
    for n in range(NRAND):
        slots = [(s, d) for s in sites for d in range(6)]
        rng.shuffle(slots)
        nl, sl = rng.randint(0, 48), {}
        for k in range(nl):
            a, b = slots[2 * k], slots[2 * k + 1]
            o = tuple((y - x) % m for x, y, m in zip(a[0], b[0], dims))
            sl[a], sl[b] = (o, b[1]), (vneg(o, dims), a[1])
        for s in slots[2 * nl:]:
            if rng.random() < 0.5:
                sl[s] = "F"
        p = np.array([rng.randrange(Q16) for _ in range(16)], np.int64).reshape(dims)
        cu = np.array([rng.randrange(Q16) for _ in range(16)], np.int64).reshape(dims)
        st = (p, cu, sl)
        ok &= symmetric(sl, dims)
        o2, _ = U(st, track=True)
        ok &= same(U_inv(o2), st)
        nlinks += sum(1 for c in sl.values() if islink(c) and c[0] != Z3)
        if n < 64:                                       # O-cov: translation covariance
            for sh in ((1, 0, 0), (0, 1, 0), (0, 0, 1)):
                tau = lambda s_: (np.roll(s_[0], sh, (0, 1, 2)), np.roll(s_[1], sh, (0, 1, 2)),
                                  {(vadd(k_[0], sh, dims), k_[1]): v for k_, v in s_[2].items()})
                tr_ok &= same(U(tau(st)), tau(o2))
    check(f"O-rev 2^14 random link-symmetric states, 4x2x2 box, Z/2^16, Random({SEED}): U^-1 o U = id, "
          "link symmetry after W, X, T", ok, f"{nlinks} slots with a reassigning link exercised")
    return out[False] == (1996, True, True) and ok, k9, tr_ok


# ============================================================ O-red / H2 / K1 (plan §3.2, §3.3, §8)
def step_k0(s):
    p, cu, sl = U((s[0], s[1], {}))
    assert sl == {}
    return p, cu


def run_accepted(patch):
    mod = load_accepted("hbell_run_" + ("hsdc" if patch else "q"))
    cap = {}
    orig_controls, orig_finish = mod.controls, mod.finish
    mod.controls = lambda L1, post1: (cap.__setitem__("K1", L1), orig_controls(L1, post1))[1]
    mod.finish = lambda m: (cap.__setitem__("ledger", None if m is None else m["ledger"]), orig_finish(m))[1]
    if patch:
        mod.step = step_k0
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        rc = mod.main()
    orbs = []
    for sl_ in (1, -1):
        for sr in (1, -1):
            o = mod.orbit(mod.design(sl_, sr, 5), 30)
            orbs.append(b"".join(a.tobytes() for s in o for a in s))
    return rc, buf.getvalue(), cap, b"".join(orbs)


ACC_STDOUT_SHA = "b8f61df27f70724c3a3603d3fdeb95828e5ac79a270f3982705ef8d8aa92ea30"


def o_red():
    rq, oq, cq, wq = run_accepted(False)
    rh, oh, ch, wh = run_accepted(True)
    sq, sh = hashlib.sha256(oq.encode()).hexdigest(), hashlib.sha256(oh.encode()).hexdigest()
    k1rec = lambda L: repr([(e["id"], e["recA"], e["recB"], e["a"], e["b"]) for e in L]).encode()
    h2 = check("O-red/H2 accepted script rerun with U on K_0 (all slots empty) in place of Q: stdout "
               "byte-identical to the accepted execution; W2 pair orbits (4 species pairs, 30 ticks) and "
               "comparison (1) ledger byte-identical",
               rq == rh == 0 and sq == sh == ACC_STDOUT_SHA and wq == wh
               and k1rec(cq["ledger"]) == k1rec(ch["ledger"]), f"stdout SHA-256 {sh[:16]}...")
    L1 = ch["K1"]
    f1 = ACC.family_from([dict(e, none=0) for e in L1], "none")
    S1, _ = ACC.chsh_of(f1, 0)
    d1, n1 = ACC.d_check(L1), ACC.ns_check(L1)
    k1 = check("K1 classical screened control (accepted K1 under U on K_0): records byte-identical to the "
               "accepted run, S = 2, NS holds, D equality",
               k1rec(L1) == k1rec(cq["K1"]) and S1 == 2 and n1["A"] and n1["B"] and not any(d1.values()),
               f"S = {S1}")
    return h2, k1


# ============================================================ supplied-law controls (plan §8)
def supplied_controls():
    res = {}
    L4 = []                      # K4, as accepted: R6's model a = h xor xy, b = h, h in the conditioning
    for hh in (0, 1):
        for x, y in ACC.PXY:
            a, b = hh ^ (x * y), hh
            L4.append(dict(w=Fr(1, 2) * ACC.PXY[(x, y)], lam=hh, x=x, y=y, a=(-1) ** a, b=(-1) ** b, cfg=hh,
                           recA=("A", x, a), recB=("B", y, b)))
    f4 = ACC.family_from(L4, "cfg")
    h4, d4, n4 = ACC.h3_round(f4, [0, 1]), ACC.d_check(L4), ACC.ns_check(L4)
    res["K4"] = check("K4 pointwise-dependence countercontrol (accepted, unchanged): per-configuration "
                      "marginal test fails at each h; NS passes; D detects",
                      not any(h4.values()) and n4["A"] and n4["B"] and d4["A_on_y"])
    L5 = [dict(w=Fr(1, 4), lam=x ^ y, x=x, y=y, a=1, b=1, recA=("A", x), recB=("B", y)) for x, y in ACC.PXY]
    res["K5"] = check("K5 matched-law countercontrol (accepted, unchanged): balanced frequencies, mismatch "
                      "detected", ACC.balanced(L5) and not ACC.matched_law(L5))
    L7, L7b = [], []
    for sg in (0, 1):
        for x, y in ACC.PXY:
            w = Fr(1, 2) * ACC.PXY[(x, y)]
            L7.append(dict(w=w, lam=sg, x=x, y=y, recA=("A", x, y), recB=("B", y, sg)))
            L7b.append(dict(w=w, lam=sg, x=x, y=y, recA=("A", x, sg ^ y), recB=("B", y, sg)))
    n7, d7 = ACC.ns_check(L7), ACC.d_check(L7)
    res["K7"] = check("K7 signalling countercontrol (a = y, b = sigma): NS fails on wing A; D detects",
                      not n7["A"] and d7["A_on_y"])
    n7b, d7b = ACC.ns_check(L7b), ACC.d_check(L7b)
    res["K7b"] = check("K7b dependence without signalling (a = sigma xor y, b = sigma, sigma fair): D detects at "
                       "fixed sigma; NS holds", d7b["A_on_y"] and n7b["A"] and n7b["B"])
    return res


# ============================================================ P* rounds
def first_round(dims, sham=False, supplied=False, keep=None):
    """P* (or K6 / K8) through t_s+1 for sigma fair and the four setting pairs. Returns t_s, ledger, and
    the per-lambda pre-setting states."""
    ts = first_sep(lambda t: wingA(t, dims, sham), lambda t: wingB(t, dims), TP + 2, dims)
    led, pre_states, evs_all = [], {}, {}
    for sig in (0, 1):
        st, evs = evolve(pstar(sig, dims, sham=sham, supplied=supplied), TP, ts, keep=keep)
        evs_all[sig] = evs
        a, b = wingA(ts, dims, sham), wingB(ts, dims)
        lam = lam_of(st)
        pre_states[lam] = st
        for x, y in ACC.PXY:
            s1 = st
            if x:
                s1 = add1(s1, a)
            if y:
                s1 = add1(s1, b)
            if keep is not None:
                keep.append((ts, s1))
            s2, _ = U(s1, track=True)
            led.append(dict(w=Fr(1, 2) * ACC.PXY[(x, y)], lam=lam, sigma=sig, x=x, y=y,
                            recA=rec(s2, region(a, dims)), recB=rec(s2, region(b, dims)),
                            a=score(s2, a), b=score(s2, b), post=s2))
    return ts, led, pre_states, evs_all


def chsh_ledger(led):
    f = ACC.family_from([dict(e, none=0) for e in led], "none")
    return ACC.chsh_of(f, 0)[0]


def lmon_c14(st, a, b):
    """L-MON no-wrap clauses at the setting site b for the endpoint a (plan §5), on the pre-setting state."""
    p, cu, sl = st
    S = int(nsum(cu, sl)[a])
    pa = int(p[a])
    ca = int(cu[b]) <= Q16 - 2
    cb = S + 2 < 3 * Q16
    cc = all(0 <= (S + j) // 3 - pa < Q16 for j in (1, 2))
    delta = (S + 2) // 3 - (S + 1) // 3
    return ca, cb, cc, delta, S


def second_round(dims, mode):
    """mode: 'arm' (removal register at distance 2), 'sham' (distance 3) or 'none' (IP-1). First-round
    settings at t_s, removal register supplied at t_s + 2, second round at t_s'."""
    ts = first_sep(lambda t: wingA(t, dims), lambda t: wingB(t, dims), TP + 2, dims)
    dist = {"arm": 2, "sham": 3}.get(mode)
    # transfer tick from the arm (fixed by the rule text; read from the arm's X events, settings-independent)
    st0, ev0 = evolve(pstar(0, dims), TP, ts + 12, hooks={ts + 2: lambda s: supply_d(s, ts, dims, 2)})
    ttr = min(t for t, e in ev0.items() if any(k == "transfer" for k, _, _ in e))
    ts2 = first_sep(lambda t: wingA(t, dims), lambda t: wingB(t, dims), ttr + 1, dims)
    led, info = [], dict(ts=ts, ttr=ttr, ts2=ts2, states=[], c14=[], tr_end=None, links=[])
    for sig in (0, 1):
        for x1, y1 in ACC.PXY:
            st = pstar(sig, dims)
            hooks = {ts: (lambda s, x1=x1, y1=y1: set_pair(s, x1, y1, wingA(ts, dims), wingB(ts, dims)))}
            if dist:
                hooks[ts + 2] = lambda s: supply_d(s, ts, dims, dist)
            st, evs = evolve(st, TP, ts2, hooks=hooks)
            a, b = wingA(ts2, dims), wingB(ts2, dims)
            lam = lam_of(st)
            info["c14"].append(lmon_c14(st, a, b) + lmon_c14(st, b, a))
            info["links"].append(sum(1 for c in st[2].values() if islink(c)) // 2)
            # endpoint now linked to B (after a transfer), for the transfer read
            ends = [k for k, c in st[2].items() if islink(c) and vadd(k[0], c[0], dims) == b]
            info["tr_end"] = ends[0][0] if ends else None
            for x2, y2 in ACC.PXY:
                s1 = set_pair(st, x2, y2, a, b)
                info["states"].append((s1, a, b))
                s2, _ = U(s1, track=True)
                e = dict(w=Fr(1, 2) * ACC.PXY[(x1, y1)] * ACC.PXY[(x2, y2)], lam=lam, sigma=sig, x=x2, y=y2,
                         recA=rec(s2, region(a, dims)), recB=rec(s2, region(b, dims)), a=score(s2, a),
                         b=score(s2, b))
                if info["tr_end"] is not None and info["tr_end"] != a:
                    e["recT"] = rec(s2, region(info["tr_end"], dims))
                led.append(e)
    return led, info


def supply_d(st, ts, dims, dist):
    sl = dict(st[2])
    sl[(traj(wingA(ts + 2, dims), 1, dist, dims), 0)] = "F"
    return st[0], st[1], sl


def set_pair(st, x, y, a, b):
    if x:
        st = add1(st, a)
    if y:
        st = add1(st, b)
    return st


# ============================================================ postdiction configurations (plan §3.4)
def ip2_run(dims):
    c1, c2 = (CX, 0, 0), (CX + 2 * M_IP2, 0, 0)
    pos_in1 = lambda t: traj((CX - 1, 0, 0), 0, t, dims)            # +x endpoint of the first launch
    pos_in2 = lambda t: traj((CX + 2 * M_IP2 + 1, 0, 0), 1, t, dims)  # -x endpoint of the second
    tm = next(t for t in range(TP + 2, 100) if pos_in1(t) == pos_in2(t))
    pa = lambda t: traj((CX + 1, 0, 0), 1, t, dims)                 # a': outer endpoint of the first
    pb = lambda t: traj((CX + 2 * M_IP2 - 1, 0, 0), 0, t, dims)     # b': outer endpoint of the second
    t2 = first_sep(pa, pb, tm + 1, dims)
    led, info = [], dict(tm=tm, t2=t2, mid=pos_in1(tm), ev_mid=None, cone=None)
    for s1 in (0, 1):
        for s2 in (0, 1):
            p, cu = background(dims)
            cu[c1] = (cu[c1] + s1) % Q16
            cu[c2] = (cu[c2] + s2) % Q16
            sl = {}
            launch(sl, c1, 0, dims)
            launch(sl, c2, 0, dims)
            st, evs = evolve((p, cu, sl), TP, tm)
            mid = rec(st, region(info["mid"], dims))
            st, evs2 = evolve(st, tm, t2)
            info["ev_mid"] = [e for e in evs2[tm] if e[1] == info["mid"]]
            a, b = pa(t2), pb(t2)
            for x, y in ACC.PXY:
                s3, _ = U(set_pair(st, x, y, a, b), track=True)
                led.append(dict(w=Fr(1, 4) * ACC.PXY[(x, y)], lam=lam_of(st), mid=mid, x=x, y=y,
                                recA=rec(s3, region(a, dims)), recB=rec(s3, region(b, dims)),
                                a=score(s3, a), b=score(s3, b)))
    # G_phi^ref cone: a' and b' readout regions against the other launch's prepared sites, through t2 + 1
    la = [c1, (CX - 1, 0, 0), (CX + 1, 0, 0)]
    lb = [c2, (CX + 2 * M_IP2 - 1, 0, 0), (CX + 2 * M_IP2 + 1, 0, 0)]
    info["cone"] = (rdist(region(pa(t2), dims), lb, dims) > t2 + 1 and rdist(region(pb(t2), dims), la, dims) > t2 + 1)
    return led, info


def ip2_eval(led):
    classes = sorted({e["mid"] for e in led})
    out = []
    for cl in classes:
        sub = [e for e in led if e["mid"] == cl]
        S = chsh_ledger(sub)
        # a' marginal within the class independent of b''s setting (and symmetrically, reported)
        ns = ACC.ns_check([dict(e, recA=e["a"], recB=e["b"]) for e in sub])
        out.append((cl, S, ns["A"], ns["B"]))
    agrees = any(S * S > 4 and nA for _, S, nA, _ in out)
    return agrees, out


def ip4_run(dims, ts):
    cy = (CX - ts + 1, ts - 1, 0)
    pc = lambda t: traj(vadd(cy, (0, -1, 0), dims), 2, t, dims)     # C: +y endpoint of the second pair
    pm = lambda t: traj(vadd(cy, (0, 1, 0), dims), 3, t, dims)      # -y endpoint of the second pair
    led, info = [], {}
    a, b, c = wingA(ts, dims), wingB(ts, dims), pc(ts)
    info["coincide"] = pm(ts) == a
    info["sepC"] = rdist([c], region(a, dims), dims) > K and rdist([a], region(c, dims), dims) > K
    for s1 in (0, 1):
        for s2 in (0, 1):
            p, cu, sl = pstar(s1, dims)
            cu[cy] = (cu[cy] + s2) % Q16
            launch(sl, cy, 1, dims)
            st, _ = evolve((p, cu, sl), TP, ts)
            info["two_links_at_a"] = sorted(DN[k[1]] for k, v in st[2].items() if k[0] == a and islink(v))
            for x in (0, 1):
                for y in (0, 1):
                    for z in (0, 1):
                        s3 = set_pair(st, x, y, a, b)
                        if z:
                            s3 = add1(s3, c)
                        s3, _ = U(s3, track=True)
                        led.append(dict(w=Fr(1, 32), lam=lam_of(st), x=x, y=y, z=z,
                                        recA=rec(s3, region(a, dims)), recB=rec(s3, region(b, dims)),
                                        recC=rec(s3, region(c, dims)), a=score(s3, a), b=score(s3, b),
                                        c=score(s3, c)))
    return led, info


def ip4_eval(led):
    LAB = [dict(e, lam=(e["lam"], e["z"])) for e in led]
    LAC = [dict(e, lam=(e["lam"], e["y"]), y=e["z"], b=e["c"], recB=e["recC"]) for e in led]
    SAB, SAC = chsh_ledger(LAB), chsh_ledger(LAC)
    dAB, dAC = ACC.d_check(LAB)["A_on_y"], ACC.d_check(LAC)["A_on_y"]
    return SAB, SAC, dAB, dAC


# ============================================================ gates (plan §6)
def edge_between(st, RA, RB):
    """Reading-set edges joining RA and RB at state s, and the field edges among them confirmed by a
    single-component change."""
    rs = [(i, j) for i in RA for j in reading_set(st, i) if j in RB] + \
         [(j, i) for j in RB for i in reading_set(st, j) if i in RA]
    conf = [(i, j) for i, j in rs if field_dep(st, i, j)]
    return rs, conf


def gate_F(dims, keep, evs, ts, k6_noedge, supplied=False):
    t0 = [s for t, s in keep if t == TP]
    c12 = all(not any(islink(c) for c in s[2].values()) for s in t0)
    forms = sorted({t for e in evs.values() for t, lst in e.items() for ev in lst if ev[0] == "form"})
    edge = False
    tf = forms[0] if forms else None
    for t, s in keep:
        if t <= TP or tf is None or t <= tf:
            continue
        RA, RB = region(wingA(t, dims), dims), region(wingB(t, dims), dims)
        _, conf = edge_between(s, RA, RB)
        if any(gdist(i, j, dims) > 1 for i, j in conf):
            edge = True
    ok = c12 and tf is not None and edge and k6_noedge
    return ("PASS" if ok else "FAIL"), dict(c12=c12, tf=tf, edge=edge, k6=k6_noedge)


def gate_P(dims, keep, led, tf, ts):
    ok = True
    states = [(t, s) for t, s in keep if tf is not None and tf < t <= ts] + [(ts + K, e["post"]) for e in led]
    ticks = sorted({t for t, _ in states})
    for t, s in states:
        a, b = wingA(t, dims), wingB(t, dims)
        lk = any(k[0] == a and islink(c) and vadd(a, c[0], dims) == b for k, c in s[2].items())
        ok &= lk and field_dep(s, a, b) and field_dep(s, b, a)
    sep = rdist([wingB(ts, dims)], region(wingA(ts, dims), dims), dims) > K
    return ("PASS" if ok and sep else "FAIL"), ticks


def dres(led):
    d = ACC.d_check(led)
    return ("PASS" if any(d.values()) else "FAIL"), d


def nsres(led):
    n = ACC.ns_check(led)
    return ("PASS" if n["A"] and n["B"] else "FAIL"), n


def chain_class(failed_controls, failed_q0, gates):
    """Plan §10, one function: a failed control or Q0 clause gives INCONCLUSIVE; otherwise the first gate of
    F -> P -> D -> NS that does not pass decides. F, P, D are decided mathematically on the designed input,
    so a non-passing F, P or D is REFUTED-AT-<gate>. B and QB are dropped under the direct route."""
    if failed_controls or failed_q0:
        return ("INCONCLUSIVE (" + "; ".join(([f"failed control: {', '.join(failed_controls)}"] if failed_controls else [])
                                         + ([f"failed Q0 clause: {', '.join(failed_q0)}"] if failed_q0 else [])) + ")")
    for name, v in gates:
        if v != "PASS":
            return "DEPENDENCE-SIGNALLING" if name == "NS" else f"REFUTED-AT-{name}"
    return "NS PASSES; B, QB NOT EVALUATED (dropped under the direct route)"


# ============================================================ G (plan §6)
def ball(r, dims):
    return len({vadd(Z3, (u, v, w), dims) for u in range(-r, r + 1) for v in range(-r, r + 1)
                for w in range(-r, r + 1) if abs(u) + abs(v) + abs(w) <= r})


def g_counts(st, dims):
    links, slotread, deg = 0, set(), defaultdict(int)
    for (site, d), c in st[2].items():
        if islink(c) and c[0] != Z3:
            P = vadd(site, c[0], dims)
            if gdist(site, P, dims) > 1:
                links += 1
                deg[site] += 1
    for (site, d) in st[2]:
        i = vadd(site, DIRS[d], dims)
        for j in reading_set(st, i):
            if gdist(i, j, dims) > 1:
                slotread.add(frozenset((i, j)))
    fieldpairs = links // 2
    return fieldpairs, max(deg.values()) if deg else 0, len(slotread)


def g_line(dims):
    N = dims[0] * dims[1] * dims[2]
    mN = {r: ball(3 * r, dims) for r in RN}
    out = []
    for med in (None,) + MEDIA:
        st = pstar(0, dims, medium=med)
        rows = []
        for t in range(TP, 3 + K + 1):
            LN, deg, nread = g_counts(st, dims)
            rows.append((t, LN, deg, nread))
            st = U(st)
        LN = max(r[1] for r in rows)
        diag = {r: Fr(2 * LN * mN[r], N) for r in RN}
        out.append((med, rows, diag))
    return mN, N, out


def g_packet():
    dims = DIMS
    def with_slots(f):
        sl = {}
        launch(sl, (CX, 0, 0), 0, dims)
        return f[0], f[1], sl
    pk, ln = ACC.design(0, 1, 5), ACC.design(0, 0, 5)
    sp, sl_, k0p, k0l = with_slots(pk), with_slots(ln), (pk[0], pk[1], {}), (ln[0], ln[1], {})
    near = [x for x in range(dims[0]) if abs(ACC.offset(x, dims[0])) <= 32]
    first_diff, cross, line_diff = None, None, None
    for t in range(TG + 1):
        dS = ACC.diffsites(sp[:2], sl_[:2])
        d0 = ACC.diffsites(k0p[:2], k0l[:2])
        if first_diff is None and dS != d0:
            first_diff = t
        if line_diff is None and any(r[0] in near for r in ACC.diffsites(sl_[:2], k0l[:2])):
            line_diff = t
        bpos = wingB(t, dims)
        if cross is None and t >= 2 and d0 and any(r[0] == bpos[0] for r in d0):
            cross = t
        if t < TG:
            sp, sl_, k0p, k0l = U(sp), U(sl_), U(k0p), U(k0l)
    sup = lambda d: (len(d), sorted({ACC.offset(r[0], dims[0]) for r in d}))
    return first_diff, cross, line_diff, sup(dS), sup(d0)


# ============================================================ main
def main():
    print("== O-rev, O-cov, K9")
    orev, k9, trans = o_rev()
    check("O-cov U commutes with the three unit translations on the first 64 random states", trans)
    print("== O-red, H2, K1 (accepted script rerun on K_0)")
    h2, k1 = o_red()
    print("== supplied-law controls")
    ctl = supplied_controls()
    ctl["K1"], ctl["K9"] = k1, k9

    print("== P* first round")
    keep = []
    ts, led1, pre1, evs1 = first_round(DIMS, keep=keep)
    a3, b3 = wingA(ts, DIMS), wingB(ts, DIMS)
    print(f"  t_s = {ts}; A endpoint {a3}, B endpoint {b3}; G_ref distance between endpoints {gdist(a3, b3, DIMS)}")
    meet = [(t, ev) for t, lst in evs1[0].items() for ev in lst if ev[0] == "form"]
    print(f"  formation events (X, FF -> MM): {[(t, ev[1], 'xyz'[ev[2]]) for t, ev in meet]}")
    keep6 = []
    ts6, led6, _, evs6 = first_round(DIMS, sham=True, keep=keep6)
    forms6 = [ev for e in evs6.values() for lst in e.values() for ev in lst if ev[0] == "form"]
    noedge6 = all(all(gdist(i, j, DIMS) <= 1 for i in {k[0] for k in s[2]} | {vadd(k[0], DIRS[k[1]], DIMS) for k in s[2]}
                      for j in reading_set(s, i)) and not any(islink(c) for c in s[2].values())
                  for _, s in keep6 + [(0, e["post"]) for e in led6])
    meet_ok = len(meet) == 1 and meet[0][1][1] == (CX, 0, 0) and not forms6
    check("Q0 P* meets on one site (one FF -> MM at (c_X,0,0)) and the K6 sham never meets", meet_ok)
    check("Q0 t_s exists under the plan §3.4 rule", ts is not None and ts6 is not None, f"t_s = {ts}, K6 t_s = {ts6}")
    c14 = [lmon_c14(pre1[e], a3, b3) + lmon_c14(pre1[e], b3, a3) for e in sorted(pre1)]
    for lam, row in zip(sorted(pre1), c14):
        print(f"  C14 first round lambda {lam}: B->A (phi_b<=2^16-2 {row[0]}, Sigma+2<3*2^16 {row[1]} "
              f"[Sigma = {row[4]}], output in range {row[2]}, delta {row[3]}); A->B ({row[5]}, {row[6]} "
              f"[Sigma = {row[9]}], {row[7]}, delta {row[8]})")

    print("== second rounds (removal arm, removal sham, IP-1)")
    ledA, infA = second_round(DIMS, "arm")
    ledS, infS = second_round(DIMS, "sham")
    ledI, infI = second_round(DIMS, "none")
    print(f"  transfer tick {infA['ttr']}; t_s' = {infA['ts2']}; link count after transfer {sorted(set(infA['links']))}, "
          f"sham {sorted(set(infS['links']))}")
    for nm, inf in (("removal sham", infS), ("IP-1", infI)):
        for row in sorted(set(inf["c14"])):
            print(f"  C14 second round ({nm}): B->A ({row[0]}, {row[1]} [Sigma = {row[4]}], {row[2]}, delta {row[3]}); "
                  f"A->B ({row[5]}, {row[6]} [Sigma = {row[9]}], {row[7]}, delta {row[8]})")
    all_c14 = c14 + infS["c14"] + infI["c14"]
    c14a = all(r[0] and r[5] for r in all_c14)
    c14b = all(r[1] and r[6] for r in all_c14)
    c14c = all(r[2] and r[7] for r in all_c14)
    c14d = all(r[3] in (0, 1) and r[8] in (0, 1) for r in all_c14)
    check("Q0/C14 (a) phi_b(t_s) <= 2^16-2 at every setting site, every orbit where L-MON is applied", c14a)
    check("Q0/C14 (b) Sigma + 2 < 3*2^16 at every setting round where L-MON is applied", c14b)
    check("Q0/C14 (c) floor((Sigma+1)/3) - phi_a(t_s-1) and floor((Sigma+2)/3) - phi_a(t_s-1) in [0, 2^16)", c14c)
    check("C14 (d) delta in {0,1} recorded at every lambda", c14d)

    print("== IP-2, IP-4")
    led2, inf2 = ip2_run(DIMS)
    led4, inf4 = ip4_run(DIMS, ts)
    print(f"  IP-2: meeting at {inf2['mid']} at t = {inf2['tm']}; X events there {inf2['ev_mid']}; a', b' "
          f"setting tick {inf2['t2']}; outside each other's G_ref cone {inf2['cone']}")
    print(f"  IP-4: -y endpoint on the A site at t_s {inf4['coincide']}; links held at the A site {inf4['two_links_at_a']}; "
          f"C separated from A {inf4['sepC']}")

    print("== faithfulness rerun on the larger box")
    def recs(L, extra=()):
        return [(e["recA"], e["recB"], e["a"], e["b"]) + tuple(e.get(k) for k in extra) for e in L]
    big = DIMS_BIG
    f1 = recs(first_round(big)[1]) == recs(led1)
    f6 = recs(first_round(big, sham=True)[1]) == recs(led6)
    f2 = all(recs(second_round(big, m)[0], ("recT",)) == recs(L, ("recT",))
             for m, L in (("arm", ledA), ("sham", ledS), ("none", ledI)))
    fi2 = recs(ip2_run(big)[0], ("mid",)) == recs(led2, ("mid",))
    fi4 = recs(ip4_run(big, ts)[0], ("recC", "c")) == recs(led4, ("recC", "c"))
    check("Q0 box faithfulness: every raw record of P*, K6, the second rounds, IP-2 and IP-4 identical on "
          "160x18x18", f1 and f6 and f2 and fi2 and fi4)

    print("== slot trajectories (O-inv hypothesis)")
    def slot_traj_fixed(cfgs):
        return all(len({repr(sorted(s[2].items())) for s in grp}) == 1 for grp in cfgs)
    grpP = defaultdict(list)
    for t, s in keep:
        grpP[t].append(s)
    grpP[ts + 1] = [e["post"] for e in led1]
    grpS = defaultdict(list)
    for s, a_, b_ in infA["states"]:
        grpS[("arm",)].append(s)
    oinv = slot_traj_fixed(list(grpP.values()) + list(grpS.values()))
    check("O-inv hypothesis: the slot configuration at each tick is the same for every lambda and setting "
          "(X and T read no field; W and settings write no slot)", oinv)

    print("== K6, K8, K10")
    S6 = chsh_ledger(led6)
    d6, _ = dres(led6)
    ctl["K6"] = check("K6 formation sham: no edge outside G_ref on any state, D equality, |S| <= 2",
                      noedge6 and d6 == "FAIL" and S6 * S6 <= 4, f"S = {S6}")
    keep8, evs8 = [], {}
    _, led8, _, evs8 = first_round(DIMS, supplied=True, keep=keep8)
    F8, inf8 = gate_F(DIMS, keep8, evs8, ts, True, supplied=True)
    ctl["K8"] = check("K8 supplied separated link: F does not credit it", F8 == "FAIL",
                      f"link at t_p {not inf8['c12']}, formation event {inf8['tf']}")
    sham_edges = [edge_between(s, region(a_, DIMS), region(b_, DIMS))[1] for s, a_, b_ in infS["states"]]
    dS, _ = dres(ledS)
    ctl["K10"] = check("K10 removal sham: the A-B edge and D present at the second round",
                       all(any(gdist(i, j, DIMS) > 1 for i, j in ce) for ce in sham_edges) and dS == "PASS")

    print("== checkpoints")
    check("C1/C13 U^-1 o U = id on every state used and link symmetry after W, X, T at every tick",
          STATS["uinv_fail"] == 0 and STATS["sym_fail"] == 0, f"{STATS['uinv']} states, {STATS['sym']} slot checks")
    c2 = ACC.matched_law(led1) and ACC.matched_law(ledA) and ACC.matched_law(ledS) and ACC.matched_law(ledI)
    check("C2 law of the complete pre-setting state (slots included) equal across setting pairs, every round", c2)
    c3 = True
    for s in pre1.values():
        for x, y in ACC.PXY:
            s1 = set_pair(s, x, y, a3, b3)
            ch = {tuple(int(v) for v in r) for r in np.argwhere(s1[1] != s[1])}
            c3 &= s1[2] == s[2] and np.array_equal(s1[0], s[0]) and ch == ({a3} if x else set()) | ({b3} if y else set())
    check("C3 settings write one field component at their own site and no slot; readouts write nothing", c3)
    c4 = rdist([b3], region(a3, DIMS), DIMS) > K and rdist([a3], region(b3, DIMS), DIMS) > K
    check("C4 G_ref separation at t_s exceeds k for both wings", c4,
          f"{rdist([b3], region(a3, DIMS), DIMS)}, {rdist([a3], region(b3, DIMS), DIMS)} > {K}")
    c5 = len(led1) == 8 and len(ledA) == len(ledS) == len(ledI) == 32
    check("C5 ledger count equals the cohort count per setting pair (2 runs per pair in round 1, 8 per pair in round 2)", c5)
    check("C11 exact arithmetic: integer arrays, integer offsets, Fraction weights",
          all(isinstance(e["w"], Fr) for e in led1 + ledA + led2 + led4)
          and all(s[1].dtype == np.int64 for _, s in keep))

    print("== gates")
    Fv, infF = gate_F(DIMS, keep, evs1, ts, noedge6)
    Pv, pticks = gate_P(DIMS, keep, led1, infF["tf"], ts)
    Dv, dd = dres(led1)
    NSv, nn = nsres(led1)
    lmon_x = (not dd["A_on_y"] or not nn["A"]) and (not dd["B_on_x"] or not nn["B"])
    # N: arm at the second round
    arm_edges = [edge_between(s, region(a_, DIMS), region(b_, DIMS))[0] for s, a_, b_ in infA["states"]]
    dA_arm = ACC.d_check(ledA)
    Nv = "PASS" if (not any(arm_edges) and not dA_arm["A_on_y"]) else "FAIL"
    dT = ACC.d_check([dict(e, recA=e["recT"]) for e in ledA if "recT" in e]) if any("recT" in e for e in ledA) else None
    # side lines: G, E
    mN, Nsites, gl = g_line(DIMS)
    gfd, gcross, gline, gsup, gsup0 = g_packet()
    # postdictions
    S_ip1 = chsh_ledger(ledI)
    ip2_ag, ip2_cls = ip2_eval(led2)
    SAB, SAC, dAB, dAC = ip4_eval(led4)

    print("== summary")
    green = all(ctl.values())
    print("CONTROLS " + ", ".join(f"{k} {'green' if v else 'FAILED'}" for k, v in sorted(ctl.items())))
    q0 = {"O-rev": orev, "O-red/H2": h2, "O-cov": trans, "box faithfulness": f1 and f6 and f2 and fi2 and fi4,
          "P* meets, sham does not": meet_ok, "t_s exists": ts is not None, "C14 (a)": c14a, "C14 (b)": c14b,
          "C14 (c)": c14c}
    q0_ok = all(q0.values())
    cps = [n for n, ok in RESULTS if n.startswith(("C1/", "C2 ", "C3 ", "C4 ", "C5 ", "C11 ", "C14 (d)", "O-inv"))]
    cps_ok = all(ok for n, ok in RESULTS if n in cps)
    if not cps_ok:
        print("VERDICTS VOID (failed checkpoint: " + ", ".join(n.split()[0] for n, ok in RESULTS if n in cps and not ok) + ")")
        return 1
    prot = lambda *ks: all(ctl[k] for k in ks)
    out = lambda name, ks, text: print(f"VERDICT {name}: " + (text if prot(*ks) else
        "VOID (failed control: " + ", ".join(k for k in ks if not ctl[k]) + "); measured, not a verdict: " + text))
    print("VERDICT Q0: " + ("PASS" if q0_ok else "INCONCLUSIVE (failing clause: "
                                                  + ", ".join(k for k, v in q0.items() if not v) + ")")
          + "; O-inv proved in the restricted form (result note); Main §3.2/§3.4 continuous path for H-SDC OPEN")
    out("F (own criterion)", ("K1", "K6", "K8"),
        f"{Fv} (no link at t_p {infF['c12']}; formation by X at tick {infF['tf']}; long edge between the wing "
        f"regions confirmed by a single-component change {infF['edge']}; K6 no edge {infF['k6']}); "
        "conditional on the designed input, first unsupported physical link L-prod")
    out("P (own criterion)", ("K1",), f"{Pv} (edge present and confirmed in both directions at ticks {pticks})")
    out("D (own criterion)", ("K1", "K4", "K5", "K7b"), f"{Dv} (B on x: {dd['B_on_x']}; A on y: {dd['A_on_y']})")
    out("NS (own criterion)", ("K1", "K4", "K5", "K7", "K7b"),
        f"{NSv} (wing A {nn['A']}, wing B {nn['B']}); L-MON cross-check (D in a direction implies NS fails on "
        f"that wing) {lmon_x}")
    gates = [("F", Fv), ("P", Pv), ("D", Dv), ("NS", NSv)]
    cls = chain_class([k for k, v in sorted(ctl.items()) if not v], [k for k, v in q0.items() if not v], gates)
    first_np = next((n for n, v in gates if v != "PASS"), None)
    print(f"VERDICT chain class: {cls}" + ("; F, P, D, NS NOT EVALUATED as chain gates" if cls.startswith("INCONCLUSIVE") else ""))
    print(f"VERDICT first unsupported link: mathematical, first gate not passing on its own criterion: "
          f"{first_np}; physical: L-prod (production of free registers; the input is designed)")
    out("N", ("K1", "K10"),
        f"{Nv} (arm: reading-set edges A-B {sum(len(e) for e in arm_edges)}; D from B in A's matched region "
        f"{dA_arm['A_on_y']}; sham: edge and D present {ctl['K10']}); transfer: the supplied register holds "
        f"the link to B {infA['tr_end'] is not None}, D from B at its region {None if dT is None else dT['A_on_y']}; "
        f"link count unchanged by the transfer {sorted(set(infA['links'])) == sorted(set(infS['links']))}")
    for med, rows, diag in gl:
        print(f"VERDICT G medium {('none (P* alone)' if med is None else 'm = ' + str(med))}: per tick (t, long "
              f"field edges L_N, max added degree, long reading-set edges) {rows}; 2 L_N m_N / N = "
              + ", ".join(f"{diag[r]} (r_N = {r}, m_N = {mN[r]})" for r in RN) + f", N = {Nsites}")
    print(f"VERDICT G packet: W2 defect with P* links equals the K0 defect at every tick through {TG}: "
          f"{gfd is None}" + ("" if gfd is None else f" (first difference at tick {gfd})")
          + f"; B endpoint on the packet's x at tick {gcross}; defect (support size, offsets) at tick {TG}: with "
            f"links {gsup}, K0 {gsup0}; packet-free line with links differs from the K0 line within offset 32 at "
            f"some tick through {TG}: {gline is not None}; registers move 1 edge per tick against wave speed 1/sqrt3 and packet speed 1/3; "
            "requirement (iii) (curvature stability, continuum step) OPEN")
    print(f"VERDICT E: G_ref distance between endpoints at t_s {gdist(a3, b3, DIMS)}, setting-to-readout "
          f"{rdist([b3], region(a3, DIMS), DIMS)} > k = {K}; wave-cone reach k/sqrt3 below it "
          f"{3 * rdist([b3], region(a3, DIMS), DIMS) ** 2 > K * K}; packet-cone reach k/3 below it "
          f"{3 * rdist([b3], region(a3, DIMS), DIMS) > K} (candidate metrics); G_phi^K distance between the "
          f"endpoints 1 (link edge); NS as on its own line")
    print("VERDICT O-inv-dependent: H3 theorem form on the K6 class and on the removal-arm class after "
          f"transfer holds (O-inv proved; reading sets of the A region disjoint from the B region: K6 {noedge6}, "
          f"arm {not any(arm_edges)}); E(b) as above")
    ip = ("K1", "K4", "K5", "K6", "K7", "K7b", "K8")
    out("IP-1", ip, f"NOT EVALUATED (prerequisite D does not pass; second-round S measured {S_ip1}; the link "
        f"survives the readout, link count {sorted(set(infI['links']))})" if Dv != "PASS" else
        (f"{'AGREES' if S_ip1 * S_ip1 <= 4 else 'DISAGREES'} (second-round S = {S_ip1}; link survives the "
         f"readout by the rule text)"))
    out("IP-2", ip, "NOT EVALUATED (prerequisite F does not pass)" if Fv != "PASS" else
        f"{'AGREES' if ip2_ag else 'DISAGREES'} (per middle-record class (S, a' marginal independent of b' "
        f"setting, b' of a'): {[(str(S), nA, nB) for _, S, nA, nB in ip2_cls]}; no partner swap at the meeting "
        f"(X identity): {inf2['ev_mid'] == []})")
    print("VERDICT IP-3: DISAGREES (recorded at plan time from the rule text: T moves every occupied slot one "
          "edge per tick)")
    out("IP-4", ip, "NOT EVALUATED (prerequisite F does not pass)" if Fv != "PASS" else
        f"{'DISAGREES' if (SAB * SAB > 4 and SAC * SAC > 4) else 'AGREES'} (S_AB = {SAB}, S_AC = {SAC}; "
        f"D at A from B {dAB}, from C {dAC})")
    print(f"CHECKS: {'all hold' if all(ok for _, ok in RESULTS) else 'failed: ' + ', '.join(n.split()[0] + ' ' + n.split()[1] for n, ok in RESULTS if not ok)}")
    return 0 if (green and cps_ok) else 1


if __name__ == "__main__":
    sys.exit(main())
