"""Q-CON controls (plan section 4) and witness checks.

Each check prints one line `name: pass` or `name: fail (...)`; the last line states whether
every control passed. Verdict text of qcon_enum.py is valid only over an all-pass run.

G0  simulator: step matrix against direct evaluation; order of M divides qL; M^{qL/2} is the
    half-turn translation (kernel `ring_half_turn`).
G1  Chebyshev form: the blocks of M^t equal the counts N_L(m, j - i) mod q (Lemma D of the
    observer-foundations record), an independent formula for the same matrices.
C1  rest fixed, region uniform: L1's linear criterion and S1's bound reproduce `lin_prep`
    (literal enumeration over the region's configurations; max P = q^-rank = basis bound).
C2  `cone_budget` on every positive witness: departure in R's backward cone >= |R| log q^2.
C3  P = 1: no 1-periodic coset law satisfies (i)-(iii) (also a row of qcon_enum.py).
C4  SM section 4.1.2's `ring_memory_reuse` construction, as a P = L coset law, satisfies
    (i)-(iii) (L = 6, 8; q = 3, 5).
K1  q = 6, y = 2a + 3b: no single slot on which the map is bijective.
K2  3-bit majority at bias 3/4: mode 27/32 exceeds the single-slot bound 3/4.
K3  q = 4, y = 2a + b, a uniform, b fixed: max P = 1/2 against the basis bound 1.
L2s the slice witness of L2 (q = 3, L = 4, K = {previous = A current}).
NB  exhaustive brute force over every tau_2-invariant subspace at L = 4, q = 3, P = 2
    (independent of the normal form of qcon_enum.py).
W   every witness found by qcon_enum.py and every paper construction (P >= 4 at t = 1;
    P = 2 half-turn) checked against the literal definitions (i)-(iii) by enumerating the coset
    and iterating the update directly, where the coset has at most 2e5 elements, else by the
    linear criterion.
TOR the P = 4 construction on the torus d = 2 (q = 3) and d = 3 (q = 5), L = 8.
"""

import itertools
import math
import random
from fractions import Fraction

import numpy as np

import gf
import qcon_enum

RESULTS = []


def report(name, ok, detail=""):
    RESULTS.append(ok)
    print(f"{name}: {'pass' if ok else 'fail'}{(' (' + detail + ')') if detail else ''}",
          flush=True)


def N_count(L, m, delta):
    if m == -1:
        return 0
    if m == -2:
        return -1 if delta % L == 0 else 0
    return sum(1 for k in range(m + 1) if (m - 2 * k - delta) % L == 0)


# ---------------------------------------------------------------- literal checks

def iterate(x, L, q, t):
    for _ in range(t):
        x = gf.step_vec(x, L, q)
    return x


def literal_check(L, q, Kb, R, T, t, s, step=None, nsites=None):
    """Check (i)-(iii) literally on the coset K (x0 = 0). Kb: basis columns.
    Returns (ok, detail). step: optional one-step function on lists (torus)."""
    nsites = nsites or L
    stepf = step or (lambda x: gf.step_vec(x, L, q))
    elems = gf.span_elements(Kb, q)
    Kset = elems
    cR, cT = gf.coords(R), gf.coords(T)
    # (ii) K contains every configuration supported on T
    for c in cT:
        e = [0] * (2 * nsites)
        e[c] = 1
        if tuple(e) not in Kset:
            return False, "K does not contain X_T"
    states_t, states_s, Tvals, R0 = {}, [], [], set()
    for k in elems:
        x = list(k)
        R0.add(tuple(x[c] for c in cR))
        y = x
        for _ in range(t):
            y = stepf(y)
        states_t[tuple(y[c] for c in cR)] = 1
        z = y
        for _ in range(s - t):
            z = stepf(z)
        states_s.append(tuple(z[c] for c in cR))
        Tvals.append(tuple(x[c] for c in cT))
    if len(R0) == 1:
        return False, "R prepared at 0"
    if len(states_t) != 1:
        return False, "R not prepared at t"
    # (iii) a nonzero linear f on T's pairs that is a function of R's state at s
    for f in itertools.product(range(q), repeat=len(cT)):
        if not any(f):
            continue
        seen, good = {}, True
        for st, tv in zip(states_s, Tvals):
            val = sum(a * b for a, b in zip(f, tv)) % q
            if seen.setdefault(st, val) != val:
                good = False
                break
        if good:
            return True, f"|K|={len(elems)}, f={f}"
    return False, "no linear record at s"


def linear_check(L, q, Kb, R, T, t, s, Mp):
    cR, cT = gf.coords(R), gf.coords(T)
    if gf.rank(Kb[cR, :], q) == 0:
        return False, "R prepared at 0"
    if np.any((Mp[t][cR, :] @ Kb) % q):
        return False, "R not prepared at t"
    unit = np.zeros((Kb.shape[0], len(cT)), dtype=np.int64)
    for a, c in enumerate(cT):
        unit[c, a] = 1
    if not gf.in_span(Kb, unit, q):
        return False, "K does not contain X_T"
    N = gf.nullspace((Mp[s][cR, :] @ Kb) % q, q)
    proj = (Kb[cT, :] @ N) % q
    if gf.rank(proj, q) >= len(cT):
        return False, "no linear record at s"
    return True, f"dim K={gf.rank(Kb, q)} (linear criterion)"


def check_witness(name, L, q, Kb, R, T, t, s, Mp, cone=True):
    nel = q ** gf.rank(Kb, q)
    if nel <= 200000:
        ok, det = literal_check(L, q, Kb, R, T, t, s)
    else:
        ok, det = linear_check(L, q, Kb, R, T, t, s, Mp)
    report(f"W {name}", ok, det)
    if cone and ok:
        cone_check(f"C2 {name}", L, q, Kb, R, t)
    return ok


def cone_check(name, L, q, Kb, R, t):
    C = sorted({(r + k) % L for r in R for k in range(-t, t + 1)})
    cC = gf.coords(C)
    dimC = gf.rank(Kb[cC, :], q)
    dep = (2 * len(C) - dimC) * math.log(q)
    need = 2 * len(R) * math.log(q)
    report(name, dep >= need - 1e-12,
           f"departure in cone {2 * len(C) - dimC} log q >= {2 * len(R)} log q")


def unit_basis(L, coordlist):
    B = np.zeros((2 * L, len(coordlist)), dtype=np.int64)
    for a, c in enumerate(coordlist):
        B[c, a] = 1
    return B


# ---------------------------------------------------------------- constructions

def construction_P_ge_4(L, P):
    """Paper construction (section 4.3): holder class 0, target class 2, environment the rest;
    constraints c_r = 0 and p_r = c_{r-1} on the holder class, every other environment coordinate
    zero. Returns (K basis, R, T, t, s)."""
    R = [r for r in range(0, L, P)]
    T = [(r + 2) % L for r in R]
    cols = gf.coords(T)
    B = unit_basis(L, cols)
    extra = []
    for r in R:
        v = np.zeros(2 * L, dtype=np.int64)
        v[2 * r] = 1                    # previous value of the holder site r
        v[2 * ((r - 1) % L) + 1] = 1    # current value of the environment site r - 1
        extra.append(v)
    Kb = np.hstack([B, np.array(extra, dtype=np.int64).T])
    return Kb, R, T, 1, 2


def construction_P2(L, q):
    """Paper construction (section 4.2): L = 2 mod 4; even sites free, odd sites fixed;
    holder {0}, target {L/2 - 1, L/2 + 1}; t = qL/2, s = qL/2 + 1."""
    ev = [i for i in range(0, L, 2)]
    Kb = unit_basis(L, gf.coords(ev))
    return Kb, [0], sorted({(L // 2 - 1) % L, (L // 2 + 1) % L}), q * L // 2, q * L // 2 + 1


def construction_C4(L, q):
    """`ring_memory_reuse`: fixed p_i, c_{i-1}, the pair of j = i + L/2 and c_{j-1}; i = 0.
    Holder {0}, target {j + 1}, t = qL/2, s = qL/2 + 1."""
    j = L // 2
    fixed = {0, 2 * ((-1) % L) + 1, 2 * j, 2 * j + 1, 2 * ((j - 1) % L) + 1}
    free = [c for c in range(2 * L) if c not in fixed]
    return unit_basis(L, free), [0], [(j + 1) % L], q * L // 2, q * L // 2 + 1


# ---------------------------------------------------------------- torus

def torus_sites(d, L):
    return list(itertools.product(range(L), repeat=d))


def torus_step_matrix(d, L, q):
    S = torus_sites(d, L)
    idx = {s: a for a, s in enumerate(S)}
    n = len(S)
    M = np.zeros((2 * n, 2 * n), dtype=np.int64)
    for a, s in enumerate(S):
        M[2 * a, 2 * a + 1] = 1
        for ax in range(d):
            for sg in (1, -1):
                nb = list(s)
                nb[ax] = (nb[ax] + sg) % L
                M[2 * a + 1, 2 * idx[tuple(nb)] + 1] += 1
        M[2 * a + 1, 2 * a] -= 1
    return M % q, S, idx


def torus_check(d, L, q, P):
    M, S, idx = torus_step_matrix(d, L, q)
    n = len(S)
    R = [s for s in S if all(c % P == 0 for c in s)]
    T = [tuple((s[0] + 2) % L if k == 0 else s[k] for k in range(d)) for s in R]
    cols = [2 * idx[s] + b for s in T for b in range(2)]
    Kb = np.zeros((2 * n, len(cols) + len(R)), dtype=np.int64)
    for a, c in enumerate(cols):
        Kb[c, a] = 1
    for a, r in enumerate(R):
        rm = list(r)
        rm[0] = (rm[0] - 1) % L
        Kb[2 * idx[r], len(cols) + a] = 1
        Kb[2 * idx[tuple(rm)] + 1, len(cols) + a] = 1
    cR = [2 * idx[s] + b for s in R for b in range(2)]
    cT = cols
    M2 = (M @ M) % q
    ok1 = gf.rank(Kb[cR, :], q) > 0
    ok2 = not np.any((M[cR, :] @ Kb) % q)
    N = gf.nullspace((M2[cR, :] @ Kb) % q, q)
    ok3 = gf.rank((Kb[cT, :] @ N) % q, q) < len(cT)
    # direct evaluation control on random coset elements
    rng = random.Random(7)
    okd = True
    for _ in range(20):
        coef = np.array([rng.randrange(q) for _ in range(Kb.shape[1])], dtype=np.int64)
        x = (Kb @ coef) % q
        y = (M @ x) % q
        if any(y[c] for c in cR):
            okd = False
    report(f"TOR d={d} L={L} q={q} P={P}", ok1 and ok2 and ok3 and okd,
           f"R unprepared at 0: {ok1}; prepared at 1: {ok2}; linear record at 2: {ok3};"
           f" direct evaluation: {okd}")


# ---------------------------------------------------------------- main

def main():
    rng = random.Random(1)
    # G0, G1
    for L in (2, 4, 6, 8):
        for q in (3, 5):
            M = gf.step_matrix(L, q)
            okd = True
            for _ in range(50):
                x = [rng.randrange(q) for _ in range(2 * L)]
                if [int(z) for z in (M @ np.array(x)) % q] != gf.step_vec(x, L, q):
                    okd = False
            Mp = gf.matpow_list(M, q, q * L)
            ordM = qcon_enum.order_of(Mp, q * L)
            okh = np.array_equal(Mp[q * L // 2], gf.shift_matrix(L, L // 2))
            report(f"G0 L={L} q={q}", okd and ordM is not None and (q * L) % ordM == 0 and okh,
                   f"order {ordM}")
            okc = True
            for t in range(0, q * L + 1):
                for i in range(L):
                    for j in range(L):
                        blk = Mp[t][2 * i:2 * i + 2, 2 * j:2 * j + 2]
                        want = np.array([[-N_count(L, t - 2, j - i), N_count(L, t - 1, j - i)],
                                         [-N_count(L, t - 1, j - i), N_count(L, t, j - i)]]) % q
                        if not np.array_equal(blk % q, want):
                            okc = False
            report(f"G1 L={L} q={q}", okc)
    # C1
    for L in (4, 6):
        for q in (3, 5):
            M = gf.step_matrix(L, q)
            Mp = gf.matpow_list(M, q, q * L)
            ok = True
            for R in [c for k in (1, 2) for c in itertools.combinations(range(L), k)]:
                cR = gf.coords(R)
                for t in range(1, q * L + 1):
                    B = Mp[t][np.ix_(cR, cR)] % q
                    rk = gf.rank(B, q)
                    counts = {}
                    for xs in itertools.product(range(q), repeat=len(cR)):
                        x = [0] * (2 * L)
                        for c, v in zip(cR, xs):
                            x[c] = v
                        y = iterate(x, L, q, t)
                        key = tuple(y[c] for c in cR)
                        counts[key] = counts.get(key, 0) + 1
                    maxp = Fraction(max(counts.values()), q ** len(cR))
                    prepared = len(counts) == 1
                    # S1: a slot set J (|J| = |cR|) on which M_{t,R} is bijective: rk columns
                    # from R's slots completed by columns of the rest
                    Rows = Mp[t][cR, :] % q
                    _, piv = gf.rref(Rows[:, cR], q)
                    J = [cR[a] for a in piv]
                    for c in range(2 * L):
                        if len(J) == len(cR):
                            break
                        if c not in J and gf.rank(Rows[:, J + [c]], q) > gf.rank(Rows[:, J], q):
                            J.append(c)
                    bijective = gf.rank(Rows[:, J], q) == len(cR)
                    bound = Fraction(1, q ** sum(1 for c in J if c in cR))
                    if not (prepared == (rk == 0) and maxp == Fraction(1, q ** rk)
                            and bijective and maxp <= bound and bound == maxp):
                        ok = False
            report(f"C1 L={L} q={q}", ok, "literal = lin_prep; max P = q^-rank = basis bound")
    # C3 and the enumeration witnesses
    witnesses = []
    for L in (2, 4, 6, 8):
        for q in (3, 5):
            M = gf.step_matrix(L, q)
            Mp = gf.matpow_list(M, q, 2 * q * L + 1)
            ordM = qcon_enum.order_of(Mp, q * L)
            st, _, _ = qcon_enum.decide(L, q, 1, Mp, ordM, None)
            report(f"C3 L={L} q={q}", st == "neg")
            for P in [d for d in range(2, L + 1) if L % d == 0]:
                st, wit, _ = qcon_enum.decide(L, q, P, Mp, ordM, None)
                if st == "pos":
                    witnesses.append((L, q, P, wit, Mp, ordM))
    for (L, q, P, wit, Mp, ordM) in witnesses:
        if wit["case"] == "II":
            Kb = unit_basis(L, gf.coords([s for r in wit["OT"] for s in
                                          qcon_enum.classes_of(L, P)[r]]))
        else:
            TP = gf.shift_matrix(L, P)
            if "v" in wit:
                v = np.array(wit["v"], dtype=np.int64)
            else:
                # any admissible v: take the first basis vector of V with a nonzero R-part
                cR = gf.coords(wit["R"])
                cRE = gf.coords(sorted(wit["R"] + wit["E"]))
                Vb = gf.nullspace(Mp[wit["t"]][np.ix_(cR, cRE)], q)
                full = np.zeros((2 * L, Vb.shape[1]), dtype=np.int64)
                full[cRE, :] = Vb
                v = next(full[:, a] for a in range(full.shape[1]) if np.any(full[cR, a]))
            J = qcon_enum.orbit_span(v, TP, L // P, q)
            Kb = np.hstack([unit_basis(L, gf.coords(wit["T"])), J])
        check_witness(f"enum L={L} q={q} P={P} case {wit['case']} t={wit['t']} s={wit['s']}",
                      L, q, Kb, wit["R"], wit["T"], wit["t"], wit["s"], Mp)
    # paper constructions
    for L in (4, 6, 8, 10, 12):
        for q in (3, 5):
            Mp = gf.matpow_list(gf.step_matrix(L, q), q, q * L + 2)
            for P in [d for d in range(4, L + 1) if L % d == 0]:
                Kb, R, T, t, s = construction_P_ge_4(L, P)
                check_witness(f"construction P>=4 L={L} q={q} P={P}", L, q, Kb, R, T, t, s, Mp)
            if L % 4 == 2 and L >= 6:
                Kb, R, T, t, s = construction_P2(L, q)
                check_witness(f"construction P=2 L={L} q={q}", L, q, Kb, R, T, t, s, Mp)
    # C4
    for L in (6, 8):
        for q in (3, 5):
            Mp = gf.matpow_list(gf.step_matrix(L, q), q, q * L + 2)
            Kb, R, T, t, s = construction_C4(L, q)
            ok = check_witness(f"C4 ring_memory_reuse L={L} q={q}", L, q, Kb, R, T, t, s, Mp,
                               cone=True)
    # K1
    ok = all(len({(2 * a + 3 * b0) % 6 for a in range(6)}) < 6 for b0 in range(6)) and \
        all(len({(2 * a0 + 3 * b) % 6 for b in range(6)}) < 6 for a0 in range(6))
    report("K1 q=6 y=2a+3b", ok, "neither single slot is bijective")
    # K2
    pr = Fraction(3, 4)
    mode = Fraction(0)
    for bits in itertools.product((0, 1), repeat=3):
        w = Fraction(1)
        for b in bits:
            w *= pr if b else 1 - pr
        if sum(bits) >= 2:
            mode += w
    report("K2 majority", mode == Fraction(27, 32) and mode > pr,
           f"P(maj = 1) = {mode} > single-slot bound {pr}")
    # K3
    cnt = {}
    for a in range(4):
        y = (2 * a + 0) % 4
        cnt[y] = cnt.get(y, 0) + 1
    maxp = Fraction(max(cnt.values()), 4)
    bij_b = len({(2 * 0 + b) % 4 for b in range(4)}) == 4
    bij_a = len({(2 * a) % 4 for a in range(4)}) == 4
    report("K3 q=4 y=2a+b", maxp == Fraction(1, 2) and bij_b and not bij_a,
           f"max P = {maxp}; only J = {{b}} bijective, bound m_b = 1")
    # L2 slice witness
    L, q = 4, 3
    A = np.zeros((L, L), dtype=np.int64)
    for i in range(L):
        A[i, (i - 1) % L] += 1
        A[i, (i + 1) % L] += 1
    elems = []
    for c in itertools.product(range(q), repeat=L):
        pv = (A @ np.array(c)) % q
        x = []
        for i in range(L):
            x += [int(pv[i]), c[i]]
        elems.append(x)
    cur1 = {tuple(gf.step_vec(x, L, q)[2 * i + 1] for i in range(L)) for x in elems}
    pair1 = {tuple(gf.step_vec(x, L, q)) for x in elems}
    inv = all(tuple(x[2 * ((i + 1) % L):] + x[:2 * ((i + 1) % L)]) in {tuple(e) for e in elems}
              for x in elems for i in range(1))
    freeT = any(all(tuple((x[k] + (1 if k == c else 0)) % q for k in range(2 * L))
                    in {tuple(e) for e in elems} for x in elems) for c in range(2 * L))
    report("L2s q=3 L=4", cur1 == {(0,) * L} and len(pair1) > 1 and inv and not freeT,
           "current slice prepared at t=1 under a translation-invariant law; pairs not prepared;"
           " no coordinate free")
    # NB: brute force over every tau_2-invariant subspace at L = 4, q = 3
    nb_brute(4, 3, 2)
    # TOR
    torus_check(2, 8, 3, 4)
    torus_check(3, 8, 5, 4)
    print()
    print("controls:", "all pass" if all(RESULTS) else "some fail",
          f"({sum(RESULTS)}/{len(RESULTS)})")


def subspaces(dim, q):
    """All subspaces of GF(q)^dim, as RREF basis matrices (rows)."""
    out = [np.zeros((0, dim), dtype=np.int64)]
    for k in range(1, dim + 1):
        for piv in itertools.combinations(range(dim), k):
            free = [(r, c) for r in range(k) for c in range(dim)
                    if c > piv[r] and c not in piv]
            for vals in itertools.product(range(q), repeat=len(free)):
                B = np.zeros((k, dim), dtype=np.int64)
                for r in range(k):
                    B[r, piv[r]] = 1
                for (r, c), v in zip(free, vals):
                    B[r, c] = v
                out.append(B)
    return out


def nb_brute(L, q, P):
    """Every tau_P-invariant subspace K (tau_P of order 2, q odd: K = K+ (+) K-)."""
    TP = gf.shift_matrix(L, P)
    I = np.eye(2 * L, dtype=np.int64)
    Bp = gf.nullspace((TP - I) % q, q)      # +1 eigenspace
    Bm = gf.nullspace((TP + I) % q, q)      # -1 eigenspace
    Mp = gf.matpow_list(gf.step_matrix(L, q), q, 2 * q * L + 1)
    ordM = qcon_enum.order_of(Mp, q * L)
    subs_p = subspaces(Bp.shape[1], q)
    subs_m = subspaces(Bm.shape[1], q)
    regions = [c for k in range(1, L + 1) for c in itertools.combinations(range(L), k)]
    found, count = 0, 0
    for Sp in subs_p:
        for Sm in subs_m:
            Kb = np.hstack([(Bp @ Sp.T) % q, (Bm @ Sm.T) % q])
            count += 1
            dimK = Kb.shape[1]
            if dimK == 0:
                continue
            Ts = [T for T in regions
                  if gf.in_span(Kb, unit_basis(L, gf.coords(T)), q)]
            if not Ts:
                continue
            for R in regions:
                cR = gf.coords(R)
                if gf.rank(Kb[cR, :], q) == 0:
                    continue
                ts = [t for t in range(1, ordM + 1) if not np.any((Mp[t][cR, :] @ Kb) % q)]
                if not ts:
                    continue
                for T in Ts:
                    if set(T) & set(R):
                        continue
                    cT = gf.coords(T)
                    for t in ts:
                        for s in range(t + 1, t + ordM + 1):
                            Nn = gf.nullspace((Mp[s][cR, :] @ Kb) % q, q)
                            if gf.rank((Kb[cT, :] @ Nn) % q, q) < len(cT):
                                found += 1
    report(f"NB L={L} q={q} P={P}", found == 0,
           f"{count} invariant subspaces, {found} satisfying (i)-(iii); normal form gives none")


if __name__ == "__main__":
    main()
