"""NPREP-1060 steps 1 and 2 (plan section 7), exact integer arithmetic, run only over green controls.

S0  re-derivation of the plan's section 3 enumeration: coset laws on Z_n x Z_n (n = 2, 3, 4) with
    arbitrary joint kick shifts; maximum |S| with and without complete-record no-signalling.
S1  step 1 (coset check) on the native ring update: the update is additive; every N-PREP law
    (pre-setting state conditioned on the complete state of a located region P, from an arranged
    coset initial configuration, record time t' <= t) is the uniform law on a coset; a herald that
    is any function of P's complete state selects the equal-weight mixture of these coset laws,
    and its components are the N-PREP laws of the complete record.
S2  step 2 (herald classification, T-NB on the ring inside the graph cone): for every herald law
    enumerated, either some component (refinement by P's complete record) signals in a wing's
    complete readout state, or max |S| <= 2. Also reported: the laws whose mixture is
    no-signalling in complete records while some component signals (the restricted-record case of
    plan section 10); these are outside N-PREP's refinement closure and are not a verdict input.

Exit status 0 iff the controls are green and every check passes.
"""
import itertools
import os
import sys
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import controls  # noqa: E402
import nlib  # noqa: E402
from nlib import check  # noqa: E402


def s0():
    for n in (2, 3, 4):
        Ms = nlib.subgroups_zn2(n)
        best_ns, best_all = 0, 0
        for M in Ms:
            for d1 in itertools.product(range(n), repeat=2):
                for e1 in itertools.product(range(n), repeat=2):
                    laws = {(a, b): [((m[0] + a * d1[0] + b * e1[0]) % n, (m[1] + a * d1[1] + b * e1[1]) % n)
                                     for m in M] for a in (0, 1) for b in (0, 1)}
                    C, N = nlib.chsh_matrix(laws, n, n)
                    v = Fraction(nlib.max_chsh_times_n(C, n, n), N)
                    best_all = max(best_all, v)
                    if nlib.ns_complete(laws):
                        best_ns = max(best_ns, v)
        check(f"S0 Z_{n} x Z_{n}: {len(Ms)} subgroups; coset laws no-signalling in complete records reach max |S| = {best_ns}",
              best_ns <= 2)
        print(f"S0 Z_{n} x Z_{n}: without complete-record no-signalling, max |S| = {best_all}")


def rank_mod_p(A, p):
    """Rank over the field Z_p (p prime) by exact Gaussian elimination."""
    A = [list(map(int, row)) for row in A]
    rank, cols = 0, len(A[0]) if A else 0
    for c in range(cols):
        piv = next((i for i in range(rank, len(A)) if A[i][c] % p), None)
        if piv is None:
            continue
        A[rank], A[piv] = A[piv], A[rank]
        inv = pow(A[rank][c], p - 2, p)
        A[rank] = [(x * inv) % p for x in A[rank]]
        for i in range(len(A)):
            if i != rank and A[i][c] % p:
                f = A[i][c]
                A[i] = [(x - f * y) % p for x, y in zip(A[i], A[rank])]
        rank += 1
    return rank


def is_coset(X, q):
    """X: array of state vectors over Z_q, q prime. True iff the set is a coset of a subgroup:
    with x1 in X, the differences D = X - x1 contain 0 and lie in their F_q-span, so D is that
    span (a subgroup) iff |D| = q^rank(D)."""
    D = np.unique((X - X[0]) % q, axis=0)
    return len(D) == q ** rank_mod_p(D.tolist(), q)


def s1():
    for L, q in ((3, 2), (3, 3)):
        r = nlib.Ring(L, q)
        S = r.states
        ok = True
        for i in range(0, len(S), max(1, len(S) // 64)):
            ok &= bool(((r.step((S + S[i]) % q) - (r.step(S) + r.step(S[i][None, :]))) % q == 0).all())
        check(f"S1 the ring update (L = {L}, q = {q}) is additive: phi(x + y) = phi(x) + phi(y), "
              f"all x and {len(range(0, len(S), max(1, len(S) // 64)))} y", ok)
    ncos = nfib = 0
    allc = eqw = True
    for L, q in ((6, 2), (4, 3)):
        r = nlib.Ring(L, q)
        S0 = r.states
        sites = [s for s in range(L) if s not in (0, L // 2)]
        for W in [()] + [(s,) for s in sites]:
            ar = np.ones(len(S0), dtype=bool)
            for s in W:
                ar &= (S0[:, 2 * s] == 0) & (S0[:, 2 * s + 1] == 0)
            for t in (0, 1, 2):  # setting time t; the pre-setting state is phi^t of the initial state
                St = r.evolve(S0, t)
                for tp in range(t + 1):  # record time t' <= t
                    Sp = r.evolve(S0, tp)
                    for P in [(s,) for s in sites if s not in W] + [tuple(sites[:2])]:
                        rec = np.zeros(len(S0), dtype=np.int64)
                        for s in P:
                            rec = rec * (q * q) + r.pair_index(Sp, s)
                        sizes = set()
                        for v in np.unique(rec[ar]):
                            sel = ar & (rec == v)
                            allc &= is_coset(St[sel], q)
                            sizes.add(int(sel.sum()))
                            ncos += 1
                        eqw &= len(sizes) == 1
                        nfib += 1
    check(f"S1 every N-PREP law enumerated ({ncos} record values) is the uniform law on a coset of pre-setting states",
          allc)
    check(f"S1 in each of {nfib} record maps the nonempty fibres have equal size: a herald selects an equal-weight "
          "mixture of the complete record's N-PREP laws", eqw)
    return allc and eqw


def s2():
    stats = {"laws": 0, "dich_fail": 0, "allcomp_ns_max": Fraction(0), "allcomp_ns_n": 0,
             "restricted_n": 0, "restricted_max": Fraction(0), "restricted_witness": None,
             "signal_n": 0, "signal_max": Fraction(0)}
    configs = [(6, 2, 3, 3), (6, 2, 2, 2), (6, 2, 2, 3), (6, 2, 1, 1), (4, 3, 2, 2), (4, 3, 1, 1)]
    for L, q, D, k in configs:
        r = nlib.Ring(L, q)
        w = nlib.RingWings(r, D, k)
        S = r.states
        sites = [s for s in range(L) if s not in (0, D)]
        nval = q * q
        if q == 2:
            heralds = list(range(1, 1 << nval))
        else:  # single values, pairs and the full set
            small = [(1 << i) for i in range(nval)] + [(1 << i) | (1 << j) for i in range(nval) for j in range(i + 1, nval)]
            full = (1 << nval) - 1
            heralds = sorted(set(small + [full]))
        for P in sites:
            others = [s for s in range(L) if s != P]
            pv = r.pair_index(S, P)
            # arranged initial configurations: every subset W of the other sites fixed to zero
            for W in itertools.chain.from_iterable(itertools.combinations(others, j) for j in range(len(others) + 1)):
                ar = np.ones(len(S), dtype=bool)
                for s in W:
                    ar &= (S[:, 2 * s] == 0) & (S[:, 2 * s + 1] == 0)
                for H in heralds:
                    vals = [v for v in range(nval) if (H >> v) & 1 and (ar & (pv == v)).any()]
                    if not vals:
                        continue
                    mask = ar & np.isin(pv, vals)
                    N = int(mask.sum())
                    for k1 in w.pairs:
                        for l1 in w.pairs:
                            Cs = w.laws(mask, k1, l1)
                            v = Fraction(nlib.max_chsh_times_n(nlib.chsh_of(Cs), w.m, w.m), N)
                            comp_ns = all(nlib.ns_matrices(w.laws(ar & (pv == u), k1, l1)) for u in vals)
                            stats["laws"] += 1
                            if comp_ns:
                                stats["allcomp_ns_n"] += 1
                                stats["allcomp_ns_max"] = max(stats["allcomp_ns_max"], v)
                                if v > 2:
                                    stats["dich_fail"] += 1
                            else:
                                stats["signal_n"] += 1
                                stats["signal_max"] = max(stats["signal_max"], v)
                                if nlib.ns_matrices(Cs):
                                    stats["restricted_n"] += 1
                                    if v > stats["restricted_max"]:
                                        stats["restricted_max"] = v
                                        stats["restricted_witness"] = (L, q, D, k, W, P, vals, k1, l1)
        print(f"S2 config L = {L}, q = {q}, wing distance {D}, k = {k} (inside the cone) done")
    check(f"S2 T-NB dichotomy on {stats['laws']} herald-selected laws inside the cone: no law with every component "
          f"no-signalling exceeds 2 ({stats['allcomp_ns_n']} such laws, max |S| = {stats['allcomp_ns_max']})",
          stats["dich_fail"] == 0)
    check(f"S2 non-vacuity: {stats['signal_n']} laws have a component that signals in a wing's complete record "
          f"(T-NB's first alternative; max |S| among them = {stats['signal_max']})", stats["signal_n"] > 0)
    print(f"S2 restricted-record case (mixture no-signalling in complete records, some component signalling): "
          f"{stats['restricted_n']} laws, max |S| = {stats['restricted_max']}, witness {stats['restricted_witness']}")
    return stats["dich_fail"] == 0, stats


if __name__ == "__main__":
    ok_controls = controls.run()
    if not ok_controls:
        print("CONTROLS FAILED: no step is run and no verdict is printed")
        sys.exit(1)
    print("CONTROLS GREEN")
    s0()
    if not s1():
        print("STOP step 1 failed: N-PREP does not give coset laws; no Bell step is run")
        sys.exit(1)
    ok2, st = s2()
    if nlib.FAIL:
        print("RESULT FAILED: " + ", ".join(nlib.FAIL))
        sys.exit(1)
    # Preregistered rule (plan section 6), computational layer only; the general statements are
    # the kernel theorems of lean/NPrep.lean.
    print("VERDICT-INPUT computational layer: native records of the additive update are additive maps of the "
          "initial state (S1); conditioning on a complete record gives coset laws and a herald gives their "
          "equal-weight mixture, whose components are reached by the complete record (S1); with every component "
          "no-signalling in complete records no enumerated law exceeds |S| = 2 (S2). Consistent with CLOSED, for "
          "the additive class, kick settings and N-PREP, on the enumerated instances.")
    sys.exit(0)
