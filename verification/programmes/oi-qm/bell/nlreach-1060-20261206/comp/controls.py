"""NLREACH-1060 controls K1-K6 (plan section 7), exact integer arithmetic.

K1  each Z_2 neighbour-reading rule on the ring (L = 6) gives a bijective update, so the uniform
    law is preserved.
K2  the sum rule through this unit's evaluator in NPREP's S2 mode reproduces S2's totals; the
    other affine rules give max |S| = 2 for every law whose components do not signal.
K3  wings outside the graph cone: |S| <= 2 for every rule and every native law, no filter.
K4  countercontrol: C3's abstract law passes the evaluator as no-signalling with |S| = 3.
K5  countercontrol: the one-time-pad PR law returns 4 and no-signalling; refining by lambda as a
    native pre-setting record flags signalling.
K6  P-3 re-derived: a point mass of a response table is no-signalling iff the table is local.

Exit status 0 iff every control is green.
"""
import itertools
import os
import sys
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import nl  # noqa: E402
from nl import check  # noqa: E402


def k1():
    ok = True
    for r in range(16):
        g = nl.ring(6, 2, nl.z2_rule_table(r))
        img = g.index(g.step(g.states))
        ok &= len(np.unique(img)) == len(img)
    check("K1 all 16 Z_2 rules on the 6-ring: the update is a bijection of the 4096 states (uniform law preserved)", ok)


def fmax(vs, N, mask):
    """Exact max over h of vs[h][mask[h]] / N[h] (0 when nothing is selected)."""
    best = Fraction(0)
    for h in range(len(N)):
        if mask[h].any():
            best = max(best, Fraction(int(vs[h][mask[h]].max()), int(N[h])))
    return best


def all_of(ind, flags):
    """ind[h, u] boolean herald membership; flags[u, ...]. Returns out[h, ...] = all u in h."""
    bad = (~flags).reshape(flags.shape[0], -1).astype(np.int64)
    return ((ind.astype(np.int64) @ bad) == 0).reshape((ind.shape[0],) + flags.shape[1:])


def s2_mode(g, D, k, heralds_for):
    """NPREP S2 mode: setting time 0, single-site preparer P at every non-wing site, arranged zero
    sets every subset of the sites other than P, herald sets heralds_for(m), all kick pairs,
    no-signalling tested on the components of P's complete record only."""
    w = nl.Wings(g, 0, D, 0, k)
    m = w.m
    SA = SB = nl.signs(m)
    st = {"laws": 0, "ns_n": 0, "ns_max": Fraction(0), "sig_n": 0, "sig_max": Fraction(0),
          "res_n": 0, "res_max": Fraction(0)}
    sites = [s for s in range(g.L) if s not in (0, D)]
    for P in sites:
        others = [s for s in range(g.L) if s != P]
        pv = g.pair_index(g.states, P)
        for W in itertools.chain.from_iterable(itertools.combinations(others, j) for j in range(len(others) + 1)):
            ar = g.zero_mask(W)
            T, _ = nl.tables(w, ar, pv, m)
            compns = nl.ns_flags(T)  # [u, k1, l1]
            present = T[:, 0, 0].sum((-1, -2)) > 0
            Hs = [vals for vals in ([u for u in range(m) if (H >> u) & 1 and present[u]] for H in heralds_for(m))
                  if vals]
            X, ind = nl.herald_sum(T, Hs)
            N = X[:, 0, 0].sum((-1, -2))
            vs = nl.chsh_value(nl.chsh_matrices(X), SA, SB)  # [h, k1, l1]
            mixns = nl.ns_flags(X)
            cns = all_of(ind, compns)
            st["laws"] += vs.size
            st["ns_n"] += int(cns.sum())
            st["sig_n"] += int((~cns).sum())
            st["res_n"] += int((~cns & mixns).sum())
            st["ns_max"] = max(st["ns_max"], fmax(vs, N, cns))
            st["sig_max"] = max(st["sig_max"], fmax(vs, N, ~cns))
            st["res_max"] = max(st["res_max"], fmax(vs, N, ~cns & mixns))
    return st


def k2():
    def h_z2(m):
        return list(range(1, 1 << m))

    def h_z3(m):
        small = [(1 << i) for i in range(m)] + [(1 << i) | (1 << j) for i in range(m) for j in range(i + 1, m)]
        return sorted(set(small + [(1 << m) - 1]))

    tot = {"laws": 0, "ns_n": 0, "ns_max": Fraction(0), "sig_n": 0, "sig_max": Fraction(0),
           "res_n": 0, "res_max": Fraction(0)}
    for L, q, D, k in [(6, 2, 3, 3), (6, 2, 2, 2), (6, 2, 2, 3), (6, 2, 1, 1), (4, 3, 2, 2), (4, 3, 1, 1)]:
        g = nl.ring(L, q, nl.sum_table(q))
        st = s2_mode(g, D, k, h_z2 if q == 2 else h_z3)
        for key in ("laws", "ns_n", "sig_n", "res_n"):
            tot[key] += st[key]
        for key in ("ns_max", "sig_max", "res_max"):
            tot[key] = max(tot[key], st[key])
    print(f"K2 sum rule, S2 mode: {tot['laws']} laws; {tot['ns_n']} with every component no-signalling, "
          f"max {tot['ns_max']}; {tot['sig_n']} with a signalling component, max {tot['sig_max']}; "
          f"{tot['res_n']} restricted-record laws, max {tot['res_max']}")
    check("K2 sum rule reproduces NPREP S2 (242112; 216396 max 2; 25716 max 4; 1364 max 2)",
          (tot["laws"], tot["ns_n"], tot["ns_max"], tot["sig_n"], tot["sig_max"], tot["res_n"], tot["res_max"])
          == (242112, 216396, 2, 25716, 4, 1364, 2))
    # the other affine Z_2 rules, same mode on the Z_2 configurations
    worst = Fraction(0)
    n = 0
    for r in sorted(nl.Z2_AFFINE - {6}):
        for D, k in [(3, 3), (2, 2), (2, 3), (1, 1)]:
            st = s2_mode(nl.ring(6, 2, nl.z2_rule_table(r)), D, k, h_z2)
            worst = max(worst, st["ns_max"])
            n += st["ns_n"]
    check(f"K2 the other seven affine Z_2 rules, S2 mode: {n} laws with non-signalling components, max |S| = {worst}",
          worst == 2)


def k3():
    worst = Fraction(0)
    nlaws = 0
    local = True
    SA = SB = nl.signs(4)
    for r in range(16):
        g = nl.ring(6, 2, nl.z2_rule_table(r))
        for D, k in [(2, 1), (3, 1), (3, 2)]:
            for t in (1, 2):
                w = nl.Wings(g, 0, D, t, k)
                # remote kick leaves each readout unchanged, state by state
                base = w.RO[((0, 0), (0, 0))]
                for kk in w.pairs:
                    local &= bool((w.RO[(kk, (0, 0))] % 4 == base % 4).all())
                    local &= bool((w.RO[((0, 0), kk)] // 4 == base // 4).all())
                sites = [s for s in range(6) if s not in (0, D)]
                for W in itertools.chain.from_iterable(itertools.combinations(sites, j) for j in range(5)):
                    ar = g.zero_mask(W)
                    for tp in range(t + 1):
                        Sp = g.evolve(g.states, tp)
                        for P in [(s,) for s in sites] + list(itertools.combinations(sites, 2)):
                            comp = g.region_index(Sp, P)
                            T, _ = nl.tables(w, ar, comp, 4 ** len(P))
                            present = np.nonzero(T[:, 0, 0].sum((-1, -2)) > 0)[0]
                            Hs = ([[present[i] for i in range(len(present)) if (H >> i) & 1]
                                   for H in range(1, 1 << len(present))] if len(P) == 1
                                  else [[u] for u in present])
                            X, _ = nl.herald_sum(T, Hs)
                            N = X[:, 0, 0].sum((-1, -2))
                            vs = nl.chsh_value(nl.chsh_matrices(X), SA, SB)
                            worst = max(worst, fmax(vs, N, np.ones(vs.shape, dtype=bool)))
                            nlaws += vs.size
    check("K3 outside the cone ((D, k) = (2, 1), (3, 1), (3, 2)), every rule: the remote kick leaves each readout "
          "unchanged state by state", local)
    check(f"K3 outside the cone, every rule, t in {{1, 2}}: {nlaws} native laws, no filter, max |S| = {worst} <= 2",
          worst <= 2)


class _Abstract:
    """An abstract law as Wings-like input: RO[(a, b)] readout indices over the points."""

    def __init__(self, ro, m):
        self.pairs = [0, 1]
        self.m = m
        self.RO = ro


def k4():
    g3 = [0, 1, 3, 2]
    n = 4
    pts = np.arange(n)
    # joint kick shifts d_1 = e_1 = (1, 1) of NPREP's C3: setting a adds (a, a), setting b adds (b, b)
    ro = {(a, b): ((pts + a + b) % n) * n + (np.array(g3)[pts] + a + b) % n for a in (0, 1) for b in (0, 1)}
    w = _Abstract(ro, n)
    mask = np.ones(n, dtype=bool)
    T, _ = nl.tables(w, mask, np.zeros(n, dtype=np.int64), 1)
    X = T[0]
    ns = bool(nl.ns_flags(X)[1, 1])
    v = Fraction(int(nl.chsh_value(nl.chsh_matrices(X)[1, 1], nl.signs(n), nl.signs(n))), n)
    check(f"K4 countercontrol: C3's law passes the evaluator as no-signalling (ns = {ns}) with |S| = {v}",
          ns and v == 3)


def k5():
    lam = np.arange(2)
    ro = {(a, b): lam * 2 + (lam ^ (a & b)) for a in (0, 1) for b in (0, 1)}
    w = _Abstract(ro, 2)
    mask = np.ones(2, dtype=bool)
    T, (ref,) = nl.tables(w, mask, np.zeros(2, dtype=np.int64), 1, cells=[(lam, 2)])
    X = T[0]
    ns = bool(nl.ns_flags(X)[1, 1])
    v = Fraction(int(nl.chsh_value(nl.chsh_matrices(X)[1, 1], nl.signs(2), nl.signs(2))), 2)
    ref_ns = bool(ref[0, 1, 1])
    check(f"K5 countercontrol: one-time-pad PR law, |S| = {v}, no-signalling = {ns}", v == 4 and ns)
    check("K5 refining by lambda as a native pre-setting record flags signalling", not ref_ns)


def k6():
    tabs = list(itertools.product((0, 1), repeat=8))  # outcome bits q_ab then r_ab, ab = 00, 01, 10, 11
    agree = True
    nloc = 0
    for t in tabs:
        ro = {(a, b): np.array([t[2 * a + b] * 2 + t[4 + 2 * a + b]]) for a in (0, 1) for b in (0, 1)}
        T, _ = nl.tables(_Abstract(ro, 2), np.ones(1, dtype=bool), np.zeros(1, dtype=np.int64), 1)
        ns = bool(nl.ns_flags(T[0])[1, 1])
        loc = t[0] == t[1] and t[2] == t[3] and t[4] == t[6] and t[5] == t[7]
        nloc += loc
        agree &= ns == loc
    check(f"K6 P-3: the point mass of a response table is no-signalling iff local (256 tables, {nloc} local)",
          agree and nloc == 16)


def run():
    k1()
    k4()
    k5()
    k6()
    k3()
    k2()
    return not nl.FAIL


if __name__ == "__main__":
    ok = run()
    print("CONTROLS", "GREEN" if ok else "FAILED: " + ", ".join(nl.FAIL))
    sys.exit(0 if ok else 1)
