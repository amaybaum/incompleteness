"""NPREP-1060 controls C1-C4 (plan section 4), exact integer arithmetic.

C1  wings outside the graph cone: |S| <= 2 for every herald-selected law on the native ring update.
C2  one-way dependence with outcome-level no-signalling only: the PR box as a coset law inside the
    cone, whose complete record reveals the remote setting (T-NB's first alternative).
C3  countercontrol: uniform law on the graph of a non-affine Z_4 bijection, complete-record
    no-signalling, reaches 3; the eight affine couplings give 2.
C4  P-3 of PREP-SHAPE: the point mass of a deterministic response table is no-signalling exactly
    when the table is local (all 256 tables).

Exit status 0 iff every control is green.
"""
import itertools
import os
import sys
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import nlib  # noqa: E402
from nlib import check  # noqa: E402


def c1():
    ring = nlib.Ring(6, 2)
    worst = 0
    nlaws = 0
    remote_zero = True
    for k in (1, 2):  # ring distance 3 between the wings exceeds k: outside the graph cone
        w = nlib.RingWings(ring, 3, k)
        # the kick of one wing leaves the other wing's readout unchanged, state by state
        for kick in w.pairs:
            base = w.readout_index((0, 0), (0, 0))
            ra = w.readout_index(kick, (0, 0))
            rb = w.readout_index((0, 0), kick)
            remote_zero &= bool((ra % w.m == base % w.m).all() and (rb // w.m == base // w.m).all())
        S = ring.states
        for W in [(), (1,), (2,), (1, 2)]:
            armask = np.ones(len(S), dtype=bool)
            for s in W:
                armask &= (S[:, 2 * s] == 0) & (S[:, 2 * s + 1] == 0)
            for P in (1, 2, 4, 5):
                if P in W:
                    continue
                pv = ring.pair_index(S, P)
                for H in range(1, 16):
                    mask = armask & ((H >> pv) & 1).astype(bool)
                    N = int(mask.sum())
                    for k1 in w.pairs:
                        for l1 in w.pairs:
                            C = nlib.chsh_of(w.laws(mask, k1, l1))
                            worst = max(worst, Fraction(nlib.max_chsh_times_n(C, w.m, w.m), N))
                            nlaws += 1
    check("C1 outside the cone the remote kick leaves each readout unchanged state by state", remote_zero)
    check(f"C1 outside the cone, {nlaws} herald-selected laws on the ring (Z_2, L = 6): max |S| = {worst} <= 2",
          worst <= 2)


def c2():
    # Y_A = Z_2, Y_B = Z_2^3; M = {(x; x, 0, 0)}, d_a = (0; 0, a, 0), e_b = (0; 0, 0, b)
    laws = {}
    for a in (0, 1):
        for b in (0, 1):
            laws[(a, b)] = [(x, (x << 2) | (a << 1) | b) for x in (0, 1)]
    fA = [1, -1]
    fB = [(-1) ** (((y >> 2) + ((y >> 1) & 1) * (y & 1)) % 2) for y in range(8)]
    E = {ab: sum(fA[x] * fB[y] for x, y in laws[ab]) for ab in laws}  # times N = 2
    S2 = E[(0, 0)] + E[(0, 1)] + E[(1, 0)] - E[(1, 1)]
    out_ns_B = all(sorted(fB[y] for _, y in laws[(0, b)]) == sorted(fB[y] for _, y in laws[(1, b)]) for b in (0, 1))
    out_ns_A = all(sorted(fA[x] for x, _ in laws[(a, 0)]) == sorted(fA[x] for x, _ in laws[(a, 1)]) for a in (0, 1))
    check("C2 coset-law PR box: CHSH = 4 exactly", S2 == 8)
    check("C2 outcome-level no-signalling holds", out_ns_A and out_ns_B)
    check("C2 complete-record no-signalling fails (wing B's complete state carries a): T-NB's first alternative",
          not nlib.ns_complete(laws))


def c3():
    n = 4
    res = {"affine": set(), "nonaffine": set()}
    ns_all = True
    witness = None
    for g in itertools.permutations(range(n)):
        affine = any(all(g[x] == (u * x + c) % n for x in range(n)) for u in (1, 3) for c in range(n))
        best = 0
        for d1 in itertools.product(range(n), repeat=2):
            for e1 in itertools.product(range(n), repeat=2):
                laws = {}
                for a in (0, 1):
                    for b in (0, 1):
                        laws[(a, b)] = [((x + a * d1[0] + b * e1[0]) % n, (g[x] + a * d1[1] + b * e1[1]) % n)
                                        for x in range(n)]
                ns_all &= nlib.ns_complete(laws)
                C, N = nlib.chsh_matrix(laws, n, n)
                v = nlib.max_chsh_times_n(C, n, n)
                if v > best:
                    best = v
                    if not affine and witness is None and v == 12:
                        witness = (g, d1, e1)
        res["affine" if affine else "nonaffine"].add(best)
        res.setdefault("count_" + ("affine" if affine else "nonaffine"), 0)
        res["count_" + ("affine" if affine else "nonaffine")] += 1
    check("C3 uniform laws on graphs of Z_4 bijections are no-signalling in complete records for every kick pair", ns_all)
    check(f"C3 the {res['count_affine']} affine couplings give max |S| = 2 (values {[str(Fraction(v, 4)) for v in sorted(res['affine'])]})",
          res["count_affine"] == 8 and res["affine"] == {8})
    check(f"C3 countercontrol: all {res['count_nonaffine']} non-affine bijections reach |S| = 3 "
          f"(values {[str(Fraction(v, 4)) for v in sorted(res['nonaffine'])]})",
          res["count_nonaffine"] == 16 and res["nonaffine"] == {12})
    print("C3 witness (g, d_1, e_1):", witness)


def c4():
    tables = list(itertools.product((1, -1), repeat=8))  # q_ab then r_ab, ab = 00, 01, 10, 11

    def local(t):
        q, r = t[:4], t[4:]
        return q[0] == q[1] and q[2] == q[3] and r[0] == r[2] and r[1] == r[3]

    def pm_ns(t):
        laws = {(a, b): [(int(t[2 * a + b] < 0), int(t[4 + 2 * a + b] < 0))] for a in (0, 1) for b in (0, 1)}
        return nlib.ns_complete(laws)

    nloc = sum(local(t) for t in tables)
    check("C4 the point mass of a response table is no-signalling iff the table is local (all 256)",
          all(pm_ns(t) == local(t) for t in tables))
    check(f"C4 countercontrol: {nloc} of 256 tables are local (not all, not none)", nloc == 16)


def run():
    c1()
    c2()
    c3()
    c4()
    return not nlib.FAIL


if __name__ == "__main__":
    ok = run()
    print("CONTROLS", "GREEN" if ok else "FAILED: " + ", ".join(nlib.FAIL))
    sys.exit(0 if ok else 1)
