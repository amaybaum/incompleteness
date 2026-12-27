"""AX-WIN (#1049) exact simulation, controls and the finite NC check.

Plan sections 5 and 9. Ring N = 2 pi l, profile cos(2 pi n / N) = cos(n / l), data
Y = nint(A cos(n / l)), A = ceil(l^p), p in {7/4, 2, 9/4, 5/2}, N in {512, 1024, 2048, 4096},
T = ceil(l sqrt 3). Members F_{2/5} (kappa = 3/5, C_F = 2/5), TOS1 (1, 0), RZ and G13 (1/3, 1/3),
evolved exactly in integers by their axis maps (AX-CH K1). RZ is not run at N = 4096 for
p in {7/4, 9/4}, and G13 only at N <= 1024 (site-update bound of plan section 11). The
reflection n -> N - n is an exact symmetry of data, members and target, so the half ring
0..N/2 is stored with weights 1, 2, ..., 2, 1.

Per instance and time: residual r = f - 2y - kappa Lap y (exact, as the integer D r with D the
denominator of kappa), non-chamber sites (y not weakly between its axial neighbours), the
non-chamber sums S1 = sum |D r| and S2 = sum (D r)^2, the projection g = <r, c>, the target
phi (the 1/3-scheme, floating point with the a priori bound E(t) of AX-CH), the RMS mismatch,
the explicit lower bounds LB_meas (from the measured g, W2 and W3) and LB_NC (from C_F and S1,
W4), and the explicit upper bound UB (paper proof of the upper half).

The finite NC check (plan section 5, CC-NC): NC1/(A/l^2) and its RMS analogue decrease at each
doubling of N from 512 to 4096. Both are compared exactly: NC1/(A/l^2) = K1 / (4 pi^2) with
K1 = max_t S1 * N / (D A), and (NC2/(A/l^2))^2 = K2 / (16 pi^4) with K2 = max_t S2 * N^3 / (D^2 A^2),
K1 and K2 rational.

Standard library only; deterministic. Run: python3 -I sim.py > sim_output.txt
"""
import math
from fractions import Fraction as Fr
from itertools import product

FAIL = []
U_FLOAT = 2.0 ** -50  # generous per-operation relative error (unit roundoff 2^-53)
TOL = 1e-9


def check(name, ok, detail=""):
    print(("PASS " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))
    if not ok:
        FAIL.append(name)


# ------------------------------------------------------------------ axis maps
def f_F25(a, y, b):
    lo = a if a < b else b
    hi = b if a < b else a
    lo = lo if lo < y else y
    hi = hi if hi > y else y
    return (2 * (a + b + 4 * y + 2 * lo + 2 * hi) + 5) // 10


def f_TOS1(a, y, b):
    lo = a if a < b else b
    hi = b if a < b else a
    lo = lo if lo < y else y
    hi = hi if hi > y else y
    return lo + hi


def f_RZ(a, y, b):
    return (a + b + 4 * y + 1) // 3


def f_G13(a, y, b):
    s = sorted((a, b, y, y, y, y))
    return (2 * (s[0] + 2 * s[1] + 2 * s[4] + s[5]) + 3) // 6


def full_sort(w, a, y, b):
    s = sorted((a, b, y, y, y, y))
    return math.floor(sum(wi * si for wi, si in zip(w, s)) + Fr(1, 2))


# name: (map, kappa, C_F, sorted-six weights)
MEMBERS = {
    "F25": (f_F25, Fr(3, 5), Fr(2, 5), [Fr(3, 5)] + [Fr(1, 5)] * 4 + [Fr(3, 5)]),
    "TOS1": (f_TOS1, Fr(1), Fr(0), [1, 0, 0, 0, 0, 1]),
    "RZ": (f_RZ, Fr(1, 3), Fr(1, 3), [Fr(1, 3)] * 6),
    "G13": (f_G13, Fr(1, 3), Fr(1, 3), [Fr(1, 3), Fr(2, 3), 0, 0, Fr(2, 3), Fr(1, 3)]),
}

print("== self-test: closed-form axis maps equal the sorted-six definitions on [-6,6]^3 ==")
for name, (f, kap, cf, w) in MEMBERS.items():
    ok = all(f(a, y, b) == ((a + b + 4 * y + 1) // 3 if name == "RZ" else full_sort(w, a, y, b))
             for a, y, b in product(range(-6, 7), repeat=3))
    check(f"axis map {name}", ok)


# ------------------------------------------------------------------ the finite NC check
def nc_decreasing(keys):
    """keys: exact rationals at N = 512, 1024, 2048, 4096. True iff strictly decreasing."""
    return all(keys[i + 1] < keys[i] for i in range(len(keys) - 1))


NS = (512, 1024, 2048, 4096)
PS = (("7/4", 1.75), ("2", 2.0), ("9/4", 2.25), ("5/2", 2.5))

print("== CC-NC (ii): synthetic residual field, NC1 = A / l~^2 on the two crest sites ==")
# l~ = N / (2 q), q = 355/113 (a rational stand-in for pi, so that the field is exact);
# NC1 / (A / l^2) = (q / pi)^2 at every N, and likewise for NC2.
q = Fr(355, 113)
syn1, syn2 = [], []
for N in NS:
    ell = N / (2 * math.pi)
    A = math.ceil(ell ** 2.25)
    lt2 = Fr(N * N, 4) / (q * q)  # l~^2
    v1 = Fr(N, 2) * A / lt2  # field value on each crest site: (1/N) (2 v1) = A / l~^2
    S1 = 2 * v1  # D = 1
    S2 = N * (A / lt2) ** 2  # sum of squares: sqrt(S2 / N) = A / l~^2
    syn1.append(S1 * N / A)
    syn2.append(S2 * N ** 3 / A ** 2)
    print(f"N={N} A={A} synthetic NC1/(A/l^2) = {float(S1 / N) / (A / ell ** 2):.7f}  "
          f"NC2/(A/l^2) = {math.sqrt(float(S2) / N) / (A / ell ** 2):.7f}")
check("CC-NC (ii): the NC1 check fails on the synthetic field", not nc_decreasing(syn1))
check("CC-NC (ii): the NC2 check fails on the synthetic field", not nc_decreasing(syn2))


# ------------------------------------------------------------------ simulation
def theta(kap, ell, t):
    om = math.acos(1 - 2 * kap * math.sin(1 / (2 * ell)) ** 2)
    return math.cos((t - 0.5) * om) / math.cos(om / 2)


def run(N, pname, p, members, forced):
    ell = N / (2 * math.pi)
    A = math.ceil(ell ** p)
    T = math.ceil(ell * math.sqrt(3))
    H = N // 2
    wt = [1] + [2] * (H - 1) + [1]
    c = [math.cos(2 * math.pi * n / N) for n in range(H + 1)]
    cc = sum(w * v * v for w, v in zip(wt, c))
    mu = -4 * math.sin(math.pi / N) ** 2  # 2 cos(2 pi / N) - 2
    Y = []
    margin = 1.0
    for n in range(H + 1):
        v = A * c[n]
        fl = math.floor(v + 0.5)
        margin = min(margin, abs(v + 0.5 - fl), abs(fl + 1 - v - 0.5))
        Y.append(fl)
    assert margin > A * 1e-14, margin  # the float error of A cos(.) is below A * 1e-15
    a0 = sum(w * yv * cv for w, yv, cv in zip(wt, Y, c))
    updates = 0
    # scalar unforced recursions S_kappa, S_{1/3} (the Lean `S`), checked against theta
    x3 = 1 + mu / 6
    S3 = [1.0, 1.0]
    for t in range(T):
        S3.append(2 * x3 * S3[-1] - S3[-2])
    th_err = max(abs(S3[t] - theta(1 / 3, ell, t)) for t in range(T + 1))
    # target phi in floating point with the a priori bound E(t)
    ph, php = [float(v) for v in Y], [float(v) for v in Y]
    E = [0.0, 0.0]
    S0 = S1 = 0.0
    st = {}
    for m in members:
        f, kap, cf, _ = MEMBERS[m]
        D = kap.denominator
        st[m] = dict(f=f, kap=kap, k=float(kap), cf=float(cf), D=D, Dk=kap.numerator,
                     y=Y[:], yp=Y[:], tau=0.0, lbm=0.0, lbnc=0.0, ub_ok=True, lb_ok=True,
                     s1max=0, s2max=0, nncmax=0, G0=0.0, G1=0.0, H0=0.0, H1=0.0, R0=0.0, R1=0.0,
                     b=[a0, a0], proj_err=0.0, gmax=0.0, duhmax=0.0, duhncmax=0.0, Sk=[1.0, 1.0], th_err=0.0, chamber_ok=True)
        x = 1 + float(kap) * mu / 2
        Sk = st[m]["Sk"]
        for t in range(T):
            Sk.append(2 * x * Sk[-1] - Sk[-2])
        st[m]["th_err"] = max(abs(Sk[t] - theta(float(kap), ell, t)) for t in range(T + 1))
        st[m]["x"] = x
    if forced:
        kf = 0.6
        z, zp = [float(v) for v in Y], [float(v) for v in Y]
        fr = dict(tau=0.0, supr=0.0, Ez=[0.0, 0.0], zS0=0.0, zS1=0.0, w6=0.0, lbag=0.0)
    for t in range(0, T + 1):
        # mismatch, bounds
        for m in members:
            s = st[m]
            y = s["y"]
            e2 = sum(w * (yv - pv) ** 2 for w, yv, pv in zip(wt, y, ph))
            rms = math.sqrt(e2 / N) / A
            s["tau"] = max(s["tau"], rms)
            dS = abs(s["Sk"][t] - S3[t])
            duh = t * s["G0"] - s["G1"]  # sum_{s<t} (t - s) |g(s)|
            lbm = math.sqrt(2) * (abs(a0) * dS - duh) / (N * A)
            s["lbm"] = max(s["lbm"], lbm)
            if rms + E[t] / A + TOL < lbm:
                s["lb_ok"] = False
            duh_nc = t * s["H0"] - s["H1"]  # sum (t - s) (N C_F + sum_nc |r(s)|)
            s["lbnc"] = max(s["lbnc"], math.sqrt(2) * (abs(a0) * dS - duh_nc) / (N * A))
            s["duhmax"] = max(s["duhmax"], duh / abs(a0))
            s["duhncmax"] = max(s["duhncmax"], duh_nc / abs(a0))
            # upper half: RMS(A dS c) + RMS((V_k - V_3) rho) + sum_{s<t} (t - s) (C_F + NC2(s))
            ub = dS / math.sqrt(2) + ((2 * t - 1 if t else 0) + t * s["R0"] - s["R1"]) / A
            if rms > ub + E[t] / A + TOL:
                s["ub_ok"] = False
            at = sum(w * yv * cv for w, yv, cv in zip(wt, y, c))
            s["proj_err"] = max(s["proj_err"], abs(at - s["b"][t]) / abs(a0))
        if forced:
            e2 = sum(w * (zv - pv) ** 2 for w, zv, pv in zip(wt, z, ph))
            fr["tau"] = max(fr["tau"], math.sqrt(e2 / N) / A)
            ez = sum(w * (zv - pv) * cv for w, zv, pv, cv in zip(wt, z, ph, c))
            fr["w6"] = max(fr["w6"], abs(ez) / abs(a0))
            dS = abs(st["F25"]["Sk"][t] - S3[t])
            fr["lbag"] = max(fr["lbag"], math.sqrt(2) * (abs(a0) * dS - 0.4 * N * t * (t - 1) / 2) / (N * A))
        # residuals at time t (t = 1..T) and the step to t + 1
        if t >= 1:
            for m in members:
                s = st[m]
                y, yp, f, D, Dk = s["y"], s["yp"], s["f"], s["D"], s["Dk"]
                yl = [y[1]] + y[:-1]
                yr = y[1:] + [y[H - 1]]
                fv = [f(a, v, b) for a, v, b in zip(yl, y, yr)]
                Dr = [D * fi - 2 * D * v - Dk * (a + b - 2 * v) for fi, a, v, b in zip(fv, yl, y, yr)]
                nc = [(v > a and v > b) or (v < a and v < b) for a, v, b in zip(yl, y, yr)]
                s1 = sum(w * abs(d) for w, d, k in zip(wt, Dr, nc) if k)
                s2 = sum(w * d * d for w, d, k in zip(wt, Dr, nc) if k)
                Dcf = s["cf"] * D
                if any(abs(d) > Dcf + 1e-12 for d, k in zip(Dr, nc) if not k):
                    s["chamber_ok"] = False
                s["s1max"] = max(s["s1max"], s1)
                s["s2max"] = max(s["s2max"], s2)
                s["nncmax"] = max(s["nncmax"], sum(w for w, k in zip(wt, nc) if k))
                if t < T:
                    g = sum(w * d * cv for w, d, cv in zip(wt, Dr, c)) / D
                    s["G0"] += abs(g)
                    s["gmax"] = max(s["gmax"], abs(g))
                    s["G1"] += t * abs(g)
                    hnc = N * s["cf"] + s1 / D
                    s["H0"] += hnc
                    s["H1"] += t * hnc
                    rr = s["cf"] + math.sqrt(s2 / N) / D  # RMS(r) <= C_F + NC2(t)
                    s["R0"] += rr
                    s["R1"] += t * rr
                    s["b"].append(2 * s["x"] * s["b"][-1] - s["b"][-2] + g)
                    s["yp"], s["y"] = y, [fi - q0 for fi, q0 in zip(fv, yp)]
                    updates += H + 1
        if forced and t >= 1 and t < T:
            aph = sum(w * pv * cv for w, pv, cv in zip(wt, ph, c))
            amp = (1 / 3 - kf) * mu * aph / cc
            r = [amp * cv for cv in c]
            fr["supr"] = max(fr["supr"], max(abs(v) for v in r))
            zl = [z[1]] + z[:-1]
            zr = z[1:] + [z[H - 1]]
            Mz = max(abs(v) for v in z)
            Mzp = max(abs(v) for v in zp)
            eps = U_FLOAT * (16 * Mz + 2 * Mzp + 2 * abs(amp))
            fr["zS0"] += eps
            fr["zS1"] += t * eps
            nz = [(2 - 2 * kf) * v + kf * (a + b) - q0 + rv for a, v, b, q0, rv in zip(zl, z, zr, zp, r)]
            zp, z = z, nz
            fr["Ez"].append((t + 1) * fr["zS0"] - fr["zS1"])
            updates += H + 1
        if t >= 1 and t < T:
            M = max(abs(v) for v in ph)
            Mp = max(abs(v) for v in php)
            eps = U_FLOAT * (16 * M + 2 * Mp)
            S0 += eps
            S1 += t * eps
            L = [ph[1]] + ph[:-1]
            R = ph[1:] + [ph[H - 1]]
            nph = [(4 * v + a + b) / 3 - q0 for a, v, b, q0 in zip(L, ph, R, php)]
            php, ph = ph, nph
            E.append((t + 1) * S0 - S1)
            updates += H + 1
        elif t == 0:
            pass  # phi(1) = phi(0) = Y, y(1) = y(0) = Y
    rows = []
    for m in members:
        s = st[m]
        rows.append(dict(member=m, N=N, p=pname, A=A, T=T, ell=ell, tau=s["tau"], lbm=s["lbm"],
                         lbnc=s["lbnc"], lb_ok=s["lb_ok"], ub_ok=s["ub_ok"], D=s["D"],
                         s1=s["s1max"], s2=s["s2max"], nnc=s["nncmax"], proj_err=s["proj_err"],
                         th_err=max(s["th_err"], th_err), gmax=s["gmax"],
                         duhmax=s["duhmax"], duhncmax=s["duhncmax"], chamber_ok=s["chamber_ok"], ET=E[T],
                         el6=T * (T - 1) / (6 * A) + E[T] / A, cc_err=abs(cc - N / 2) / N))
    out = dict(rows=rows, updates=updates)
    if forced:
        fr["ET"] = E[T]
        fr["EzT"] = fr["Ez"][-1]
        out["forced"] = dict(N=N, A=A, tau=fr["tau"], supr=fr["supr"], w6=fr["w6"],
                             lbag=fr["lbag"], err=(fr["EzT"] + E[T]) / A)
    return out


ROWS, FORCED, total = [], [], 0
print("== runs ==")
for N in NS:
    for pname, p in PS:
        mem = ["F25", "TOS1"]
        if not (N == 4096 and pname in ("7/4", "9/4")):
            mem.append("RZ")
        if N <= 1024:
            mem.append("G13")
        out = run(N, pname, p, mem, forced=(pname == "2"))
        ROWS += out["rows"]
        total += out["updates"]
        if "forced" in out:
            FORCED.append(out["forced"])
        print(f"N={N} p={pname} done, site updates so far {total}", flush=True)

print()
print("member  N     p    A          T    tau(T)    LB_meas   LB_NC     NC1/(A/l^2)  NC2/(A/l^2)  max#nc")
for r in ROWS:
    mu_ = r["A"] / r["ell"] ** 2
    nc1 = r["s1"] / r["D"] / r["N"] / mu_
    nc2 = math.sqrt(r["s2"] / r["N"]) / r["D"] / mu_
    r["nc1"], r["nc2"] = nc1, nc2
    print(f"{r['member']:5s} {r['N']:5d} {r['p']:4s} {r['A']:10d} {r['T']:5d}  {r['tau']:.6f}  {r['lbm']:+.5f}  "
          f"{r['lbnc']:+.5f}  {nc1:11.6f}  {nc2:11.6f}  {r['nnc']}")
print()
print(f"site updates (members, target and forced schemes, half ring): {total}")
check("resource bound: site updates <= 5e7", total <= 5 * 10 ** 7, str(total))

print("== controls ==")
for r in ROWS:
    tag = f"{r['member']} N={r['N']} p={r['p']}"
    check(f"chamber residual <= C_F on chamber sites, {tag}", r["chamber_ok"])
    check(f"W2 on the trajectory: projection equals the forced scalar recursion, {tag}",
          r["proj_err"] < 1e-9, f"rel. dev. {r['proj_err']:.2e}")
    check(f"scalar recursion S equals theta, {tag}", r["th_err"] < 1e-8, f"{r['th_err']:.2e}")
    check(f"||c||^2 = N/2, {tag}", r["cc_err"] < 1e-12)
    check(f"route: RMS(t) >= LB_meas(t) at every t <= T, {tag}", r["lb_ok"])
    check(f"route: tau(T) >= max LB_meas, {tag}", r["tau"] + r["ET"] / r["A"] + TOL >= r["lbm"],
          f"{r['tau']:.6f} >= {r['lbm']:.6f}")
    check(f"W4: LB_NC <= LB_meas, {tag}", r["lbnc"] <= r["lbm"] + TOL)
    check(f"upper half: RMS(t) <= UB(t) at every t <= T, {tag}", r["ub_ok"])
    if r["member"] in ("RZ", "G13"):
        check(f"KW-RZ: no lower bound (LB_meas <= 0), {tag}", r["lbm"] <= 0.0, f"{r['lbm']:.3e}")
        check(f"KW-RZ: tau(T) <= T(T-1)/(6A) + E(T)/A (EL Theorem 6), {tag}", r["tau"] <= r["el6"],
              f"{r['tau']:.6f} <= {r['el6']:.6f}")
    if r["member"] in ("F25", "TOS1") and r["p"] == "5/2":
        check(f"KW-AXCH: P-AX explicit bound LB_NC <= tau(T), {tag}",
              r["lbnc"] <= r["tau"] + r["ET"] / r["A"] + TOL, f"{r['lbnc']:.6f} <= {r['tau']:.6f}")

CP1 = 0.495582  # checks.py, grid value; grid error < 1.2e-5
for pname in ("2", "9/4", "5/2"):
    rs = sorted([r for r in ROWS if r["member"] == "TOS1" and r["p"] == pname], key=lambda r: r["N"])
    d0, d1 = abs(rs[0]["tau"] - CP1), abs(rs[-1]["tau"] - CP1)
    check(f"KW-TOS1 p={pname}: |tau - c_P(1)| at N=4096 <= half its value at N=512, and <= 0.005",
          d1 <= d0 / 2 and d1 <= 0.005, f"{d0:.5f} -> {d1:.5f}")

for fr in FORCED:
    tag = f"N={fr['N']} A={fr['A']}"
    check(f"CC-SHARP: forcing |r| <= 2/5, {tag}", fr["supr"] <= 0.4, f"{fr['supr']:.4f}")
    check(f"CC-SHARP: tau(T) of the forced 3/5-scheme <= 1e-3, {tag}", fr["tau"] + fr["err"] <= 1e-3,
          f"{fr['tau']:.2e} (+ float bound {fr['err']:.1e})")
    check(f"CC-SHARP: W6 projection carried (|<z - phi, c>| / |a0| < 1e-9), {tag}", fr["w6"] < 1e-9,
          f"{fr['w6']:.2e}")
    check(f"CC-SHARP: the residual-agnostic bound (|r| <= 2/5 only) does not fire, {tag}",
          fr["lbag"] <= fr["tau"] + fr["err"] + TOL, f"{fr['lbag']:.4f}")

print("== the finite NC check (exact) ==")
NCRES = {}
for m in ("F25", "TOS1"):
    for pname, _ in PS:
        rs = sorted([r for r in ROWS if r["member"] == m and r["p"] == pname], key=lambda r: r["N"])
        k1 = [Fr(r["s1"]) * r["N"] / (r["D"] * r["A"]) for r in rs]
        k2 = [Fr(r["s2"]) * r["N"] ** 3 / (r["D"] ** 2 * r["A"] ** 2) for r in rs]
        NCRES[(m, pname)] = (nc_decreasing(k1), nc_decreasing(k2))
        print(f"{m:5s} p={pname:4s} NC1/(A/l^2): " + ", ".join(f"{r['nc1']:.5f}" for r in rs)
              + f"  decreasing: {NCRES[(m, pname)][0]};  NC2/(A/l^2): "
              + ", ".join(f"{r['nc2']:.5f}" for r in rs) + f"  decreasing: {NCRES[(m, pname)][1]}")
for m in ("F25", "TOS1"):
    check(f"CC-NC (i): the NC1 check fails at p = 7/4, {m}", not NCRES[(m, "7/4")][0])
    check(f"CC-NC (i): the NC2 check fails at p = 7/4, {m}", not NCRES[(m, "7/4")][1])

print("== descriptive, added after the first run (no check or verdict reads it) ==")
print("PC1 = max_s |<r(s), c>| / N / (A/l^2); Duhamel terms max_t sum_{s<t} (t-s)|<r(s),c>| / |a0| (measured)")
print("and max_t sum_{s<t} (t-s)(N C_F + sum_nc |r(s)|) / |a0| (W4 bound)")
for r in ROWS:
    if r["member"] in ("F25", "TOS1"):
        mu_ = r["A"] / r["ell"] ** 2
        print(f"{r['member']:5s} N={r['N']:5d} p={r['p']:4s} PC1 {r['gmax'] / r['N'] / mu_:.6f}  "
              f"Duhamel measured {r['duhmax']:.5f}  W4 bound {r['duhncmax']:.5f}")

print("== generated lines ==")
refuted = [r for r in ROWS if not r["lb_ok"] or r["tau"] + r["ET"] / r["A"] + TOL < r["lbm"]]
print("Route refuted (simulated tau below the explicit finite bound from measured <r, c>): "
      + ("YES on " + ", ".join(f"{r['member']} N={r['N']} p={r['p']}" for r in refuted) if refuted else "no"))
for m in ("F25", "TOS1"):
    for pname in ("2", "9/4", "5/2"):
        a, b = NCRES[(m, pname)]
        print(f"Finite NC check, {m}, p = {pname}: NC1 {'passes' if a else 'fails'}, NC2 {'passes' if b else 'fails'}")
print("ALL CONTROLS GREEN" if not FAIL else "FAILED: " + ", ".join(FAIL))
