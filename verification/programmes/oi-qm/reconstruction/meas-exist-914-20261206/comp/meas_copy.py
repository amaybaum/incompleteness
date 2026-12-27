"""MEAS-EXIST (#914), section 11: condition (b) rechecked under the owner's reading of a prepared
recording mechanism.

Owner decision, #914 comment 7464995693 (`amaybaum`, 2026-12-06): "Admit with copy condition
(Recommended)": "A blank holder supplied by the arranged configuration counts as a prepared
recording mechanism; condition (i) is replaced by a copy condition (the rest of the configuration
still determines the recorded value). Items 6 and 12 are rechecked under it; no status changes
without your decision."

Run as `python3 meas_copy.py` from this directory; expected output meas_copy.out. Exact arithmetic
only; deterministic. The arrangements, laws, decoders and the check functions are imported from
meas_exist.py and zq.py unchanged; PLAN.md, meas_exist.py and meas_exist.out are not modified.

Formalization, fixed before the run. For holder coordinates R, target coordinates T, statistic f,
record time s and (where the item's named use is two opportunities, reading R2) last time s2:

  (b') holds iff all of
    disj    R and T are disjoint as coordinate sets (unchanged);
    XT      every value of T's coordinates occurs (unchanged);
    ready   R's state is constant over the support at some time t with 0 <= t < s: either the
            arrangement supplies R blank at time 0 (t = 0; the owner's admission) or the update
            prepares R at 0 < t < s from an unconstrained state (the stated t where the source
            states one), as before;
    rec     R's state at s determines a nonconstant f of T's initial value (unchanged);
    copy    at s, the state of the coordinates outside R determines the same f of T's initial
            value (the owner's copy condition: the rest of the configuration still determines the
            recorded value);
    persist R's state determines f at every time from s to s2 (R2), where s2 is stated
            (unchanged).

  This replaces Q-CON condition (i) (R unconstrained at time 0 and prepared by the update) by
  `ready` together with `copy`, for every holder, whether supplied or update-prepared. Clause (a),
  (c1)-(c3), the readings R2-R4, the laws Pi and the decoders are unchanged. Order of checks and
  decision rule as in the plan: controls, (a), (b'), (c1), (c2), (c3); the first failure is the
  verdict. Verdict lines are generated from the check booleans and printed only over "controls:
  all pass". The readiness budget (cone_budget) bounds readiness prepared by the update; a holder
  ready only at t = 0 is not subject to it, and it is reported for update-prepared passes only.

Controls (run first; any failure voids every verdict):
  C0           the original battery of meas_exist.controls(), all pass;
  K-valid'     Q-CON Q4 at L = 12, P = 4, q = 3: passes the criterion with (b');
  K-one-tick'  Q2 at L = 10, q = 3: fails (b') on persistence alone; passes with one opportunity;
  K-wire'      the half-turn at qL/2 into a holder supplied blank at time 0 (L = 6, q = 3; R = site 0
               fixed at 0, every other coordinate free, T = site 3): fails (b') on copy alone (the
               half-turn is a swap, not a copy); also the original K-wire cases (half-turn into an
               unconstrained holder; R = T at s = 0) still fail (b');
  K-copy+      countercontrol, the copy condition is not vacuous in the other direction: SM
               4.1.2's copy_cur into a holder supplied blank at time 0 (L = 6, q = 3; R = site 0
               fixed at 0, p_4 fixed, every other coordinate free, T = c_3, s = qL/2 + 1) passes
               (b') and the criterion; together with K-wire' (same holder, every other (b')
               condition true, copy false) this shows copy decides between two supplied-blank
               arrangements and is implied neither way by the other conditions;
  K-nocopy     no_copy_unready at L = 4, q = 3 (inside C0).
"""

import contextlib
import io
import itertools
from fractions import Fraction as Fr

import meas_exist as me
import zq

FAILED = []


def out(s=""):
    print(s)


def flag(b):
    return me.flag(b)


# ------------------------------------------------------------------ (b') from the computed checks

def bprime(chk):
    """(b') from the booleans that eval_coset / eval_enum compute. `free0` False means R's state
    is constant over the support at time 0; `prep` means prepared by the update at 0 < t < s;
    `copy` is the rest-of-configuration determination of f at s."""
    ready = bool(chk["prep"]) or (chk["free0"] is False)
    parts = dict(disj=bool(chk["disj"]), XT=bool(chk["XT"]), ready=ready, rec=bool(chk["rec"]),
                 copy=bool(chk["copy"]), persist=bool(chk["persist"]))
    return all(parts.values()), parts


def first_failure2(chk, bp):
    for k, v in (("a", chk["a"]), ("b'", bp), ("c1", chk["c1"]), ("c2", chk["c2"]),
                 ("c3", chk["c3"])):
        if v is None:
            return "undecided"
        if not v:
            return k
    return None


REASON = {
    "disj": "R meets T: the target lies in the holder's own coordinates at time 0",
    "XT": "not every target value occurs",
    "ready": "holder neither supplied blank at time 0 nor prepared by the update before s",
    "rec": "the holder does not determine f at s",
    "copy": "not a copy: the rest of the configuration does not determine f at s",
    "persist": "record not retained over two opportunities",
}


def verdict2(chk):
    bp, parts = bprime(chk)
    ff = first_failure2(chk, bp)
    if ff is None:
        return "passes existence", bp, parts
    if ff == "undecided":
        return "undecided", bp, parts
    v = {"a": "fails (a)", "b'": "fails (b)", "c1": "fails (c) [c1]", "c2": "fails (c) [c2]",
         "c3": "fails (c) [c3]"}[ff]
    if ff == "b'":
        v += "".join(f" [{REASON[k]}]" for k, ok in parts.items() if not ok)
    return v, bp, parts


def row2(name, chk, sizes=""):
    v, bp, parts = verdict2(chk)
    cols = " ".join(f"{k}={flag(x)}" for k, x in parts.items())
    hold = "supplied at 0" if chk["free0"] is False else (
        f"update t={chk.get('t_used')}" if chk["prep"] else "none")
    return (f"{name} {sizes}: a={flag(chk['a'])} {cols} b'={flag(bp)} c1={flag(chk['c1'])} "
            f"c2={flag(chk['c2'])} c3={flag(chk['c3'])} | holder ready: {hold}"), v


# ------------------------------------------------------------------ controls

def controls():
    out("== C0: the original control battery (meas_exist.controls), rerun unchanged")
    me.FAILED_CONTROLS.clear()
    ok0 = me.controls()
    ok_all = ok0
    if not ok0:
        FAILED.append("C0: " + ", ".join(me.FAILED_CONTROLS))
    out()
    out("== Controls under (b')")

    def report(name, ok, detail=""):
        nonlocal ok_all
        out(f"  [{'PASS' if ok else 'FAIL'}] {name}" + (f": {detail}" if detail else ""))
        if not ok:
            ok_all = False
            FAILED.append(name)

    # K-valid'
    L, q, P = 12, 3, 4
    M, Mp, ordM = me.wave_setup(L, q)
    B, R, T = me.q4_basis(L, P)
    sp = me.Coset("K-valid", L, q, B, zq.coords(R), zq.coords(T), s=2, t=1, Mp=Mp, ordM=ordM,
                  params=[("K", "Q-CON Theorem Q4 construction", False),
                          ("f, g", "solved from M^s and K", False)])
    chk = me.eval_coset(sp, me.coset_laws(len(sp.cT), q))
    line, v = row2("K-valid' Q4", chk, f"(L={L}, P={P}, q={q})")
    out("  " + line)
    report("K-valid' accepted under (b')", v == "passes existence" and chk["lit_prep"]
           and chk["lit_rec"], v)

    # K-one-tick'
    L, q = 10, 3
    M, Mp, ordM = me.wave_setup(L, q)
    h = L // 2
    Bo = [zq.unit(2 * L, c) for c in zq.coords(range(0, L, 2))]
    for s2 in (q * h + 3, None):
        spo = me.Coset("K-one-tick", L, q, Bo, zq.coords([0]), zq.coords([h - 1, h + 1]),
                       s=q * h + 1, t=q * h, s2=s2, Mp=Mp, ordM=ordM)
        chk = me.eval_coset(spo, me.coset_laws(len(spo.cT), q))
        line, v = row2("K-one-tick'", chk, f"(L={L}, q={q}, s={q * h + 1}, s2={s2})")
        out("  " + line)
        bp, parts = bprime(chk)
        if s2 is not None:
            others = all(x for k, x in parts.items() if k != "persist")
            report("K-one-tick' fails (b') on persistence alone",
                   bp is False and parts["persist"] is False and others,
                   f"record held at times {chk['rec_times']} of 0..{ordM}")
        else:
            report("K-one-tick', same arrangement with one opportunity, passes",
                   v == "passes existence", v)

    # K-wire': half-turn into a holder supplied blank at time 0
    L, q = 6, 3
    M, Mp, ordM = me.wave_setup(L, q)
    cR0 = zq.coords([0])
    Bb = [zq.unit(2 * L, c) for c in range(2 * L) if c not in cR0]
    spw = me.Coset("K-wire'", L, q, Bb, cR0, zq.coords([3]), s=q * L // 2, Mp=Mp, ordM=ordM,
                   f=[0, 1], params=[("K", "site 0 fixed at 0, all else free", False)])
    chk = me.eval_coset(spw, me.coset_laws(2, q))
    line, v = row2("K-wire' half-turn into a blank holder", chk, f"(L={L}, q={q}, s={q * L // 2})")
    out("  " + line)
    bp, parts = bprime(chk)
    others = all(x for k, x in parts.items() if k != "copy")
    report("K-wire' fails (b') on copy alone (swap, not copy)",
           bp is False and parts["copy"] is False and others and chk["free0"] is False
           and chk["literal"] and chk["lit_rec"] and chk["c1"] and chk["c2"] and chk["c3"], v)
    # the original K-wire cases under (b')
    Ball = [zq.unit(2 * L, c) for c in range(2 * L)]
    for nm, cT, s, f in (("K-wire half-turn into an unconstrained holder", zq.coords([3]),
                          q * L // 2, [0, 1]),
                         ("K-wire R = T at s = 0", zq.coords([0]), 0, [0, 1])):
        spx = me.Coset(nm, L, q, Ball, cR0, cT, s=s, Mp=Mp, ordM=ordM, f=f)
        chk = me.eval_coset(spx, me.coset_laws(2, q))
        line, v = row2(nm, chk, f"(L={L}, q={q}, s={s})")
        out("  " + line)
        report(f"{nm} fails (b')", bprime(chk)[0] is False, v)

    # K-copy+: copy_cur into a holder supplied blank at time 0
    i, j = 0, L // 2
    T2 = q * L // 2
    fixed = set(cR0) | {2 * ((j + 1) % L)}
    Bc = [zq.unit(2 * L, c) for c in range(2 * L) if c not in fixed]
    spc = me.Coset("K-copy+", L, q, Bc, cR0, [2 * j + 1], s=T2 + 1, Mp=Mp, ordM=ordM, f=[1],
                   params=[("K", "site 0 and p_4 fixed at 0, all else free", False),
                           ("f, g", "stated target c_3; g solved from M^s and K", False)])
    chk = me.eval_coset(spc, me.coset_laws(1, q))
    line, v = row2("K-copy+ copy_cur into a blank holder", chk, f"(L={L}, q={q}, s={T2 + 1})")
    out("  " + line)
    report("K-copy+ passes (b') and the criterion (copy satisfiable by a supplied holder)",
           v == "passes existence" and chk["free0"] is False and chk["literal"]
           and chk["lit_rec"], v)
    return ok_all


# ------------------------------------------------------------------ items

def items_e1():
    out("== Items 1, 2 (E1 arrangements of meas_exist.e1, recomputed; its printout suppressed)")
    with contextlib.redirect_stdout(io.StringIO()):
        r1 = me.e1()
    lines = []
    for nm, q, chk, cone in r1["item1"]:
        line, v = row2(nm, chk, f"(q={q})")
        if v == "passes existence" and chk["free0"] is not False and not cone:
            v = "undecided (budget control failed)"
        out("  " + line)
        lines.append(f"item 1  {nm} q={q}: {v}")
    for nm, L, q, chk, cone in r1["item2"]:
        line, v = row2(nm, chk, f"(L={L}, q={q})")
        # an update-prepared pass under (b') also passed the original (b), where the budget
        # control was computed; a holder ready only at t = 0 is not subject to it
        if v == "passes existence" and chk["free0"] is not False and not cone:
            v = "undecided (budget control failed)"
        out("  " + line)
        lines.append(f"item 2  {nm} L={L} q={q}: {v}")
    return lines


E2_LAWS = [{(0,): Fr(1, 2), (1,): Fr(1, 2)}, {(0,): Fr(3, 4), (1,): Fr(1, 4)}]


def items_e2():
    out("== Items 4 (F part), 5, 25 (E2 arrangements as in meas_exist.e2)")
    lines = []
    for arr, fn in (("eta", me.eta_support), ("beta", me.beta_support)):
        for L in (9, 10, 11):
            supp = fn(L, 0) + fn(L, 1)
            step = (lambda LL: (lambda x: zq.bin_step(x, LL)))(L)
            sp = me.Enum(f"E2 {arr}", supp, step, zq.coords([1]), [2], lambda tv: tv[0], s=1,
                         decoder=lambda Rs: Rs[1],
                         params=[("arrangement", f"{arr} as recorded", False),
                                 ("decoder", "the visible current value A_1 (recorded cut)",
                                  False)], W=12)
            chk = me.eval_enum(sp, E2_LAWS)
            line, v = row2(f"E2 {arr} L={L} declared holder (site 1)", chk)
            out("  " + line)
            spd = me.Enum("E2 slot", supp, step, [3], [2], lambda tv: tv[0], s=1,
                          decoder=lambda Rs: Rs[0])
            cd = me.eval_enum(spd, E2_LAWS)
            line_d, vd = row2(f"E2 {arr} L={L} slot-level holder X_1", cd)
            out("  " + line_d)
            spm = me.Enum("E2 site -1", supp, step, zq.coords([L - 1]), [2], lambda tv: tv[0],
                          s=2, decoder=lambda Rs: Rs[1])
            cm = me.eval_enum(spm, E2_LAWS)
            line_m, vm = row2(f"E2 {arr} L={L} diag undeclared holder site -1, s=2", cm)
            out("  " + line_m)
            lines.append(f"items 4, 5, 25  E2 {arr} L={L}: declared holder: {v}; "
                         f"slot-level holder X_1: {vd}")
    return lines


def items_e3():
    out("== Items 6, 12 (E3 arrangements as in meas_exist.e3; two opportunities, s = 2 .. 4)")
    lines = []
    for arr, fn in (("eta", me.eta_support), ("beta", me.beta_support)):
        for L in (9, 10, 11):
            for c in (0, 1):
                supp = fn(L, c)
                step = (lambda LL: (lambda x: zq.bin_step(x, LL)))(L)
                if arr == "eta":
                    cT, fstat = [4, 9], (lambda tv: tv[0] ^ tv[1])
                    laws = [{tv: Fr(1, 4) for tv in itertools.product((0, 1), repeat=2)},
                            {tv: Fr(3 if tv[0] == 0 else 1, 4) * Fr(3 if tv[1] == 0 else 1, 4)
                             for tv in itertools.product((0, 1), repeat=2)}]
                else:
                    cT, fstat = [4], (lambda tv: tv[0])
                    laws = [{(0,): Fr(1, 2), (1,): Fr(1, 2)}, {(0,): Fr(3, 4), (1,): Fr(1, 4)}]
                sp = me.Enum(f"E3 {arr}", supp, step, zq.coords([0, 1]), cT, fstat, s=2, s2=4,
                             decoder=lambda Rs: Rs[3],
                             params=[("arrangement", f"{arr} with request c={c}", False),
                                     ("decoder", "controller current value at s "
                                      "(physical-interface 5)", False)], W=12)
                chk = me.eval_enum(sp, laws)
                rest = [k for k in range(2 * L) if k not in sp.cR]
                copy_t = [tau for tau in range(2, 5) if sp.records(tau, rows=rest)]
                line, v = row2(f"E3 {arr} L={L} c={c}", chk, f"(|supp|={len(supp)})")
                out("  " + line)
                out(f"     record times of 0..12: {chk['rec_times']}; diag copy at times "
                    f"{copy_t} of 2..4")
                lines.append(f"items 6, 12  E3 {arr} L={L} c={c}: {v}")
    return lines


def main():
    ctl = controls()
    out(f"controls: {'all pass' if ctl else 'FAILED: ' + ', '.join(FAILED)}")
    out()
    l3 = items_e3()
    out()
    l2 = items_e2()
    out()
    l1 = items_e1()
    out()
    out("verdict under (b') (generated from the check booleans above; valid only over "
        "'controls: all pass'; no recorded status changes without the owner's decision)")
    if not ctl:
        out("VOID: a control failed; no verdict is issued.")
        return
    for s in l3 + l2 + l1:
        out(s)


if __name__ == "__main__":
    main()
