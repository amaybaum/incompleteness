"""MEAS-REC (#914): items re-evaluated under (M1)-(M3); spans; controls first.

Plan: ../PLAN.md (posted at #914 c.7465371293). Exact arithmetic only. Deterministic; run as
`python3 meas_rec.py`, expected output meas_rec.out. Imports the MEAS-EXIST arrangements unchanged
from ../../meas-exist-914-20261206/comp (meas_exist.py, zq.py).

Definitions (plan section 3; the same as MeasRec.lean):
  M1  f factors through the target coordinates T on the support P; at time 0 neither the holder's
      coordinates nor the complement of T determine f on P; the holder determines f at s.
  M2(w)  the same holder determines f at every time in [s, s + w].
  M3  f takes two values on P.
  span sigma  the largest w with M2(w) from the stated s (searched to one orbit period for the
      linear ring arrangements and to the enumerated horizon W for the binary ring, printed with
      ">=" where the horizon is reached).
  NoPrior (named strengthening, reported, not in the rule)  every time-0 fibre of the holder meets
      every value of f on P.

Decision rule (plan section 7): per item, checks in the order M1, M2(w), M3, (a), (c1)-(c3), the
first failure being the label; labels passes M1-M3 / fails M1 / fails M2 / fails M3 / fails (a) /
fails (c) / undecided. (a) and (c1)-(c3) are MEAS-EXIST's check booleans for the same arrangement,
decoder and laws, computed by its evaluators. Verdicts are printed for w = 1 and, as a diagnostic,
for w = 0, only over 'controls: all pass'.

Writer's readings, fixed before the run:
  W1  Items 8 and 9 concern readiness from a stated configuration. With M1-M3 in place of (b), the
      witness is an E1 arrangement that passes M1-M3 at w = 1, whose holder the update prepares at
      some 0 < t < s, and that satisfies the readiness budget (cone_budget), as in MEAS-EXIST E4.
  W2  SC-04 (item 15): the recorded failure concerns a second use (reuse after re-arming), which
      M1-M3 do not require. Its first record is the E3 arrangement (binary ring, observer sites 0
      and 1, preparation eta, target Z, s = 2), so its verdict under M1-M3 is computed on that
      arrangement; the record's own forward result on reuse is kept as recorded.
  W3  The w = 1 window is [s, s + 1] at the item's stated s.
"""

import itertools
import os
import sys
from fractions import Fraction as Fr

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "..", "meas-exist-914-20261206", "comp"))

import meas_exist as me  # noqa: E402
import zq  # noqa: E402

FAILED = []
CAPTURE = []


def out(s=""):
    print(s)


def flag(b):
    return "T" if b else ("F" if b is not None else "-")


# ------------------------------------------------------------------ capture MEAS-EXIST evaluations

_eval_coset, _eval_enum = me.eval_coset, me.eval_enum


def cap_coset(sp, laws, decoder_params_cite_target=False):
    chk = _eval_coset(sp, laws, decoder_params_cite_target)
    CAPTURE.append(("coset", sp, chk))
    return chk


def cap_enum(sp, laws):
    chk = _eval_enum(sp, laws)
    CAPTURE.append(("enum", sp, chk))
    return chk


me.eval_coset, me.eval_enum = cap_coset, cap_enum
me.out = lambda s="": None


# ------------------------------------------------------------------ M1-M3 on explicit supports

class Explicit:
    """Support, step, holder, target and complement projections, and statistic f."""

    def __init__(self, support, step, o, pT, pC, f, horizon):
        self.support, self.o, self.pT, self.pC, self.f = list(support), o, pT, pC, f
        self.traj = {}
        for x in self.support:
            tr = [x]
            for _ in range(horizon):
                tr.append(step(tr[-1]))
            self.traj[x] = tr
        self.horizon = horizon

    def det(self, key, tau):
        m = {}
        for x in self.support:
            k = key(self.traj[x][tau])
            if m.setdefault(k, self.f(x)) != self.f(x):
                return False
        return True

    def m(self, s, w):
        fac = self.det(self.pT, 0)          # f factors through T on P
        m3 = len({self.f(x) for x in self.support}) > 1
        o0 = self.det(self.o, 0)
        c0 = self.det(self.pC, 0)
        rec_s = self.det(self.o, s)
        m1 = fac and not o0 and not c0 and rec_s
        m2 = all(self.det(self.o, t) for t in range(s, s + w + 1))
        return dict(fac=fac, o0=o0, c0=c0, rec=rec_s, M1=m1, M2=m2, M3=m3)

    def span(self, s):
        w = -1
        for t in range(s, self.horizon + 1):
            if not self.det(self.o, t):
                return w, False
            w = t - s
        return w, True

    def rest_records(self, s, rest):
        return self.det(rest, s)


def label(c, a=True, cs=(True, True, True)):
    for k, v in (("M1", c["M1"]), ("M2", c["M2"]), ("M3", c["M3"]), ("(a)", a),
                 ("(c)", all(cs) if None not in cs else None)):
        if v is None:
            return "undecided"
        if not v:
            return f"fails {k}"
    return "passes M1-M3"


# ------------------------------------------------------------------ M1-M3 on linear cosets

def coset_eval(sp, f, w):
    q = sp.q
    rest_T = [c for c in range(sp.n) if c not in sp.cT]
    fnz = f is not None and any(f)
    m3 = fnz and any(sum(fa * b[c] for fa, c in zip(f, sp.cT)) % q for b in sp.B)
    if not fnz:
        return dict(fac=True, o0=True, c0=True, rec=False, M1=False, M2=False, M3=False,
                    noprior=False, span=(-1, False), times=[])
    o0 = sp.records(f, 0)
    c0 = sp.records(f, 0, rows=rest_T)
    rec_s = sp.records(f, sp.s)
    m2 = all(sp.records(f, t) for t in range(sp.s, sp.s + w + 1))
    sw = -1
    capped = True
    for t in range(sp.s, sp.s + sp.ordM + 1):
        if not sp.records(f, t):
            capped = False
            break
        sw = t - sp.s
    times = [t for t in range(sp.ordM + 1) if sp.records(f, t)]
    return dict(fac=True, o0=o0, c0=c0, rec=rec_s, M1=m3 and not o0 and not c0 and rec_s,
                M2=m2, M3=m3, noprior=m3 and not o0, span=(sw, capped), times=times)


def enum_eval(sp, w):
    def det(rows, tau):
        mm = {}
        for x in sp.support:
            k = sp.R(x, tau, rows)
            v = sp.f(sp.tv(x))
            if mm.setdefault(k, v) != v:
                return False
        return True
    n = len(sp.support[0])
    rest_T = [c for c in range(n) if c not in sp.cT]
    hor = len(next(iter(sp.traj.values()))) - 1
    m3 = len({sp.f(sp.tv(x)) for x in sp.support}) > 1
    o0, c0, rec_s = det(None, 0), det(rest_T, 0), det(None, sp.s)
    m2 = all(det(None, t) for t in range(sp.s, sp.s + w + 1)) if sp.s + w <= hor else None
    sw, capped = -1, True
    for t in range(sp.s, hor + 1):
        if not det(None, t):
            capped = False
            break
        sw = t - sp.s
    # NoPrior: every time-0 holder fibre meets every value of f
    allv = {sp.f(sp.tv(x)) for x in sp.support}
    fib = {}
    for x in sp.support:
        fib.setdefault(sp.R(x, 0), set()).add(sp.f(sp.tv(x)))
    noprior = all(v == allv for v in fib.values())
    times = [t for t in range(hor + 1) if det(None, t)]
    return dict(fac=True, o0=o0, c0=c0, rec=rec_s, M1=m3 and not o0 and not c0 and rec_s,
                M2=m2, M3=m3, noprior=noprior, span=(sw, capped), times=times)


def span_txt(sp_):
    w, capped = sp_
    return (">=" if capped else "") + str(w) if w >= 0 else "none (no record at s)"


def detail(c):
    return (f"M1[fac={flag(c['fac'])} holder0={flag(c['o0'])} complement0={flag(c['c0'])} "
            f"rec(s)={flag(c['rec'])}] M2={flag(c['M2'])} M3={flag(c['M3'])} "
            f"NoPrior={flag(c['noprior'])}")


# ------------------------------------------------------------------ controls

def controls():
    out("== Controls (run first; any failure voids every verdict)")
    ok_all = True

    def report(name, ok, det_=""):
        nonlocal ok_all
        out(f"  [{'PASS' if ok else 'FAIL'}] {name}" + (f": {det_}" if det_ else ""))
        if not ok:
            ok_all = False
            FAILED.append(name)

    # C0: MEAS-EXIST battery rerun unchanged (G0, G0b, K-valid, K-hard, K-tuned, K-inject,
    # K-one-tick, K-wire, K-nocopy)
    report("C0 MEAS-EXIST battery (K-hard and K-tuned for (c1)-(c3) included)", me.controls())
    CAPTURE.clear()

    # plate: clock of period n = 4 triggers one swap of the target into a blank holder
    n = 4
    sup = [(0, 0, a) for a in (0, 1)]
    plate = lambda x: ((x[0] + 1) % n, x[2], x[1]) if x[0] == 0 else ((x[0] + 1) % n, x[1], x[2])
    E = Explicit(sup, plate, lambda y: y[1], lambda y: y[2], lambda y: (y[0], y[1]),
                 lambda x: x[2], 12)
    c = E.m(1, 1)
    sw, _ = E.span(1)
    destr = all(not E.rest_records(t, lambda y: (y[0], y[2])) for t in range(1, n + 1))
    report("plate passes M1-M3, span n - 1 = 3, destructive", label(c) == "passes M1-M3" and
           sw == n - 1 and destr, f"span {sw}")

    # wire plus holder: 3-cell shift register into a latch triggered at clock 1 (clock mod 3)
    sup = [(0, (a, b, cc), 0) for a, b, cc in itertools.product((0, 1), repeat=3)]

    def wl(x):
        c_, wv, h = x
        w2 = (wv[2], wv[0], wv[1])
        if c_ == 1:
            return ((c_ + 1) % 3, (w2[0], w2[1], h), w2[2])
        return ((c_ + 1) % 3, w2, h)
    E = Explicit(sup, wl, lambda y: y[2], lambda y: y[1][0], lambda y: (y[0], y[1][1:], y[2]),
                 lambda x: x[1][0], 12)
    c = E.m(2, 1)
    sw, _ = E.span(2)
    report("wire plus latch passes M1-M3", label(c) == "passes M1-M3", f"span {sw}")

    # bare wire: 4-cell ring shift, holder one cell, every s
    sup = list(itertools.product((0, 1), repeat=4))
    sh = lambda x: (x[3], x[0], x[1], x[2])
    okw = True
    for j in range(4):
        E = Explicit(sup, sh, lambda y, j=j: y[j], lambda y: y[0], lambda y: y[1:],
                     lambda x: x[0], 12)
        for s in range(8):
            if E.det(E.o, s) and E.det(E.o, s + 1):
                okw = False
    E1 = Explicit(sup, sh, lambda y: y[1], lambda y: y[0], lambda y: y[1:], lambda x: x[0], 12)
    m1w0 = label(E1.m(1, 0)) == "passes M1-M3"
    m1w1 = label(E1.m(1, 1)) == "fails M2"
    report("bare wire: span 0 for every cell and s; fails M2(1), passes M2(0) at s = 1",
           okw and m1w0 and m1w1)

    # pre-correlated environment
    sup = [(0, a, a) for a in (0, 1)]
    E = Explicit(sup, lambda x: (x[2], x[1], x[0]), lambda y: y[0], lambda y: y[1],
                 lambda y: (y[0], y[2]), lambda x: x[1], 6)
    c = E.m(1, 1)
    report("pre-correlated environment fails M1 (complement determines f at 0)",
           label(c) == "fails M1" and c["rec"] and c["c0"])

    # unaffected holder: the holder evolves on its own
    sup = [(0, a, e) for a in (0, 1) for e in (0, 1)]
    E = Explicit(sup, lambda x: ((x[0] + 1) % 2, x[2], x[1]), lambda y: y[0], lambda y: y[1],
                 lambda y: (y[0], y[2]), lambda x: x[1], 6)
    report("unaffected holder fails M1 at every s", all(not E.m(s, 1)["M1"] for s in range(6)))

    # holder = target at time 0
    sup = [(a, e) for a in (0, 1) for e in (0, 1)]
    E = Explicit(sup, lambda x: (x[1], x[0]), lambda y: y[0], lambda y: y[0], lambda y: y[1],
                 lambda x: x[0], 6)
    report("holder = target at time 0 fails M1", all(not E.m(s, 0)["M1"] for s in range(6))
           and E.m(0, 0)["o0"])

    # built-in statistics: decoder of a pre-set string independent of the target
    sup = list(itertools.product((0, 1), repeat=3))
    E = Explicit(sup, lambda x: (x[2], x[1], x[0]), lambda y: y[0], lambda y: y[1],
                 lambda y: (y[0], y[2]), lambda x: x[1], 6)
    report("built-in statistics fails M1 at every s", all(label(E.m(s, 0)) == "fails M1"
                                                           for s in range(6)))

    # copy route: clock-triggered freeAdd (clock mod 3); iterated freeAdd alone
    sup = [(0, 0, a, e) for a in (0, 1) for e in (0, 1)]
    ca = lambda x: ((x[0] + 1) % 3, (x[1] + x[2]) % 2, x[2], x[3]) if x[0] == 0 else \
        ((x[0] + 1) % 3, x[1], x[2], x[3])
    E = Explicit(sup, ca, lambda y: y[1], lambda y: y[2], lambda y: (y[0], y[1], y[3]),
                 lambda x: x[2], 12)
    sw, _ = E.span(1)
    copy = E.rest_records(1, lambda y: (y[0], y[2], y[3]))
    report("clock-triggered freeAdd passes M1-M3, copy, span 2", label(E.m(1, 1)) ==
           "passes M1-M3" and copy and sw == 2)
    sup = [(0, a, e) for a in (0, 1) for e in (0, 1)]
    E = Explicit(sup, lambda x: ((x[0] + x[1]) % 2, x[1], x[2]), lambda y: y[0],
                 lambda y: y[1], lambda y: (y[0], y[2]), lambda x: x[1], 8)
    report("iterated freeAdd alone: span 0 at every s",
           all(not (E.det(E.o, s) and E.det(E.o, s + 1)) for s in range(7)))

    # native half-turn (K-wire), single site, L = 4, q = 3: linear method against explicit
    # enumeration of all 3^8 states, holder site 2, target site 0, f = c_0, p_0, (p_0, c_0)
    L, q = 4, 3
    M, Mp, ordM = me.wave_setup(L, q)
    B = [zq.unit(2 * L, cc) for cc in range(2 * L)]
    states = list(itertools.product(range(q), repeat=2 * L))
    st = lambda x: tuple(zq.wave_step_vec(list(x), L, q))
    want = {"cur": [6, 7], "prev": [5, 6], "pair": [6]}
    okk = True
    for nm, fl in (("cur", [0, 1]), ("prev", [1, 0])):
        sp = me.Coset("Kw", L, q, B, zq.coords([2]), zq.coords([0]), s=6, Mp=Mp, ordM=ordM, f=fl)
        lin = [t for t in range(ordM) if sp.records(fl, t)]
        Ex = Explicit(states, st, lambda y: (y[4], y[5]), lambda y: (y[0], y[1]),
                      lambda y: y[2:], lambda x, fl=fl: (fl[0] * x[0] + fl[1] * x[1]) % q, ordM)
        ex = [t for t in range(ordM) if Ex.det(Ex.o, t)]
        okk = okk and lin == ex == want[nm]
        out(f"     K-wire {nm}: record times linear {lin}, explicit {ex}")
    Ex = Explicit(states, st, lambda y: (y[4], y[5]), lambda y: (y[0], y[1]), lambda y: y[2:],
                  lambda x: (x[0], x[1]), ordM)
    ex = [t for t in range(ordM) if Ex.det(Ex.o, t)]
    out(f"     K-wire pair: record times explicit {ex}")
    okk = okk and ex == want["pair"]
    report("native half-turn single site (L=4, q=3): current slot held at 6-7, previous at 5-6, "
           "pair at 6 only; linear = explicit", okk)
    return ok_all


# ------------------------------------------------------------------ items

def main():
    ctl = controls()
    out(f"controls: {'all pass' if ctl else 'FAILED: ' + ', '.join(FAILED)}")
    out()
    CAPTURE.clear()
    r1 = me.e1()
    cap1 = list(CAPTURE)
    CAPTURE.clear()
    idok, r2 = me.e2()
    cap2 = list(CAPTURE)
    CAPTURE.clear()
    r3 = me.e3()
    cap3 = list(CAPTURE)
    CAPTURE.clear()
    rows = []   # (item, name, sizes, ev1, ev0, chk, kind, sp)
    for kind, sp, chk in cap1:
        it = "1" if sp.name.startswith("Q-CON") else "2"
        f = chk["f"]
        e1_ = coset_eval(sp, f, 1)
        e0_ = coset_eval(sp, f, 0)
        rows.append((it, sp.name, f"L={sp.L} q={sp.q} s={sp.s}", e1_, e0_, chk, sp))
    for kind, sp, chk in cap2:
        if sp.name.startswith("E2 ") and sp.name in ("E2 eta", "E2 beta"):
            rows.append(("4, 5, 25", sp.name, f"L={len(sp.support[0]) // 2} s={sp.s}",
                         enum_eval(sp, 1), enum_eval(sp, 0), chk, sp))
        else:
            rows.append(("diag 4, 5, 25", sp.name, f"L={len(sp.support[0]) // 2} s={sp.s}",
                         enum_eval(sp, 1), enum_eval(sp, 0), chk, sp))
    for kind, sp, chk in cap3:
        it = "6, 12" if sp.name.startswith("E3 ") and sp.name != "E3 site 3" else "diag 6, 12"
        rows.append((it, sp.name, f"L={len(sp.support[0]) // 2} s={sp.s} "
                     f"{next((p[1] for p in sp.params if p[0] == 'arrangement'), '')}", enum_eval(sp, 1),
                     enum_eval(sp, 0), chk, sp))

    out("== Item evaluations (generated from the check booleans; (a), (c1)-(c3) are MEAS-EXIST's)")
    for it, nm, sz, e1_, e0_, chk, sp in rows:
        out(f"  [{it}] {nm} {sz}: {detail(e1_)} | (a)={flag(chk['a'])} c1={flag(chk['c1'])} "
            f"c2={flag(chk['c2'])} c3={flag(chk['c3'])} | span {span_txt(e1_['span'])}; "
            f"record times {e1_['times']}")
    out()
    out("verdict (generated from the check booleans above; valid only over 'controls: all pass')")
    if not ctl:
        out("VOID: a control failed; no verdict is issued.")
        return
    for w in (1, 0):
        tag = "" if w == 1 else " [diagnostic]"
        for it, nm, sz, e1_, e0_, chk, sp in rows:
            if it.startswith("diag"):
                continue
            ev = e1_ if w == 1 else e0_
            lab = label(ev, chk["a"], (chk["c1"], chk["c2"], chk["c3"]))
            out(f"Under M1-M3 (w = {w}), item {it} {nm} ({sz}) {lab}; span "
                f"{span_txt(e1_['span'])}.{tag}")
        # items 8, 9 (reading W1)
        wit = []
        for it, nm, sz, e1_, e0_, chk, sp in rows:
            if it not in ("1", "2"):
                continue
            ev = e1_ if w == 1 else e0_
            if label(ev, chk["a"], (chk["c1"], chk["c2"], chk["c3"])) == "passes M1-M3" and \
                    chk["prep"] and me.cone_ok(sp, chk):
                wit.append(f"{nm} {sz}")
        e4ok = (me.ops_ok(["step", "step"], [0], [0]) and
                not me.ops_ok(["step", ("postselect", "no-herald"), "step"], [0], [0]) and
                me.ops_ok(["step", ("postselect", "herald-kept"), "step"], [0], [0]))
        for it in ("8", "9"):
            lab = "passes M1-M3" if (wit and e4ok) else "undecided"
            out(f"Under M1-M3 (w = {w}), item {it} {lab} for the arranged configurations of E1 "
                f"that pass with a holder prepared by the update and the readiness budget "
                f"({len(wit)} configurations); typicality not tested.{tag}")
        # SC-04 (reading W2)
        e3eta = [(nm, sz, e1_ if w == 1 else e0_, chk, e1_) for it, nm, sz, e1_, e0_, chk, sp in rows
                 if it == "6, 12" and nm == "E3 eta"]
        labs = sorted({label(ev, chk["a"], (chk["c1"], chk["c2"], chk["c3"]))
                       for nm, sz, ev, chk, e1x in e3eta})
        spans = sorted({span_txt(e1x["span"]) for nm, sz, ev, chk, e1x in e3eta})
        out(f"Under M1-M3 (w = {w}), item 15 SC-04 first record (the E3 eta arrangement, L = 9-11, "
            f"c = 0, 1) {' / '.join(labs)}; span {', '.join(spans)}; the recorded reuse failure "
            f"is outside M1-M3.{tag}")
    out()
    # summary for the span table of the items
    out("== Span summary (w-independent)")
    for it, nm, sz, e1_, e0_, chk, sp in rows:
        out(f"  [{it}] {nm} ({sz}): span {span_txt(e1_['span'])}; holder prepared by the update "
            f"before s: {flag(chk.get('prep'))}; copy (rest determines f at s): "
            f"{flag(chk.get('copy'))}")


if __name__ == "__main__":
    main()
