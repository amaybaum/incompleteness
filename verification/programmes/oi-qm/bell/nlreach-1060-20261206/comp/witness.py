"""NLREACH-1060: the T-NL counterexample (lean/NLReach.lean, section W) through this unit's evaluator,
and its record-reach test (plan sections 6 N2 and 10 step 3, adapted), exact integer arithmetic.

W   Site group Z_4; triangle A = 0, B = 1, C = 2 (each site's neighbours are the other two);
    F_A(c_B, c_C) = c_B if c_C = 1 else 0; F_B(c_A, c_C) = c_A if c_C = 1 else 0;
    F_C(c_A, c_B) = c_B - g(c_A), g = (3, 1, 0, 2) (a non-affine bijection of Z_4). No rule reads
    its own site (A5). Arranged set: the subgroup x_A(-1) = x_B(-1) = 0, C's pair (x_C(-1), x_C(0))
    = (0, 0). Herald: C's complete pair at t' = 1 equal to (0, 1). Setting time t = 1, readout
    k = 1 step later; kicks kappa_1 = lambda_1 = (3, 1) on the wing pairs (kappa_0 = lambda_0 = 0).
    Admission: every cell of C's complete pair at t'' = 0 and t'' = 1 is no-signalling in the
    complete readout states (C is the whole non-wing region).
R   Record reach: two recorder sites R_A (neighbour of A only; A also reads R_A, ignored by F_A) and
    R_B (likewise for B), fixed to zero at time 0, with rule F_R(c) = h(c) of the wing's current value; the wing rules ignore
    the recorders. For every h (all 256 functions Z_4 -> Z_4, the same on both recorders) the
    witness law is re-tested under the complete non-wing state (C, R_A, R_B) at t'' = 0, 1.

Exit status 0 iff the evaluator controls K4-K6 are green and every check passes.
"""
import itertools
import os
import sys
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import controls  # noqa: E402
import nl  # noqa: E402
from nl import check  # noqa: E402

Q = 4
G_BIJ = (3, 1, 0, 2)


def chsh_l1(M):
    """Exact max over +-1 outcome functions of |sA^T M sB| for one integer matrix M, as
    max over sA of the l1 norm of M^T sA (sB chosen sign by sign)."""
    if M.shape[0] > M.shape[1]:
        M = M.T
    return int(np.abs(nl.signs(M.shape[0]) @ M).sum(-1).max())


def arranged(L):
    """Initial states of the arranged subgroup: x_A(-1) = x_B(-1) = 0 and every non-wing pair zero;
    the free coordinates are u = x_A(0) and v = x_B(0)."""
    out = []
    for u in range(Q):
        for v in range(Q):
            x = [0] * (2 * L)
            x[1], x[3] = u, v
            out.append(x)
    return np.array(out, dtype=np.int64)


def tables_triangle(recorder=None):
    fA = np.array([[b if c == 1 else 0 for c in range(Q)] for b in range(Q)])
    fB = np.array([[a if c == 1 else 0 for c in range(Q)] for a in range(Q)])
    fC = np.array([[(b - G_BIJ[a]) % Q for b in range(Q)] for a in range(Q)])
    if recorder is None:
        return nl.Graph([(1, 2), (0, 2), (0, 1)], Q, [fA, fB, fC], arranged(3)), [2]
    # sites 3 = R_A (reads A), 4 = R_B (reads B); the wing rules ignore their recorder
    fA3 = np.broadcast_to(fA[:, :, None], (Q, Q, Q)).copy()
    fB3 = np.broadcast_to(fB[:, :, None], (Q, Q, Q)).copy()
    h = np.array(recorder)
    return nl.Graph([(1, 2, 3), (0, 2, 4), (0, 1), (0,), (1,)], Q, [fA3, fB3, fC, h, h], arranged(5)), [2, 3, 4]


def law(g, nonwing):
    S = g.states  # the arranged subgroup (uniform initial law)
    S1 = g.evolve(S, 1)
    mask = g.pair_index(S1, 2) == 0 * Q + 1
    w = nl.Wings(g, 0, 1, 1, 1)
    cells = [(g.region_index(g.evolve(S, tp), nonwing), (Q * Q) ** len(nonwing)) for tp in (0, 1)]
    T, refs = nl.tables(w, mask, np.zeros(len(S), dtype=np.int64), 1, cells)
    return w, T[0], [r[0] for r in refs], int(mask.sum())


def main():
    # the evaluator's own controls (K4-K6); K1-K3 concern the Z_2 ring and run in e6.py
    controls.k4()
    controls.k5()
    controls.k6()
    if nl.FAIL:
        print("CONTROLS FAILED: nothing is evaluated (VOID)")
        return 1
    print("EVALUATOR CONTROLS GREEN", flush=True)
    g, nonwing = tables_triangle()
    w, X, refs, N = law(g, nonwing)
    i1 = w.pairs.index((3, 1))
    M = nl.chsh_matrices(X)[i1, i1]
    v = Fraction(chsh_l1(M), N)
    adm = bool(refs[0][i1, i1] and refs[1][i1, i1] and nl.ns_flags(X)[i1, i1])
    check(f"W the herald-selected law has {N} initial states (u uniform on Z_4, v = g(u) + 1)", N == 4)
    check(f"W every cell of C's complete pair at t'' = 0, 1 is no-signalling in the complete readouts: {adm}", adm)
    check(f"W |S| = {v} over all +-1 functions of the complete readout pairs (3 > 2 sqrt 2: S^2 = {v * v} > 8)",
          v == 3)
    # every kick pair: the largest admitted value of this law
    best = Fraction(0)
    nadm = 0
    first4 = None
    for a1 in range(len(w.pairs)):
        for b1 in range(len(w.pairs)):
            if refs[0][a1, b1] and refs[1][a1, b1]:
                nadm += 1
                v1 = Fraction(chsh_l1(nl.chsh_matrices(X)[a1, b1]), N)
                best = max(best, v1)
                if v1 == 4 and first4 is None:
                    first4 = (w.pairs[a1], w.pairs[b1])
    print(f"W over all {len(w.pairs) ** 2} kick pairs: {nadm} admitted, max |S| = {best}; first kick pair reaching 4: "
          f"{first4}")
    SS = nl.site_signs(Q)
    vsite = nl.chsh_value(nl.chsh_matrices(X), SS, SS)  # [k1, l1], outcomes of the wing site's current value
    adm_all = refs[0] & refs[1]
    print(f"W O-site (outcomes +-1 functions of the wing site's current value): max |S| over admitted kick pairs = "
          f"{Fraction(int(vsite[adm_all].max()), N)}; at kicks (3, 1), (3, 1): {Fraction(int(vsite[i1, i1]), N)}")
    j4 = w.pairs.index((0, 1)), w.pairs.index((0, 2))
    v4 = Fraction(chsh_l1(nl.chsh_matrices(X)[j4]), N)
    check(f"W kicks (0, 1) on A and (0, 2) on B: admitted = {bool(refs[0][j4] and refs[1][j4])}, |S| = {v4}",
          bool(refs[0][j4] and refs[1][j4]) and v4 == 4)
    # record reach: two arranged recorder sites
    for kk in ((i1, i1), j4):
        surv = []
        for h in itertools.product(range(Q), repeat=Q):
            g2, nw2 = tables_triangle(h)
            w2, X2, refs2, N2 = law(g2, nw2)
            if refs2[0][kk] and refs2[1][kk]:
                surv.append((h, Fraction(chsh_l1(nl.chsh_matrices(X2)[kk]), N2)))
        const = [h for h, _ in surv if len(set(h)) == 1]
        print(f"R kicks {w.pairs[kk[0]]}, {w.pairs[kk[1]]}: with recorders R_A, R_B reading the wings by h, the "
              f"witness survives H-REC-R for {len(surv)} of 256 rules h ({len(const)} of them constant; survivors "
              f"{[h for h, _ in surv]}), |S| among survivors {sorted(set(str(v2) for _, v2 in surv))}")
    return 0 if not nl.FAIL else 1


if __name__ == "__main__":
    sys.exit(main())
