"""Unit HMT (#1794): NC-C for M-prod media at the exceptional configurations (numerical layer).

M-prod: i.i.d. site pairs with law nu on F_q^2; the target T is uniform. The state at s is a linear
bijection of (x_T, x_W), so with u = A x_T + B x_W the record of a region is
  I(region_s; T) = H(A x_T + B x_W) - H(B x_W),
each entropy computed by exact convolution of the product law over F_q^d (floating point).
D_cone = sum over the sites of B_s(R) minus T of (2 log q - H(nu)). Units: log q.
Controls: nu = point mass and nu = uniform reproduce the exact rank values of the coset laws
K0 = 0 and K0 = everything; covered configurations obey the kernel bound."""
import itertools
import sys

import numpy as np

import hmtlib as h

TOL = 1e-9


def ent(P, q):
    P = P[P > 0]
    return float(-(P * np.log(P)).sum() / np.log(q))


def law_of(vectors, weights_per_site, q, d):
    """Law on F_q^d of sum_j (p_j a_j + c_j b_j), (p_j, c_j) ~ nu_j independent;
    vectors[j] = (a_j, b_j)."""
    P = np.zeros((q,) * d)
    P[(0,) * d] = 1.0
    axes = tuple(range(d))
    for (a, b), nu in zip(vectors, weights_per_site):
        new = np.zeros_like(P)
        for p in range(q):
            for c in range(q):
                w = nu[p][c]
                if w == 0:
                    continue
                shift = tuple((p * x + c * y) % q for x, y in zip(a, b))
                new += w * np.roll(P, shift, axis=axes)
        P = new
    return P


def record(T, region, s, L, q, nu):
    cols = h.coords(sorted(region))
    d = len(cols)
    img = {}
    for i in range(L):
        a = h.proj(h.evolve(h.unit(L, i, 0), s, L, q), cols)
        b = h.proj(h.evolve(h.unit(L, i, 1), s, L, q), cols)
        img[i] = (a, b)
    W = [i for i in range(L) if i not in T]
    uni = [[1.0 / q ** 2] * q for _ in range(q)]
    PB = law_of([img[i] for i in W], [nu] * len(W), q, d)
    PAB = law_of([img[i] for i in sorted(T)] + [img[i] for i in W], [uni] * len(T) + [nu] * len(W), q, d)
    return ent(PAB, q) - ent(PB, q)


def red(T, R, s, L, q, nu):
    Rc = [i for i in range(L) if i not in R]
    return record(T, R, s, L, q, nu) + record(T, Rc, s, L, q, nu) - 2 * len(T)


def dcone(T, R, s, L, q, nu):
    C = h.ball(R, s, L) - set(T)
    Hnu = ent(np.array(nu, dtype=float), q)
    return len(C) * (2 - Hnu)


def site_laws(q, rng):
    laws = {"point": [[1.0 if (p, c) == (0, 0) else 0.0 for c in range(q)] for p in range(q)],
            "uniform": [[1.0 / q ** 2] * q for _ in range(q)]}
    for k in range(6):
        w = rng.random((q, q)) ** (1 + 3 * k)
        laws[f"random{k}"] = (w / w.sum()).tolist()
    w = np.zeros((q, q)); w[0, 0] = 0.9; w[1, 2] = 0.1
    laws["two-point"] = w.tolist()
    w = np.zeros((q, q)); w[0, :] = 1.0 / q
    laws["p=0"] = w.tolist()
    return laws


def main():
    L, q = (int(sys.argv[1]), int(sys.argv[2])) if len(sys.argv) > 2 else (8, 3)
    rng = np.random.default_rng(20261206)
    laws = site_laws(q, rng)
    import hmt_cover
    _, _, _, exc, _ = hmt_cover.classify(L, q)
    ok = True
    # controls: point mass and uniform site laws against exact rank values
    for T, R, s in exc + [((0,), (1,), 1), ((0, 1), (3,), 2)]:
        for name, K0 in (("point", []), ("uniform", [h.unit(L, i, t) for i in range(L) for t in (0, 1)])):
            num = red(set(T), R, s, L, q, laws[name])
            ex = h.red_quantities(K0, set(T), R, s, L, q)[2]
            good = abs(num - ex) < TOL
            ok &= good
            print(f"control nu={name} T={list(T)} R={list(R)} s={s}: numerical Red={num:.12f} exact={ex} "
                  f"{'pass' if good else 'FAIL'}")
    worst = None
    for T, R, s in exc:
        for name, nu in laws.items():
            rd, dc = red(set(T), R, s, L, q, nu), dcone(T, R, s, L, q, nu)
            print(f"(L={L}, q={q}) T={list(T)} R={list(R)} s={s} nu={name}: Red={rd:.12f} D_cone={dc:.12f} "
                  f"Red-D_cone={rd - dc:.3e}")
            worst = rd - dc if worst is None else max(worst, rd - dc)
    print(f"controls: {'all pass' if ok else 'FAILURES'}")
    print(f"max Red - D_cone at the exceptional configurations over {len(laws)} site laws: {worst:.3e} "
          f"(tolerance {TOL})")


if __name__ == "__main__":
    main()
