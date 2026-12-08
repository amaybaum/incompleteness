"""NLREACH-1060 discovery aid for T-NL (plan section 6): small graphs with arbitrary per-site
neighbour-reading Z_2 rules, exhaustive and exact.

For each graph (single-site wings A = 0, B = 1, the other sites non-wing), every assignment of
per-site rules F_i (tables of the neighbours' current values), setting time t, readout steps k,
arrangement (every subset of sites fixed to zero at time 0, wings included), herald region (every
nonempty set of non-wing sites, or none), herald time t' <= t, herald set (every nonempty set of
record values), and kick pair (kappa_1, lambda_1), the native law is evaluated. It is admitted
under H-REC-R when, for every t'' <= t, every cell of the complete non-wing state at t'' is
no-signalling in the complete readout states (the binding refinement of plan section 4). Reported
per graph: the maximum |S| over admitted laws, with a witness, and the unfiltered maximum. Graphs:
the edge A-B and the path A-C-B, t in {1, 2}, k in {1, 2}.

Not a verdict input; witnesses are re-checked in the kernel (lean/NLReach.lean).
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


def all_tables(deg):
    """All Z_2 functions of deg neighbour bits, as arrays of shape (2,)*deg."""
    out = []
    for bits in itertools.product((0, 1), repeat=2 ** deg):
        out.append(np.array(bits, dtype=np.int64).reshape((2,) * deg) if deg else np.array(bits[0]))
    return out


def scan_graph(nb, ts=(1, 2), ks=(1, 2), stop_at=None):
    L = len(nb)
    nonwing = list(range(2, L))
    per_site = [all_tables(len(nb[i])) for i in range(L)]
    best = (Fraction(0), None)
    best_unf = Fraction(0)
    nlaws = nadm = 0
    for Fs in itertools.product(*[range(len(p)) for p in per_site]):
        g = nl.Graph(nb, 2, [per_site[i][Fs[i]] for i in range(L)])
        for t in ts:
            Sps = [g.evolve(g.states, tp) for tp in range(t + 1)]
            # the complete non-wing state at each t'' <= t (with no non-wing site, the trivial record)
            cells = [(g.region_index(Sps[tp], nonwing), 4 ** len(nonwing)) for tp in range(t + 1)]
            for k in ks:
                w = nl.Wings(g, 0, 1, t, k)
                for W in itertools.chain.from_iterable(itertools.combinations(range(L), j) for j in range(L + 1)):
                    ar = g.zero_mask(W)
                    regions = [()] + [P for j in range(1, len(nonwing) + 1) for P in itertools.combinations(nonwing, j)]
                    for P in regions:
                        for tp in (range(t + 1) if P else [0]):
                            comp = g.region_index(Sps[tp], P) if P else np.zeros(len(g.states), dtype=np.int64)
                            nc = 4 ** len(P)
                            T, refs = nl.tables(w, ar, comp, nc, cells)
                            present = np.nonzero(T[:, 0, 0].sum((-1, -2)) > 0)[0]
                            if len(present) == 0:
                                continue
                            refok = np.logical_and.reduce(refs)  # [u, k1, l1]
                            Hs = [[present[i] for i in range(len(present)) if (H >> i) & 1]
                                  for H in range(1, 1 << len(present))]
                            X, ind = nl.herald_sum(T, Hs)
                            N = X[:, 0, 0].sum((-1, -2))
                            vs = nl.chsh_value(nl.chsh_matrices(X), SA, SB)  # [h, k1, l1]
                            adm = controls.all_of(ind, refok) & nl.ns_flags(X)
                            nlaws += vs.size
                            nadm += int(adm.sum())
                            best_unf = max(best_unf, controls.fmax(vs, N, np.ones(vs.shape, dtype=bool)))
                            va = controls.fmax(vs, N, adm)
                            if va > best[0]:
                                h = next(h for h in range(len(N)) if adm[h].any()
                                         and Fraction(int(vs[h][adm[h]].max()), int(N[h])) == va)
                                k1, l1 = [int(z[0]) for z in np.nonzero(adm[h] & (vs[h] == vs[h][adm[h]].max()))]
                                best = (va, dict(F=Fs, t=t, k=k, W=W, P=P, tp=tp, vals=[int(v) for v in Hs[h]],
                                                 kick=(w.pairs[k1], w.pairs[l1]), N=int(N[h])))
                                if stop_at is not None and va > stop_at:
                                    return best, best_unf, nlaws, nadm
    return best, best_unf, nlaws, nadm


GRAPHS = {
    "edge A-B": [(1,), (0,)],
    "path A-C-B": [(2,), (2,), (0, 1)],
}

if __name__ == "__main__":
    names = sys.argv[1:] or list(GRAPHS)
    for name in names:
        best, unf, n, na = scan_graph(GRAPHS[name])
        print(f"{name}: {n} laws, {na} admitted; max |S| admitted = {best[0]} (witness {best[1]}); "
              f"unfiltered max = {unf}", flush=True)
