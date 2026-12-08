"""JET-T (#1049) exact control checks.

Standard library only; exact rational arithmetic (fractions.Fraction); seeded.
Neighbour slots are ordered (+e1, +e2, +e3, -e1, -e2, -e3); a rule is given in
deviation form F(d), d in Z^6 the neighbour differences, so that
y_i(t+1) = 2 y_i(t) + F(d) - y_i(t-1).
Run: python3 -I checks.py > checks_output.txt
"""
from fractions import Fraction as Fr
import itertools
import random

random.seed(20261206)
FAIL = []


def check(name, ok, detail=""):
    print(("PASS " if ok else "FAIL ") + name + ((" : " + detail) if detail else ""))
    if not ok:
        FAIL.append(name)


def nint(q):
    """Nearest integer of a Fraction, ties upward (used only off ties or as instance rounding)."""
    q = Fr(q)
    return (2 * q.numerator + q.denominator) // (2 * q.denominator)


# ---------------------------------------------------------------- rules
def RZ(d):
    return (sum(d) + 1) // 3


def TOS(j):
    def f(d):
        s = sorted(d)
        return s[j - 1] + s[6 - j]
    return f


def F25(d):
    n = sum(d) + 2 * min(d) + 2 * max(d)
    # nint(n/5); n/5 is never a half-integer since 5 is odd
    return (2 * n + 5) // 10


def TWOMAX(d):  # satisfies (i) and (ii) only; used for the Lipschitz constant
    return 2 * max(d)


def NONMON(d):  # covariant, not monotone: control for the Lipschitz checker
    return 4 * d[0] - 2 * d[1]


# O_h generators acting on slots
GENS = [(1, 0, 2, 4, 3, 5), (1, 2, 0, 4, 5, 3), (3, 1, 2, 0, 4, 5)]


def perm(d, p):
    return tuple(d[p[k]] for k in range(6))


def class_T_box(F, R):
    bad = []
    for d in itertools.product(range(-R, R + 1), repeat=6):
        v = F(d)
        for c in (-1, 1):
            if F(tuple(x + c for x in d)) != v + 2 * c:
                bad.append(("cov", d)); break
        for m in range(6):
            dd = list(d); dd[m] += 1
            if F(tuple(dd)) < v:
                bad.append(("mono", d)); break
        if F(tuple(-x for x in d)) != -v:
            bad.append(("odd", d))
        for p in GENS:
            if F(perm(d, p)) != v:
                bad.append(("sym", d)); break
        if len(bad) > 3:
            break
    return bad


print("== C1: membership in class T on the box [-3,3]^6 (exhaustive, 117649 points)")
for name, F in [("RZ", RZ), ("TOS1", TOS(1)), ("TOS2", TOS(2)), ("TOS3", TOS(3)), ("F25", F25)]:
    b = class_T_box(F, 3)
    check("C1 " + name + " satisfies (i)-(iv) on box", not b, str(b[:2]))
b = class_T_box(TWOMAX, 3)
check("C1 control: 2max fails (iii) on box", any(k == "odd" for k, _ in b), str(b[:1]))
check("C1 F25 has no rounding ties ((2n+5) odd for every integer n)", all((2 * n + 5) % 2 == 1 for n in range(-200, 201)))

print("== C2: normalized defect Psi_n(a,b) at mu = l^2, lambda = l^3 (A = l^4), exact")


def Psi(F, a, b, lam, mu):
    d = tuple(nint(lam * a[j] + mu * b[j]) for j in range(3)) + tuple(nint(-lam * a[j] + mu * b[j]) for j in range(3))
    return (Fr(F(d)) - Fr(2, 3) * mu * sum(b)) / mu


def kord(a):  # axes ordered by decreasing |a_j|
    return sorted(range(3), key=lambda j: -abs(a[j]))


def lim_TOS(j):
    def g(a, b):
        return 2 * b[kord(a)[j - 1]] - Fr(2, 3) * sum(b)
    return g


def lim_F25(a, b):
    return Fr(4, 5) * b[kord(a)[0]] - Fr(4, 15) * sum(b)


def lim_RZ(a, b):
    return Fr(0)


pts = [((Fr(1), Fr(3, 10), Fr(2, 10)), (Fr(1), Fr(0), Fr(0))),
       ((Fr(-2, 5), Fr(7, 10), Fr(1, 10)), (Fr(1, 4), Fr(-1, 3), Fr(1, 5))),
       ((Fr(1, 3), Fr(-1, 7), Fr(1, 2)), (Fr(-1, 4), Fr(1, 8), Fr(1, 6)))]
for name, F, L in [("RZ", RZ, lim_RZ), ("TOS1", TOS(1), lim_TOS(1)), ("TOS2", TOS(2), lim_TOS(2)),
                   ("TOS3", TOS(3), lim_TOS(3)), ("F25", F25, lim_F25)]:
    for (a, b) in pts:
        errs = []
        for k in range(3, 9):
            l = 2 ** k
            mu, lam = l * l, l ** 3
            errs.append(abs(Psi(F, a, b, lam, mu) - L(a, b)) * mu)
        check("C2 %s at a=%s b=%s: mu*|Psi_n - limit| <= 3 for l=8..256" % (name, [str(x) for x in a], [str(x) for x in b]),
              max(errs) <= 3, "limit=%s, max mu*err=%s" % (L(a, b), max(errs)))
a, b = pts[0]
check("C2 F25 response at a=(1,0.3,0.2), b=e1 is 6/5 (limit Psi = 8/15)", lim_F25(a, b) == Fr(8, 15) and lim_F25(a, b) + Fr(2, 3) == Fr(6, 5))
# sup form: at a = 0 (curvature-only configuration) F25 is not asymptotically linear
vals = [Fr(F25(tuple(nint(m * x) for x in (1, 0, 0, 1, 0, 0)))) / m for m in (10 ** 3, 10 ** 4, 10 ** 5)]
check("C2 F25 not AL: F25(mu(e1+e4))/mu -> 4/5 against 2/3", all(abs(v - Fr(4, 5)) <= Fr(1, 10 ** 3) for v in vals), str([str(v) for v in vals]))

print("== C3: probing map H -> (H r, diag H / 2), r = (1,1,1)")


def det(M):
    M = [row[:] for row in M]; n = len(M); D = Fr(1)
    for i in range(n):
        p = next((r for r in range(i, n) if M[r][i] != 0), None)
        if p is None:
            return Fr(0)
        if p != i:
            M[i], M[p] = M[p], M[i]; D = -D
        D *= M[i][i]
        for r in range(i + 1, n):
            f = M[r][i] / M[i][i]
            M[r] = [M[r][c] - f * M[i][c] for c in range(n)]
    return D


# parameters (H11,H22,H33,H12,H13,H23); outputs (Hr)_1..3, H11/2, H22/2, H33/2
cols = []
for k in range(6):
    p = [0] * 6; p[k] = 1
    H11, H22, H33, H12, H13, H23 = p
    Hr = (H11 + H12 + H13, H12 + H22 + H23, H13 + H23 + H33)
    cols.append([Fr(x) for x in Hr] + [Fr(H11, 2), Fr(H22, 2), Fr(H33, 2)])
M = [[cols[c][r] for c in range(6)] for r in range(6)]
dM = det(M)
check("C3 probing map invertible", dM != 0, "det = %s" % dM)
ok = True
for _ in range(200):
    H = [[0] * 3 for _ in range(3)]
    for i in range(3):
        for j in range(i, 3):
            H[i][j] = H[j][i] = random.randint(-9, 9)
    q = lambda x: Fr(sum(x[i] * H[i][j] * x[j] for i in range(3) for j in range(3)), 2)
    r = (1, 1, 1)
    for j in range(3):
        e = [0, 0, 0]; e[j] = 1
        dp = q(tuple(r[i] + e[i] for i in range(3))) - q(r)
        dm = q(tuple(r[i] - e[i] for i in range(3))) - q(r)
        Hrj = sum(H[j][i] for i in range(3))
        ok &= (dp == Hrj + Fr(H[j][j], 2)) and (dm == -Hrj + Fr(H[j][j], 2))
check("C3 quadratic-profile neighbour differences = +-(Hr)_j + H_jj/2 (200 random H)", ok)

print("== C4: direction-dependent members with isotropic plane-wave response")


def cprime(n2):
    """c'_j for squared direction cosines n2 (sum 1)."""
    p4 = sum(x * x for x in n2); p6 = sum(x ** 3 for x in n2)
    g = -p6 * (1 - 3 * p4) - (3 * p6 - p4) * p4
    return [(1 - 3 * p4) * x * x + (3 * p6 - p4) * x + g for x in n2]


ok1 = ok2 = True
for _ in range(300):
    w = [Fr(random.randint(1, 50)) for _ in range(3)]
    n2 = [x / sum(w) for x in w]
    c = cprime(n2)
    ok1 &= sum(c) == 0
    ok2 &= sum(c[j] * n2[j] for j in range(3)) == 0
check("C4 sum_j c'_j = 0 (300 rational directions)", ok1)
check("C4 sum_j c'_j n_j^2 = 0 (300 rational directions)", ok2)
cex = cprime([Fr(1, 2), Fr(1, 3), Fr(1, 6)])
check("C4 c' nonzero at n^2 = (1/2,1/3,1/6)", cex == [Fr(-1, 648), Fr(1, 324), Fr(-1, 648)], str([str(x) for x in cex]))


def G1(d):
    """Homogeneous degree-1 term of the C-PW member (real; evaluated exactly for rational d)."""
    a = [Fr(d[j] - d[j + 3], 2) for j in range(3)]
    s = [Fr(d[j] + d[j + 3], 2) for j in range(3)]
    sb = sum(s) / 3
    A2 = sum(x * x for x in a)
    S2 = sum((x - sb) ** 2 for x in s)
    if A2 == 0:
        return Fr(0)
    c = cprime([x * x / A2 for x in a])
    return sum(c[j] * (s[j] - sb) for j in range(3)) * A2 / (A2 + S2)


def G2(d):
    """Homogeneous degree-1 term vanishing to second order transverse to V_- (J holds, AL fails)."""
    a = [Fr(d[j] - d[j + 3], 2) for j in range(3)]
    s = [Fr(d[j] + d[j + 3], 2) for j in range(3)]
    sb = sum(s) / 3
    A2 = sum(x * x for x in a)
    S2 = sum((x - sb) ** 2 for x in s)
    if A2 + S2 == 0:
        return Fr(0)
    c = [x * x - A2 / 3 for x in a]
    return sum(c[j] * (s[j] - sb) for j in range(3)) * S2 / (A2 + S2) ** 2


def resp(G, a, b, lam, mu):
    d = [lam * a[j] + mu * b[j] for j in range(3)] + [-lam * a[j] + mu * b[j] for j in range(3)]
    return G(d) / mu


# plane wave: b proportional to n^2 -> G1 response exactly zero
okpw = True
for _ in range(100):
    n = [Fr(random.randint(-9, 9)) for _ in range(3)]
    if all(x == 0 for x in n):
        continue
    sgp = Fr(random.randint(-5, 5), 7)
    b = [sgp * x * x for x in n]
    okpw &= resp(G1, n, b, Fr(10 ** 6), Fr(1)) == 0
check("C4 G1 response vanishes exactly on plane-wave configurations (b ~ n^2)", okpw)
# C-PW superposition: n1=(1,2,2)/3, n2=(2,3,6)/7, phases with rational sin/cos
n1 = [Fr(1, 3), Fr(2, 3), Fr(2, 3)]; n2 = [Fr(2, 7), Fr(3, 7), Fr(6, 7)]
s1, c1, s2, c2 = Fr(3, 5), Fr(4, 5), Fr(5, 13), Fr(12, 13)
e1, e2 = Fr(1, 2), Fr(1, 3)
agr = [-(e1 * s1 * n1[j] + e2 * s2 * n2[j]) for j in range(3)]
bgr = [-(e1 * c1 * n1[j] ** 2 + e2 * c2 * n2[j] ** 2) / 2 for j in range(3)]
A2 = sum(x * x for x in agr)
cc = cprime([x * x / A2 for x in agr])
lim = sum(cc[j] * (bgr[j] - sum(bgr) / 3) for j in range(3))
r6 = resp(G1, agr, bgr, Fr(10 ** 6), Fr(1))
check("C4 C-PW superposition point: G1 limit response nonzero", lim != 0, "limit = %s" % lim)
check("C4 C-PW point: G1 response at lambda/mu = 1e6 within 1e-9 of limit", abs(r6 - lim) < Fr(1, 10 ** 9))
lim_t = [lim_TOS(1)(agr, bgr), lim_F25(agr, bgr)]
check("C4 C-PW point: TOS1 and F25 limits nonzero", all(x != 0 for x in lim_t), str([str(x) for x in lim_t]))
# G2: J holds (response -> 0 like (mu/lambda)^2), not AL (order-|d| value off V_-)
a, b = [Fr(1), Fr(3, 10), Fr(2, 10)], [Fr(1), Fr(0), Fr(0)]
rs = [abs(resp(G2, a, b, Fr(10 ** k), Fr(1))) for k in (2, 3, 4)]
check("C4 G2 response at (lambda a, mu b) decays like (mu/lambda)^2", rs[0] > 0 and rs[1] * 90 < rs[0] and rs[2] * 90 < rs[1], str([float(x) for x in rs]))
dd = [Fr(x) for x in (3, 1, 0, -1, 2, 5)]  # a = (2,-1/2,-5/2), s - mean(s) != 0
vals = [G2([t * x for x in dd]) / t for t in (1, 10, 100)]
check("C4 G2 is homogeneous of degree 1 and nonzero off V_- (not AL)", vals[0] != 0 and vals[0] == vals[1] == vals[2], str(vals[0]))

print("== C5: weak-defect identity (Lemma W), exact, 3D torus side 3, T = 9")
Ls, T = 3, 9
sites = list(itertools.product(range(Ls), repeat=3))


def nbrs(i):
    out = []
    for j in range(3):
        for s in (1, -1):
            k = list(i); k[j] = (k[j] + s) % Ls; out.append(tuple(k))
    return out


def Lop(f):
    return {i: sum(f[k] for k in nbrs(i)) / Fr(3) for i in sites}


okw = True
for trial in range(5):
    e = [{i: Fr(0) for i in sites}, {i: Fr(0) for i in sites}] + [{i: Fr(random.randint(-20, 20)) for i in sites} for _ in range(T - 1)]
    chi = [{i: Fr(0) for i in sites} for _ in range(T + 1)]
    for t in range(2, T - 1):
        chi[t] = {i: Fr(random.randint(-9, 9), random.randint(1, 9)) for i in sites}
    lhs = Fr(0)
    for t in range(1, T):
        Le = Lop(e[t])
        lhs += sum(chi[t][i] * (e[t + 1][i] - Le[i] + e[t - 1][i]) for i in sites)
    rhs = Fr(0)
    for t in range(0, T + 1):
        Lc = Lop(chi[t])
        prev = chi[t - 1] if t >= 1 else {i: Fr(0) for i in sites}
        nxt = chi[t + 1] if t + 1 <= T else {i: Fr(0) for i in sites}
        rhs += sum((prev[i] + nxt[i] - Lc[i]) * e[t][i] for i in sites)
    okw &= lhs == rhs
check("C5 sum_t <chi_t, D_t> = sum_t <chi_{t-1}+chi_{t+1}-L chi_t, e_t> (5 random trajectories)", okw)

print("== C6: oscillation-Lipschitz bound |3(F x - F y) - sum(x-y)| <= 5 osc(x-y)")


def lipviol(F, trials, R):
    worst = Fr(0); viol = 0
    for _ in range(trials):
        x = tuple(random.randint(-R, R) for _ in range(6))
        y = tuple(random.randint(-R, R) for _ in range(6))
        dl = [x[k] - y[k] for k in range(6)]
        osc = max(dl) - min(dl)
        lhs = abs(3 * (F(x) - F(y)) - sum(dl))
        if lhs > 5 * osc:
            viol += 1
        if osc:
            worst = max(worst, Fr(lhs, osc))
    return viol, worst


for name, F in [("RZ", RZ), ("TOS1", TOS(1)), ("TOS2", TOS(2)), ("TOS3", TOS(3)), ("F25", F25), ("2max", TWOMAX)]:
    v, w = lipviol(F, 20000, 12)
    check("C6 %s: no violation in 20000 random pairs" % name, v == 0, "max ratio %s" % w)
x = (1, 0, 0, 0, 0, 0); y = (0,) * 6
check("C6 constant 5 attained by 2max at x = e_0, y = 0", abs(3 * (TWOMAX(x) - TWOMAX(y)) - 1) == 5)
v, w = lipviol(NONMON, 2000, 12)
check("C6 control: covariant non-monotone rule violates the bound", v > 0, "violations %d" % v)

print("== C7: symbol bound |e^{ik_j} - c|^2 <= 6 (1 - c^2), c = (cos k1 + cos k2 + cos k3)/3, on a rational grid")
grid = [Fr(k, 20) for k in range(-20, 21)]
okg = True
for xx in grid:
    for yy in grid:
        for zz in grid:
            c = (xx + yy + zz) / 3
            okg &= (1 - 2 * c * xx + c * c) <= 6 * (1 - c * c)
check("C7 polynomial inequality on 41^3 grid points (x = cos k_j)", okg)

print("== summary")
print("ALL CONTROLS GREEN" if not FAIL else "FAILED: " + ", ".join(FAIL))
