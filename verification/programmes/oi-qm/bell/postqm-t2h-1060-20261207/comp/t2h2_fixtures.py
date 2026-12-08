"""Fixture controls X1-X3 for `t2h2.py` (unit plan, section 4), run on fixtures only, before any
search. Each control passes on the corrected code and its countercontrol shows the stage-1 code
(or a mutant) failing it. Expected output: every line PASS and `FIXTURES GREEN` (exit 0).

The stage-1 per-vertex classification and verdict are transcribed below from `t2h.py` in record
`postqm-1060-20261207` (base commit 410e59ff), with the source lines cited; the stage-1 pipeline
functions (`step_mat`, `span`, `coset_labels`, `ns_eqs`, `extreme_rays`, `law_of`, `law_rows`,
`stab_cert`) are imported from that file unchanged.
"""
import collections
import itertools
import os
import sys
from fractions import Fraction

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'postqm-1060-20261207', 'comp'))
sys.path.insert(0, HERE)
import plib  # noqa: E402
from plib import check  # noqa: E402
import t2h as S1  # noqa: E402  (stage-1 file, unchanged)
import t2h2 as T  # noqa: E402


def classify_stage1(sc, val, herald, coset_fn):
    """Stage-1 order, t2h.py lines 396-424: CHSH first (line 396); not evaluated -> undecided_eval
    (lines 407-409), before the stabilizer certificate is consulted (lines 410-412, which only count
    it); a value above 2 -> undecided_nonherald if not a herald law (lines 416-419), coset support
    -> counted `coset_support_above2`, neither realized nor undecided (lines 420-422), otherwise a
    realization (lines 423-424)."""
    if val is None:
        return 'undecided_eval'
    if val > 2:
        if not herald:
            return 'undecided_nonherald'
        if coset_fn():
            return 'coset_support_above2'
        return 'realization'
    return 'stab_certified' if sc else 'bounded'


def verdict_stage1(n_real, und):
    """t2h.py lines 530-539: the undecided sum covers undecided_nonherald and undecided_eval only."""
    if n_real:
        return 'REALIZED'
    if und.get('undecided_nonherald', 0) + und.get('undecided_eval', 0) == 0:
        return 'NOT REALIZED'
    return 'UNDECIDED'


def tally(recs, classify):
    kinds = [classify(sc, val, herald, lambda c=coset: c) for sc, val, herald, coset in recs]
    und = {k: sum(1 for x in kinds if x == k) for k in T.UNDECIDED_KINDS + ('coset_support_above2',)}
    return kinds, sum(1 for x in kinds if x == 'realization'), und


# ---------- the instance of t2h_general_ce (H1-H5 without H6), computed from the update ----------
CE_M = [[0, 2, 1, 1], [2, 0, 3, 0], [1, 2, 0, 1], [0, 1, 1, 0]]
CE_H = [(0, 0), (0, 1), (1, 1), (1, 2)]


def ce_readout(v, kA, kB):
    x = [(0, 0)] * 4
    x[2] = v
    x[0] = kA
    x[1] = kB
    for _ in range(3):
        x = [(x[i][1], (sum(CE_M[i][j] * x[j][1] for j in range(4)) - x[i][0]) % 4) for i in range(4)]
    return x[0] + x[1]


def ce_instance():
    """Classes: the readout points J(v), v in the herald set (G0 = {0}); p, q: the remote shifts of
    the kicks (0, 1)."""
    J = [ce_readout(v, (0, 0), (0, 0)) for v in CE_H]
    p = ce_readout((0, 0), (0, 0), (0, 1))[:2]
    q = ce_readout((0, 0), (0, 1), (0, 0))[2:]
    classes = tuple(sorted((g, 1) for g in J))
    return classes, frozenset({(0, 0, 0, 0)}), p, q


def x1():
    # one herald vertex with |S| = 3 and coset support; no other vertex above 2
    recs = [(False, Fraction(3), True, True), (False, Fraction(2), True, False), (False, Fraction(3, 2), True, True)]
    k2, r2, u2 = tally(recs, T.classify_vertex)
    v2 = T.verdict(r2, {k: u2[k] for k in T.UNDECIDED_KINDS}, False)
    check(f"X1 control: the fixture (one herald vertex, |S| = 3, coset support) gives {k2[0]} and verdict {v2} "
          f"(expected undecided_coset_above2, UNDECIDED)", k2[0] == 'undecided_coset_above2' and v2 == 'UNDECIDED')
    k1, r1, u1 = tally(recs, classify_stage1)
    v1 = verdict_stage1(r1, u1)
    check(f"X1 countercontrol: the stage-1 logic gives {k1[0]} and verdict {v1} (expected coset_support_above2, "
          f"NOT REALIZED)", k1[0] == 'coset_support_above2' and v1 == 'NOT REALIZED')
    # amended C6 on a constructed instance with that defect: the fixture's vertex record over a
    # brute-forceable count space holding a non-coset NS-obs herald law with |S| = 3
    classes, G0, p, q = ce_instance()
    ev_new = [(None, val, k) for (_, val, _, _), k in zip(recs, k2)]
    ev_old = [(None, val, k) for (_, val, _, _), k in zip(recs, k1)]
    ok_new, b = T.c6_instance(classes, G0, p, q, 4, ev_new)
    ok_old, _ = T.c6_instance(classes, G0, p, q, 4, ev_old)
    check(f"X1 amended C6 on the constructed instance (b = {b}): passes under the corrected classification "
          f"({ok_new}), fails under the stage-1 classification ({not ok_old})", b == 3 and ok_new and not ok_old)


def x2_vertex(perturb=False):
    """The review instance through the stage-1 pipeline: Z_4, ring (6, 3, 3), alpha = 0, beta = 1,
    herald site 2, arranged sites 0, 3 and 4, remote shifts (0, 1) and (0, 0)."""
    qq, L, D, k, al, be, P, W = 4, 6, 3, 3, 0, 1, 2, (0, 3, 4)
    Sm = S1.step_mat(L, qq, al, be)
    R = np.eye(2 * L, dtype=np.int64)
    for _ in range(k):
        R = (Sm @ R) % qq
    rows = R[[0, 1, 2 * D, 2 * D + 1]]

    def col(j):
        return tuple(int(c) for c in rows[:, j])
    pgrp = S1.span([col(2 * D)[:2], col(2 * D + 1)[:2]], qq, 2)
    qgrp = S1.span([col(0)[2:], col(1)[2:]], qq, 2)
    free = [s for s in range(L) if s != P and s not in W]
    G0 = S1.span([col(2 * s) for s in free] + [col(2 * s + 1) for s in free], qq, 4)
    lab = S1.coset_labels(G0, qq)
    cls = collections.defaultdict(list)
    for v in itertools.product(range(qq), repeat=2):
        J = tuple((col(2 * P)[i] * v[0] + col(2 * P + 1)[i] * v[1]) % qq for i in range(4))
        cls[lab[J]].append(v)
    classes = tuple(sorted((g, len(vs)) for g, vs in cls.items()))
    NA = frozenset(g[:2] for g in G0)
    NB = frozenset(g[2:] for g in G0)
    p, q = (0, 1), (0, 0)
    assert p in pgrp and q in qgrp
    pe = (0, 0) if p in NA else p
    qe = (0, 0) if q in NB else q
    eqs = S1.ns_eqs(classes, lambda g: g[:2], pe, NA, qq) + S1.ns_eqs(classes, lambda g: g[2:], qe, NB, qq)
    rays = S1.extreme_rays(len(classes), eqs)
    r = rays[0]
    nu = S1.law_of(r, classes, G0, qq)
    if perturb:
        nu = dict(nu)
        nu[sorted(nu)[5]] += 1
    lr = S1.law_rows(nu, pe, qe, qq)
    VA = {x[1] for ab in lr for x in lr[ab]}
    VB = {x[2] for ab in lr for x in lr[ab]}
    s = plib.chsh_box(lr)
    val = None if s is None else Fraction(s, sum(nu.values()))
    herald = all(c <= m for c, (_, m) in zip(r, classes))
    shape = (len(nu), len(VA), len(VB), rays, s)
    return nu, pe, qe, qq, val, herald, shape


def x2(stab_fn=None):
    stab_fn = stab_fn or S1.stab_cert
    nu, pe, qe, qq, val, herald, shape = x2_vertex()
    sc = stab_fn(nu, pe, qe, qq)
    ok_shape = shape == (256, 16, 16, [(1, 1)], None) and sc is True
    k_old = classify_stage1(sc, val, herald, lambda: S1.is_coset(sorted(nu), qq))
    k_new = T.classify_vertex(sc, val, herald, lambda: S1.is_coset(sorted(nu), qq))
    ctl = ok_shape and k_old == 'undecided_eval' and k_new == 'stab_certified'
    nu2, _, _, _, val2, herald2, shape2 = x2_vertex(perturb=True)
    sc2 = stab_fn(nu2, pe, qe, qq)
    k2 = T.classify_vertex(sc2, val2, herald2, lambda: S1.is_coset(sorted(nu2), qq))
    cc = shape2[:3] == (256, 16, 16) and shape2[4] is None and k2 == 'undecided_eval'
    return ctl, cc, (shape, sc, k_old, k_new, shape2[:3], sc2, k2)


def run():
    x1()
    ctl, cc, info = x2()
    shape, sc, k_old, k_new, shape2, sc2, k2 = info
    check(f"X2 control: review instance, {shape[0]} states, {shape[1]} and {shape[2]} readout values, rays "
          f"{shape[3]}, chsh_box {shape[4]}, stab_cert {sc}: stage-1 order {k_old}, corrected order {k_new}", ctl)
    check(f"X2 countercontrol: one weight changed ({shape2[0]} states, {shape2[1]} and {shape2[2]} readout values), "
          f"stab_cert {sc2}: corrected order {k2} (expected undecided_eval)", cc)
    sample = T.c8_sample()
    for name, cf, sf in (("is_coset == True", lambda s, q: True, T.stab_cert),
                         ("is_coset == False", lambda s, q: False, T.stab_cert),
                         ("stab_cert == True", T.is_coset, lambda n, p, q, qq: True),
                         ("stab_cert == False", T.is_coset, lambda n, p, q, qq: False)):
        ok, _ = T.c8_run(cf, sf, sample, label=name)
        check(f"X3 countercontrol: the mutant {name} fails C8", not ok)
    _, cc_mut, _ = x2(stab_fn=lambda n, p, q, qq: True)
    check("X3 countercontrol: the mutant stab_cert == True fails X2's countercontrol", not cc_mut)
    return not plib.FAIL


if __name__ == "__main__":
    ok = run()
    ok8, msg8 = T.c8_run(T.is_coset, T.stab_cert)
    check(msg8, ok8)
    ok = ok and ok8
    print("FIXTURES", "GREEN" if ok else "FAILED: " + ", ".join(plib.FAIL))
    sys.exit(0 if ok else 1)
