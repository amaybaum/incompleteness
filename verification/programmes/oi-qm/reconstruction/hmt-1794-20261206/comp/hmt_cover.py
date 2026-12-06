"""Unit HMT (#1794): medium-independent coverage of NC-C by the two kernel theorems.

For the selected rule on the ring, every target T and holder R (|T|, |R| <= 2, T up to
translation) and every time 1 <= s <= qL, classify (T, R, s) as
  saturated   B_s(R) together with T covers every site (theorem nc_c_saturated applies);
  balanced    R's pair at s, as an affine function of the medium coordinates on B_s(R) minus T
              with the target fixed, is onto (every target slice balanced: nc_c_balanced applies);
  exceptional neither.
Both theorems hold for every law of the medium, invariant or not, so NC-C holds for every medium
at every saturated or balanced (T, R, s). Also checks cone locality: R's pair at s does not depend
on initial coordinates outside B_s(R)."""
import itertools
import random
import sys

import hmtlib as h


def classify(L, q, maxT=2, maxR=2):
    cols = [h.unit(L, i, s) for i in range(L) for s in (0, 1)]
    Ms = [cols]
    for _ in range(q * L):
        Ms.append([h.step(v, L, q) for v in Ms[-1]])
    Ts = [set(c) for k in range(1, maxT + 1) for c in itertools.combinations(range(L), k) if 0 in c]
    n = nb = ns = 0
    exc, local_ok = [], True
    for T in Ts:
        rest = [i for i in range(L) if i not in T]
        for k in range(1, maxR + 1):
            for R in itertools.combinations(rest, k):
                cR = h.coords(R)
                for s in range(1, q * L + 1):
                    n += 1
                    C = h.ball(R, s, L)
                    outside = [c for c in range(2 * L) if c // 2 not in C]
                    local_ok &= all(Ms[s][c][r] == 0 for c in outside for r in cR)
                    if C | T == set(range(L)):
                        ns += 1
                        continue
                    rows = [h.proj(Ms[s][c], cR) for c in h.coords(sorted(C - T))]
                    if h.rank(rows, q) == 2 * len(R):
                        nb += 1
                        continue
                    exc.append((tuple(sorted(T)), R, s))
    return n, ns, nb, exc, local_ok


def random_subspace(L, q, k):
    rows = [[random.randrange(q) for _ in range(2 * L)] for _ in range(k)]
    return h.rref(rows, q)[0]


def media_search(L, q, exc, cover_sample, nrand):
    """Red - D_cone over media that need not be translation invariant: every coordinate-fixing
    subspace (the medium fixes a set of coordinates and leaves the others uniform) and random
    subspaces, at each exceptional (T, R, s); and random subspaces at a sample of saturated or
    balanced (T, R, s), where the kernel theorems require Red - D_cone <= 0."""
    out = []
    for T, R, s in exc:
        T = set(T)
        rest = [c for c in range(2 * L) if c // 2 not in T]
        best = None
        for mask in range(1 << len(rest)):
            K0 = [h.unit(L, c // 2, c % 2) for b, c in enumerate(rest) if mask >> b & 1]
            _, _, rd = h.red_quantities(K0, T, R, s, L, q)
            ex = rd - h.d_cone(K0, T, R, s, L, q)
            best = ex if best is None else max(best, ex)
        for _ in range(nrand):
            K0 = random_subspace(L, q, random.randrange(0, 2 * L + 1))
            _, _, rd = h.red_quantities(K0, T, R, s, L, q)
            best = max(best, rd - h.d_cone(K0, T, R, s, L, q))
        out.append((sorted(T), list(R), s, best))
    worst = None
    for T, R, s in cover_sample:
        for _ in range(nrand // 10 + 1):
            K0 = random_subspace(L, q, random.randrange(0, 2 * L + 1))
            _, _, rd = h.red_quantities(K0, set(T), R, s, L, q)
            ex = rd - h.d_cone(K0, T, R, s, L, q)
            worst = ex if worst is None else max(worst, ex)
    return out, worst


def covered_sample(L, q, n):
    Ts = [set(c) for k in (1, 2) for c in itertools.combinations(range(L), k) if 0 in c]
    allc = []
    for T in Ts:
        rest = [i for i in range(L) if i not in T]
        for k in (1, 2):
            for R in itertools.combinations(rest, k):
                for s in range(1, q * L + 1):
                    allc.append((tuple(sorted(T)), R, s))
    return random.sample(allc, n)


def main():
    Ls = [int(x) for x in sys.argv[1].split(",")] if len(sys.argv) > 1 else [2, 4, 6, 8, 10, 12, 14, 16]
    qs = [int(x) for x in sys.argv[2].split(",")] if len(sys.argv) > 2 else [3, 5, 7]
    for L in Ls:
        for q in qs:
            n, ns, nb, exc, loc = classify(L, q)
            print(f"(L={L}, q={q}) cases={n} saturated={ns} balanced={nb} exceptional={len(exc)} "
                  f"cone_locality={'pass' if loc else 'FAIL'}")
            for e in exc:
                print(f"  exceptional T={list(e[0])} R={list(e[1])} s={e[2]}")
    random.seed(20261206)
    for L, q in [(8, 3), (8, 5)]:
        _, _, _, exc, _ = classify(L, q)
        res, worst = media_search(L, q, exc, covered_sample(L, q, 300), 400)
        U = [h.unit(L, i, t) for i in range(L) for t in (0, 1)]
        for T, R, s in exc:
            IR, IRc, rd = h.red_quantities(U, set(T), R, s, L, q)
            print(f"uniform medium (L={L}, q={q}) exceptional T={list(T)} R={list(R)} s={s}: I(R; T) = {IR}, "
                  f"I(rest; T) = {IRc}, Red = {rd}, D_cone = {h.d_cone(U, T, R, s, L, q)}")
        for T, R, s, b in res:
            print(f"media (L={L}, q={q}) exceptional T={T} R={R} s={s}: max Red - D_cone over all "
                  f"coordinate-fixing media and 400 random subspaces = {b}")
        print(f"media (L={L}, q={q}) 300 sampled covered (T, R, s), random subspaces: "
              f"max Red - D_cone = {worst}")


if __name__ == "__main__":
    main()
