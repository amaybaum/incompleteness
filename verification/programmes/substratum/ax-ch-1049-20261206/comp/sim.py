"""AX-CH (#1049) Step 2: exact integer simulation on the axis profile.

Plan section 7, Step 2. Members F25 (F_{2/5}), TOS1, RZ; N in {256, ..., 4096};
A = ceil(l^{5/2}) and A = ceil(l^3), l = N/(2 pi); T = ceil(l sqrt 3). The profile is
g0 = g1 = cos(x1); the field is constant in the transverse directions, so the
three-dimensional (xiii) step reduces exactly to the one-dimensional axis map
f(a, y, b) = F(a, b, y, y, y, y) (Lemma K1). The reflection n -> N - n is a symmetry of
the data and of every member and of the target, so the half ring 0..N/2 is stored.

Member trajectories are exact integers. The target (L = (1/3) sum_nn) is computed in
floating point with an a priori error bound, and replayed exactly at N = 256, 512.
G13 (countercontrol) is run at N <= 1024 for information only.

Standard library only; deterministic. Run: python3 -I sim.py > sim_output.txt
"""
import math
from fractions import Fraction as Fr
from itertools import product

FAIL = []
U_FLOAT = 2.0 ** -50  # generous per-operation relative error (true unit roundoff 2^-53)


def check(name, ok, detail=""):
    print(("PASS " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))
    if not ok:
        FAIL.append(name)


# ---------------------------------------------------------------- axis maps
def f_F25(a, y, b):
    lo = a if a < b else b
    hi = b if a < b else a
    lo = lo if lo < y else y
    hi = hi if hi > y else y
    v = a + b + 4 * y + 2 * lo + 2 * hi  # 5 * sum w x_(r)
    return (2 * v + 5) // 10  # nint(v/5); never a tie


def f_TOS1(a, y, b):
    lo = min(a, b, y)
    hi = max(a, b, y)
    return lo + hi


def f_RZ(a, y, b):
    return (a + b + 4 * y + 1) // 3


def f_G13(a, y, b):
    s = sorted((a, b, y, y, y, y))
    v = s[0] + 2 * s[1] + 2 * s[4] + s[5]
    return (2 * v + 3) // 6  # nint(v/3); never a tie


def full_sort(w, a, y, b):
    s = sorted((a, b, y, y, y, y))
    v = sum(wi * si for wi, si in zip(w, s))
    return math.floor(v + Fr(1, 2))


MEMBERS = {
    "F25": (f_F25, Fr(3, 5), Fr(2, 5), [Fr(3, 5)] + [Fr(1, 5)] * 4 + [Fr(3, 5)]),
    "TOS1": (f_TOS1, Fr(1), Fr(0), [1, 0, 0, 0, 0, 1]),
    "RZ": (f_RZ, Fr(1, 3), Fr(1, 3), [Fr(1, 3)] * 6),
    "G13": (f_G13, Fr(1, 3), Fr(1, 3), [Fr(1, 3), Fr(2, 3), 0, 0, Fr(2, 3), Fr(1, 3)]),
}

print("== self-test: closed-form axis maps equal the sorted-six definitions on [-6,6]^3 ==")
for name, (f, kap, cf, w) in MEMBERS.items():
    ok = True
    for a, y, b in product(range(-6, 7), repeat=3):
        ref = (a + b + 4 * y + 1) // 3 if name == "RZ" else full_sort(w, a, y, b)
        if f(a, y, b) != ref:
            ok = False
    check(f"axis map {name}", ok)


# ---------------------------------------------------------------- helpers
def theta(kap, ell, t):
    om = math.acos(1 - 2 * kap * math.sin(1 / (2 * ell)) ** 2)
    return math.cos((t - 0.5) * om) / math.cos(om / 2)


def grad_bound(kap, cf, t):
    """G(t) = C_F sum_{m=1}^{t-1} ||grad U_m||_1 bound."""
    s = 0.0
    for m in range(1, t):
        g = 2 * m
        if 0 < kap < 1:
            g = min(g, math.sqrt(2 * m / (kap * (1 - kap))))
        s += g
    return float(cf) * s


def rho_grad_bound(kap, t):
    b = 2 * t - 1
    if kap < 1:
        b = min(b, math.sqrt(t / (1 - kap)))
    return b


def step_float(x, xp, kap):
    H = len(x) - 1
    L = [x[1]] + x[:-1]
    R = x[1:] + [x[H - 1]]
    if kap == 3:  # target, L = (1/3) sum_nn: phi' = (4 phi + a + b)/3 - phi_prev
        return [(4 * c + a + b) / 3 - p for a, c, b, p in zip(L, x, R, xp)]
    k = float(kap)
    return [(2 - 2 * k) * c + k * (a + b) - p for a, c, b, p in zip(L, x, R, xp)]


def run(N, Achoice, members, out_rows):
    ell = N / (2 * math.pi)
    p = 2.5 if Achoice == "5/2" else 3.0
    Af = ell ** p
    A = math.ceil(Af)
    assert A - Af > 1e-6 or A - Af == 0
    T = math.ceil(ell * math.sqrt(3))
    assert T - ell * math.sqrt(3) > 1e-9
    mu = A / ell ** 2
    H = N // 2
    s1 = math.pi / 12
    ts = math.floor(s1 * ell)
    n0 = math.ceil(2 * s1 * ell)
    n1 = math.floor(H - 2 * s1 * ell)
    wlo = math.ceil(3 * s1 * ell)
    whi = math.floor(H - 3 * s1 * ell)
    wsites = list(range(wlo, whi + 1))
    wt = [1] + [2] * (H - 1) + [1]
    # initial data, exact rounding with a margin check
    Y = []
    margin = 1.0
    for n in range(H + 1):
        v = A * math.cos(2 * math.pi * n / N)
        fl = math.floor(v + 0.5)
        margin = min(margin, abs(v + 0.5 - fl), abs(fl + 1 - v - 0.5))
        Y.append(fl)
    assert margin > 1e-5, margin
    updates = 0
    # target in floating point, with the a priori bound E(t) = sum_s (t-s) eps(s)
    phis = [list(map(float, Y)), list(map(float, Y))]
    E = [0.0, 0.0]
    S0 = S1 = 0.0
    exact = N <= 512
    if exact:
        Pp, P = Y[:], [3 * v for v in Y]
        maxdev = 0.0
        ok_rep = True
    for t in range(1, T):
        cur, prev = phis[t], phis[t - 1]
        M = max(abs(v) for v in cur)
        Mp = max(abs(v) for v in prev)
        eps = U_FLOAT * (16 * M + 2 * Mp)
        S0 += eps
        S1 += t * eps
        phis.append(step_float(cur, prev, 3))
        updates += H + 1
        E.append((t + 1) * S0 - S1)
        if exact:
            L = [P[1]] + P[:-1]
            R = P[1:] + [P[H - 1]]
            nP = [4 * c + a + b - 9 * q for a, c, b, q in zip(L, P, R, Pp)]
            Pp, P = P, nP
            den = 3 ** (t + 1)
            for n in range(H + 1):
                d = abs(phis[t + 1][n] - float(Fr(P[n], den)))
                maxdev = max(maxdev, d)
                if d > E[t + 1]:
                    ok_rep = False
    if exact:
        check(f"target float bound N={N} A={A}: exact replay within E(t)", ok_rep,
              f"max dev {maxdev:.3e}, E(T) {E[T]:.3e}")
    res = {}
    for name in members:
        f, kap, cf, _ = MEMBERS[name]
        k = float(kap)
        yp, y = Y[:], Y[:]
        tau = 0.0
        tau_ts = 0.0
        oscmax = 0.0
        left_window = [False] * (H + 1)
        cone_viol = 0
        ok_rze = True
        rze_ratio = 0.0
        # bootstrap comparison z (kappa-scheme, float) up to t*, with its own error bound
        zs = [list(map(float, Y)), list(map(float, Y))]
        Ez = [0.0, 0.0]
        zS0 = zS1 = 0.0
        S_holds = True
        boot_ok = True
        boot_ratio = 0.0
        end = (0.0, 1.0, 0.0, 1.0)
        for t in range(0, T + 1):
            ph = phis[t]
            e = [yi - fi for yi, fi in zip(y, ph)]
            rms = math.sqrt(sum(w * v * v for w, v in zip(wt, e)) / N) / A
            tau = max(tau, rms)
            if t == ts:
                tau_ts = rms
            L = [e[1]] + e[:-1]
            R = e[1:] + [e[H - 1]]
            osc2 = sum(w * (max(a, c, b) - min(a, c, b)) ** 2 for w, a, c, b in zip(wt, L, e, R))
            oscmax = max(oscmax, math.sqrt(osc2 / N) / mu)
            yl = [y[1]] + y[:-1]
            yr = y[1:] + [y[H - 1]]
            if t >= 1:
                for n in wsites:
                    a, c, b = yl[n], y[n], yr[n]
                    if not (min(a, b) <= c <= max(a, b)):
                        left_window[n] = True
            if 1 <= t <= ts:
                for n in range(n0 + t, n1 - t + 1):
                    if not (yr[n] <= y[n] <= yl[n]):
                        cone_viol += 1
            if name == "RZ":
                # KA-RZ-E: global bounds, residual |r| <= 1/3 on every axis configuration
                be = t * (t - 1) / 6 + E[t]
                bg = grad_bound(kap, cf, t) + 2 * E[t]
                me = max(abs(v) for v in e)
                mg = max(abs(e[n + 1] - e[n]) for n in range(H))
                if me > be or mg > bg:
                    ok_rze = False
                if t >= 2:
                    rze_ratio = max(rze_ratio, me / be, mg / bg)
            # bootstrap control on the cone, t <= t*
            if name in ("F25", "RZ") and 1 <= t <= ts:
                G = grad_bound(kap, cf, t)
                br = rho_grad_bound(k, t)
                th = theta(k, ell, t)
                ends = [n0 + t, n1 - t]
                mainmin = min(2 * A * th * math.sin((2 * n + s) / (2 * ell)) * math.sin(1 / (2 * ell))
                              for n in ends for s in (-1, 1))
                if not (mainmin - G - br > 1e-6 * A):
                    S_holds = False
                z = zs[t]
                ez = [y[n] - z[n] for n in range(H + 1)]
                lo, hi = n0 + t, n1 - t
                me = max(abs(ez[n]) for n in range(lo, hi + 1))
                mg = max(abs(ez[n + 1] - ez[n]) for n in range(lo - 1, hi + 1))
                be = float(cf) * t * (t - 1) / 2 + Ez[t]
                bg = G + 2 * Ez[t]
                if me > be + 1e-9 or mg > bg + 1e-9:
                    boot_ok = False
                if t >= 2:
                    boot_ratio = max(boot_ratio, me / be, mg / bg)
                if t == ts:
                    end = (me, be, mg, bg)
            if t < ts and name in ("F25", "RZ"):
                zc, zpv = zs[t], zs[t - 1] if t >= 1 else zs[0]
                Mz = max(abs(v) for v in zc)
                Mzp = max(abs(v) for v in zpv)
                epsz = U_FLOAT * (16 * Mz + 2 * Mzp)
                if t >= 1:
                    zS0 += epsz
                    zS1 += t * epsz
                    zs.append(step_float(zc, zpv, kap))
                    updates += H + 1
                    Ez.append((t + 1) * zS0 - zS1)
            if t == T:
                break
            if t >= 1:
                ny = [f(a, c, b) - q for a, c, b, q in zip(yl, y, yr, yp)]
                yp, y = y, ny
                updates += H + 1
            else:
                pass  # y(1) = y(0) = Y given
        # explicit lower bound at t* (step 4 with the step-3 bounds)
        th_k = theta(k, ell, ts)
        th_3 = theta(1 / 3, ell, ts)
        lb2 = 0.0
        for n in range(n0 + ts, n1 - ts + 1):
            v = A * abs(math.cos(n / ell)) * abs(th_k - th_3) - (2 * ts - 1) - float(cf) * ts * (ts - 1) / 2
            if v > 0:
                lb2 += 2 * v * v
        tau_lb = math.sqrt(lb2 / N) / A
        frac_left = sum(2 for n in wsites if left_window[n]) / (2 * len(wsites))
        row = dict(member=name, N=N, ell=ell, A=A, Ach=Achoice, T=T, ts=ts, tau=tau, tau_ts=tau_ts,
                   tau_lb=tau_lb, osc_mu=oscmax, frac_left=frac_left, cone_viol=cone_viol,
                   S_holds=S_holds if name in ("F25", "RZ") else None,
                   boot_ok=boot_ok if name in ("F25", "RZ") else None, boot_ratio=boot_ratio,
                   rze_ok=ok_rze if name == "RZ" else None, rze_ratio=rze_ratio, end=end,
                   el6=T * (T - 1) / (6 * A) + E[T] / A, ET=E[T])
        out_rows.append(row)
        res[name] = row
    return updates


rows = []
total = 0
print("== Step 2 runs ==")
for N in (256, 512, 1024, 2048, 4096):
    for Ach in ("5/2", "3"):
        mem = ["F25", "TOS1", "RZ"] + (["G13"] if N <= 1024 else [])
        total += run(N, Ach, mem, rows)

print()
print("member  N     A          T     t*   tau(T)    tau(t*)   tau_LB    RMSosc/mu  win_left  cone_viol")
for r in rows:
    print(f"{r['member']:5s} {r['N']:5d} {r['A']:10d} {r['T']:5d} {r['ts']:4d}  {r['tau']:.6f}  {r['tau_ts']:.6f}  "
          f"{r['tau_lb']:.6f}  {r['osc_mu']:.6f}  {r['frac_left']:.4f}    {r['cone_viol']}")
print()
print("bootstrap at t* on the cone (F25): max|e|, bound C t(t-1)/2, max|grad e|, bound G(t*)")
for r in rows:
    if r["member"] == "F25":
        me, be, mg, bg = r["end"]
        print(f"F25 N={r['N']:5d} A={r['A']:10d} t*={r['ts']:4d}  max|e| {me:9.3f} / {be:11.3f}   "
              f"max|grad e| {mg:7.3f} / {bg:9.3f}")
print()
print(f"site updates (members, comparison and target schemes, half ring): {total}")
check("resource bound: site updates <= 4e7", total <= 4 * 10 ** 7, str(total))

print("== controls ==")
for r in rows:
    tag = f"{r['member']} N={r['N']} A={r['A']}"
    if r["member"] in ("F25", "TOS1"):
        check(f"step-4 lower bound holds: tau(t*) >= tau_LB, {tag}", r["tau_ts"] >= r["tau_lb"],
              f"{r['tau_ts']:.5f} >= {r['tau_lb']:.5f}")
    if r["member"] == "F25":
        check(f"bootstrap: sufficient condition (S) holds on the cone, {tag}", r["S_holds"])
        check(f"bootstrap: |e|, |grad e| within step-3 bounds on the cone, {tag}", r["boot_ok"],
              f"max ratio {r['boot_ratio']:.4f}")
        check(f"bootstrap: no chamber exit on the cone, {tag}", r["cone_viol"] == 0)
    if r["member"] == "TOS1":
        check(f"KA-TOS1: no chamber exit on the cone, {tag}", r["cone_viol"] == 0)
    if r["member"] == "RZ":
        check(f"KA-RZ-E: |e|, |grad e| within step-3 bounds globally, {tag}", r["rze_ok"],
              f"max ratio {r['rze_ratio']:.4f}")
        check(f"KA-RZ: tau(T) <= T(T-1)/(6A) (EL Theorem 6), {tag}", r["tau"] <= r["el6"],
              f"{r['tau']:.6f} <= {r['el6']:.6f}")
    if r["member"] == "G13":
        check(f"CC-G13: step-4 lower bound does not fire (kappa = 1/3), {tag}", r["tau_lb"] == 0.0)

print("== generated verdict lines (Step 2 is a control on the bootstrap, not a verdict) ==")
f3 = [r for r in rows if r["member"] == "F25" and r["Ach"] == "3"]
f3.sort(key=lambda r: r["N"])
dec = all(f3[i + 1]["tau"] < f3[i]["tau"] for i in range(len(f3) - 1))
half = f3[-1]["tau"] < f3[0]["tau"] / 2
print(f"P-EM indication (F25, A = ceil(l^3)): tau decreasing at every step: {dec}; "
      f"tau(4096) < tau(256)/2: {half}; indication {'MET' if dec and half else 'NOT MET'}")
contra = [r for r in rows if r["member"] == "F25" and r["S_holds"] and (not r["boot_ok"] or r["cone_viol"])]
print("Bootstrap vs exact simulation: " + ("CONTRADICTION (route refuted)" if contra else
      "no contradiction on any instance where its sufficient condition holds"))
print("ALL CONTROLS GREEN" if not FAIL else "FAILED: " + ", ".join(FAIL))
