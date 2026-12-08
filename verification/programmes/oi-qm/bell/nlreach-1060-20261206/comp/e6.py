"""NLREACH-1060 step 1 (E-6, plan section 10), exact integer arithmetic, run only over green controls.

Grid: the 16 Z_2 neighbour-reading rules F(c_{i-1}, c_{i+1}) on the ring of 6 sites; wing A at site
0, wing B at site D; (D, k) in {(1, 1), (2, 2), (2, 3), (3, 3)} (inside the graph cone); setting
time t in {1, 2}; arranged sets: every subset of the non-wing sites fixed to zero at time 0; herald
regions: every set of one or two non-wing sites, at every t' <= t, with every nonempty herald set
of a single site's values and every component (single value) of a two-site region's values; all
kick pairs (kappa_0 = lambda_0 = 0). Outcomes: O-all (every +-1 function of a wing's complete
readout pair), O-site (+-1 functions of the wing site's current value).

Admission (H-REC-R, plan section 4): for every t'' <= t, every cell of the complete non-wing state
at t'' is no-signalling in the complete readout states (this implies no-signalling of every
coarser single-time refinement and of the law itself). Also reported, not verdict inputs: the
maxima with H-REC-R dropped (no filter), with no-signalling of the law alone, with no-signalling of
the herald region's components alone (NPREP's standard), and with the refinement at t'' = t
alone.

Exit status 0 iff the controls are green and the run completes; the verdict line is generated from
the measured maxima by the rule of plan section 8.
"""
import itertools
import os
import sys
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import controls  # noqa: E402
import nl  # noqa: E402

SA = SB = nl.signs(4)
SS = nl.site_signs(2)
DK = [(1, 1), (2, 2), (2, 3), (3, 3)]
KEYS = ("adm", "unf", "lawns", "compns", "reft")


def run_rule(r, L=6, near=False, dks=None):
    """One rule on the ring of L sites. Arranged sets: every subset of the non-wing sites, or with
    near=True every subset of the non-wing sites within distance 1 of either wing (E-8)."""
    g = nl.ring(L, 2, nl.z2_rule_table(r))
    best = {key: Fraction(0) for key in KEYS}
    best_site = Fraction(0)
    wit = {key: None for key in KEYS}
    nlaws = nadm = 0
    for D, k in (dks or DK):
        nonwing = [s for s in range(L) if s not in (0, D)]
        arrsites = ([s for s in nonwing for c in (0, D) if min((s - c) % L, (c - s) % L) <= 1] if near
                    else nonwing)
        arrsites = sorted(set(arrsites))
        ncell = 4 ** len(nonwing)
        for t in (1, 2):
            w = nl.Wings(g, 0, D, t, k)
            Sps = [g.evolve(g.states, tp) for tp in range(t + 1)]
            cells = [(g.region_index(Sps[tp], nonwing), ncell) for tp in range(t + 1)]
            regions = [(s,) for s in nonwing] + list(itertools.combinations(nonwing, 2))
            for W in itertools.chain.from_iterable(itertools.combinations(arrsites, j)
                                                   for j in range(len(arrsites) + 1)):
                ar = g.zero_mask(W)
                for P in regions:
                    for tp in range(t + 1):
                        comp = g.region_index(Sps[tp], P)
                        nc = 4 ** len(P)
                        T, refs = nl.tables(w, ar, comp, nc, cells)  # refs: each [u, k1, l1]
                        compns = nl.ns_flags(T)  # [u, k1, l1]
                        refall = np.logical_and.reduce(refs)
                        present = np.nonzero(T[:, 0, 0].sum((-1, -2)) > 0)[0]
                        if len(P) == 1:
                            Hs = [[present[i] for i in range(len(present)) if (H >> i) & 1]
                                  for H in range(1, 1 << len(present))]
                        else:
                            Hs = [[u] for u in present]
                        X, ind = nl.herald_sum(T, Hs)
                        N = X[:, 0, 0].sum((-1, -2))
                        M = nl.chsh_matrices(X)
                        vs = nl.chsh_value(M, SA, SB)  # [h, k1, l1]
                        vsite = nl.chsh_value(M, SS, SS)
                        masks = {"adm": controls.all_of(ind, refall), "unf": np.ones(vs.shape, dtype=bool),
                                 "lawns": nl.ns_flags(X), "compns": controls.all_of(ind, compns),
                                 "reft": controls.all_of(ind, refs[-1])}
                        nlaws += vs.size
                        nadm += int(masks["adm"].sum())
                        for key in KEYS:
                            v = controls.fmax(vs, N, masks[key])
                            if v < best[key] or v == 0:
                                continue
                            # witness: the largest value, then the smallest support
                            for h in range(len(N)):
                                if not masks[key][h].any() or Fraction(int(vs[h][masks[key][h]].max()), int(N[h])) != v:
                                    continue
                                if v > best[key] or wit[key] is None or int(N[h]) < wit[key]["N"]:
                                    best[key] = v
                                    k1, l1 = [int(z[0]) for z in np.nonzero(masks[key][h] & (vs[h] == v * int(N[h])))]
                                    wit[key] = dict(D=D, k=k, t=t, W=W, P=P, tp=tp, vals=[int(x) for x in Hs[h]],
                                                    kick=(w.pairs[k1], w.pairs[l1]), N=int(N[h]))
                        best_site = max(best_site, controls.fmax(vsite, N, masks["adm"]))
    return best, best_site, wit, nlaws, nadm


def main():
    if not controls.run():
        print("CONTROLS FAILED: no enumeration is run and no verdict is printed (VOID)")
        return 1
    print("CONTROLS GREEN", flush=True)
    rows = {}
    for r in range(16):
        best, bsite, wit, n, na = run_rule(r)
        rows[r] = (best, bsite)
        print(f"E6 rule {r:2d} ({nl.Z2_NAMES[r]}): {n} laws, {na} admitted; S* (O-all) = {best['adm']}, "
              f"S* (O-site) = {bsite}; dropped filters: none {best['unf']}, law only {best['lawns']}, "
              f"herald components only {best['compns']}, refinement at t'' = t only {best['reft']}", flush=True)
        for key in KEYS:
            print(f"E6 rule {r:2d} witness ({key}, largest value, smallest support): {wit[key]}", flush=True)
    sstar = max(rows[r][0]["adm"] for r in rows)
    ssite = max(rows[r][1] for r in rows)
    ssym = max(rows[r][0]["adm"] for r in nl.Z2_SYMMETRIC_NONAFFINE)
    snonaff = max(rows[r][0]["adm"] for r in rows if r not in nl.Z2_AFFINE)
    saff = max(rows[r][0]["adm"] for r in nl.Z2_AFFINE)
    print(f"E6 S* = {sstar} (O-all), {ssite} (O-site); affine rules {saff}; non-affine rules {snonaff}; "
          f"reflection-symmetric non-affine rules (and, or, nand, nor) {ssym}")
    for key, name in (("unf", "no filter"), ("lawns", "no-signalling of the law alone"),
                      ("compns", "herald components alone"), ("reft", "refinement at t'' = t alone")):
        print(f"E6 with H-REC-R replaced by {name}: max |S| = {max(rows[r][0][key] for r in rows)}")
    scope = ("for the enumerated Z_2 neighbour-reading rules, ring size 6, kick settings and N-PREP, under (xiv) "
             "measurement independence, kick settings as the admissible settings and complete detection records")
    if sstar == 2:
        print(f"VERDICT BOUNDED-2 ({scope}): No native law in the enumerated class exceeds 2 under H-REC-R; "
              f"the class gives no route past 2.")
    elif sstar * sstar <= 8:
        print(f"VERDICT EXCEEDS-WITHIN-TSIRELSON ({scope}): Non-additive native dynamics exceed 2 without "
              f"native-record signalling, up to S* = {sstar}, within 2 sqrt 2; S* (O-site) = {ssite}.")
    elif sstar > 2:
        print(f"VERDICT EXCEEDS-BEYOND-TSIRELSON ({scope}): reach {sstar} > 2 sqrt 2; S* (O-site) = {ssite}.")
    else:
        print(f"VERDICT UNDECIDED: S* = {sstar} below 2 is not a measurement of the bound")
    return 0 if not nl.FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
