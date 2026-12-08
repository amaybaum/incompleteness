"""OI-POSTQM-1060 stage 2: discovery search over the frozen sub-space (plan sections 2, 4, 5, 6).

Usage: s2search.py q   (q in {2, 3, 4}; one run per q, 30-minute wall limit, plan section 7).

Space: exactly the blocks of comp/subspace.json for this q (frozen at the sub-space commit before any
search run); within a block every arranged set up to the symmetries of the wing pair, every rule
h : Z_q -> Z_q (q^q rules), every kick pair (k_A, k_B) with both kicks nonzero, every herald choice
(each free non-wing site, or none when no free site is a non-wing site) and every nonempty herald set.

Method (stage-1 polytope method). For a herald site P the herald-conditioned law is
|H|^-1 sum_{v in H} nu_v; herald values with the same nu_v form a class with multiplicity m_g, so a
herald law is an integer count vector c with 0 <= c_g <= m_g. NS-obs is linear in c; CHSH is convex
in the law, so its maximum over herald laws with NS-obs is at most its maximum over the extreme rays
of {c >= 0 : NS-obs}, computed exactly (double description, stage 1). Each ray is classified in the
order of the T2-H follow-up: (1) the stab_local_chsh certificate (instantiated with A's readouts at
both local settings as A's alphabet); a certified ray has |S| <= 2 (kernel); (2) the coset test of
the (0, 0) readout support; (3) the exact CHSH maximum over outcome functions into {+1, -1} that may
depend on the local setting. A ray with |S| > 2 is: undecided if it is not a herald law
(some c_g > m_g) or has coset support; otherwise a realization. A ray whose CHSH cannot be
evaluated (both alphabets above 12 values) is undecided. Every herald-law ray with |S| > 2 is a
candidate; candidates are replayed on the full torus (G9) and given to B1 / D2.

Controls (plan section 6), each with its count: G1 (every CONE instance, d < r, evaluated whether
or not certified: |S| <= 2), G2 (linear h, arranged-set law and single-value herald laws under
NS-hist, fixed outcome functions: |S| <= 2), G3-G7 (W, the quantum box, the departure box, PR, the
signalling bias), G8 (exactness: S > 2 sqrt 2 decided by S > 2 and S^2 > 8 in rationals), G9
(replay), C1 (double description on Birkhoff cones), CERT (evaluated certified rays have |S| <= 2).
Verdict lines print only when every control is green.
"""
import collections
import itertools
import json
import os
import sys
import time
from fractions import Fraction

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', '..', 'postqm-1060-20261207', 'comp'))
import detect  # noqa: E402
import s2lib  # noqa: E402
import plib  # noqa: E402  (stage 1)
import t2h  # noqa: E402  (stage 1)
import controls as k  # noqa: E402  (stage 1: W)

T0 = time.time()
LIMIT = 1740.0
FAIL = []
CNT = collections.Counter()


def check(name, ok, n=None):
    if n is not None:
        name = f"{name} [{n} cases]"
        ok = ok and n > 0
    print(("PASS " if ok else "FAIL ") + name, flush=True)
    if not ok:
        FAIL.append(name)
    return ok


def frac(s, n):
    return Fraction(s, n)


def above_tsirelson(v):
    """G8: |S| > 2 sqrt 2 decided exactly: v > 2 and v^2 > 8."""
    return v > 2 and v * v > 8


# ---------------------------------------------------------------- controls G3-G8 and C1
def pre_controls():
    sup = k.w_support()
    rows = k.w_rows(sup, [1] * len(sup), *k.W4)
    s4 = plib.chsh_box(rows)
    ns = plib.signalling(rows) == 0
    o = s2lib.chsh_opt(rows)
    check(f"G3 W: NS-obs {ns}, CHSH {frac(s4, len(sup))} (setting-dependent functions), chsh_opt agrees "
          f"{o is not None and o[0] == s4}", ns and s4 == 4 * len(sup) and o is not None and o[0] == s4, n=1)
    fw = member_W()
    nat = [membership(7, native_star(h, 2), 2, range(2)) for h in itertools.product(range(2), repeat=2)]
    check("G3 class membership rejects W (" + "; ".join(fw) + ") and accepts the 4 native Z_2 rules on a "
          "simple-cubic star", len(fw) == 2 and all(f == [] for f in nat), n=1 + len(nat))
    # G4 quantum box
    E4 = (Fraction(3, 5), Fraction(3, 5), Fraction(4, 5), Fraction(-4, 5))
    c4 = detect.detect(E4)
    check(f"G4 quantum box E = {tuple(map(str, E4))}, S = {sum(E4[:3]) - E4[3]}: explicit planar unit vectors "
          f"{detect.unit_vectors_2d(E4)}, D1 finds no certificate {c4 is None}",
          detect.unit_vectors_2d(E4) and c4 is None and sum(E4[:3]) - E4[3] == Fraction(14, 5), n=1)
    E5 = (Fraction(1), Fraction(1), Fraction(1), Fraction(1, 5))
    c5 = detect.detect(E5)
    check(f"G5 departure E = {tuple(map(str, E5))}, S = {sum(E5[:3]) - E5[3]} <= 2 sqrt 2: D1 certificate "
          f"{None if c5 is None else (c5['kind'], str(c5.get('t')), str(c5['pairing']))}",
          c5 is not None and c5['pairing'] == Fraction(-3, 5) and not above_tsirelson(sum(E5[:3]) - E5[3]), n=1)
    E6 = (Fraction(1), Fraction(1), Fraction(1), Fraction(-1))
    c6 = detect.detect(E6)
    uff = (E6[0] + E6[1]) ** 2 + (E6[2] - E6[3]) ** 2
    check(f"G6 PR E = (1, 1, 1, -1): D1 certificate {c6 is not None}; Q2 hypothesis (E00 + E01)^2 + "
          f"(E10 - E11)^2 = {uff} > 4", c6 is not None and uff > 4, n=1)
    rb = k.w_rows(sup, [26, 24, 25, 25], *k.W4)
    sg = plib.signalling(rb)
    check(f"G7 W biased by 1/100 on two states: NS-obs test rejects it, signalling (total variation) "
          f"{frac(sg, 200)}", sg > 0 and frac(sg, 200) == Fraction(1, 50), n=1)
    vals = [Fraction(14, 5), Fraction(283, 100), Fraction(282, 100), Fraction(3)]
    exp = [False, True, False, True]
    check("G8 exactness: S > 2 sqrt 2 iff S > 2 and S^2 > 8 at 14/5, 283/100, 282/100, 3",
          [above_tsirelson(v) for v in vals] == exp, n=len(vals))
    t2h.dd_controls()
    if plib.FAIL:
        FAIL.extend(plib.FAIL)


def membership(nsites, F, q, vals):
    """Section 2 class test for a rule given site by site, F(i, c) with c the tuple of all current
    values: (x) the read graph (i reads j when changing c_j can change F(i, c)) has no 3-cycle
    (a simple-cubic graph is bipartite); (xi)/(section 2) every F(i, .) is one function of the sum of
    the values it reads. Returns the list of failed conditions (empty: in the class test)."""
    allc = list(itertools.product(vals, repeat=nsites))
    reads = {i: set() for i in range(nsites)}
    for i in range(nsites):
        for j in range(nsites):
            for cc in allc:
                c2 = tuple((cc[t] + 1) % q if t == j else cc[t] for t in range(nsites))
                if F(i, c2) != F(i, cc):
                    reads[i].add(j)
                    break
    fails = []
    tri = any(j in reads[i] and l in reads[j] and i in reads[l] for i in range(nsites) for j in range(nsites)
              for l in range(nsites) if len({i, j, l}) == 3)
    if tri:
        fails.append("its read graph has a 3-cycle (fails (x))")
    tab = {}
    for i in range(nsites):
        for cc in allc:
            key = sum(cc[j] for j in reads[i]) % q
            if tab.setdefault(key, F(i, cc)) != F(i, cc):
                fails.append("its rule is not one function of the neighbour sum at every site (fails (xi))")
                return fails
    return fails


def native_star(h, q):
    """A native comparison: a site 0 with its six simple-cubic neighbours 1..6 (no edges among them),
    F_0 = h(sum of the neighbours), F_j = h(c_0) for the neighbours."""
    def F(i, c):
        return h[sum(c[1:]) % q] if i == 0 else h[c[0] % q]
    return F


def member_W():
    return membership(3, lambda i, c: k.w_F(i, c), 4, range(4))


# ---------------------------------------------------------------- G2 helpers
def fixed_max(rows):
    """Maximum of |S| * N over outcome functions into {+1, -1} fixed per wing (not setting-dependent)."""
    VA = sorted({r[1] for ab in rows for r in rows[ab]})
    VB = sorted({r[2] for ab in rows for r in rows[ab]})
    ia = {y: i for i, y in enumerate(VA)}
    ib = {y: i for i, y in enumerate(VB)}
    M = np.zeros((len(VA), len(VB)), dtype=np.int64)
    for (a, b), L in rows.items():
        sg = -1 if (a, b) == (1, 1) else 1
        for w, ya, yb in L:
            M[ia[ya], ib[yb]] += sg * w
    if M.shape[1] > M.shape[0]:
        M = M.T
    SB = np.array(list(itertools.product((1, -1), repeat=M.shape[1])), dtype=np.int64)
    return int(np.abs(M @ SB.T).sum(axis=0).max())


def history_ids(geo, free, h, q):
    """Cells of the complete non-wing history up to the kick time: the states of every non-wing
    site of the backward cone at t = 0 and t = 1 (unkicked)."""
    X = s2lib.states(free, q)
    N = X.shape[0]
    n0 = len(geo.levels[0])
    p = np.zeros((N, n0), dtype=np.int64)
    c = np.zeros((N, n0), dtype=np.int64)
    for j, x in enumerate(free):
        p[:, geo.index[0][x]] = X[:, j, 0]
        c[:, geo.index[0][x]] = X[:, j, 1]
    p1, c1 = s2lib.step(p, c, geo.nbr[0], geo.own[0], np.asarray(h), q)
    nw0 = [i for i, x in enumerate(geo.levels[0]) if x not in (s2lib.A0, geo.B)]
    nw1 = [i for i, x in enumerate(geo.levels[1]) if x not in (s2lib.A0, geo.B)]
    Hm = np.concatenate([p[:, nw0], c[:, nw0], p1[:, nw1], c1[:, nw1]], axis=1)
    _, inv = np.unique(Hm, axis=0, return_inverse=True)
    return inv.reshape(-1)


def rows_from_states(YA, YB, idx, kA, kB):
    cfg = {(0, 0): (0, 0), (0, 1): (0, kB), (1, 0): (kA, 0), (1, 1): (kA, kB)}
    rows = {}
    for ab, (ka, kb) in cfg.items():
        rows[ab] = [(1, int(a), int(b)) for a, b in zip(YA[ka, kb][idx], YB[ka, kb][idx])]
    return rows


def ns_cells(hid, YA, YB, kA, kB, q):
    """NS-obs in every history cell: per cell, each wing's readout multiset does not change with
    the remote setting."""
    q2 = q * q
    for ka in (0, kA):
        if not np.array_equal(np.sort(hid * q2 + YA[ka, 0]), np.sort(hid * q2 + YA[ka, kB])):
            return False
    for kb in (0, kB):
        if not np.array_equal(np.sort(hid * q2 + YB[0, kb]), np.sort(hid * q2 + YB[kA, kb])):
            return False
    return True


def g2_instance(geo, S, h, q, X, YA, YB, hid, kA, kB, rep):
    if not ns_cells(hid, YA, YB, kA, kB, q):
        return None
    laws = [np.arange(X.shape[0])]
    for j, x in enumerate(S):
        if x not in (s2lib.A0, geo.B):
            v = X[:, j, 0] * q + X[:, j, 1]
            laws += [np.nonzero(v == val)[0] for val in range(q * q)]
    ok = True
    for idx in laws:
        rows = rows_from_states(YA, YB, idx, kA, kB)
        ok &= fixed_max(rows) <= 2 * len(idx)
    rows = rows_from_states(YA, YB, laws[0], kA, kB)
    o = s2lib.chsh_opt(rows)
    if o is not None:
        rep['g2_setting_dependent_max'] = max(rep.get('g2_setting_dependent_max', Fraction(0)),
                                              frac(o[0], len(laws[0])))
    return ok, len(laws)


# ---------------------------------------------------------------- the search
def run(q):
    spec = json.load(open(os.path.join(HERE, 'subspace.json')))['selected'][str(q)]['blocks']
    rules = list(itertools.product(range(q), repeat=q))
    linear = {tuple((al * s) % q for s in range(q)) for al in range(q)}
    st = collections.Counter()
    best = Fraction(0)
    cands = []
    g1_ok, cert_ok, g2_ok = True, True, True
    rep = {}
    aborted = False
    for bi, blk in enumerate(spec):
        B, d, n = tuple(blk['B']), blk['d'], blk['n']
        cone = d < blk['r']
        geo = s2lib.Geometry(B, d)
        sets = [S for S in s2lib.canonical_sets(geo, n) if len(S) == n]
        if len(sets) != blk['nsets']:
            check(f"block {blk}: set count {len(sets)} equals the frozen count", False)
            return None
        for S in sets:
            for h in rules:
                X, YA, YB = s2lib.simulate(geo, list(S), h, q)
                hid = history_ids(geo, list(S), h, q) if h in linear else None
                for kA in range(1, q):
                    for kB in range(1, q):
                        st['instances'] += 1
                        if h in linear and st['g2'] < 1500:
                            r_ = g2_instance(geo, S, h, q, X, YA, YB, hid, kA, kB, rep)
                            if r_ is not None:
                                st['g2'] += 1
                                st['g2_laws'] += r_[1]
                                g2_ok &= r_[0]
                        for P, classes in s2lib.boxes(X, YA, YB, list(S), geo, kA, kB, q):
                            st['herald_choices'] += 1
                            eqs = s2lib.ns_equations(classes, q)
                            rays = t2h.extreme_rays(len(classes), eqs)
                            st['rays'] += len(rays)
                            for ray in rays:
                                law = s2lib.law_of_ray(ray, classes)
                                N = sum(law.values())
                                cert = s2lib.stab_certificate(law, q)
                                evaluate = (not cert) or cone or st['cert_eval'] < 2000
                                if cert:
                                    st['certified'] += 1
                                if cone:
                                    st['g1_rays'] += 1
                                if not evaluate:
                                    continue
                                coset = s2lib.coset_support(law, q)
                                o = s2lib.chsh_opt(s2lib.rows_of_law(law, q))
                                if o is None:
                                    if cone:
                                        g1_ok = False
                                    if not cert:
                                        st['undecided_eval'] += 1
                                    continue
                                val = frac(o[0], N)
                                if cert:
                                    st['cert_eval'] += 1
                                    cert_ok &= val <= 2
                                if cone:
                                    g1_ok &= val <= 2
                                if cert or val <= 2:
                                    continue
                                herald = all(c <= m for c, (m, _, _, _) in zip(ray, classes))
                                if not herald:
                                    st['undecided_nonherald'] += 1
                                    continue
                                if coset:
                                    st['coset_support_above2'] += 1
                                else:
                                    st['realized'] += 1
                                best = max(best, val)
                                H = [v for c, (_, _, _, vs) in zip(ray, classes) for v in vs[:c]]
                                cands.append(dict(val=val, B=B, d=d, r=blk['r'], S=S, h=h, kA=kA, kB=kB, P=P,
                                                  H=H, coset=coset, E={ab: frac(e, N) for ab, e in o[2].items()},
                                                  f=o[1], law=law))
                if time.time() - T0 > LIMIT:
                    aborted = True
                    break
            if aborted:
                break
        print(f"block {bi + 1}/{len(spec)} r={blk['r']} B={B} d={d} n={n}: sets {len(sets)}; "
              f"instances so far {st['instances']}, rays {st['rays']}, candidates {len(cands)} "
              f"[{time.time() - T0:.0f} s]", flush=True)
        if aborted:
            print(f"ABORT: time limit in block {bi + 1} of {len(spec)}", flush=True)
            break
    return dict(st=st, best=best, cands=cands, g1_ok=g1_ok, cert_ok=cert_ok, g2_ok=g2_ok, rep=rep,
                aborted=aborted, nblocks=len(spec))


def replay(c, q):
    """G9: re-simulate the herald-selected states on the full torus by the update itself and
    compare the reduced law elementwise."""
    B, d, S, P, H, h = c['B'], c['d'], c['S'], c['P'], c['H'], c['h']
    law = collections.Counter()
    for vals in itertools.product(itertools.product(range(q), repeat=2), repeat=len(S)):
        fv = dict(zip(S, vals))
        if P is not None and (fv[P][0] * q + fv[P][1]) not in H:
            continue
        ys = []
        for (ka, kb) in ((0, 0), (0, c['kB']), (c['kA'], 0), (c['kA'], c['kB'])):
            ys.append(s2lib.simulate_ref(B, d, fv, h, q, ka, kb))
        code, mul = 0, 1
        for y in [y[0] for y in ys] + [y[1] for y in ys]:
            code += y * mul
            mul *= q * q
        law[code] += 1
    return dict(law) == c['law']


def main():
    q = int(sys.argv[1])
    print(f"OI-POSTQM-1060 stage 2 search, q = {q}", flush=True)
    pre_controls()
    if FAIL:
        print("ABORT: controls failed before the search:", FAIL)
        return 1
    R = run(q)
    if R is None:
        print("VERDICT VOID: frozen sub-space not reproduced")
        return 1
    st = R['st']
    check("G1 classical control: every CONE instance's evaluated rays have |S| <= 2", R['g1_ok'], n=st['g1_rays'])
    check("CERT every evaluated certified ray has |S| <= 2 (stab_local_chsh consistency)", R['cert_ok'],
          n=st['cert_eval'])
    check(f"G2 A5 subclass: linear h, NS-hist instances, arranged-set and single-value herald laws "
          f"({st['g2_laws']} laws) have |S| <= 2 with fixed outcome functions", R['g2_ok'], n=st['g2'])
    print(f"G2 report (not part of the control): setting-dependent maximum of the arranged-set laws "
          f"{R['rep'].get('g2_setting_dependent_max')}")
    cands = sorted(R['cands'], key=lambda c: (-c['val'], c['d'], len(c['S']), c['B'], c['S'], c['h']))
    shown = cands[:6]
    rp_ok = True
    for c in shown:
        rp_ok &= replay(c, q)
    if cands:
        check("G9 replay of the reported candidates on the full torus reproduces their laws", rp_ok, n=len(shown))
    for c in shown:
        E = [c['E'][(0, 0)], c['E'][(0, 1)], c['E'][(1, 0)], c['E'][(1, 1)]]
        cert = detect.detect(E)
        print(f"CANDIDATE q={q} r={c['r']} B={c['B']} d={c['d']} free={list(c['S'])} h={list(c['h'])} "
              f"kicks=({c['kA']},{c['kB']}) herald={c['P']} H={sorted(c['H']) if c['P'] is not None else 'none'} "
              f"S={c['val']} above 2sqrt2={above_tsirelson(c['val'])} coset={c['coset']} "
              f"E={[str(e) for e in E]} D1={None if cert is None else (cert['kind'], str(cert['pairing']))} "
              f"fA={[sorted(f.items()) for f in c['f'][0]]} fB={[sorted(f.items()) for f in c['f'][1]]}")
    und = st['undecided_eval'] + st['undecided_nonherald'] + st['coset_support_above2']
    print(f"q={q}: instances {st['instances']}, herald choices {st['herald_choices']}, rays {st['rays']}, "
          f"certified {st['certified']}, realized (non-coset herald rays above 2) {st['realized']}, "
          f"coset-support herald rays above 2 {st['coset_support_above2']}, undecided (non-herald ray above 2) "
          f"{st['undecided_nonherald']}, undecided (evaluation) {st['undecided_eval']}, candidates {len(cands)}, "
          f"maximum candidate value {R['best']}, aborted {R['aborted']}")
    if FAIL:
        print("VERDICT VOID: failed controls:", FAIL)
        return 1
    space = f"the frozen sub-space for q = {q} ({R['nblocks']} blocks of comp/subspace.json)"
    if R['aborted']:
        print(f"SEARCH VERDICT q={q}: INCOMPLETE (time limit); candidates found so far {len(cands)}")
    elif not cands and und == 0:
        print(f"SEARCH VERDICT q={q}: (b0) BELL-LOCAL. Within {space}, every native herald law with NS-obs has "
              f"|S| <= 2; a value above 2 requires a condition outside this space.")
    elif cands:
        top = cands[0]['val']
        print(f"SEARCH VERDICT q={q}: CANDIDATES. Within {space}, herald laws with NS-obs reach |S| = {top} "
              f"(above 2 sqrt 2: {above_tsirelson(top)}); kernel certification (B1 / D2) pending.")
    else:
        print(f"SEARCH VERDICT q={q}: OPEN. No candidate; undecided {und}.")
    print(f"time {time.time() - T0:.0f} s")
    return 0


if __name__ == '__main__':
    sys.exit(main())
