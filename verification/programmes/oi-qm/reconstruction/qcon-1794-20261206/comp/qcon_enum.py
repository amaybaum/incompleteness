"""Q-CON: exhaustive exact decision of (i)-(iii) for P-periodic coset laws on the ring.

Setting: d = 1, L even, q an odd prime, the selected rule (gf.step_matrix). For every divisor
P of L with P < L the search is exhaustive over the normal form of RESULT.md section 3
(Lemma N); P = L is decided by the explicit witness of control C4 (qcon_controls.py), which this
script re-checks. Output: one line per (L, q, P), then the verdict lines generated from them.

Usage: python3 qcon_enum.py [L ...]   (default L = 2 4 6 8, q = 3 5)
"""

import itertools
import sys


import numpy as np

import gf

QS = (3, 5)
V_LIMIT = 200000  # largest v-enumeration (vectors up to scalar) attempted in one case


def classes_of(L, P):
    return [[r + P * m for m in range(L // P)] for r in range(P)]


def nonempty_subsets(xs):
    for k in range(1, len(xs) + 1):
        for c in itertools.combinations(xs, k):
            yield c


def orbit_span(v, TP, n, q):
    cols = [v]
    for _ in range(n - 1):
        cols.append((TP @ cols[-1]) % q)
    return np.array(cols, dtype=np.int64).T


def vectors_up_to_scalar(dim, q):
    for coef in itertools.product(range(q), repeat=dim):
        nz = next((c for c in coef if c), 0)
        if nz == 1:
            yield np.array(coef, dtype=np.int64)


def decide(L, q, P, Mp, ordM, log):
    """Exhaustive search over the normal form. Returns (status, witness, stats)."""
    n = L // P
    cls = classes_of(L, P)
    TP = gf.shift_matrix(L, P)
    stats = {"configs": 0, "prep_ok": 0, "caseI_venum": 0, "v_checked": 0}
    for OR in nonempty_subsets(range(P)):
        for OT in nonempty_subsets(range(P)):
            SR = sorted(s for r in OR for s in cls[r])
            ST = sorted(s for r in OT for s in cls[r])
            ov = sorted(set(SR) & set(ST))
            if len(ov) == L:
                # K contains X: nothing is ever prepared (M bijective)
                stats["configs"] += 1
                continue
            cR, cT = gf.coords(SR), gf.coords(ST)
            for t in range(1, ordM + 1):
                stats["configs"] += 1
                Mt = Mp[t]
                if np.any(Mt[np.ix_(cR, cT)] % q):
                    continue  # condition (a) fails
                if not ov:
                    # Case I: R = O_R, T = O_T, environment E nonempty, K = X_T + J
                    SE = sorted(set(range(L)) - set(SR) - set(ST))
                    if not SE:
                        continue
                    cRE = gf.coords(sorted(SR + SE))
                    Vb = gf.nullspace(Mt[np.ix_(cR, cRE)], q)  # in coords cRE
                    full = np.zeros((2 * L, Vb.shape[1]), dtype=np.int64)
                    full[cRE, :] = Vb
                    if gf.rank(full[cR, :], q) == 0:
                        continue  # every invariant J in ker M_{t,R} has zero R-part
                    stats["prep_ok"] += 1
                    # recording: some s > t with M_{s,R}(X_T) not inside M_{s,R}(Orb v)
                    ranks = {}
                    for s in range(t + 1, t + ordM + 1):
                        B = Mp[s][np.ix_(cR, cT)] % q
                        ranks[s] = (gf.rank(B, q), B)
                    hit = [s for s in ranks if ranks[s][0] > n]
                    if hit:
                        return ("pos", dict(case="I", OR=OR, OT=OT, R=SR, T=ST, E=SE, t=t,
                                            s=hit[0], K="X_T + Orb(v), any admissible v",
                                            rankB=ranks[hit[0]][0], n=n), stats)
                    cand = [s for s in ranks if ranks[s][0] > 0]
                    if not cand:
                        continue
                    nvec = (q ** Vb.shape[1] - 1) // (q - 1)
                    if nvec > V_LIMIT:
                        return ("undecided", dict(OR=OR, OT=OT, t=t, nvec=nvec), stats)
                    stats["caseI_venum"] += 1
                    for coef in vectors_up_to_scalar(Vb.shape[1], q):
                        v = (full @ coef) % q
                        if not np.any(v[cR]):
                            continue
                        stats["v_checked"] += 1
                        Jb = orbit_span(v, TP, n, q)
                        for s in cand:
                            MsJ = (Mp[s][cR, :] @ Jb) % q
                            if not gf.in_span(MsJ, ranks[s][1], q):
                                return ("pos", dict(case="I", OR=OR, OT=OT, R=SR, T=ST, E=SE,
                                                    t=t, s=s, v=v.tolist(), n=n), stats)
                else:
                    # Case II: K = X_{O_T}; partition the overlap between R and T
                    stats["prep_ok"] += 1
                    onlyR = sorted(set(SR) - set(ST))
                    onlyT = sorted(set(ST) - set(SR))
                    ovcls = [r for r in OR if r in OT]
                    for mask in itertools.product((0, 1), repeat=len(ov)):
                        Rov = [s for s, b in zip(ov, mask) if b == 0]
                        Tov = [s for s, b in zip(ov, mask) if b == 1]
                        if any(not any(s in cls[r] for s in Rov) for r in ovcls):
                            continue
                        if any(not any(s in cls[r] for s in Tov) for r in ovcls):
                            continue
                        R = sorted(onlyR + Rov)
                        T = sorted(onlyT + Tov)
                        cRR, cTT = gf.coords(R), gf.coords(T)
                        posT = [cT.index(c) for c in cTT]
                        for s in range(t + 1, t + ordM + 1):
                            N = gf.nullspace(Mp[s][np.ix_(cRR, cT)], q)
                            if gf.rank(N[posT, :], q) < len(cTT):
                                return ("pos", dict(case="II", OR=OR, OT=OT, R=R, T=T, t=t,
                                                    s=s, K="X_{O_T}", n=n), stats)
    return ("neg", None, stats)


def order_of(Mp, upto):
    I = np.eye(Mp[1].shape[0], dtype=np.int64)
    for k in range(1, upto + 1):
        if np.array_equal(Mp[k], I):
            return k
    return None


def main(Ls):
    rows = []
    for L in Ls:
        for q in QS:
            M = gf.step_matrix(L, q)
            Mp = gf.matpow_list(M, q, 2 * q * L + 1)
            ordM = order_of(Mp, q * L)
            assert ordM is not None and (q * L) % ordM == 0, "order control"
            assert np.array_equal(Mp[q * L // 2], gf.shift_matrix(L, L // 2)), "half-turn control"
            for P in [d for d in range(1, L + 1) if L % d == 0]:

                st, wit, stats = decide(L, q, P, Mp, ordM, None)
                rows.append((L, q, P, st))
                print(f"L={L} q={q} P={P} ord(M)={ordM} status={st} witness={wit} "
                      f"stats={stats}", flush=True)
                if st == "neg":
                    # diagnostic: the times at which condition (a) holds for some (O_R, O_T)
                    # with O_T not the whole ring, and whether M^t then maps every class to itself
                    cls = classes_of(L, P)
                    ta = set()
                    for OR in nonempty_subsets(range(P)):
                        for OT in nonempty_subsets(range(P)):
                            if len(OT) == P:
                                continue
                            cR = gf.coords([s for r in OR for s in cls[r]])
                            cT = gf.coords([s for r in OT for s in cls[r]])
                            ta |= {t for t in range(1, ordM + 1)
                                   if not np.any(Mp[t][np.ix_(cR, cT)] % q)}
                    keep = all(any(np.array_equal(Mp[t], gf.shift_matrix(L, a))
                                   for a in range(0, L, P)) for t in ta)
                    print(f"  diagnostic: (a) holds at t in {sorted(ta)}; at each such t M^t is a"
                          f" translation by a multiple of P: {keep}")
    print()
    print("verdict (generated from the rows above; valid only over a run of qcon_controls.py"
          " ending in 'controls: all pass')")
    for L in Ls:
        for q in QS:
            sub = {P: st for (L2, q2, P, st) in rows if L2 == L and q2 == q}
            if any(st == "undecided" for st in sub.values()):
                und = [P for P, st in sub.items() if st == "undecided"]
                print(f"(L={L}, q={q}): case (U); undecided P = {und}")
                continue
            adm = [P for P, st in sub.items() if st == "pos"]
            pstar = [P for P in adm if not any(Q != P and P % Q == 0 for Q in adm)]
            a = "fails" if sub.get(1) == "neg" else "holds"
            if not adm:
                case = "(D)"
            elif pstar == [L]:
                case = "(C)"
            else:
                case = "(B)"
            print(f"(L={L}, q={q}): P=1 {a}; admitting P = {sorted(adm)}; P* = {sorted(pstar)};"
                  f" case {case}")


if __name__ == "__main__":
    Ls = [int(a) for a in sys.argv[1:]] or [2, 4, 6, 8]
    main(Ls)
