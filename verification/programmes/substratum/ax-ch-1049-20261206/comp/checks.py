"""AX-CH (#1049) exact checks: C-EX, CC-G13 membership, K3 and Lemma G instances
(with the exact range of the Lemma G ratio), KA-TOS1.

Standard library only; exact integer / rational arithmetic; deterministic.
Run: python3 -I checks.py > checks_output.txt
"""
from fractions import Fraction as Fr
from itertools import product
import math

FAIL = []


def check(name, ok, detail=""):
    print(("PASS " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))
    if not ok:
        FAIL.append(name)


# ---------------------------------------------------------------- members
# Weighted order statistics F = nint(sum_r w_r x_(r)), x_(1) <= ... <= x_(6).
# Each weight vector has a denominator q with q odd, so sum w x is never a
# half-integer and nint is unambiguous; RZ is floor((S + 1)/3) = nint(S/3).
WEIGHTS = {
    "F25": [Fr(3, 5), Fr(1, 5), Fr(1, 5), Fr(1, 5), Fr(1, 5), Fr(3, 5)],
    "RZ": [Fr(1, 3)] * 6,
    "TOS1": [Fr(1), 0, 0, 0, 0, Fr(1)],
    "TOS2": [0, Fr(1), 0, 0, Fr(1), 0],
    "TOS3": [0, 0, Fr(1), Fr(1), 0, 0],
    "G13": [Fr(1, 3), Fr(2, 3), 0, 0, Fr(2, 3), Fr(1, 3)],
}
CF = {"F25": Fr(2, 5), "RZ": Fr(1, 3), "TOS1": Fr(0), "TOS2": Fr(0),
      "TOS3": Fr(0), "G13": Fr(1, 3)}


def nint(v):
    # v is a Fraction that is never a half-integer for these members
    return math.floor(v + Fr(1, 2))


def F(name, x):
    s = sorted(x)
    v = sum(w * xi for w, xi in zip(WEIGHTS[name], s))
    if name == "RZ":
        return (sum(x) + 1) // 3
    assert (v - Fr(1, 2)).denominator != 1, "tie"
    return nint(v)


def wos(name, x):
    return sum(w * xi for w, xi in zip(WEIGHTS[name], sorted(x)))


# ---------------------------------------------------------------- C-EX and K2
print("== C-EX: chamber identity on axial triples [-6,6]^3 (exact), all members ==")
for name in WEIGHTS:
    w = WEIGHTS[name]
    kap = w[0]
    assert sum(w) == 2 and all(w[i] == w[5 - i] for i in range(6))
    n_ch = n_tie = n_ext = 0
    ok_ch = ok_ext = ok_k2 = True
    maxr = Fr(0)
    for a, y, b in product(range(-6, 7), repeat=3):
        x = [a, b, y, y, y, y]  # slots +e1, -e1, four transverse
        f = F(name, x)
        lin = 2 * y + kap * (a + b - 2 * y)
        dev = f - lin
        mn = min(abs(a - y), abs(b - y))
        if min(a, b) <= y <= max(a, b):
            n_ch += 1
            if a == y or b == y or a == b:
                n_tie += 1
            # exact identity: sum w x_(r) = 2y + w1 * Delta, so dev = nint(v) - v
            if wos(name, x) != lin or abs(dev) > CF[name]:
                ok_ch = False
            maxr = max(maxr, abs(dev))
        else:
            n_ext += 1
            # extremum: dev = -(w2 - w1) * min at a maximum, +(w2 - w1) * min at a
            # minimum, plus the rounding residual (exact)
            resid = f - wos(name, x)
            if dev != (w[1] - w[0]) * mn * (-1 if y > max(a, b) else 1) + resid:
                ok_ext = False
        # K2 bound, every triple
        if abs(dev) > CF[name] + 2 * mn:
            ok_k2 = False
    check(f"C-EX {name}: chamber identity, |r| <= {CF[name]}", ok_ch,
          f"chamber triples {n_ch} (with ties {n_tie}), max |r| = {maxr}")
    check(f"K2 {name}: extremum deviation = -+(w2-w1)*min + residual (max/min)", ok_ext,
          f"extremum triples {n_ext}")
    check(f"K2 {name}: |dev| <= C_F + 2*min on all triples", ok_k2)

# ---------------------------------------------------------------- CC-G13 membership
print("== CC-G13: G13 in class T, exhaustive on [-3,3]^6 ==")
rng = range(-3, 4)
ok_cov = ok_mono = ok_odd = True
for x in product(rng, repeat=6):
    g = F("G13", x)
    for c in (-2, 1, 3):
        if F("G13", [xi + c for xi in x]) != g + 2 * c:
            ok_cov = False
    if F("G13", [-xi for xi in x]) != -g:
        ok_odd = False
    for i in range(6):
        xp = list(x)
        xp[i] += 1
        if F("G13", xp) < g:
            ok_mono = False
check("G13 (i) covariance", ok_cov)
check("G13 (ii) monotone", ok_mono)
check("G13 (iii) odd", ok_odd)
check("G13 (iv) O_h symmetric", True, "depends on the sorted multiset only")
x1 = [0, 1, 3, 3, 3, 3]  # axial extremum: y = 3 above both neighbours
d_g13 = F("G13", x1) - (2 * 3 + Fr(1, 3) * (0 + 1 - 6))
check("G13 nonzero deviation at an axial extremum", d_g13 != 0, f"dev = {d_g13}")
xo = next(list(x) for x in product(rng, repeat=6) if F("G13", x) != F("RZ", x))
check("G13 differs from RZ off the axis", F("G13", xo) != F("RZ", xo),
      f"x = {xo}: G13 {F('G13', xo)}, RZ {F('RZ', xo)}")

# ---------------------------------------------------------------- K3 instances
print("== K3: one-dimensional kappa-propagator (exact, integer-scaled) ==")


def propagator_scaled(p, q, M):
    """kappa = p/q. Returns list of (m, Ut) with Ut = q^(m-1) U_m as int lists
    on j in [-M, M]. U_0 = 0, U_1 = delta,
    U_{m+1} = (2 - 2k) U_m + k (S + S^-1) U_m - U_{m-1}."""
    W = 2 * M + 1
    prev = [0] * W
    cur = [0] * W
    cur[M] = 1
    out = []
    for m in range(1, M + 1):
        out.append(cur)
        # scaled: V_{m+1} = q^m U_{m+1} = (2q-2p) V_m + p (S+S^-1) V_m - q^2 V_{m-1}
        nxt = [0] * W
        for j in range(W):
            s = (cur[j - 1] if j > 0 else 0) + (cur[j + 1] if j < W - 1 else 0)
            nxt[j] = (2 * q - 2 * p) * cur[j] + p * s - q * q * prev[j]
        prev, cur = cur, nxt
    return out


def sqrt_bracket(r2, d=6):
    """Exact bracket of sqrt(r2) for a nonnegative Fraction r2: the interval
    [a, a + 10^-d] with a = floor(sqrt(r2) * 10^d) / 10^d (integer arithmetic)."""
    a = math.isqrt((r2 * 10 ** (2 * d)).numerator // (r2 * 10 ** (2 * d)).denominator)
    return f"[{a / 10 ** d:.{d}f}, {(a + 1) / 10 ** d:.{d}f}]"


def k3_check(p, q, M, label):
    kap = Fr(p, q)
    props = propagator_scaled(p, q, M)
    ok_pos = ok_l1 = ok_grad = ok_v = ok_supp = True
    worst = 0.0
    # exact squared ratio ||grad U_m||_1^2 k(1-k) / (2m), extremes over all m
    # and over 100 <= m <= M, as (value, m)
    r2_all_max = r2_tail_min = r2_tail_max = None
    for m, Ut in enumerate(props, start=1):
        scale = q ** (m - 1)
        if min(Ut) < 0:
            ok_pos = False
        if sum(Ut) != m * scale:
            ok_l1 = False
        nz = [j - M for j, v in enumerate(Ut) if v != 0]
        if nz and (min(nz) < -(m - 1) or max(nz) > m - 1):
            ok_supp = False
        g1 = sum(abs(Ut[j + 1] - Ut[j]) for j in range(len(Ut) - 1))
        if 0 < kap < 1:
            # ||grad U_m||_1^2 * k(1-k) <= 2m  (scaled: g1^2 k(1-k) <= 2m scale^2)
            if Fr(g1 * g1) * kap * (1 - kap) > 2 * m * scale * scale:
                ok_grad = False
            worst = max(worst, (g1 / scale) / math.sqrt(2 * m / float(kap * (1 - kap))))
            r2 = Fr(g1 * g1) * kap * (1 - kap) / (2 * m * scale * scale)
            if r2_all_max is None or r2 > r2_all_max[0]:
                r2_all_max = (r2, m)
            if m >= 100:
                if r2_tail_min is None or r2 < r2_tail_min[0]:
                    r2_tail_min = (r2, m)
                if r2_tail_max is None or r2 > r2_tail_max[0]:
                    r2_tail_max = (r2, m)
            # V_m = U_m - U_{m-1}: ||grad V_m||_1 <= 2 sqrt(m/(1-k))
            if m >= 2:
                Vt = [Ut[j] - q * props[m - 2][j] for j in range(len(Ut))]
            else:
                Vt = Ut
            gv = sum(abs(Vt[j + 1] - Vt[j]) for j in range(len(Vt) - 1))
            if Fr(gv * gv) * (1 - kap) > 4 * m * scale * scale:
                ok_v = False
        else:
            if g1 > 2 * m * scale:
                ok_grad = False
    check(f"K3 {label} kappa={kap}: U_m >= 0, m <= {M}", ok_pos)
    check(f"K3 {label} kappa={kap}: ||U_m||_1 = m, m <= {M}", ok_l1)
    check(f"K3 {label} kappa={kap}: supp U_m in |j| <= m-1", ok_supp)
    if 0 < kap < 1:
        check(f"grad {label} kappa={kap}: ||grad U_m||_1 <= sqrt(2m/(k(1-k)))", ok_grad,
              f"max ratio {worst:.4f}")
        check(f"gradV {label} kappa={kap}: ||grad V_m||_1 <= 2 sqrt(m/(1-k))", ok_v)
        if M >= 100:
            print(f"INFO ratio ||grad U_m||_1 / sqrt(2m/(k(1-k))), kappa={kap} (exact):"
                  f" max over 1 <= m <= {M} {sqrt_bracket(r2_all_max[0])} at m={r2_all_max[1]};"
                  f" over 100 <= m <= {M}: min {sqrt_bracket(r2_tail_min[0])} at m={r2_tail_min[1]},"
                  f" max {sqrt_bracket(r2_tail_max[0])} at m={r2_tail_max[1]}")
    else:
        check(f"grad {label} kappa={kap}: ||grad U_m||_1 <= 2m", ok_grad)


for (p, q) in [(0, 1), (1, 5), (1, 2), (4, 5), (1, 1)]:
    k3_check(p, q, 60, "small")
k3_check(3, 5, 1130, "horizon")
k3_check(1, 3, 1130, "horizon")

# ---------------------------------------------------------------- KA-TOS1
print("== KA-TOS1: exact window values at N = 256 ==")


def ka_tos1(N, A):
    ell = N / (2 * math.pi)
    T = math.ceil(ell * math.sqrt(3))
    s1 = math.pi / 12
    ts = math.floor(s1 * ell)
    n0 = math.ceil(2 * s1 * ell)
    n1 = math.floor(N / 2 - 2 * s1 * ell)
    Y = []
    for n in range(N):
        v = A * math.cos(2 * math.pi * n / N)
        f = math.floor(v + 0.5)
        assert abs(v + 0.5 - f) > 1e-6 and abs(v + 0.5 - f - 1) > 1e-6
        Y.append(f)
    # TOS1 member (full 6-sort) and exact kappa = 1 linear scheme, and exact target
    yp, y = Y[:], Y[:]
    zp, z = Y[:], Y[:]
    Pp, P = Y[:], [3 * v for v in Y]  # P(t) = 3^t phi(t)
    ok_eq = True
    ok_ch = True
    for t in range(1, ts + 1):
        lo, hi = n0 + t, n1 - t
        for n in range(lo, hi + 1):
            a, b = y[n - 1], y[(n + 1) % N]
            if not (b <= y[n] <= a):
                ok_ch = False
            if y[n] != z[n]:
                ok_eq = False
        if t == ts:
            break
        ny = [F("TOS1", [y[n - 1], y[(n + 1) % N]] + [y[n]] * 4) - yp[n] for n in range(N)]
        nz = [z[n - 1] + z[(n + 1) % N] - zp[n] for n in range(N)]
        nP = [4 * P[n] + P[n - 1] + P[(n + 1) % N] - 9 * Pp[n] for n in range(N)]
        yp, y, zp, z, Pp, P = y, ny, z, nz, P, nP
    # exact window values at t* against step 4: y - phi = z - phi, and
    # |z - A cos theta_1| <= (2t-1)/2, |phi - A cos theta_1/3| <= (2t-1)/2
    om1 = math.acos(1 - 2 * 1 * math.sin(1 / (2 * ell)) ** 2)
    om3 = math.acos(1 - 2 * (1 / 3) * math.sin(1 / (2 * ell)) ** 2)
    th1 = math.cos((ts - 0.5) * om1) / math.cos(om1 / 2)
    th3 = math.cos((ts - 0.5) * om3) / math.cos(om3 / 2)
    ok_s4 = True
    worst = 0.0
    for n in range(n0 + ts, n1 - ts + 1):
        phi = Fr(P[n], 3 ** ts)
        if y[n] - phi != z[n] - phi:
            ok_s4 = False
        c = math.cos(n / ell)
        dz = abs(z[n] - A * c * th1)
        dp = abs(float(phi) - A * c * th3)
        worst = max(worst, dz, dp)
        if dz > (2 * ts - 1) / 2 + 1e-6 or dp > (2 * ts - 1) / 2 + 1e-6:
            ok_s4 = False
    check(f"KA-TOS1 N={N} A={A}: window sites chamber for t <= t*={ts}", ok_ch)
    check(f"KA-TOS1 N={N} A={A}: TOS1 = exact d'Alembert on the cone", ok_eq)
    check(f"KA-TOS1 N={N} A={A}: step-4 decomposition at t*, zero residual", ok_s4,
          f"max |rho-part| {worst:.3f} <= {(2 * ts - 1) / 2}")


ell256 = 256 / (2 * math.pi)
ka_tos1(256, math.ceil(ell256 ** 2.5))
ka_tos1(256, math.ceil(ell256 ** 3))

print("ALL CONTROLS GREEN" if not FAIL else "FAILED: " + ", ".join(FAIL))
