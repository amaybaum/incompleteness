"""R29 follow-on (#1741): exact enumeration over small F2 cases.

Class: F2-linear updates M = [[A, B], [C, D]] on visible F2^s and hidden F2^r, hidden input
uncorrelated and uniform, A invertible and C A^-1 B = 0, D arbitrary.  The visible channel is
computed from its definition, Phi(rho) = Tr_H[V_F (rho (x) I/m) V_F^dagger] with V_F|z> = |Mz>,
by summing the partial trace over hidden basis states; no formula of Lemma 2 enters that
computation.  For every member it checks, in exact rational arithmetic:

  K0  Phi is trace preserving and its Choi matrix is positive semidefinite;
  P0  the starting identity Phi(|i><i'|) = [C(i-i') = 0] E_{t in im B} |Ai+t><Ai'+t|;
  P2  Lemma 2(ii): Phi(|i><i'|) = 0 unless C(i - i') = 0;
  P3  Lemma 2(iii): Phi(X^a Z^b) = [Ca = 0][B^T A^-T b = 0] X^{Aa} Z^{A^-T b}, for all a, b;
  PN  the normal form Phi = Ad_{V_A} o Phi_G, Phi_G the uniform mixture over
      {X^al Z^be : al in im(A^-1 B), be in im C^T}, on every basis input;
  P4  Lemma 2(iv): G pairwise commuting, its Weyl operators pairwise distinct modulo sign,
      |G| = 2^(s - kappa + w), kappa = dim ker C, w = rank B; and w <= kappa;
  E1  Corollary 1: if w = kappa, the range of Phi is commutative (Phi is then entanglement
      breaking: diagonal output in a fixed basis); if w < kappa, the partial transpose of the
      Choi matrix is not positive semidefinite (Phi is then not entanglement breaking);
  DI  for fixed (A, B, C), Phi is the same for every D.

Countercontrols, each required to be detected:
  X1  A invertible, C A^-1 B != 0: G is not pairwise commuting (P4's check is not vacuous);
  X2  mutated rule: dropping the factor [B^T A^-T b = 0] from P3 fails on some member;
  X3  A singular with ker A meeting ker C: the trace-preservation check fails;
  X4  the displayed bijective update of Main on a two-site path with R one site matches the
      class verdicts (positive control).

Exit status 0 iff every check and every countercontrol holds.
"""

import itertools
import sys
from fractions import Fraction


def vecs(n):
    return [tuple(v) for v in itertools.product((0, 1), repeat=n)]


def mat_vec(Mx, v):
    return tuple(sum(Mx[i][k] * v[k] for k in range(len(v))) % 2 for i in range(len(Mx)))


def mats(rows, cols):
    for bits in itertools.product((0, 1), repeat=rows * cols):
        yield tuple(tuple(bits[i * cols:(i + 1) * cols]) for i in range(rows))


def matmul(X, Y):
    n, k, m = len(X), len(Y), (len(Y[0]) if Y else 0)
    return tuple(tuple(sum(X[i][l] * Y[l][j] for l in range(k)) % 2 for j in range(m))
                 for i in range(n))


def transpose(X, rows, cols):
    return tuple(tuple(X[i][j] for i in range(rows)) for j in range(cols))


def rank(X, rows, cols):
    R = [list(r) for r in X]
    rk, col = 0, 0
    while rk < rows and col < cols:
        piv = next((i for i in range(rk, rows) if R[i][col]), None)
        if piv is None:
            col += 1
            continue
        R[rk], R[piv] = R[piv], R[rk]
        for i in range(rows):
            if i != rk and R[i][col]:
                R[i] = [(x + y) % 2 for x, y in zip(R[i], R[rk])]
        rk += 1
        col += 1
    return rk


def inverse(A, s):
    for X in mats(s, s):
        if matmul(A, X) == tuple(tuple(int(i == j) for j in range(s)) for i in range(s)):
            return X
    return None


def is_zero(X):
    return all(all(e == 0 for e in r) for r in X)


def add(u, v):
    return tuple((x + y) % 2 for x, y in zip(u, v))


def dot(u, v):
    return sum(x * y for x, y in zip(u, v)) % 2


def image(Mx, ncols):
    return sorted({mat_vec(Mx, v) for v in vecs(ncols)})


# Operators on C^{2^s} as dicts {(row, col): Fraction}, indexed by bit tuples.

def weyl(a, b):
    """X^a Z^b : |y> -> (-1)^{b.y} |y + a>."""
    s = len(a)
    return {(add(y, a), y): Fraction(-1 if dot(b, y) else 1) for y in vecs(s)}


def op_add(P, Q, c=Fraction(1)):
    R = dict(P)
    for k, v in Q.items():
        R[k] = R.get(k, Fraction(0)) + c * v
    return {k: v for k, v in R.items() if v != 0}


def op_mul(P, Q):
    R = {}
    for (i, k), v in P.items():
        for (k2, j), w in Q.items():
            if k == k2:
                R[(i, j)] = R.get((i, j), Fraction(0)) + v * w
    return {k: v for k, v in R.items() if v != 0}


def op_dag(P):
    return {(j, i): v for (i, j), v in P.items()}  # real entries


def op_scale(P, c):
    return {k: c * v for k, v in P.items() if c * v != 0}


def channel_from_definition(A, B, C, D, s, r):
    """Phi(|i><i'|) for all i, i', by the partial trace of V_F (|i><i'| (x) I/m) V_F^dagger."""
    m = 2 ** r
    Hs = vecs(r)
    out = {}
    for i in vecs(s):
        for ip in vecs(s):
            acc = {}
            for h in Hs:
                vi = add(mat_vec(A, i), mat_vec(B, h))
                hi = add(mat_vec(C, i), mat_vec(D, h))
                vip = add(mat_vec(A, ip), mat_vec(B, h))
                hip = add(mat_vec(C, ip), mat_vec(D, h))
                if hi == hip:  # Tr_H |vi, hi><vip, hip| = <hip|hi> |vi><vip|
                    acc[(vi, vip)] = acc.get((vi, vip), Fraction(0)) + Fraction(1, m)
            out[(i, ip)] = {k: v for k, v in acc.items() if v != 0}
    return out


def apply(Phi, P):
    R = {}
    for (i, ip), c in P.items():
        R = op_add(R, Phi[(i, ip)], c)
    return R


def psd(Mx, idx):
    """Exact PSD test of a symmetric rational matrix (dict on idx x idx) by LDL^T."""
    n = len(idx)
    a = [[Mx.get((idx[p], idx[q]), Fraction(0)) for q in range(n)] for p in range(n)]
    active = list(range(n))
    while active:
        p = active[0]
        piv = a[p][p]
        if piv < 0:
            return False
        if piv == 0:
            if any(a[p][q] != 0 for q in active):
                return False
            active = active[1:]
            continue
        rest = active[1:]
        for q in rest:
            f = a[q][p] / piv
            if f != 0:
                for t in rest:
                    a[q][t] -= f * a[p][t]
        active = rest
    return True


def choi(Phi, s):
    """J = sum_{i,i'} |i><i'| (x) Phi(|i><i'|), indexed by pairs (i, j)."""
    J = {}
    for (i, ip), P in Phi.items():
        for (j, jp), v in P.items():
            J[((i, j), (ip, jp))] = v
    return J


def ptranspose_first(J):
    return {((ip, j), (i, jp)): v for ((i, j), (ip, jp)), v in J.items()}


def analyse(A, B, C, D, s, r):
    """Return dict of check outcomes for one member."""
    res = {}
    Ainv = inverse(A, s)
    Phi = channel_from_definition(A, B, C, D, s, r)
    V = vecs(s)
    # K0
    tp = all(sum(v for (j, jp), v in Phi[(i, ip)].items() if j == jp) == (1 if i == ip else 0)
             for i in V for ip in V)
    J = choi(Phi, s)
    pairs = [(i, j) for i in V for j in V]
    res["K0"] = tp and psd(J, pairs)
    # P0, P2
    imB = image(B, r)
    p0 = p2 = True
    for i in V:
        for ip in V:
            ind = mat_vec(C, add(i, ip)) == tuple([0] * r)
            exp = {}
            if ind:
                for t in imB:
                    k = (add(mat_vec(A, i), t), add(mat_vec(A, ip), t))
                    exp[k] = exp.get(k, Fraction(0)) + Fraction(1, len(imB))
            if Phi[(i, ip)] != exp:
                p0 = False
            if not ind and Phi[(i, ip)]:
                p2 = False
    res["P0"], res["P2"] = p0, p2
    # P3 (and X2 mutation, recorded per member)
    AinvT = transpose(Ainv, s, s)
    BT = transpose(B, s, r)
    p3 = True
    mut_fails = False
    for a in V:
        for b in V:
            got = apply(Phi, weyl(a, b))
            ca = mat_vec(C, a) == tuple([0] * r)
            bb = mat_vec(BT, mat_vec(AinvT, b)) == tuple([0] * r)
            W = weyl(mat_vec(A, a), mat_vec(AinvT, b))
            exp = W if (ca and bb) else {}
            if got != exp:
                p3 = False
            mut = W if ca else {}
            if got != mut:
                mut_fails = True
    res["P3"], res["X2_member"] = p3, mut_fails
    # PN, P4
    AinvB = matmul(Ainv, B)
    CT = transpose(C, r, s)
    trans = image(AinvB, r)
    phases = image(CT, r)
    G = [(al, be) for al in trans for be in phases]
    pn = True
    for i in V:
        for ip in V:
            E = {(i, ip): Fraction(1)}
            tw = {}
            for (al, be) in G:
                Wg = weyl(al, be)
                tw = op_add(tw, op_mul(op_mul(Wg, E), op_dag(Wg)))
            tw = op_scale(tw, Fraction(1, len(G)))
            VA = {(mat_vec(A, y), y): Fraction(1) for y in V}
            nf = op_mul(op_mul(VA, tw), op_dag(VA))
            if nf != Phi[(i, ip)]:
                pn = False
    res["PN"] = pn
    commuting = all((dot(al, be2) + dot(be, al2)) % 2 == 0 for (al, be) in G for (al2, be2) in G)
    kappa = s - rank(C, r, s)
    w = rank(B, s, r)
    # |G| modulo phases: the Weyl operators indexed by G are pairwise distinct up to sign.
    def canon(P):
        k = min(P)
        sg = 1 if P[k] > 0 else -1
        return tuple(sorted((key, sg * v) for key, v in P.items()))
    meet = len({canon(weyl(al, be)) for (al, be) in G}) == len(G)
    res["P4"] = commuting and meet and len(G) == 2 ** (s - kappa + w) and w <= kappa
    res["commuting"] = commuting
    # E1
    if w == kappa:
        outs = [P for P in Phi.values() if P]
        res["E1"] = all(op_mul(P, Q) == op_mul(Q, P) for P in outs for Q in outs)
        res["EB"] = True
    else:
        res["E1"] = not psd(ptranspose_first(J), pairs)
        res["EB"] = False
    res["Phi"] = Phi
    res["kappa"], res["w"] = kappa, w
    return res


def singular(A, B, C, D, s, r):
    M = tuple(A[i] + B[i] for i in range(s)) + tuple(C[i] + D[i] for i in range(r))
    return rank(M, s + r, s + r) < s + r


def freeze(Phi):
    return tuple(sorted((k, tuple(sorted(v.items()))) for k, v in Phi.items()))


def run_class(s, r):
    counts = {"members": 0, "singular": 0, "EB": 0, "notEB": 0}
    ok = {k: True for k in ("K0", "P0", "P2", "P3", "PN", "P4", "E1", "DI")}
    x2_seen = False
    zero_rs = tuple(tuple([0] * s) for _ in range(r))
    for A in mats(s, s):
        Ainv = inverse(A, s)
        if Ainv is None:
            continue
        for B in mats(s, r):
            for C in mats(r, s):
                if not is_zero(matmul(matmul(C, Ainv), B)):
                    continue
                ref = None
                for D in mats(r, r):
                    res = analyse(A, B, C, D, s, r)
                    counts["members"] += 1
                    counts["singular"] += singular(A, B, C, D, s, r)
                    counts["EB" if res["EB"] else "notEB"] += 1
                    for k in ("K0", "P0", "P2", "P3", "PN", "P4", "E1"):
                        ok[k] = ok[k] and res[k]
                    x2_seen = x2_seen or res["X2_member"]
                    f = freeze(res["Phi"])
                    if ref is None:
                        ref = f
                    elif f != ref:
                        ok["DI"] = False
    _ = zero_rs
    return counts, ok, x2_seen


def x1_control():
    """A invertible, C A^-1 B != 0: G must fail to commute."""
    A = ((1,),)
    B = ((1,),)
    C = ((1,),)
    D = ((0,),)
    res = analyse(A, B, C, D, 1, 1)
    return not res["commuting"]


def x3_control():
    """A singular, ker A meeting ker C: trace preservation must fail."""
    s, r = 1, 1
    A, B, C, D = ((0,),), ((1,),), ((0,),), ((1,),)
    Phi = channel_from_definition(A, B, C, D, s, r)
    V = vecs(s)
    tp = all(sum(v for (j, jp), v in Phi[(i, ip)].items() if j == jp) == (1 if i == ip else 0)
             for i in V for ip in V)
    return not tp


def x4_control():
    """Main's displayed update on the path 0 - 1, R = {0}: (u0, v0) visible, (u1, v1) hidden.

    u0' = u1 + v0, v0' = u0, u1' = u0 + v1, v1' = u1.
    Visible coordinates (u0, v0), hidden (u1, v1).
    """
    A = ((0, 1), (1, 0))  # u0' = v0, v0' = u0
    B = ((1, 0), (0, 0))  # u0' += u1
    C = ((1, 0), (0, 0))  # u1' = u0 + ...
    D = ((0, 1), (1, 0))  # u1' += v1, v1' = u1
    Ainv = inverse(A, 2)
    in_class = Ainv is not None and is_zero(matmul(matmul(C, Ainv), B))
    res = analyse(A, B, C, D, 2, 2)
    good = all(res[k] for k in ("K0", "P0", "P2", "P3", "PN", "P4", "E1"))
    # boundary: |dR-| = |dR+| = 1 < |R| = 1 is false, so Corollary 2 is silent; record values.
    return in_class and good and not singular(A, B, C, D, 2, 2), res["kappa"], res["w"], res["EB"]


def main():
    all_ok = True
    x2_any = False
    print("R29 class enumeration: A invertible, C A^-1 B = 0, D arbitrary, uniform hidden input")
    for (s, r) in [(1, 1), (1, 2), (2, 1), (2, 2), (1, 3), (3, 1)]:
        counts, ok, x2 = run_class(s, r)
        x2_any = x2_any or x2
        line = " ".join(f"{k}={'pass' if v else 'FAIL'}" for k, v in ok.items())
        print(f"s={s} r={r} members={counts['members']} singular_M={counts['singular']} "
              f"EB={counts['EB']} notEB={counts['notEB']} {line}")
        all_ok = all_ok and all(ok.values())
    x1 = x1_control()
    x3 = x3_control()
    x4, k4, w4, eb4 = x4_control()
    print(f"X1 non-commuting G detected outside the class: {'pass' if x1 else 'FAIL'}")
    print(f"X2 mutated rule detected: {'pass' if x2_any else 'FAIL'}")
    print(f"X3 trace-preservation failure detected (ker A meets ker C): {'pass' if x3 else 'FAIL'}")
    print(f"X4 Main's displayed update, two-site path, R one site: {'pass' if x4 else 'FAIL'} "
          f"(kappa={k4}, w={w4}, EB={eb4})")
    controls = x1 and x2_any and x3 and x4
    if controls and all_ok:
        print("VERDICT: every check holds on every enumerated member; controls green")
        return 0
    if not controls:
        print("VERDICT VOID: a countercontrol failed")
        return 2
    print("VERDICT: a check failed on an enumerated member; controls green")
    return 1


if __name__ == "__main__":
    sys.exit(main())
