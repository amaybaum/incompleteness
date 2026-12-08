"""AX-WIN (#1049) exact controls: KW-EXACT, the residual split of W4, and c_P values.

KW-EXACT (plan section 5): W1 and W2 in exact integer/rational arithmetic on the rings
N = 4 (c = (1, 0, -1, 0), mu = -2) and N = 6 (c = cos(pi n / 3), mu = -1), y(t) over
[-3, 3]^N, y(t-1) over {0, +e_j, -e_j}, for the axis maps of F_{2/5}, RZ and TOS1. A
mutated mu (mu + 1/2) must fail on at least one configuration.

W4-EX (writer's addition): on [-6, 6]^3 axial triples, |r| <= C_F at chamber triples and
|r| <= C_F + 2 min-gap <= C_F + |Delta| at non-chamber triples, for F_{2/5}, TOS1, RZ, G13.

c_P (plan section 2): 2^{-1/2} max_{0 <= u <= sqrt 3} |cos(sqrt(k) u) - cos(u / sqrt 3)|,
floating point on a grid of M + 1 points; the grid error is at most
(sqrt(k) + 1/sqrt 3) sqrt 3 / (2 M sqrt 2) < 1.2e-5 for M = 10^5 and k <= 1.

Standard library only; deterministic. Run: python3 -I checks.py > checks_output.txt
"""
import math
from fractions import Fraction as Fr
from itertools import product

FAIL = []


def check(name, ok, detail=""):
    print(("PASS " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))
    if not ok:
        FAIL.append(name)


def f_F25(a, y, b):
    lo = min(a, b, y)
    hi = max(a, b, y)
    v = a + b + 4 * y + 2 * lo + 2 * hi  # 5 * sum w x_(r)
    return (2 * v + 5) // 10


def f_TOS1(a, y, b):
    return min(a, b, y) + max(a, b, y)


def f_RZ(a, y, b):
    return (a + b + 4 * y + 1) // 3


def f_G13(a, y, b):
    s = sorted((a, b, y, y, y, y))
    v = s[0] + 2 * s[1] + 2 * s[4] + s[5]
    return (2 * v + 3) // 6


# name: (axis map, kappa, C_F)
MAPS = {"F25": (f_F25, Fr(3, 5), Fr(2, 5)), "RZ": (f_RZ, Fr(1, 3), Fr(1, 3)),
        "TOS1": (f_TOS1, Fr(1), Fr(0)), "G13": (f_G13, Fr(1, 3), Fr(1, 3))}

print("== KW-EXACT: W1 and W2 on N = 4 and N = 6, exact ==")
# rings: (N, 2c as integers, scale s with c = c2 / s, mu)
RINGS = [(4, [1, 0, -1, 0], 1, Fr(-2)), (6, [2, 1, -1, -2, -1, 1], 2, Fr(-1))]
total_cfg = 0
for N, c2, s, mu in RINGS:
    # c is an eigenvector: c(n+1) + c(n-1) = (2 + mu) c(n)
    eig = all(Fr(c2[(n + 1) % N] + c2[(n - 1) % N]) == (2 + mu) * c2[n] for n in range(N))
    check(f"N={N}: c is an eigenvector of the ring Laplacian with mu = {mu}", eig)
    basis = [[0] * N]
    for j in range(N):
        for sg in (1, -1):
            e = [0] * N
            e[j] = sg
            basis.append(e)
    bdot = [sum(v * w for v, w in zip(e, c2)) for e in basis]
    w1_ok = True
    w1_mut_fail = 0
    w2_ok = {m: True for m in ("F25", "RZ", "TOS1")}
    w2_mut_fail = {m: 0 for m in ("F25", "RZ", "TOS1")}
    ncfg = 0
    for y in product(range(-3, 4), repeat=N):
        lap = [y[(n + 1) % N] + y[(n - 1) % N] - 2 * y[n] for n in range(N)]
        a = sum(v * w for v, w in zip(y, c2))  # s * <y, c>
        L = sum(v * w for v, w in zip(lap, c2))  # s * <lap y, c>
        if Fr(L) != mu * a:
            w1_ok = False
        if Fr(L) != (mu + Fr(1, 2)) * a:
            w1_mut_fail += 1
        for m in ("F25", "RZ", "TOS1"):
            f, kap, _ = MAPS[m]
            fv = [f(y[(n + 1) % N], y[n], y[(n - 1) % N]) for n in range(N)]
            r = [Fr(fv[n] - 2 * y[n]) - kap * lap[n] for n in range(N)]
            R = sum(rv * w for rv, w in zip(r, c2))  # s * <r, c>
            for e, ap in zip(basis, bdot):
                ynext = [fv[n] - e[n] for n in range(N)]
                lhs = sum(v * w for v, w in zip(ynext, c2))  # s * a(t+1)
                rhs = (2 + kap * mu) * a - ap + R
                if lhs != rhs:
                    w2_ok[m] = False
                if lhs != (2 + kap * (mu + Fr(1, 2))) * a - ap + R:
                    w2_mut_fail[m] += 1
                ncfg += 1
    total_cfg += ncfg
    check(f"KW-EXACT W1, N={N}: <lap y, c> = mu <y, c> on all {7 ** N} slices", w1_ok)
    check(f"KW-EXACT W1 mutated (mu + 1/2), N={N}: fails on at least one slice", w1_mut_fail > 0,
          f"{w1_mut_fail} failing slices")
    for m in ("F25", "RZ", "TOS1"):
        check(f"KW-EXACT W2 {m}, N={N}: projected recursion exact on {ncfg // 3} (y(t), y(t-1)) pairs",
              w2_ok[m])
        check(f"KW-EXACT W2 {m} mutated (mu + 1/2), N={N}: fails on at least one pair",
              w2_mut_fail[m] > 0, f"{w2_mut_fail[m]} failing pairs")
print(f"KW-EXACT configurations checked (map x y(t) x y(t-1)): {total_cfg}")

print("== W4-EX: residual bounds on [-6, 6]^3 axial triples, exact ==")
for m, (f, kap, cf) in MAPS.items():
    ok_ch = ok_k2 = ok_gap = True
    nch = nnc = 0
    worst = Fr(0)
    for a, y, b in product(range(-6, 7), repeat=3):
        r = Fr(f(a, y, b) - 2 * y) - kap * (a + b - 2 * y)
        if min(a, b) <= y <= max(a, b):
            nch += 1
            if abs(r) > cf:
                ok_ch = False
        else:
            nnc += 1
            g = min(abs(a - y), abs(b - y))
            if abs(r) > cf + 2 * g:
                ok_k2 = False
            if 2 * g > abs(a + b - 2 * y):
                ok_gap = False
            if g > 0:
                worst = max(worst, (abs(r) - cf) / g)
    check(f"W4-EX {m}: |r| <= C_F = {cf} on {nch} chamber triples", ok_ch)
    check(f"W4-EX {m}: |r| <= C_F + 2 min-gap on {nnc} non-chamber triples (K2)", ok_k2,
          f"max (|r| - C_F)/min-gap = {worst}")
    check(f"W4-EX {m}: 2 min-gap <= |Delta| on {nnc} non-chamber triples (nc_gap)", ok_gap)

print("== c_P(kappa), floating point grid, M = 10^5 ==")
M = 10 ** 5


def cP(k):
    best = 0.0
    for i in range(M + 1):
        u = math.sqrt(3) * i / M
        best = max(best, abs(math.cos(math.sqrt(k) * u) - math.cos(u / math.sqrt(3))))
    return best / math.sqrt(2)


for k in (Fr(0), Fr(1, 3), Fr(3, 5), Fr(1)):
    print(f"c_P({k}) = {cP(float(k)):.6f}")
check("c_P(1/3) = 0 on the grid up to rounding, < 1e-12 (W5, cP_zero)", cP(1 / 3) < 1e-12)
check("c_P > 0 at kappa in {0, 3/5, 1} (W5, cP_pos)", all(cP(k) > 1e-3 for k in (0.0, 0.6, 1.0)))
print("ALL CONTROLS GREEN" if not FAIL else "FAILED: " + ", ".join(FAIL))
