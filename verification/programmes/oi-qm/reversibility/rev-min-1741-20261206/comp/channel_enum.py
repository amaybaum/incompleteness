"""REV-MIN (#1741): exact enumeration controls for the forward channel family.

Every map F : V x H -> V x H with |V| = 2 and |H| in {1, 2, 3} is enumerated, with the priors
delta_0 and uniform (and, for |H| = 3, the two-point prior on {0, 1}). The channels are computed
from their operator definition, not from the entry formula proved in Lean:

    Phi^F_t(|x><y|)          = Tr_H [ V_{F^t} (|x><y| (x) mu_H) V_{F^t}^dagger ],
    Phi~^{F,j}_t(|x><y|)     = Tr_{H,R} [ W_t (|x><y| (x) mu_H) W_t^dagger ],

with V_G |z> = |G z>, W_t |z> = |F^t z> (x) |j_t(z)>, and mu_H = sum_h p(h) |h><h|: each term
|a><b| of the input is pushed to |G a><G b| (resp. |(G a, j a)><(G b, j b)|) and the hidden
(and register) indices are traced. All arithmetic is exact (fractions.Fraction and integers).

Checks, for every enumerated (F, prior):
  K1  C1 / populations: Phi^F_t(|x><x|) is diagonal with entries Gamma_t(x, .), the forward rooted
      map computed independently as sum_h p(h) [ (F^t(x,h))_1 = j ].
  K2  C2: Phi^F_t is trace preserving on every |x><y| iff FI_t holds on the support.
  K3  C3: FI_t for every 1 <= t <= N (N = |V x H|) iff F is injective on F^t(V x {h}) for every
      0 <= t < N and h in the support; and FI_N iff FI_t for every 1 <= t <= 3N.
  K4  C~1, C~2: for the enumerating labelling and its reversal, Phi~ is diagonal-preserving,
      trace preserving and has the populations Gamma_t; under bijective F, Phi~ = Phi^F.
  K5  C5: V_F V_F^dagger = V_F^dagger V_F = 1 (integer matrices) iff F is bijective.
  K6  Order: G => W2s; W2s => FI_t (all t <= N) and W4; W4 at n => FI_s for every s <= n.
  K7  The sanity models M1, M2, M3 of the plan.
Countercontrols:
  X1  the C2 criterion with "on the support" replaced by "for every h" must fail on some member;
  X2  a non-diagonal mu_H must break diagonal preservation for some bijective F;
  X3  FI_1 must fail to imply FI_2 on some member (M2);
  X4  the kernel's permutation-matrix convention: Tr_H[P (rho (x) mu) P^-1] with P_{ij} =
      [phi(i) = j] must have the populations of phi^{-1}, which differ from those of phi for some
      bijective phi.
  X4b X4's second half under the prior delta_0. X4 as stated is unsatisfiable on |V| = 2: under the
      uniform prior the populations of phi^{-1} are the transpose of those of phi, and a 2 x 2
      doubly stochastic matrix is symmetric. X4 is kept unchanged and its failure is reported;
      X4b is added beside it. By owner decision (#1741 comment 7464460748, under §A.41) X4b replaces X4 as the gated control; X4 is still computed and printed, and the run that gated on it is kept as channel_enum_x4.out.
"""

from fractions import Fraction
from itertools import product
import sys

V = (0, 1)


def states(H):
    return [(v, h) for v in V for h in range(H)]


def iterate(F, t, z):
    for _ in range(t):
        z = F[z]
    return z


def push_trace(G, rho, mu, H, reg=None):
    """Tr_{H[,R]}[W (rho (x) mu) W^dagger] from the definition; rho, mu as dicts."""
    out = {}
    for (x, y), c in rho.items():
        for (g, g2), m in mu.items():
            a, b = (x, g), (y, g2)
            pa, pb = G(a), G(b)
            ka = (pa[1], reg(a)) if reg else pa[1]
            kb = (pb[1], reg(b)) if reg else pb[1]
            if ka == kb:  # trace over the hidden (and register) factor
                key = (pa[0], pb[0])
                out[key] = out.get(key, 0) + c * m
    return {k: v for k, v in out.items() if v != 0}


def diag_mu(p):
    return {(h, h): p[h] for h in range(len(p)) if p[h] != 0}


def gamma(F, t, p, H):
    return {(x, j): sum((p[h] for h in range(H) if iterate(F, t, (x, h))[0] == j), Fraction(0))
            for x in V for j in V}


def fi_at(F, t, p, H):
    return all(iterate(F, t, (0, h)) != iterate(F, t, (1, h)) for h in range(H) if p[h] > 0)


def returns_on_support(F, p, H):
    N = 2 * H
    return all(any(iterate(F, n, (v, h)) == (v, h) for n in range(1, N + 1))
               for v in V for h in range(H) if p[h] > 0)


def bijective(F, H):
    return len(set(F.values())) == 2 * H


def labelling(F, t, H, reverse=False):
    S = states(H)
    if reverse:
        S = S[::-1]
    lab, seen = {}, {}
    for z in S:
        w = iterate(F, t, z)
        lab[z] = seen.get(w, 0)
        seen[w] = lab[z] + 1
    return lab


def priors(H):
    ps = [[Fraction(1) if h == 0 else Fraction(0) for h in range(H)],
          [Fraction(1, H)] * H]
    if H == 3:
        ps.append([Fraction(1, 2), Fraction(1, 2), Fraction(0)])
    return ps


def is_diag(M):
    return all(i == j for (i, j) in M)


def trace(M):
    return sum((v for (i, j), v in M.items() if i == j), Fraction(0))


def unitary(F, H):
    S = states(H)
    idx = {z: k for k, z in enumerate(S)}
    n = len(S)
    Vm = [[1 if F[S[c]] == S[r] else 0 for c in range(n)] for r in range(n)]
    VVd = [[sum(Vm[r][k] * Vm[c][k] for k in range(n)) for c in range(n)] for r in range(n)]
    VdV = [[sum(Vm[k][r] * Vm[k][c] for k in range(n)) for c in range(n)] for r in range(n)]
    I = [[1 if r == c else 0 for c in range(n)] for r in range(n)]
    return VVd == I and VdV == I


def run():
    fails = {k: 0 for k in ("K1", "K2", "K3", "K4", "K5", "K6")}
    counts = {}
    x1 = x3 = x4 = x4b = False
    tilde_diff_example = None
    for H in (1, 2, 3):
        S = states(H)
        N = len(S)
        members = 0
        for img in product(S, repeat=N):
            F = dict(zip(S, img))
            bij = bijective(F, H)
            # K5
            if unitary(F, H) != bij:
                fails["K5"] += 1
            for p in priors(H):
                members += 1
                mu = diag_mu(p)
                fi = {t: fi_at(F, t, p, H) for t in range(1, 3 * N + 1)}
                for t in range(1, N + 1):
                    G = lambda z, t=t: iterate(F, t, z)
                    Gm = gamma(F, t, p, H)
                    # K1
                    for x in V:
                        out = push_trace(G, {(x, x): Fraction(1)}, mu, H)
                        if not is_diag(out) or any(out.get((j, j), 0) != Gm[(x, j)] for j in V):
                            fails["K1"] += 1
                    # K2
                    tp = all(trace(push_trace(G, {(x, y): Fraction(1)}, mu, H))
                             == (1 if x == y else 0) for x in V for y in V)
                    if tp != fi[t]:
                        fails["K2"] += 1
                    # X1: the criterion without the support restriction
                    fi_all = all(G((0, h)) != G((1, h)) for h in range(H))
                    if tp != fi_all:
                        x1 = True
                    # K4
                    for rev in (False, True):
                        lab = labelling(F, t, H, rev)
                        reg = lambda z, lab=lab: lab[z]
                        ok = True
                        for x in V:
                            out = push_trace(G, {(x, x): Fraction(1)}, mu, H, reg)
                            ok &= is_diag(out) and all(out.get((j, j), 0) == Gm[(x, j)] for j in V)
                        ok &= all(trace(push_trace(G, {(x, y): Fraction(1)}, mu, H, reg))
                                  == (1 if x == y else 0) for x in V for y in V)
                        same = all(push_trace(G, {(x, y): Fraction(1)}, mu, H, reg)
                                   == push_trace(G, {(x, y): Fraction(1)}, mu, H)
                                   for x in V for y in V)
                        if bij and not same:
                            ok = False
                        if (tilde_diff_example is None and H == 3 and t == 1 and not bij
                                and all(F[(0, h)] != F[(1, h)] for h in range(H)) and not same
                                and p == [Fraction(1, 3)] * 3):
                            tilde_diff_example = dict(F)
                        if not ok:
                            fails["K4"] += 1
                # K3
                fi_inf = all(fi[t] for t in range(1, N + 1))
                inj_orb = all(
                    len({F[iterate(F, t, (x, h))] for x in V}) == len({iterate(F, t, (x, h)) for x in V})
                    for t in range(N) for h in range(H) if p[h] > 0)
                if fi_inf != inj_orb or fi[N] != all(fi[t] for t in range(1, 3 * N + 1)):
                    fails["K3"] += 1
                # K6
                w2 = returns_on_support(F, p, H)
                I = {(x, j): Fraction(1 if x == j else 0) for x in V for j in V}
                ret = [n for n in range(1, N + 13) if gamma(F, n, p, H) == I]
                if bij and not w2:
                    fails["K6"] += 1
                if w2 and (not fi_inf or not ret):
                    fails["K6"] += 1
                for n in ret:
                    if not all(fi_at(F, s, p, H) for s in range(0, n + 1)):
                        fails["K6"] += 1
                if fi[1] and not fi[2]:
                    x3 = True
            # X4 (bijective only, uniform prior)
            if bij:
                Finv = {w: z for z, w in F.items()}
                p = [Fraction(1, H)] * H
                mu = diag_mu(p)
                # kernel convention: (P M P^-1)(p, q) = M(phi p, phi q)
                for x in V:
                    out = {}
                    for i in V:
                        for k in V:
                            s = Fraction(0)
                            for h in range(H):
                                a, b = F[(i, h)], F[(k, h)]
                                if a[0] == x and b[0] == x and a[1] == b[1]:
                                    s += p[a[1]]
                            if s:
                                out[(i, k)] = s
                    G = gamma(Finv, 1, p, H)
                    if not (is_diag(out) and all(out.get((j, j), 0) == G[(x, j)] for j in V)):
                        fails["K1"] += 1
                if gamma(Finv, 1, p, H) != gamma(F, 1, p, H):
                    x4 = True
                d0 = [Fraction(1)] + [Fraction(0)] * (H - 1)
                if gamma(Finv, 1, d0, H) != gamma(F, 1, d0, H):
                    x4b = True
        counts[H] = members
    return fails, counts, x1, x3, x4, x4b, tilde_diff_example


def x2_check():
    """Non-diagonal mu_H on H = 2 breaks diagonal preservation for some bijective F."""
    H = 2
    S = states(H)
    mu = {(0, 0): Fraction(1, 2), (0, 1): Fraction(1, 2), (1, 0): Fraction(1, 2), (1, 1): Fraction(1, 2)}
    from itertools import permutations
    for img in permutations(S):
        F = dict(zip(S, img))
        for x in V:
            out = push_trace(lambda z: F[z], {(x, x): Fraction(1)}, mu, H)
            if not is_diag(out):
                return True
    return False


def sanity_models():
    ok = True
    flip = lambda v: 1 - v
    # M1: F(v,a) = (1-v, b), F(v,b) = (v,b); prior delta_a: Gamma_t = swap, no W4; FI_t all t
    M1 = {(v, 0): (flip(v), 1) for v in V} | {(v, 1): (v, 1) for v in V}
    d = [Fraction(1), Fraction(0)]
    sw = {(x, j): Fraction(1 if flip(x) == j else 0) for x in V for j in V}
    ok &= all(gamma(M1, t, d, 2) == sw for t in range(1, 13))
    ok &= all(fi_at(M1, t, [Fraction(1, 2)] * 2, 2) for t in range(1, 13)) and not bijective(M1, 2)
    # M2: F(v,a) = (v,b), F(v,b) = (0,c), F(v,c) = (v,c); prior delta_a: Gamma_1 = 1, not FI_2
    M2 = {(v, 0): (v, 1) for v in V} | {(v, 1): (0, 2) for v in V} | {(v, 2): (v, 2) for v in V}
    d3 = [Fraction(1), Fraction(0), Fraction(0)]
    I = {(x, j): Fraction(1 if x == j else 0) for x in V for j in V}
    ok &= gamma(M2, 1, d3, 3) == I and not fi_at(M2, 2, d3, 3)
    # M3: F(v,a) = (v,a), F(v,b) = (1-v,a); uniform: Gamma_t = J/2 for t >= 1
    M3 = {(v, 0): (v, 0) for v in V} | {(v, 1): (flip(v), 0) for v in V}
    u = [Fraction(1, 2)] * 2
    J2 = {(x, j): Fraction(1, 2) for x in V for j in V}
    ok &= all(gamma(M3, t, u, 2) == J2 for t in range(1, 13))
    ok &= all(fi_at(M3, t, u, 2) for t in range(1, 13))
    return ok


def main():
    fails, counts, x1, x3, x4, x4b, ex = run()
    x2 = x2_check()
    k7 = sanity_models()
    print("REV-MIN forward channel enumeration: |V| = 2, |H| in {1,2,3}, exact arithmetic")
    for H, n in counts.items():
        print(f"|H|={H} members={n}")
    for k, v in fails.items():
        print(f"{k}={'pass' if v == 0 else 'FAIL'} (failures {v})")
    print(f"K7={'pass' if k7 else 'FAIL'}")
    print(f"X1 support restriction needed in C2: {'pass' if x1 else 'FAIL'}")
    print(f"X2 non-diagonal mu_H breaks C1: {'pass' if x2 else 'FAIL'}")
    print(f"X3 FI_1 without FI_2 found: {'pass' if x3 else 'FAIL'}")
    print(f"X4 kernel permMatrix convention gives phi^-1 populations, differing from phi's: "
          f"{'pass' if x4 else 'FAIL'} (reported, not gated: replaced by X4b by owner decision, #1741 comment 7464460748)")
    print(f"X4b the same under the prior delta_0: {'pass' if x4b else 'FAIL'}")
    if ex is not None:
        print("Phi~ != Phi^F at t=1, uniform prior, fibrewise injective non-injective F on |H|=3:",
              sorted(ex.items()))
    good = (all(v == 0 for v in fails.values()) and k7 and x1 and x2 and x3 and x4b
            and ex is not None)
    print("VERDICT: every check holds on every enumerated member; controls green" if good
          else "VERDICT: a check or a control failed")
    return 0 if good else 1


if __name__ == "__main__":
    sys.exit(main())
