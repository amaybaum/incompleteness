"""DIST-1, question D1: native reach of the holder region for trace-out preparations.

R = {0} is the system region, E the hidden region, both free; the holder is the whole
complement H of R u E (every smaller holder reaches a subspace of what H reaches).
Arm A: every site of H has its full pair fixed.  Arm B: every site of H has one fixed line
(a maximal H-ISO-loc law).  A_nat is the span over all times of what H determines.
"""
import itertools

import numpy as np

from dist1_lib import gfq, reach


def d1_case(q, n, pows, N, R, E, J, need_dual):
    RE = sorted(set(R) | set(E))
    H = [s for s in range(n) if s not in RE]
    F = np.array([gfq.coord(n, s, sl) for s in RE for sl in (0, 1)])
    per = [reach(n, pows[t], H, J, F, q) for t in range(N)]
    tot = np.vstack(per)
    dA = gfq.rank(tot, q) if tot.size else 0
    best = max(p.shape[0] for p in per)
    Rf = np.array([gfq.coord(n, s, sl) for s in R for sl in (0, 1)])
    transparent = dA > 0 and gfq.rank(np.vstack([tot, Rf]), q) == dA
    out = dict(dimA=int(dA), best=int(best), transparent=bool(transparent), holder_slots=2 * len(H))
    if need_dual:
        Abasis = gfq.rref(tot, q)[0] if tot.size else tot
        dual_ok = True
        derivation = True
        for t in range(N):
            Dp = reach(n, pows[t], RE, J, F, q)
            # complement identity: what H reaches at t is the symplectic complement, within the
            # functionals of R u E, of what R u E itself keeps at t
            iso = all(gfq.bracket(x, y, n, q) == 0 for x in per[t] for y in Dp)
            dual_ok &= iso and per[t].shape[0] + Dp.shape[0] == F.shape[0]
            if per[t].shape[0] < dA:
                # C1-type derivation at t: some g kept by R u E pairs nonzero with some f in A_nat,
                # so by C1 that f is not determined by H at t
                derivation &= any(gfq.bracket(f, g, n, q) != 0 for f in Abasis for g in Dp)
        out["complement_identity"] = bool(dual_ok)
        out["pairing_derivation"] = bool(derivation)
    return out


def label(c, arm, armA_sufficient=None):
    """Outcome label of the preregistered rule for one (geometry, law)."""
    if c["best"] == c["dimA"]:
        return "sufficient"
    if (arm == "B" and c.get("pairing_derivation") and c["holder_slots"] >= c["dimA"]
            and armA_sufficient):
        return "incompatible-pairing"
    return "incompatible-capacity"


def setup_ring(q, L):
    T = gfq.step_matrix(gfq.ring_adj(L), q)
    N = gfq.order(T, q, 10000)
    return L, N, [gfq.matpow(T, t, q) for t in range(N)]


def setup_torus(q, L, d):
    A, sites = gfq.torus_adj(L, d)
    T = gfq.step_matrix(A, q)
    N = gfq.order(T, q, 10000)
    return sites, N, [gfq.matpow(T, t, q) for t in range(N)]


def armA(q, n, pows, N, E):
    RE = [0] + list(E)
    H = [s for s in range(n) if s not in RE]
    J = np.array([gfq.coord(n, s, sl) for s in H for sl in (0, 1)])
    c = d1_case(q, n, pows, N, [0], E, J, False)
    c["label"] = label(c, "A")
    return c


def armB_law(q, n, pows, N, E, asg, armA_sufficient):
    LN = gfq.lines(q)
    RE = [0] + list(E)
    H = [s for s in range(n) if s not in RE]
    J = np.array([gfq.site_vec(n, s, *LN[x]) for s, x in zip(H, asg)])
    c = d1_case(q, n, pows, N, [0], E, J, False)
    if c["best"] < c["dimA"]:
        c = d1_case(q, n, pows, N, [0], E, J, True)
    c["label"] = label(c, "B", armA_sufficient)
    return c


def armB_all(q, n, pows, N, E, armA_sufficient, laws=None):
    """Counts per (label, dimA, best, transparent) over the given laws (default: all maximal
    H-ISO-loc laws), and whether the complement identity held on every insufficient law."""
    RE = [0] + list(E)
    H = [s for s in range(n) if s not in RE]
    if laws is None:
        laws = itertools.product(range(q + 1), repeat=len(H))
    stats = {}
    ident = True
    count = 0
    for asg in laws:
        c = armB_law(q, n, pows, N, E, asg, armA_sufficient)
        count += 1
        if "complement_identity" in c:
            ident &= c["complement_identity"]
        k = "%s|%d|%d|%s" % (c["label"], c["dimA"], c["best"], c["transparent"])
        stats[k] = stats.get(k, 0) + 1
    return dict(stats=stats, identity=bool(ident), laws=count)


def ring_rows(q, L, with_B):
    n, N, pows = setup_ring(q, L)
    rows = []
    for ne in (1, 2):
        for E in itertools.combinations(range(1, L), ne):
            cA = armA(q, n, pows, N, E)
            row = dict(geometry="ring", q=q, L=L, E=list(E), armA=cA)
            if with_B:
                row["armB"] = armB_all(q, n, pows, N, E, cA["label"] == "sufficient")
            rows.append(row)
    return rows
