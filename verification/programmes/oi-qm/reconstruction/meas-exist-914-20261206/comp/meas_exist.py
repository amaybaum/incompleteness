"""MEAS-EXIST (#914): controls, E1-E5 and the preregistered decision rule.

Plan: ../PLAN.md (posted on #914, comment 7464002451). Exact arithmetic only (Python integers,
fractions.Fraction, and numpy int64 arrays used for bitwise operations on the binary ring).
Deterministic; run as `python3 meas_exist.py`, expected output meas_exist.out.

Decision rule (plan section 4): outcomes per item are passes existence / fails (a) / fails (b) /
fails (c) / undecided; checks are taken in the order controls, (a), (b), (c1), (c2), (c3), and the
first failure is the verdict. Every verdict line below is generated from the check booleans.
A failed control voids every verdict.

Writer's operational readings, fixed before the run (stated in RESULT.md section 2):
  R1  (b) uses Q-CON's conditions literally: R disjoint from T (as coordinate sets), R's state not
      constant over the support at time 0, R's state constant at some time t with 0 < t < s (the
      stated t where the source states one), every value of T's coordinates occurring, and R's
      state at s determining a nonconstant function f of T's initial value.
  R2  "two opportunities" (SC-04): the holder determines f at every time from s to s + 2, so that
      a second read is not supplied by the one-tick carry of the previous slot alone (#914
      c.6563412734, decision 5). Applied where the item's named use is two opportunities (E3 and
      K-one-tick); E1's items are judged under Q-CON's criterion, which names one record.
  R3  (c1): the conditional law of every non-target coordinate given the target value, and the
      decoder, are the same for every law in Pi; the laws in Pi differ on the law of f; no
      parameter's recorded source cites a target statistic.
  R4  Settings (the request c of E3) are fixed before time 0: each value of c is its own stated
      configuration.
Columns marked "diag" are diagnostics, not part of the decision rule.
"""

import itertools
import sys
from fractions import Fraction as Fr

import numpy as np

import zq

LIT = 200000          # literal coset enumeration up to this many elements, as Q-CON control W
FAILED_CONTROLS = []
LINES = []


def out(s=""):
    print(s)


def flag(b):
    return "T" if b else ("F" if b is not None else "-")


# ======================================================================= generic evaluation

def first_failure(chk):
    for k in ("a", "b", "c1", "c2", "c3"):
        if chk[k] is None:
            return "undecided"
        if not chk[k]:
            return k
    return None


def verdict_text(chk):
    ff = first_failure(chk)
    if ff is None:
        return "passes existence"
    if ff == "undecided":
        return "undecided"
    v = {"a": "fails (a)", "b": "fails (b)", "c1": "fails (c)", "c2": "fails (c)",
         "c3": "fails (c)"}[ff]
    if ff == "b" and chk.get("disj") is False:
        v += " [R meets T: the target lies in the holder's own coordinates at time 0]"
    elif ff == "b" and chk.get("transfer"):
        v += " [transfer: record without a holder prepared by the update]"
    if ff == "b" and chk.get("supplied0"):
        v += " [holder's state fixed at time 0 by the arrangement]"
    if ff == "b" and chk.get("persist") is False and chk.get("rec"):
        v += " [record not retained over two opportunities]"
    if ff in ("c1", "c2", "c3"):
        v += f" [{ff}]"
    return v


def ops_ok(ops, readout, cR):
    """Clause (a): every operation is a step of the item's update; nothing is written after
    time 0; a postselection is admitted only on a herald written by the update with its
    failure mass kept; the decoder reads only holder coordinates; settings fixed at time 0."""
    for op in ops:
        if op == "step":
            continue
        if isinstance(op, tuple) and op[0] == "postselect" and op[1] == "herald-kept":
            continue
        return False
    return set(readout) <= set(cR)


def pushforward(law, f):
    pf = {}
    for tv, w in law.items():
        pf[f(tv)] = pf.get(f(tv), Fr(0)) + w
    return {k: v for k, v in pf.items() if v}


# ---------------------------------------------------------------- linear coset arrangements

class Coset:
    """Uniform law on a subspace K = span(B) of the pair configurations (x0 = 0), target
    coordinates cT with X_T contained in K, holder coordinates cR, linear statistic f."""

    def __init__(self, name, L, q, B, cR, cT, s, t=None, f=None, s2=None, ops=("step",),
                 params=None, Mp=None, ordM=None):
        self.name, self.L, self.q, self.B = name, L, q, [list(b) for b in B]
        self.cR, self.cT, self.s, self.t, self.f, self.s2 = list(cR), list(cT), s, t, f, s2
        self.ops = list(ops)
        self.params = params or []
        self.n = 2 * L
        self.Mp, self.ordM = Mp, ordM

    def blockR(self, tau, rows=None):
        rows = self.cR if rows is None else rows
        Mt = self.Mp[tau]
        return [[sum(Mt[r][j] * b[j] for j in range(self.n)) % self.q for b in self.B]
                for r in rows]

    def BT(self):
        return [[b[c] for b in self.B] for c in self.cT]

    def annihilated(self, tau, rows=None):
        """Projections to T of a basis of K ∩ ker M^tau_rows."""
        N = zq.nullspace(self.blockR(tau, rows), self.q, ncols=len(self.B))
        BT = self.BT()
        return [[sum(BT[a][j] * nv[j] for j in range(len(self.B))) % self.q
                 for a in range(len(self.cT))] for nv in N]

    def records(self, f, tau, rows=None):
        P = self.annihilated(tau, rows)
        return all(sum(fa * pa for fa, pa in zip(f, p)) % self.q == 0 for p in P)


def eval_coset(sp, laws, decoder_params_cite_target=False):
    q, n = sp.q, sp.n
    chk = {}
    chk["a"] = ops_ok(sp.ops, sp.cR, sp.cR)
    # (b)
    disj = not (set(sp.cR) & set(sp.cT))
    free0 = any(b[c] % q for b in sp.B for c in sp.cR)
    rkB = zq.rank([list(b) for b in sp.B], q)
    XT = zq.rank([list(b) for b in sp.B] + [zq.unit(n, c) for c in sp.cT], q) == rkB
    prep_times = [tau for tau in range(sp.ordM + 1)
                  if not any(any(r) for r in sp.blockR(tau))]
    # statistic: given, or the first annihilator of pi_T(K ∩ ker M^s_R) (deterministic)
    f = sp.f
    if f is None:
        P = sp.annihilated(sp.s)
        cand = zq.nullspace(P, q, ncols=len(sp.cT)) if P else \
            [zq.unit(len(sp.cT), 0)]
        f = cand[0] if cand else None
    fnz = f is not None and any(f)
    rec_times = [tau for tau in range(sp.ordM + 1) if fnz and sp.records(f, tau)]
    if sp.t is not None:
        prep = (sp.t in prep_times) and 0 < sp.t < sp.s
        tt = sp.t
    else:
        cands = [tau for tau in prep_times if 0 < tau < sp.s]
        prep = bool(cands)
        tt = cands[-1] if cands else None
    rec = fnz and (sp.s in rec_times)
    persist = True if sp.s2 is None else all(tau in rec_times
                                             for tau in range(sp.s, sp.s2 + 1))
    chk.update(disj=disj, free0=free0, XT=XT, prep=prep, rec=rec, persist=persist)
    chk["b"] = disj and free0 and XT and prep and rec and persist
    chk["transfer"] = rec and not prep
    chk["supplied0"] = rec and not free0
    chk["t_used"] = tt
    chk["f"] = f
    # decoder: linear functional g on R's state at s with g . R_s = f . x_T on K
    g = None
    if fnz:
        MB = sp.blockR(sp.s)
        BT = sp.BT()
        rhs = [sum(f[a] * BT[a][j] for a in range(len(sp.cT))) % q for j in range(len(sp.B))]
        g = zq.solve([list(col) for col in zip(*MB)], rhs, q)
    chk["g"] = g
    nK = q ** rkB
    chk["literal"] = nK <= LIT
    # (c1): arrangement (K, decoder) is computed without reference to the laws; the laws must
    # differ on the law of f; no parameter source cites a target statistic
    def fval(tv):
        return sum(a * b for a, b in zip(f, tv)) % q
    if fnz:
        pfs = [pushforward(lw, fval) for lw in laws]
        differ = any(pfs[i] != pfs[j] for i in range(len(pfs)) for j in range(i))
    else:
        pfs, differ = [], False
    prov = not any(p[2] for p in sp.params) and not decoder_params_cite_target
    arr_same = True
    c2 = c3 = None
    if g is not None:
        if chk["literal"]:
            elems = zq.span_elements(sp.B, q, n)
            Ms = sp.Mp[sp.s]
            Mt0 = sp.Mp[tt] if tt is not None else None
            dec_by_tv, cond = {}, {}
            lit_prep = True if tt is None else len({tuple(zq.matvec([Mt0[r] for r in sp.cR], x, q))
                                                    for x in elems}) == 1
            lit_rec_map, lit_rec = {}, True
            for x in elems:
                tv = tuple(x[c] for c in sp.cT)
                Rs = zq.matvec([Ms[r] for r in sp.cR], x, q)
                d = sum(a * b for a, b in zip(g, Rs)) % q
                dec_by_tv.setdefault(tv, set()).add(d)
                if lit_rec_map.setdefault(tuple(Rs), fval(tv)) != fval(tv):
                    lit_rec = False
                rest = tuple(x[c] for c in range(n) if c not in sp.cT)
                cond.setdefault(tv, {}).setdefault(rest, 0)
                cond[tv][rest] += 1
            ntv = q ** len(sp.cT)
            c3 = all(len(v) == 1 for v in dec_by_tv.values()) and len(dec_by_tv) == ntv
            c2 = True
            for lw, pf in zip(laws, pfs):
                dl = {}
                for tv, ds in dec_by_tv.items():
                    (d,) = tuple(ds) if len(ds) == 1 else (None,)
                    if d is None:
                        c2 = False
                        break
                    dl[d] = dl.get(d, Fr(0)) + lw.get(tv, Fr(0))
                dl = {k: v for k, v in dl.items() if v}
                c2 = c2 and dl == pf
            # conditional law of the rest given the target value: uniform on the fibre, the
            # same for every tv-law (the joint is law(tv) x uniform(fibre))
            sizes = {len(v) for v in cond.values()}
            arr_same = len(sizes) == 1 and all(set(v.values()) == {1} for v in cond.values())
            chk["lit_prep"], chk["lit_rec"] = lit_prep, lit_rec
        else:
            # pointwise identity on a basis of K is exact by linearity
            Ms = sp.Mp[sp.s]
            ok = True
            for b in sp.B:
                Rs = zq.matvec([Ms[r] for r in sp.cR], b, q)
                if sum(a * c for a, c in zip(g, Rs)) % q != fval([b[c] for c in sp.cT]):
                    ok = False
            c2 = c3 = ok and XT
            chk["lit_prep"] = chk["lit_rec"] = None
    chk["c1"] = arr_same and differ and prov and (g is not None)
    chk["c2"] = c2 if g is not None else False
    chk["c3"] = c3 if g is not None else False
    chk["differ"], chk["prov"] = differ, prov
    # diagnostics
    rest_rows = [c for c in range(n) if c not in sp.cR]
    chk["copy"] = fnz and sp.records(f, sp.s, rows=rest_rows)
    chk["prep_any"] = any(tau < sp.s for tau in prep_times)
    chk["prep_times"] = prep_times
    chk["rec_times"] = rec_times
    chk["dimK"] = rkB
    return chk


def coset_laws(nT, q):
    """Pi for E1: the uniform law and the product law in which each target coordinate takes
    the value a with probability (1 + a) / (q (q + 1) / 2). For prime q every nontrivial Fourier
    coefficient of the one-coordinate law is nonzero (sum_a a w^(ka) = q / (w^k - 1)), so the
    law of every nonzero linear statistic differs from uniform; (c1) checks this directly.
    (A first choice, w(v) proportional to 1 + sum_k (k + 1) v_k, gives a uniform law of
    c_2 + c_6 at Q-CON's L = 8 witness and was replaced before any verdict; RESULT.md 2.)"""
    vals = list(itertools.product(range(q), repeat=nT))
    uni = {v: Fr(1, len(vals)) for v in vals}
    z = q * (q + 1) // 2
    non = {}
    for v in vals:
        w = Fr(1)
        for a in v:
            w *= Fr(1 + a, z)
        non[v] = w
    return [uni, non]


# ---------------------------------------------------------------- finite enumerated arrangements

class Enum:
    """A finite arrangement given by its support and joint law; one step function."""

    def __init__(self, name, support, step, cR, cT, f, s, decoder, t=None, s2=None,
                 ops=("step",), readout=None, params=None, joint=None, alphabet=2, W=0):
        self.name, self.support, self.step = name, list(support), step
        self.cR, self.cT, self.f, self.s, self.t, self.s2 = list(cR), list(cT), f, s, t, s2
        self.decoder = decoder
        self.ops = list(ops)
        self.readout = list(readout) if readout is not None else list(cR)
        self.params = params or []
        self.joint = joint
        self.alphabet = alphabet
        self.W = W
        tmax = max(s, s2 or 0, W)
        self.traj = {}
        for x in self.support:
            tr = [x]
            for _ in range(tmax):
                tr.append(self.step(tr[-1]))
            self.traj[x] = tr

    def R(self, x, tau, rows=None):
        rows = self.cR if rows is None else rows
        y = self.traj[x][tau]
        return tuple(y[c] for c in rows)

    def tv(self, x):
        return tuple(x[c] for c in self.cT)

    def prepared(self, tau, rows=None):
        return len({self.R(x, tau, rows) for x in self.support}) == 1

    def records(self, tau, rows=None):
        m = {}
        for x in self.support:
            k = self.R(x, tau, rows)
            v = self.f(self.tv(x))
            if m.setdefault(k, v) != v:
                return False
        return len({self.f(self.tv(x)) for x in self.support}) > 1

    def joint_law(self, law):
        if self.joint is not None:
            return self.joint(law)
        cnt = {}
        for x in self.support:
            cnt[self.tv(x)] = cnt.get(self.tv(x), 0) + 1
        return {x: law.get(self.tv(x), Fr(0)) / cnt[self.tv(x)] for x in self.support}


def eval_enum(sp, laws):
    chk = {}
    chk["a"] = ops_ok(sp.ops, sp.readout, sp.cR)
    n = len(sp.support[0])
    disj = not (set(sp.cR) & set(sp.cT))
    free0 = not sp.prepared(0)
    tvs = {sp.tv(x) for x in sp.support}
    XT = len(tvs) == sp.alphabet ** len(sp.cT)
    if sp.t is not None:
        prep = 0 < sp.t < sp.s and sp.prepared(sp.t)
        tt = sp.t
    else:
        cands = [tau for tau in range(1, sp.s) if sp.prepared(tau)]
        prep, tt = bool(cands), (cands[-1] if cands else None)
    rec = sp.records(sp.s)
    persist = True if sp.s2 is None else all(sp.records(tau) for tau in range(sp.s, sp.s2 + 1))
    chk.update(disj=disj, free0=free0, XT=XT, prep=prep, rec=rec, persist=persist, t_used=tt)
    chk["b"] = disj and free0 and XT and prep and rec and persist
    chk["transfer"] = rec and not prep and free0
    chk["supplied0"] = rec and not free0
    # (c1)
    nonT = [c for c in range(n) if c not in sp.cT]
    conds = []
    for lw in laws:
        J = sp.joint_law(lw)
        ptv = {}
        for x, w in J.items():
            ptv[sp.tv(x)] = ptv.get(sp.tv(x), Fr(0)) + w
        cond = {}
        for x, w in J.items():
            if w and ptv[sp.tv(x)]:
                key = (sp.tv(x), tuple(x[c] for c in nonT))
                cond[key] = cond.get(key, Fr(0)) + w / ptv[sp.tv(x)]
        conds.append(cond)
    arr_same = all(c == conds[0] for c in conds)
    pfs = [pushforward(lw, sp.f) for lw in laws]
    differ = any(pfs[i] != pfs[j] for i in range(len(pfs)) for j in range(i))
    prov = not any(p[2] for p in sp.params)
    chk["c1"] = arr_same and differ and prov
    chk["arr_same"], chk["differ"], chk["prov"] = arr_same, differ, prov
    # (c2)
    c2 = True
    for lw, pf in zip(laws, pfs):
        J = sp.joint_law(lw)
        dl = {}
        for x, w in J.items():
            d = sp.decoder(sp.R(x, sp.s))
            dl[d] = dl.get(d, Fr(0)) + w
        dl = {k: v for k, v in dl.items() if v}
        c2 = c2 and dl == pf
    chk["c2"] = c2
    # (c3)
    by = {}
    for x in sp.support:
        by.setdefault(sp.tv(x), set()).add(sp.decoder(sp.R(x, sp.s)))
    chk["c3"] = all(len(v) == 1 for v in by.values())
    # diagnostics
    rest = [c for c in range(n) if c not in sp.cR]
    chk["copy"] = sp.records(sp.s, rows=rest)
    chk["prep_any"] = (not free0) or prep
    chk["prep_times"] = [tau for tau in range(sp.W + 1) if sp.prepared(tau)] if sp.W else []
    chk["rec_times"] = [tau for tau in range(sp.W + 1) if sp.records(tau)] if sp.W else []
    return chk


def row(name, chk, sizes=""):
    cols = ["a", "disj", "free0", "XT", "prep", "rec", "persist", "b", "c1", "c2", "c3"]
    s = " ".join(f"{c}={flag(chk.get(c))}" for c in cols)
    d = f"diag: copy={flag(chk.get('copy'))} prepared-at-some-time<s={flag(chk.get('prep_any'))}"
    return f"{name} {sizes}: {s} | {d}"


# ======================================================================= controls

def wave_setup(L, q):
    M = zq.wave_step_matrix(L, q)
    ordM = q * L
    Mp = zq.powers(M, q, 2 * ordM + 2)
    return M, Mp, ordM


def q4_basis(L, P):
    R = list(range(0, L, P))
    T = [(r + 2) % L for r in R]
    B = [zq.unit(2 * L, c) for c in zq.coords(T)]
    for r in R:
        v = [0] * (2 * L)
        v[2 * r] = 1
        v[2 * ((r - 1) % L) + 1] = 1
        B.append(v)
    return B, R, T


def controls():
    out("== Controls (run first; any failure voids every verdict)")
    ok_all = True

    def report(name, ok, detail=""):
        nonlocal ok_all
        out(f"  [{'PASS' if ok else 'FAIL'}] {name}" + (f": {detail}" if detail else ""))
        if not ok:
            ok_all = False
            FAILED_CONTROLS.append(name)

    # G0: the matrix is the update; orbit period and half-turn
    for L in (4, 6, 8, 10, 12):
        for q in (3, 5):
            M, Mp, ordM = wave_setup(L, q)
            basis_ok = all(zq.matvec(M, zq.unit(2 * L, k), q) ==
                           zq.wave_step_vec(zq.unit(2 * L, k), L, q) for k in range(2 * L))
            per = Mp[q * L] == zq.identity(2 * L)
            half = Mp[q * L // 2] == zq.shift_matrix(L, L // 2)
            report(f"G0 L={L} q={q}", basis_ok and per and half,
                   "M = update on a basis; M^(qL) = 1; M^(qL/2) = tau_(L/2)")
    # G0b: the binary ring update is a bijection with the stated inverse (all states, L = 9)
    L = 9
    ok = True
    for k in range(1 << (2 * L)):
        x = tuple((k >> j) & 1 for j in range(2 * L))
        if zq.bin_step_inv(zq.bin_step(x, L), L) != x:
            ok = False
            break
    report("G0b binary ring L=9", ok, "F^-1 F = id on all 2^18 states")

    # K-valid: Q-CON's Q4 at L = 12, P = 4, q = 3
    L, q, P = 12, 3, 4
    M, Mp, ordM = wave_setup(L, q)
    B, R, T = q4_basis(L, P)
    sp = Coset("K-valid", L, q, B, zq.coords(R), zq.coords(T), s=2, t=1, Mp=Mp, ordM=ordM,
               params=[("K", "Q-CON Theorem Q4 construction", False),
                       ("f, g", "solved from M^s and K", False)])
    chk = eval_coset(sp, coset_laws(len(sp.cT), q))
    out("  " + row("K-valid Q4", chk, f"(L={L}, P={P}, q={q}, |K|={q ** chk['dimK']})"))
    report("K-valid accepted", first_failure(chk) is None and chk["literal"]
           and chk["lit_prep"] and chk["lit_rec"], verdict_text(chk))
    kvalid = (sp, chk)

    # K-hard: the apparatus stores a pre-sampled value with the target law; decoder ignores T
    L, q = 8, 3
    tsite, hsite, wsite = 4, 0, 1
    cT = zq.coords([tsite])
    supp = []
    for a, b, w in itertools.product(range(q), range(q), range(q)):
        x = [0] * (2 * L)
        x[cT[0]], x[cT[1]] = a, b
        x[2 * wsite + 1] = w
        supp.append(tuple(x))
    fstat = (lambda tv: tv[1])

    def joint_hard(law):
        pf = pushforward(law, fstat)
        return {x: law.get((x[cT[0]], x[cT[1]]), Fr(0)) * pf.get(x[2 * wsite + 1], Fr(0))
                for x in supp}
    sp = Enum("K-hard", supp, lambda x: tuple(zq.wave_step_vec(list(x), L, q)),
              zq.coords([hsite]), cT, fstat, s=1, decoder=lambda Rs: Rs[1],
              params=[("stored value law", "the target law", True)], joint=joint_hard,
              alphabet=q)
    chk = eval_enum(sp, coset_laws(2, q))
    out("  " + row("K-hard", chk, f"(L={L}, q={q})"))
    report("K-hard fails (c1) and (c3)", chk["c1"] is False and chk["c3"] is False,
           f"c2={flag(chk['c2'])} (the record law matches the target law, as built)")

    # K-tuned: threshold decoder 1[c_T < k] on an exact copy, k from a named target probability
    L, q, P = 12, 3, 6
    M, Mp, ordM = wave_setup(L, q)
    B, R, T = q4_basis(L, P)
    elems = zq.span_elements(B, q, 2 * L)
    k = 2      # source: "P_uniform(c_2 < k) = 2/3", a target probability
    cT = [2 * 2 + 1]              # current value of target site 2
    sp = Enum("K-tuned", elems, lambda x: tuple(zq.wave_step_vec(list(x), L, q)),
              zq.coords([0]), cT, lambda tv: int(tv[0] < k), s=2, t=1,
              decoder=lambda Rs: int(Rs[1] < k),
              params=[("k", "P_uniform(c_T < k) = 2/3", True)], alphabet=q)
    # the remaining target coordinates are environment for this statistic; the law on c_2
    lawsT = [{(v,): Fr(1, q) for v in range(q)},
             {(v,): Fr(1 + v, sum(1 + u for u in range(q))) for v in range(q)}]
    chk = eval_enum(sp, lawsT)
    out("  " + row("K-tuned", chk, f"(L={L}, P={P}, q={q})"))
    report("K-tuned fails (c1) on provenance, passes (c2) and (c3)",
           chk["c1"] is False and chk["prov"] is False and chk["arr_same"] and chk["differ"]
           and chk["c2"] and chk["c3"])

    # K-inject: a write after time 0 on the K-valid arrangement
    spk, chk0 = kvalid
    spi = Coset("K-inject", spk.L, spk.q, spk.B, spk.cR, spk.cT, s=2, t=1, Mp=spk.Mp,
                ordM=spk.ordM, ops=("step", ("write", "R <- f(T)", 1), "step"))
    chk = eval_coset(spi, coset_laws(len(spi.cT), spi.q))
    report("K-inject fails (a)", chk["a"] is False, verdict_text(chk))

    # K-one-tick: a holder whose record is held for one tick (reading R2). Q-CON's Theorem Q2
    # construction at L = 10, q = 3 (outside E1's sizes): K = X_(C_0), R = {0}, T = {4, 6},
    # t = qL/2, s = qL/2 + 1. (The K-valid holder was tried first and holds its record at
    # times 2..6, so it is not a one-tick case; RESULT.md 2.)
    L, q = 10, 3
    M, Mp, ordM = wave_setup(L, q)
    h = L // 2
    Bo = [zq.unit(2 * L, c) for c in zq.coords(range(0, L, 2))]
    for s2, need in ((q * h + 3, False), (None, True)):
        spo = Coset("K-one-tick", L, q, Bo, zq.coords([0]), zq.coords([h - 1, h + 1]),
                    s=q * h + 1, t=q * h, s2=s2, Mp=Mp, ordM=ordM)
        chk = eval_coset(spo, coset_laws(len(spo.cT), q))
        if s2 is not None:
            report("K-one-tick fails (b) on persistence alone",
                   chk["b"] is False and chk["persist"] is False and chk["prep"] and chk["rec"]
                   and chk["free0"] and chk["disj"] and chk["XT"],
                   f"record held at times {chk['rec_times']} of 0..{ordM}")
        else:
            report("K-one-tick, same arrangement with one opportunity, passes",
                   first_failure(chk) is None, verdict_text(chk))

    # K-wire: the half-turn carrying T to an unprepared R; and R = T at s = 0
    L, q = 6, 3
    M, Mp, ordM = wave_setup(L, q)
    B = [zq.unit(2 * L, c) for c in range(2 * L)]
    spw = Coset("K-wire", L, q, B, zq.coords([0]), zq.coords([3]), s=q * L // 2, Mp=Mp,
                ordM=ordM, f=[0, 1, 0, 0])
    chk = eval_coset(spw, coset_laws(2, q))
    report("K-wire (half-turn) fails (b)", chk["b"] is False and chk["rec"] and not chk["prep"],
           verdict_text(chk))
    spw0 = Coset("K-wire0", L, q, B, zq.coords([0]), zq.coords([0]), s=0, Mp=Mp, ordM=ordM,
                 f=[0, 1])
    chk = eval_coset(spw0, coset_laws(2, q))
    report("K-wire (R = T at s = 0) fails (b)", chk["b"] is False and chk["disj"] is False,
           verdict_text(chk))

    # item 20 controls: no_copy_unready (all free, surjective update: holder and rest never
    # both determine a nonconstant quantity of the target)
    L, q = 4, 3
    M, Mp, ordM = wave_setup(L, q)
    n = 2 * L
    cR, cT = zq.coords([0]), zq.coords([2])
    rest = [c for c in range(n) if c not in cR]
    ok = True
    for tau in range(ordM + 1):
        Mt = Mp[tau]
        # f . e_T in rowspace(M^tau_R) ∩ rowspace(M^tau_rest)?
        A = [Mt[r] for r in cR]
        Bm = [Mt[r] for r in rest]
        for fvec in itertools.product(range(q), repeat=len(cT)):
            if not any(fvec):
                continue
            tgt = [0] * n
            for a, c in zip(fvec, cT):
                tgt[c] = a
            inR = zq.rank(A + [tgt], q) == zq.rank(A, q)
            inS = zq.rank(Bm + [tgt], q) == zq.rank(Bm, q)
            if inR and inS:
                ok = False
    report("K-nocopy (no_copy_unready, L=4 q=3, every t <= qL)", ok)
    return ok_all


# ======================================================================= E1

def qcon_witnesses():
    """Q-CON's enumeration witnesses (qcon_enum.out) named by the plan: P = 2 at L = 6,
    P = 4 at L = 8, P = L at L = 4; for P = L the admissible v is the first basis vector of
    ker M_{t,R} restricted to R ∪ E with nonzero R-part (deterministic)."""
    W = []
    for q, (t6, s6), (t4, s4) in ((3, (9, 12), (6, 8)), (5, (15, 22), (10, 12))):
        # L = 6, P = 2, Case II: K = X_{C_0}, R = [0, 2], T = [4]
        L = 6
        B = [zq.unit(2 * L, c) for c in zq.coords([0, 2, 4])]
        W.append(("Q-CON L=6 P=2 (case B)", L, q, B, [0, 2], [4], t6, s6))
        # L = 8, P = 4, Case I with the recorded v
        L = 8
        v = [1] + [0] * 14 + [1]
        B = [zq.unit(2 * L, c) for c in zq.coords([2, 6])]
        TP = zq.shift_matrix(L, 4)
        B += [v, zq.matvec(TP, v, q)]
        W.append(("Q-CON L=8 P=4 (case B)", L, q, B, [0, 4], [2, 6], 1, 2))
        # L = 4, P = 4 (= L), Case I: R = [0], T = [1], E = [2, 3]
        L = 4
        M, Mp, ordM = wave_setup(L, q)
        cR, cRE = zq.coords([0]), zq.coords([0, 2, 3])
        Mt = Mp[t4]
        N = zq.nullspace([[Mt[r][c] for c in cRE] for r in cR], q, ncols=len(cRE))
        v = None
        for nv in N:
            full = [0] * (2 * L)
            for c, a in zip(cRE, nv):
                full[c] = a
            if any(full[c] for c in cR):
                v = full
                break
        B = [zq.unit(2 * L, c) for c in zq.coords([1])] + [v]
        W.append(("Q-CON L=4 P=4 (case C)", L, q, B, [0], [1], t4, s4))
    return W


def e1():
    out("== E1 (items 1-2): Q-CON witness cosets and SM 4.1.2's fixed rests; exact over one "
        "orbit period")
    res = {"item1": [], "item2": [], "prep": [], "stm": []}
    for name, L, q, B, R, T, t, s in qcon_witnesses():
        M, Mp, ordM = wave_setup(L, q)
        sp = Coset(name, L, q, B, zq.coords(R), zq.coords(T), s=s, t=t, Mp=Mp, ordM=ordM,
                   params=[("K", "Q-CON enumeration witness", False),
                           ("f, g", "solved from M^s and K", False)])
        chk = eval_coset(sp, coset_laws(len(sp.cT), q))
        cone = cone_ok(sp, chk)
        out("  " + row(name, chk, f"(q={q}, t={t}, s={s}, |K|={q ** chk['dimK']}, "
                                  f"literal={chk['literal']})"))
        out(f"     prepared at times {chk['prep_times']} of 0..{ordM}; records f={chk['f']} "
            f"at times {chk['rec_times']}; budget control {flag(cone)}")
        res["item1"].append((name, q, chk, cone))
    # --- SM 4.1.2 positive preparation statements over one orbit period
    for L in (4, 6, 8, 10):
        for q in (3, 5):
            M, Mp, ordM = wave_setup(L, q)
            h = L // 2
            n = 2 * L
            allR = 0
            okR = True
            for mask in range(1, 1 << L):
                Rs = [i for i in range(L) if mask >> i & 1]
                if set(Rs) & {(i + h) % L for i in Rs}:
                    continue
                allR += 1
                cR = zq.coords(Rs)
                blk = [[Mp[q * L // 2][r][c] for c in cR] for r in cR]
                if any(any(x) for x in blk):
                    okR = False
            # single site: all prepared times (pair and slice) over the orbit
            cR = zq.coords([0])
            pair_t = [tau for tau in range(ordM + 1)
                      if not any(Mp[tau][r][c] for r in cR for c in cR)]
            slice_t = [tau for tau in range(ordM + 1)
                       if not any(Mp[tau][1][c] for c in cR)]
            ok = okR and (q * L // 2 in pair_t) and (q * L // 2 in slice_t)
            out(f"  SM prep L={L} q={q}: ring_region_prep on all {allR} regions R with "
                f"R ∩ (R+L/2) = ∅ at qL/2: {flag(okR)}; site 0 pair prepared at "
                f"{pair_t}, slice at {slice_t} (of 0..{ordM})")
            res["prep"].append((L, q, ok))
    # --- SM 4.1.2 record statements, checked as stated, over one orbit period
    for L in (4, 6, 8):
        for q in (3, 5):
            M, Mp, ordM = wave_setup(L, q)
            h, n, T2 = L // 2, 2 * L, q * L // 2
            i, j = 0, h
            # ring_half_turn_swap: holder region {0} holds x(j) at qL/2; rest independent of x(j)
            Mt = Mp[T2]
            hold = all(Mt[2 * i + a] == zq.unit(n, 2 * j + a) for a in range(2))
            indep = all(Mt[r][c] == 0 for r in range(n) if r not in zq.coords([i])
                        for c in zq.coords([j]))
            # ring_copy_cur: first slot of i at qL/2+1 is c_j; rest determines c_j given p_(j+1)
            Mt1 = Mp[T2 + 1]
            copy1 = Mt1[2 * i] == zq.unit(n, 2 * j + 1)
            Bc = [zq.unit(n, c) for c in range(n) if c != 2 * ((j + 1) % L)]
            spc = Coset("copy", L, q, Bc, [c for c in range(n) if c not in zq.coords([i])],
                        [2 * j + 1], s=T2 + 1, Mp=Mp, ordM=ordM, f=[1])
            copy2 = spc.records([1], T2 + 1)
            # ring_copy_cur_only: changing p_j alone leaves every site other than i unchanged
            only = all(Mt1[r][2 * j] == 0 for r in range(n) if r not in zq.coords([i]))
            # ring_window_fwd/bwd: K = X_{i,j}; holder determines x(j) at qL/2 ± s, s < L/2
            Bw = [zq.unit(n, c) for c in zq.coords([i, j])]
            spw = Coset("win", L, q, Bw, zq.coords([i]), zq.coords([j]), s=T2, Mp=Mp, ordM=ordM)
            win_t = [tau for tau in range(ordM + 1)
                     if spw.records([1, 0], tau) and spw.records([0, 1], tau)]
            win = all(T2 + d in win_t and T2 - d in win_t for d in range(h))
            stm = hold and indep and copy1 and copy2 and only and win
            line = (f"  SM records L={L} q={q}: half_turn_swap {flag(hold and indep)}, "
                    f"copy_cur {flag(copy1 and copy2)}, copy_cur_only {flag(only)}, "
                    f"window (L-1 times around qL/2) {flag(win)}; window holds at {win_t}")
            mem = None
            if L >= 6:
                fixed = {2 * i, 2 * ((i - 1) % L) + 1, 2 * j, 2 * j + 1, 2 * ((j - 1) % L) + 1}
                Bm = [zq.unit(n, c) for c in range(n) if c not in fixed]
                spm = Coset("mem", L, q, Bm, zq.coords([i]), [2 * ((i + 1) % L) + 1], s=1,
                            Mp=Mp, ordM=ordM, f=[1])
                m1 = spm.records([1], 1)
                m2 = not any(any(r) for r in spm.blockR(T2))
                spm3 = Coset("mem3", L, q, Bm, zq.coords([i]), [2 * ((j + 1) % L) + 1],
                             s=T2 + 1, Mp=Mp, ordM=ordM, f=[1])
                m3 = spm3.records([1], T2 + 1)
                mem = m1 and m2 and m3
                stm = stm and mem
                line += f", memory_reuse {flag(mem)}"
            out(line)
            res["stm"].append((L, q, stm))
            # --- (a)-(c) on the SM record constructions, as measurements
            cases = [
                ("SM half-turn transfer", [zq.unit(n, c) for c in range(n)], [i], [j], T2, None,
                 [0, 1], "every site free"),
                ("SM copy_cur", Bc, [i], [j], T2 + 1, None, [0, 1],
                 "every site free but p_(j+1)"),
                ("SM window (fwd, s=0)", Bw, [i], [j], T2, None, None, "every site fixed but i, j"),
            ]
            if L >= 6:
                cases.append(("SM memory_reuse first record", Bm, [i], [(i + 1) % L], 1, None,
                              [0, 1], "p_i, c_(i-1), pair of j, c_(j-1) fixed"))
                cases.append(("SM memory_reuse reuse record", Bm, [i], [(j + 1) % L], T2 + 1, T2,
                              [0, 1], "p_i, c_(i-1), pair of j, c_(j-1) fixed"))
            for nm, Bx, Rx, Tx, s, t, f, desc in cases:
                # target T: the stated target site; its coordinates outside K are fixed, so T is
                # taken as the free coordinates of the target site
                cT = [c for c in zq.coords(Tx) if zq.rank(Bx + [zq.unit(n, c)], q) == zq.rank(Bx, q)]
                ff = None if f is None else [f[zq.coords(Tx).index(c)] for c in cT]
                if ff is not None and not any(ff):
                    ff = None
                sp = Coset(nm, L, q, Bx, zq.coords(Rx), cT, s=s, t=t, f=ff, Mp=Mp, ordM=ordM,
                           params=[("K", f"SM 4.1.2 / Lean hypotheses: {desc}", False),
                                   ("f, g", "stated target; g solved from M^s and K", False)])
                chk = eval_coset(sp, coset_laws(len(cT), q))
                cone = cone_ok(sp, chk) if first_failure(chk) is None else None
                out("    " + row(nm, chk, f"(L={L}, q={q}, s={s}, |K|={q ** chk['dimK']})"))
                out(f"       verdict: {verdict_text(chk)}"
                    + (f"; budget control {flag(cone)}" if cone is not None else ""))
                res["item2"].append((nm, L, q, chk, cone))
    return res


def cone_ok(sp, chk):
    """Readiness budget (kernel cone_budget, readiness-budget record on main): departure in R's
    backward cone at t, in units of log q, is at least 2|R|."""
    if chk.get("t_used") is None:
        return None
    t = chk["t_used"]
    L, q = sp.L, sp.q
    Rs = sorted({c // 2 for c in sp.cR})
    C = sorted({(r + k) % L for r in Rs for k in range(-t, t + 1)})
    cC = zq.coords(C)
    dimC = zq.rank([[b[c] for c in cC] for b in sp.B], q)
    return 2 * len(C) - dimC >= 2 * len(Rs)


# ======================================================================= E2, E3 (binary ring)

def eta_support(L, c):
    """Preparation-loading 4.1: root X_0 = X_1 = Y_0 = 0, Y_1 = c; constraints (6a)-(6c);
    remaining X and Y free. Index 2i = Y_i (previous), 2i + 1 = X_i (current)."""
    m = lambda i: i % L
    fixedX = {m(0), m(1), m(-1), m(2), m(3)}
    detY = {m(-2), m(-1), m(3), m(4), m(5)}
    freeX = [i for i in range(L) if i not in fixedX]
    freeY = [i for i in range(L) if i not in detY and i not in (0, 1)]
    supp = []
    for bx in itertools.product((0, 1), repeat=len(freeX)):
        X = [0] * L
        for i, b in zip(freeX, bx):
            X[i] = b
        for by in itertools.product((0, 1), repeat=len(freeY)):
            Y = [0] * L
            for i, b in zip(freeY, by):
                Y[i] = b
            Y[0], Y[1] = 0, c
            Y[m(-2)] = X[m(-3)]
            Y[m(-1)] = X[m(-2)]
            Y[m(3)] = X[m(4)] | X[m(5)]
            Y[m(4)] = X[m(5)] | X[m(6)]
            Y[m(5)] = X[m(4)] ^ (X[m(6)] | X[m(7)])
            x = [0] * (2 * L)
            for i in range(L):
                x[2 * i], x[2 * i + 1] = Y[i], X[i]
            supp.append(tuple(x))
    return supp


def beta_support(L, c):
    """NATIVE-PREP-SRC-1 section 3: V = {-3..7} mod L; X_j = 0 on V; Y_j = 0 on V except
    Y_1 = c and Y_2 = Z free; coordinates outside V free."""
    V = {j % L for j in range(-3, 8)}
    freeX = [i for i in range(L) if i not in V]
    freeY = [i for i in range(L) if i not in V] + [2]
    supp = []
    for bx in itertools.product((0, 1), repeat=len(freeX)):
        for by in itertools.product((0, 1), repeat=len(freeY)):
            X, Y = [0] * L, [0] * L
            for i, b in zip(freeX, bx):
                X[i] = b
            for i, b in zip(freeY, by):
                Y[i] = b
            Y[1] = c
            x = [0] * (2 * L)
            for i in range(L):
                x[2 * i], x[2 * i + 1] = Y[i], X[i]
            supp.append(tuple(x))
    return supp


def ic_support(L, c):
    """Target I_c (preparation-loading (2)): A_1 = c, A_2 = z free, A_i = 0 for i in
    {-2,-1,0,3,4,5}, B_i = 0 for i in {-1,0,1,2,3}; others free. A current, B previous."""
    m = lambda i: i % L
    K = {m(-2), m(-1), m(0), m(3), m(4), m(5)}
    J = {m(-1), m(0), m(1), m(2), m(3)}
    freeA = [i for i in range(L) if i not in K and i != 1]
    freeB = [i for i in range(L) if i not in J]
    S = set()
    for ba in itertools.product((0, 1), repeat=len(freeA)):
        for bb in itertools.product((0, 1), repeat=len(freeB)):
            x = [0] * (2 * L)
            for i, b in zip(freeA, ba):
                x[2 * i + 1] = b
            for i, b in zip(freeB, bb):
                x[2 * i] = b
            x[2 * 1 + 1] = c
            S.add(tuple(x))
    return S


def bin_np_step(S, L):
    """Vectorized F on integer-coded states: bit 2i = Y_i, bit 2i+1 = X_i."""
    X = [(S >> (2 * i + 1)) & 1 for i in range(L)]
    Y = [(S >> (2 * i)) & 1 for i in range(L)]
    out_ = np.zeros_like(S)
    for i in range(L):
        fi = X[(i - 1) % L] ^ (X[(i + 1) % L] | X[(i + 2) % L])
        out_ |= (X[i] << (2 * i)) | ((fi ^ Y[i]) << (2 * i + 1))
    return out_


def e2_identity():
    """Exact confirmation of preparation-loading's forward identity (plan E2 check)."""
    out("  E2 identity (preparation-loading 4.1-4.2; NATIVE-PREP-SRC-1 3), exact:")
    ok_all = True
    for L in (9, 10, 11):
        m = min(L, 11)
        step = lambda x: zq.bin_step(x, L)
        # full-ring masses and countercontrol, all 2^(2L) states
        S = np.arange(1 << (2 * L), dtype=np.int64)
        F1 = bin_np_step(S, L)
        perm = np.unique(F1).size == S.size
        bit = lambda arr, k: (arr >> k) & 1
        Xb = lambda arr, i: bit(arr, 2 * (i % L) + 1)
        Yb = lambda arr, i: bit(arr, 2 * (i % L))
        line = f"    L={L}: F bijective on 2^{2 * L} states {flag(perm)}"
        for c in (0, 1):
            root = (Xb(S, 0) == 0) & (Xb(S, 1) == 0) & (Yb(S, 0) == 0) & (Yb(S, 1) == c)
            E = ((Xb(S, -1) == 0) & (Xb(S, 2) == 0) & (Xb(S, 3) == 0)
                 & (Yb(S, -2) == Xb(S, -3)) & (Yb(S, -1) == Xb(S, -2))
                 & (Yb(S, 3) == (Xb(S, 4) | Xb(S, 5))) & (Yb(S, 4) == (Xb(S, 5) | Xb(S, 6)))
                 & (Yb(S, 5) == (Xb(S, 4) ^ (Xb(S, 6) | Xb(S, 7)))))
            nroot = int(root.sum())
            nE = int((root & E).sum())
            mass = Fr(nE, nroot)
            A1 = Xb(F1, 1)
            correct = Fr(int((root & (A1 == c)).sum()), nroot)
            counter = bool(np.all(A1[root] == (c ^ (Xb(S, 2)[root] | Xb(S, 3)[root]))))
            eta = set(eta_support(L, c))
            eta_np = set(int(v) for v in S[root & E])
            enc = lambda x: sum(b << k for k, b in enumerate(x))
            eta_match = {enc(x) for x in eta} == eta_np
            img = {step(x) for x in eta}
            Ic = ic_support(L, c)
            ident = img == Ic
            a1 = all(y[3] == c for y in img)
            zz = all(step(x)[5] == (x[4] ^ x[9]) for x in eta)
            beta = set(beta_support(L, c))
            bsub = beta < eta
            bimg = {step(x) for x in beta} <= Ic
            hb = (2 * L - 4) - (2 * (L - m) + 1)
            nb = len(beta) == 2 ** (2 * (L - m) + 1)
            ok = (perm and mass == Fr(1, 256) and correct == Fr(1, 4) and counter and eta_match
                  and ident and a1 and zz and bsub and bimg and nb and hb == 2 * m - 5
                  and len(eta) == 2 ** (2 * L - 12))
            ok_all = ok_all and ok
            line += (f"; c={c}: U_c[(6)]={mass} correct-load-under-U_c={correct} "
                     f"countercontrol(8)={flag(counter)} eta=U_c|(6) {flag(eta_match)} "
                     f"F(eta)=I_c {flag(ident)} A_1=c {flag(a1)} A_2=Z {flag(zz)} "
                     f"beta<eta {flag(bsub)} F(beta)<=I_c {flag(bimg)} "
                     f"beta deficit {hb} bits")
        out(line)
    return ok_all


def e2():
    out("== E2 (items 4, 5, 25): the request c delivered to the holder; Pi = c uniform, "
        "P(c=1) = 1/4")
    idok = e2_identity()
    res = []
    laws = [{(0,): Fr(1, 2), (1,): Fr(1, 2)}, {(0,): Fr(3, 4), (1,): Fr(1, 4)}]
    for arr, fn in (("eta", eta_support), ("beta", beta_support)):
        for L in (9, 10, 11):
            supp = fn(L, 0) + fn(L, 1)
            step = (lambda LL: (lambda x: zq.bin_step(x, LL)))(L)
            sp = Enum(f"E2 {arr}", supp, step, zq.coords([1]), [2], lambda tv: tv[0], s=1,
                      decoder=lambda Rs: Rs[1],
                      params=[("arrangement", f"{arr} as recorded", False),
                              ("decoder", "the visible current value A_1 (recorded cut)", False)],
                      W=12)
            chk = eval_enum(sp, laws)
            out("  " + row(f"E2 {arr} L={L}", chk, f"(|supp|={len(supp)})"))
            out(f"     verdict: {verdict_text(chk)}")
            # diag: slot-level reading (holder = current slot of site 1) and site -1 at s = 2
            spd = Enum("E2 slot", supp, step, [3], [2], lambda tv: tv[0], s=1,
                       decoder=lambda Rs: Rs[0])
            cd = eval_enum(spd, laws)
            spm = Enum("E2 site -1", supp, step, zq.coords([L - 1]), [2], lambda tv: tv[0], s=2,
                       decoder=lambda Rs: Rs[1])
            cm = eval_enum(spm, laws)
            out(f"     diag slot-level holder X_1: free0={flag(cd['free0'])} copy={flag(cd['copy'])}"
                f" verdict-if-declared: {verdict_text(cd)}")
            out(f"     diag undeclared holder site -1 at s=2: {verdict_text(cm)}")
            res.append((arr, L, chk, cd, cm))
    return idok, res


def e3():
    out("== E3 (items 6, 12): physical-interface 5's write into the declared observer "
        "(sites 0, 1), retained over two opportunities (s = 2 .. 4)")
    res = []
    for arr, fn in (("eta", eta_support), ("beta", beta_support)):
        for L in (9, 10, 11):
            for c in (0, 1):
                supp = fn(L, c)
                step = (lambda LL: (lambda x: zq.bin_step(x, LL)))(L)
                if arr == "eta":
                    cT, fstat = [4, 9], (lambda tv: tv[0] ^ tv[1])        # Z = Y_2 XOR X_4
                    laws = [{tv: Fr(1, 4) for tv in itertools.product((0, 1), repeat=2)},
                            {tv: Fr(3 if tv[0] == 0 else 1, 4) * Fr(3 if tv[1] == 0 else 1, 4)
                             for tv in itertools.product((0, 1), repeat=2)}]
                else:
                    cT, fstat = [4], (lambda tv: tv[0])                   # Z = Y_2 (X_4 = 0)
                    laws = [{(0,): Fr(1, 2), (1,): Fr(1, 2)}, {(0,): Fr(3, 4), (1,): Fr(1, 4)}]
                sp = Enum(f"E3 {arr}", supp, step, zq.coords([0, 1]), cT, fstat, s=2, s2=4,
                          decoder=lambda Rs: Rs[3],
                          params=[("arrangement", f"{arr} with request c={c}", False),
                                  ("decoder", "controller current value at s (physical-interface 5)",
                                   False)], W=12)
                chk = eval_enum(sp, laws)
                out("  " + row(f"E3 {arr} L={L} c={c}", chk, f"(|supp|={len(supp)})"))
                out(f"     verdict: {verdict_text(chk)}; record times of 0..12: {chk['rec_times']}")
                diag = None
                if arr == "eta":
                    sp3 = Enum("E3 site 3", supp, step, zq.coords([3]), cT, fstat, s=2,
                               decoder=lambda Rs: Rs[1], W=12)
                    diag = eval_enum(sp3, laws)
                    out(f"     diag undeclared holder site 3: t={diag['t_used']} "
                        f"verdict-if-declared: {verdict_text(diag)}; persist(2..4)="
                        f"{flag(all(sp3.records(tt) for tt in range(2, 5)))}")
                res.append((arr, L, c, chk, diag))
    return res


# ======================================================================= E4, E5

def e4(e1res):
    out("== E4 (items 8, 9, 11): readiness from a stated configuration; measure-carried "
        "readiness against (a)")
    init_a = ops_ok(["step", "step"], [0], [0])
    post_a = ops_ok(["step", ("postselect", "no-herald"), "step"], [0], [0])
    herald_a = ops_ok(["step", ("postselect", "herald-kept"), "step"], [0], [0])
    passes = [(nm, q) for nm, q, chk, cone in e1res["item1"] if first_failure(chk) is None and cone]
    passes += [(nm, L, q) for nm, L, q, chk, cone in e1res["item2"]
               if first_failure(chk) is None and cone]
    out(f"  readiness carried by the time-0 law: (a)={flag(init_a)}; by conditioning on a later "
        f"ready event without a herald: (a)={flag(post_a)}; on a herald written by the update "
        f"with failure mass kept: (a)={flag(herald_a)}")
    out(f"  E1 passes with the budget control (cone_budget) satisfied: {len(passes)}")
    return init_a and not post_a and herald_a and bool(passes), passes


# Records' own forward results for E5 (plan: no control runs; no pass is issued). A row is
# "fails (x) as recorded" only where the record itself establishes the failure of a component
# that audit II.5 keeps; otherwise "undecided".
E5 = [
    ("15", "SC-04 (#1377)", "b",
     "repeatable-measurement-feasibility DECISION.md L3: at the exact ready signature for a common "
     "second request the first result cannot be read from the same four coordinates (kept: two "
     "opportunities)"),
    ("15", "SC-05 (#1363)", None,
     "diffusion-readiness ASSESSMENT.md L3-6: stops at the local temperature gradient; transport, "
     "readiness, replenishment and control tests unreached"),
    ("15", "SC-06 (O-ACC)", None,
     "O-ACC.md L354: first stop is the producer; selector, held address and read not exhibited"),
    ("15", "SC-18 (TUNE-1)", None,
     "TUNE-1-SOURCING-r2.md L14, L282: stop at the ready resource"),
    ("15", "SC-19 (PSH)", None, "physical-source-hypotheses LEDGER.md: documentary stops; no "
     "access chain evaluated"),
    ("15", "SC-20b (accrec)", None, "accrec: Part B VOID, diagnostic INCONCLUSIVE, positives "
     "capped in advance"),
    ("15", "SC-24 (controller)", None, "substratum native-later-operand-and-controller.md L126-139: "
     "physical-source gate open at the controller's original-time source"),
    ("16", "native-preparation-quantum-behaviour", None,
     "first outstanding link: matched incident preparation and delivered setting"),
    ("16", "native-producer-capture-marker", "b",
     "1-NATIVE-PRODUCER-RESULT.md L3: the simultaneous rounding constraints exclude the exact "
     "line target for all six preparations of the family"),
    ("16", "two-path-interference", None, "first admission test: matched incident and single-arm "
     "preparation"),
    ("16", "organized-preparation", None, "first stop: no established correspondence for matched "
     "loading windows"),
    ("16", "access-detection-erasure", None, "stop at production of the matched incident precursor"),
    ("16", "hobs-* (11 records)", None, "each stops at a preparation, launch or readiness link; "
     "several compare laboratory mechanisms not under the (xiii) update"),
    ("18", "#1059 (c) physical factory", None, "born physical-law-selection-1059-20261201 RESULT.md "
     "L3: stopped at the native preload source"),
    ("19", "#868 preparer for the pair operation", None, "oi-qm-ext-1 pair-operation-source.md "
     "L166: first gap is the concrete pair update and preparer"),
    ("24", "SC-03 components (d), (e)", None, "kept components (a)-(c) carry no positive R-o "
     "result on main (audit II.5a); i17 is an exclusion"),
]


def main():
    ctl = controls()
    out(f"controls: {'all pass' if ctl else 'FAILED: ' + ', '.join(FAILED_CONTROLS)}")
    out()
    r1 = e1()
    out()
    idok, r2 = e2()
    out()
    r3 = e3()
    out()
    e4ok, passes = e4(r1)
    out()
    # ------------------------------------------------------------- verdict lines
    out("verdict (generated from the check booleans above; valid only over 'controls: all pass')")
    if not ctl:
        out("VOID: a control failed; no verdict is issued.")
        return
    # item 1
    for nm, q, chk, cone in r1["item1"]:
        v = verdict_text(chk) if cone else "undecided (budget control failed)"
        out(f"item 1  {nm} q={q}: {v}")
    # item 2
    prep_ok = all(ok for _, _, ok in r1["prep"]) and all(ok for _, _, ok in r1["stm"])
    out(f"item 2  SM 4.1.2 ring statements over one orbit period (preparation L = 4..10, "
        f"records L = 4..8; q = 3, 5): "
        f"{'all confirmed' if prep_ok else 'NOT all confirmed'}")
    for nm, L, q, chk, cone in r1["item2"]:
        v = verdict_text(chk)
        if v == "passes existence" and not cone:
            v = "undecided (budget control failed)"
        out(f"item 2  {nm} L={L} q={q}: {v}")
    out("item 2  torus statements: not checked (plan E1)")
    # items 4, 5, 25
    for arr, L, chk, cd, cm in r2:
        out(f"items 4, 5, 25  E2 {arr} L={L}: {verdict_text(chk)}"
            + ("" if idok else "; identity NOT confirmed"))
    out(f"items 4, 5, 25  E2 forward-loading identity: {'confirmed' if idok else 'NOT confirmed'}")
    out("item 4  Fredkin-Toffoli candidate (CP-PREP-1): fails (a) as recorded (another law); "
        "its F part is the E2 line")
    # items 6, 12
    for arr, L, c, chk, diag in r3:
        out(f"items 6, 12  E3 {arr} L={L} c={c}: {verdict_text(chk)}")
    # E4
    for it, part in (("8", "N-8 origin rule (F part)"), ("9", "decision 7 'until readiness is "
                                                              "sourced' (F part)")):
        v = "passes existence" if e4ok else "undecided"
        out(f"item {it}  {part}: {v} for the arranged configurations of E1 that pass; "
            "typicality not tested")
    out("item 11  K-16 H-sel ceiling (T part): undecided (typicality, posit (iv); not tested)")
    for it, nm, fx, src in E5:
        v = f"fails ({fx}) as recorded" if fx else "undecided"
        out(f"item {it}  {nm}: {v} (E5, no control; {src})")


if __name__ == "__main__":
    main()
