"""REACH-NS-1060 Z_2 census (plan section 7; counts, not a control), run only over green controls.

Grid: NLREACH's E-6 grid (`e6.py` on its record directory): the 16 Z_2 neighbour-reading rules on
the ring of 6, wing A at site 0 and B at site D, (D, k) in NLREACH's list, t in {1, 2}, arranged
sets every subset of the non-wing sites, herald regions of one or two non-wing sites at every
t' <= t with NLREACH's herald sets, all kick pairs. A law is the uniform law on the arranged,
herald-selected states with one kick pair.

Classification on the law's support, by the cells of the complete non-wing history over t'' <= t
(each arranged set and herald set is a union of such cells):
  adm    history-form H-REC-R: every history cell is no-signalling in the complete readout states;
  rpair  R-pair: every history cell fixes both wings' complete pairs at t;
  rdet   R-det: every history cell fixes both response tables;
  rtab   R-tab: in every history cell the two response tables are independent.
NLREACH's admission (every single-time cell at every t'' <= t within each herald component) is
recomputed with its own code and compared with E-6's per-rule counts.

Checks (stop on failure): history admission implies NLREACH's admission; R-pair implies R-det
implies R-tab; NLREACH's admitted counts reproduce `e6.out`; R4 is rejected by the history filter;
a seeded sample of laws re-evaluated by `rn.py` agrees.
Exit status 0 iff the controls are green and every check passes.
"""
import itertools
import os
import random
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import checks  # noqa: E402
import rn  # noqa: E402
from rn import check  # noqa: E402

nl, nlc = rn.nlreach_modules()
import e6  # noqa: E402  (NLREACH's E-6 grid; imported from its record directory)

KEYS = ("laws", "nl_adm", "adm", "rpair", "rdet", "rtab")
R4_LAW = dict(r=4, D=3, k=3, t=2, W=(2, 5), P=(1, 4), tp=0, vals=[6], kick=((1, 0), (1, 1)))


def group(D, t):
    if D == 1:
        return "D=1"
    return "D>=2,t=2" if t == 2 else "D>=2,t=1"


def hist_flags(g, w, D, t):
    """Per history cell: R-pair, and for every kick pair (k1, l1) no-signalling, R-det, R-tab."""
    nonwing = [s for s in range(g.L) if s not in (0, D)]
    key = np.zeros(len(g.states), dtype=np.int64)
    Sps = [g.evolve(g.states, tp) for tp in range(t + 1)]
    for tp in range(t + 1):
        key = key * 256 + g.region_index(Sps[tp], nonwing)
    _, hid = np.unique(key, return_inverse=True)
    nh = int(hid.max()) + 1
    wp = g.pair_index(Sps[t], 0) * 4 + g.pair_index(Sps[t], D)
    npairs = np.bincount(np.unique(hid * 16 + wp) // 16, minlength=nh)
    rpair = npairs == 1
    P = len(w.pairs)
    NS = np.zeros((nh, P, P), dtype=bool)
    RD = np.zeros((nh, P, P), dtype=bool)
    RT = np.zeros((nh, P, P), dtype=bool)
    z = (0, 0)
    for i1, k1 in enumerate(w.pairs):
        for i2, l1 in enumerate(w.pairs):
            ro = [[w.RO[((z, k1)[a], (z, l1)[b])] for b in (0, 1)] for a in (0, 1)]
            yA = [[ro[a][b] // 4 for b in (0, 1)] for a in (0, 1)]
            yB = [[ro[a][b] % 4 for b in (0, 1)] for a in (0, 1)]

            def hist4(v):
                return np.bincount(hid * 4 + v, minlength=nh * 4).reshape(nh, 4)
            ns = ((hist4(yA[0][0]) == hist4(yA[0][1])).all(1) & (hist4(yA[1][0]) == hist4(yA[1][1])).all(1)
                  & (hist4(yB[0][0]) == hist4(yB[1][0])).all(1) & (hist4(yB[0][1]) == hist4(yB[1][1])).all(1))
            tA = yA[0][0] + 4 * yA[0][1] + 16 * yA[1][0] + 64 * yA[1][1]
            tB = yB[0][0] + 4 * yB[0][1] + 16 * yB[1][0] + 64 * yB[1][1]
            n = np.bincount(hid, minlength=nh)
            MA = np.bincount(hid * 256 + tA, minlength=nh * 256).reshape(nh, 256)
            MB = np.bincount(hid * 256 + tB, minlength=nh * 256).reshape(nh, 256)
            dA = (MA > 0).sum(1)
            dB = (MB > 0).sum(1)
            jk, J = np.unique((hid * 256 + tA) * 256 + tB, return_counts=True)
            jh, jA, jB = jk // 65536, (jk // 256) % 256, jk % 256
            good = n[jh] * J == MA[jh, jA] * MB[jh, jB]
            bad = np.bincount(jh[~good], minlength=nh)
            nj = np.bincount(jh, minlength=nh)
            NS[:, i1, i2] = ns
            RD[:, i1, i2] = (dA == 1) & (dB == 1)
            RT[:, i1, i2] = (bad == 0) & (nj == dA * dB)
    return hid, nh, rpair, NS, RD, RT, Sps, nonwing


def per_component(hid, nh, cellsel, comp_h, ncomp, flags):
    """bad[u, ...] = number of selected history cells in component u whose flag is false."""
    sel = np.nonzero(cellsel)[0]
    bad = np.zeros((ncomp,) + flags.shape[1:], dtype=np.int64)
    np.add.at(bad, comp_h[sel], (~flags[sel]).astype(np.int64))
    return bad


def run_rule(r, sample, rng):
    g = nl.ring(6, 2, nl.z2_rule_table(r))
    tot = {grp: dict.fromkeys(KEYS, 0) for grp in ("D>=2,t=2", "D=1", "D>=2,t=1")}
    ex = {}
    r4_seen = None
    for D, k in e6.DK:
        for t in (1, 2):
            w = nl.Wings(g, 0, D, t, k)
            hid, nh, rpair, NS, RD, RT, Sps, nonwing = hist_flags(g, w, D, t)
            Pk = len(w.pairs)
            rp3 = np.broadcast_to(rpair[:, None, None], NS.shape)
            st_cells = [(g.region_index(Sps[tp], nonwing), 4 ** len(nonwing)) for tp in range(t + 1)]
            regions = [(s,) for s in nonwing] + list(itertools.combinations(nonwing, 2))
            grp = group(D, t)
            for W in itertools.chain.from_iterable(itertools.combinations(nonwing, j)
                                                   for j in range(len(nonwing) + 1)):
                ar = g.zero_mask(W)
                arH = np.zeros(nh, dtype=bool)
                arH[hid[ar]] = True
                assert not (arH[hid] & ~ar).any(), "arranged set is not a union of history cells"
                for P in regions:
                    for tp in range(t + 1):
                        comp = g.region_index(Sps[tp], P)
                        nc = 4 ** len(P)
                        comp_h = np.zeros(nh, dtype=np.int64)
                        comp_h[hid] = comp
                        assert (comp_h[hid] == comp).all(), "herald component is not a union of history cells"
                        T, refs = nl.tables(w, ar, comp, nc, st_cells)
                        refall = np.logical_and.reduce(refs)
                        present = np.nonzero(T[:, 0, 0].sum((-1, -2)) > 0)[0]
                        if len(P) == 1:
                            Hs = [[present[i] for i in range(len(present)) if (H >> i) & 1]
                                  for H in range(1, 1 << len(present))]
                        else:
                            Hs = [[u] for u in present]
                        _, ind = nl.herald_sum(T, Hs)
                        indi = ind.astype(np.int64)
                        flags = {}
                        for name, F in (("adm", NS), ("rpair", rp3), ("rdet", RD), ("rtab", RT)):
                            bad = per_component(hid, nh, arH, comp_h, nc, F)
                            flags[name] = (np.tensordot(indi, bad, axes=(1, 0)) == 0)
                        flags["nl_adm"] = nlc.all_of(ind, refall)
                        adm = flags["adm"]
                        ok_sub = not (adm & ~flags["nl_adm"]).any()
                        ok_chain = not ((flags["rpair"] & ~flags["rdet"]).any() or (flags["rdet"] & ~flags["rtab"]).any())
                        if not (ok_sub and ok_chain):
                            check(f"census rule {r} (D, k, t) = {(D, k, t)}, W = {W}, P = {P}, t' = {tp}: "
                                  f"history admission within NLREACH's {ok_sub}, R-pair => R-det => R-tab {ok_chain}",
                                  False)
                        n_laws = len(Hs) * Pk * Pk
                        tot[grp]["laws"] += n_laws
                        tot[grp]["nl_adm"] += int(flags["nl_adm"].sum())
                        tot[grp]["adm"] += int(adm.sum())
                        for name in ("rpair", "rdet", "rtab"):
                            tot[grp][name] += int((adm & flags[name]).sum())
                        for name in ("rpair", "rtab"):
                            hit = np.argwhere(adm & ~flags[name])
                            if len(hit) and (grp, name) not in ex:
                                h, i1, i2 = (int(v) for v in hit[0])
                                ex[(grp, name)] = dict(D=D, k=k, t=t, W=W, P=P, tp=tp,
                                                       vals=[int(v) for v in Hs[h]],
                                                       kick=(w.pairs[i1], w.pairs[i2]))
                        # the R4 law of NLREACH must be rejected by the history filter
                        if (r, D, k, t, W, P, tp) == (R4_LAW["r"], R4_LAW["D"], R4_LAW["k"], R4_LAW["t"],
                                                     R4_LAW["W"], R4_LAW["P"], R4_LAW["tp"]):
                            h = [list(map(int, x)) for x in Hs].index(R4_LAW["vals"])
                            i1, i2 = (w.pairs.index(kk) for kk in R4_LAW["kick"])
                            r4_seen = (bool(adm[h, i1, i2]), bool(flags["rpair"][h, i1, i2]),
                                       bool(flags["nl_adm"][h, i1, i2]))
                        # seeded sample for the independent evaluator
                        if rng.random() < 0.02:
                            h = rng.randrange(len(Hs))
                            i1, i2 = rng.randrange(Pk), rng.randrange(Pk)
                            sample.append((r, D, k, t, ar.copy(), comp.copy(), list(map(int, Hs[h])), i1, i2,
                                           {n: bool(flags[n][h, i1, i2]) for n in ("adm", "rpair", "rdet", "rtab")}))
    return tot, ex, r4_seen


def verify_sample(sample):
    """Re-evaluate sampled laws with rn.py (history cells, R-pair, R-det, R-tab)."""
    agree = 0
    for r, D, k, t, ar, comp, vals, i1, i2, got in sample:
        g = nl.ring(6, 2, nl.z2_rule_table(r))
        w = nl.Wings(g, 0, D, t, k)
        nonwing = [s for s in range(6) if s not in (0, D)]
        Sps = [g.evolve(g.states, tp) for tp in range(t + 1)]
        hk = list(zip(*[g.region_index(Sps[tp], nonwing).tolist() for tp in range(t + 1)]))
        sup = [x for x in range(len(g.states)) if ar[x] and int(comp[x]) in vals]
        wt = {x: 1 for x in sup}
        z = (0, 0)
        kp = (z, w.pairs[i1]), (z, w.pairs[i2])
        RO = {(a, b): w.RO[(kp[0][a], kp[1][b])] for a in (0, 1) for b in (0, 1)}
        yA = lambda x, a, b: int(RO[(a, b)][x]) // 4  # noqa: E731
        yB = lambda x, a, b: int(RO[(a, b)][x]) % 4  # noqa: E731
        C = rn.cells(sup, wt, lambda x: hk[x])
        wpair = (g.pair_index(Sps[t], 0) * 4 + g.pair_index(Sps[t], D)).tolist()
        mine = dict(adm=all(rn.cell_ns(v, wt, yA, yB) for v in C.values()),
                    rpair=rn.det_by(sup, wt, lambda x: hk[x], lambda x: wpair[x]),
                    rdet=all(rn.cell_rdet(v, yA, yB) for v in C.values()),
                    rtab=all(rn.cell_rtab(v, wt, yA, yB) for v in C.values()))
        agree += mine == got
    return agree


def e6_counts():
    """Per-rule (laws, admitted) from NLREACH's e6.out."""
    out = {}
    with open(os.path.join(rn.NLREACH_COMP, "e6.out")) as f:
        for line in f:
            m = re.match(r"E6 rule +(\d+) \(.*?\): (\d+) laws, (\d+) admitted", line)
            if m:
                out[int(m.group(1))] = (int(m.group(2)), int(m.group(3)))
    return out


def main():
    if not checks.run():
        print("CONTROLS FAILED: no census is run and no verdict is printed (VOID)")
        return 1
    print("CONTROLS GREEN", flush=True)
    ref = e6_counts()
    rng = random.Random(1060)
    sample = []
    grand = {grp: dict.fromkeys(KEYS, 0) for grp in ("D>=2,t=2", "D=1", "D>=2,t=1")}
    fail_rules = {"rpair": [], "rtab": []}
    for r in range(16):
        tot, ex, r4_seen = run_rule(r, sample, rng)
        laws = sum(tot[grp]["laws"] for grp in tot)
        nla = sum(tot[grp]["nl_adm"] for grp in tot)
        check(f"census rule {r:2d}: {laws} laws, {nla} admitted by NLREACH's filter (e6.out: {ref[r][0]}, {ref[r][1]})",
              (laws, nla) == ref[r])
        if r4_seen is not None:
            check(f"census R4 law: history filter admits {r4_seen[0]}, R-pair {r4_seen[1]}, NLREACH filter admits "
                  f"{r4_seen[2]} (a filter admitting R4 is defective)", not r4_seen[0] and r4_seen[1])
        for grp in tot:
            c = tot[grp]
            print(f"CENSUS rule {r:2d} ({nl.Z2_NAMES[r]}) [{grp}]: {c['laws']} laws, {c['adm']} admitted under "
                  f"history-form H-REC-R (NLREACH's single-time filter {c['nl_adm']}); of the admitted: "
                  f"R-pair {c['rpair']}, R-det {c['rdet']}, R-tab {c['rtab']}", flush=True)
            for key in KEYS:
                grand[grp][key] += c[key]
            if grp == "D>=2,t=2":
                for name in ("rpair", "rtab"):
                    if c[name] < c["adm"]:
                        fail_rules[name].append(r)
                        print(f"CENSUS rule {r:2d} [{grp}] first admitted law failing {name}: {ex[(grp, name)]}")
    agree = verify_sample(sample)
    check(f"census sample: {agree} of {len(sample)} sampled laws classified identically by rn.py", agree == len(sample))
    for grp, c in grand.items():
        print(f"CENSUS total [{grp}]: {c['laws']} laws, {c['adm']} admitted under history-form H-REC-R "
              f"(NLREACH's single-time filter {c['nl_adm']}); of the admitted: R-pair {c['rpair']}, "
              f"R-det {c['rdet']}, R-tab {c['rtab']}")
    if rn.FAIL:
        print("CENSUS CHECKS FAILED: no census line is generated")
        return 1
    c = grand["D>=2,t=2"]
    if c["rpair"] == c["adm"]:
        print("CENSUS LINE: every law admitted under history-form H-REC-R with D >= 2, t = 2 satisfies R-pair on its "
              "support; T-RP gives |S| <= 2 for these laws.")
    else:
        print(f"CENSUS LINE: {c['adm'] - c['rpair']} of {c['adm']} laws admitted under history-form H-REC-R with "
              f"D >= 2, t = 2 fail R-pair on their support (rules {fail_rules['rpair']}); T-RP does not cover them "
              f"and the ring bound stays open by this route. Of the admitted laws, {c['adm'] - c['rtab']} fail "
              f"R-tab (rules {fail_rules['rtab']}).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
