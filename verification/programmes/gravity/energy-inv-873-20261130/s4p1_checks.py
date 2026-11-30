#!/usr/bin/env python3
"""ENERGY-INV (#873), stage S4 part 1: exact checks supporting the paper derivations.

Standard library only; exact integer arithmetic (residues mod q, integers); no floating point.
Run: python3 -I s4p1_checks.py    (exit status 0 iff every check passes)

(1) D1-ORBITS: D1 characterizes the nontrivial T2 densities on a box window W as the finite
    orbits of the dual map F-hat = [[0, -1], [1, A]] on translation classes of nonzero character
    patterns, every member of which has a representative in W. This check enumerates those orbits
    directly (character side, sharing no code with E1) and compares the counts with E1's certified
    counts at S3: d = 1 (the D1 halves of C-POS-1 and C-NEG-1), and d = 2, 3 small windows.
(2) D5-CURRENT: the Z/qZ-valued current of E (CHECKPOINT-S4-PART1 §6),
    e_x(Fs) - e_x(s) = -sum_j [J_j(x) - J_j(x - e_j)],
    J_j(x) = -alpha [K_j(Av, v)(x) + K_j(v, u)(x)], K_j(f, g)(x) = f_x g_(x+e_j) - g_x f_(x+e_j),
    checked mod q on random states, and over Z for integer states with integer alpha.
"""
import itertools
import random
import sys

SEED0 = 20261130
RESULTS = []


def report(name, ok, detail):
    RESULTS.append((name, ok))
    print(f"[{'PASS' if ok else 'FAIL'}] {name}: {detail}", flush=True)


# ---------------------------------------------------------------------------------------------
# (1) Finite orbits of F-hat on translation classes of dual patterns fitting in a box window
# ---------------------------------------------------------------------------------------------

def fhat(kappa, q, alpha, d):
    """kappa: dict position -> (a, b) residues mod q (nonzero entries only).
    F-hat(a, b) = (-b, a + A b), A = alpha * sum_j (T_j + T_j^-1) (symmetric convolution)."""
    a = {p: v[0] for p, v in kappa.items() if v[0]}
    b = {p: v[1] for p, v in kappa.items() if v[1]}
    na = {p: (-v) % q for p, v in b.items()}
    nb = dict(a)
    for p, v in b.items():
        for j in range(d):
            for e in (1, -1):
                pp = tuple(p[i] + (e if i == j else 0) for i in range(d))
                nb[pp] = (nb.get(pp, 0) + alpha * v) % q
    out = {}
    for p in set(na) | set(nb):
        x, y = na.get(p, 0) % q, nb.get(p, 0) % q
        if x or y:
            out[p] = (x, y)
    return out


def normalize(kappa, d):
    mins = [min(p[i] for p in kappa) for i in range(d)]
    return frozenset((tuple(p[i] - mins[i] for i in range(d)), v) for p, v in kappa.items())


def fits(cls, dims):
    return all(all(p[i] < dims[i] for i in range(len(dims))) for p, _ in cls)


def count_orbits(q, alpha, dims):
    d = len(dims)
    cells = list(itertools.product(*[range(w) for w in dims]))
    vals = [(x, y) for x in range(q) for y in range(q)]
    classes = set()
    for assign in itertools.product(range(len(vals)), repeat=len(cells)):
        kappa = {c: vals[i] for c, i in zip(cells, assign) if i != 0}
        if kappa:
            classes.add(normalize(kappa, d))
    seen = set()
    orbits = 0
    for c0 in classes:
        if c0 in seen:
            continue
        orbit = [c0]
        cur = c0
        finite = True
        while True:
            nxt = normalize(fhat(dict(cur), q, alpha, d), d)
            if not fits(nxt, dims):
                finite = False
                break
            if nxt == c0:
                break
            orbit.append(nxt)
            cur = nxt
        seen.update(orbit)
        if finite:
            orbits += 1
    return orbits, len(classes)


def check_orbits():
    ok = True
    # E1 certified nontrivial counts from CHECKPOINT-S3 (d = 1) and the D2 expectation (d >= 2: 0)
    cases = [((1,), 2, 1, 0), ((2,), 2, 1, 2), ((3,), 2, 1, 4), ((2,), 3, 1, 4), ((2,), 3, 2, 2),
             ((2, 1), 2, 1, 0), ((2, 2), 2, 1, 0), ((2, 1), 3, 1, 0), ((2, 1), 3, 2, 0),
             ((2, 1, 1), 2, 1, 0), ((2, 1, 1), 5, 1, 0), ((2, 1, 1), 5, 2, 0)]
    for dims, q, alpha, expected in cases:
        n, ncls = count_orbits(q, alpha, dims)
        good = n == expected
        ok &= good
        report(f"D1-ORBITS d={len(dims)} W={dims} q={q} alpha={alpha}", good,
               f"finite orbits fitting W = {n} (expected {expected}); nonzero classes with a representative "
               f"in W = {ncls}")
    return ok


# ---------------------------------------------------------------------------------------------
# (2) The local current of E
# ---------------------------------------------------------------------------------------------

def torus(d, L):
    sites = list(itertools.product(range(L), repeat=d))
    index = {s: i for i, s in enumerate(sites)}

    def sh(i, j, e):
        s = list(sites[i])
        s[j] = (s[j] + e) % L
        return index[tuple(s)]
    plus = [[sh(i, j, 1) for j in range(d)] for i in range(len(sites))]
    minus = [[sh(i, j, -1) for j in range(d)] for i in range(len(sites))]
    return len(sites), plus, minus


def check_current():
    rng = random.Random(SEED0 + 2000)
    ok = True
    n_mod = 0
    n_int = 0
    for d, L in [(1, 5), (1, 7), (2, 4), (2, 5), (3, 3), (3, 4)]:
        N, plus, minus = torus(d, L)
        for q, alpha, modular in [(2, 1, True), (3, 1, True), (5, 2, True), (7, 3, True), (None, 1, False),
                                  (None, 2, False)]:
            def A(f):
                return [alpha * sum(f[plus[i][j]] + f[minus[i][j]] for j in range(d)) for i in range(N)]

            def red(x):
                return x % q if modular else x
            for _ in range(10):
                if modular:
                    u = [rng.randrange(q) for _ in range(N)]
                    v = [rng.randrange(q) for _ in range(N)]
                else:
                    u = [rng.randint(-9, 9) for _ in range(N)]
                    v = [rng.randint(-9, 9) for _ in range(N)]
                Av = A(v)
                u2, v2 = v, [red(Av[i] - u[i]) for i in range(N)]
                Av2 = A(v2)
                e1 = [red(u[i] * u[i] + v[i] * v[i] - u[i] * Av[i]) for i in range(N)]
                e2 = [red(u2[i] * u2[i] + v2[i] * v2[i] - u2[i] * Av2[i]) for i in range(N)]

                def K(f, g, i, j):
                    return f[i] * g[plus[i][j]] - g[i] * f[plus[i][j]]

                def J(i, j):
                    return -alpha * (K(Av, v, i, j) + K(v, u, i, j))
                for i in range(N):
                    div = sum(J(i, j) - J(minus[i][j], j) for j in range(d))
                    if red(e2[i] - e1[i] + div) != 0:
                        ok = False
                if modular:
                    n_mod += 1
                else:
                    n_int += 1
    report("D5-CURRENT (E)", ok, f"identity e'_x - e_x = -div J at every site: {n_mod} random states mod q "
                                 f"(q, alpha) in (2,1),(3,1),(5,2),(7,3) and {n_int} integer states over Z "
                                 f"(alpha = 1, 2); d = 1, 2, 3; seed {SEED0 + 2000}")
    return ok


def main():
    print(f"ENERGY-INV S4 part 1 checks; base seed {SEED0}")
    check_orbits()
    check_current()
    nfail = sum(1 for _, ok in RESULTS if not ok)
    print(f"SUMMARY: {len(RESULTS) - nfail} pass, {nfail} fail")
    sys.exit(1 if nfail else 0)


if __name__ == "__main__":
    main()
