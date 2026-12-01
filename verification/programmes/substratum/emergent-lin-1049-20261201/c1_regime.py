"""EMERGENT-LIN (#1049), computation C1: regime map of eta and tau.

Plan: EL-PLAN.md draft 1.1, section 8, C1. Standard library only.
Rules run in exact integer arithmetic. The target evolution phi_lin and the diagnostic tau use
double-precision floating point (regime diagnostics, not certifications of exact zeros).
delta_abs and eta are exact rationals.

Replay: python3 c1_regime.py > c1_output.txt
The output contains no timing and no host data; two runs must be byte-identical.
"""
import math
import sys
from fractions import Fraction
from multiprocessing import Pool
from operator import itemgetter

Q = 1 << 16
NBITS = 16
LT = 32                      # torus side
N = LT ** 3
ELLS = (8, 16)
AMPS = (1, 4, 16, 64, 256, 1024, 4096)
PROFILES = ("P1", "P2", "P3", "P4")
# controls first, then the reference member, then the class under test
RULES = ("REAL", "LIN", "S1", "XNL", "S4", "RQ", "TOS1", "TOS2", "TOS3")
BACKGROUND = {"REAL": 0, "LIN": 0, "S1": 0, "XNL": 0, "S4": 0,
              "RQ": Q // 2, "TOS1": Q // 2, "TOS2": Q // 2, "TOS3": Q // 2}
THETA = Fraction(1, 10)


def horizon(ell):
    return math.ceil(2 * ell * math.sqrt(3))


def idx(a, b, c):
    return (a % LT) * LT * LT + (b % LT) * LT + (c % LT)


COORDS = [(a, b, c) for a in range(LT) for b in range(LT) for c in range(LT)]
NB = []
for da, db, dc in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)):
    NB.append([idx(a + da, b + db, c + dc) for (a, b, c) in COORDS])
GET = [itemgetter(*nb) for nb in NB]
GET_AX = (GET[0], GET[1])     # axial neighbours along axis 1


def gather(v):
    return [g(v) for g in GET]


def profile_slices(prof, ell):
    """Return (g0, g1) as lists of floats on the torus (unit amplitude coefficient applied)."""
    c0 = 2 * math.pi * ell / LT          # wave number per unit of x = n/ell
    k = 2 * math.pi / LT                 # lattice wave number
    a = c0 ** -3                         # largest coefficient with every derivative <= 1
    if prof == "P1":
        g = [a * math.cos(k * n1) for (n1, n2, n3) in COORDS]
        return g, g
    if prof == "P2":
        om = math.acos((2 + math.cos(k)) / 3)
        g0 = [a * math.cos(k * n1) for (n1, n2, n3) in COORDS]
        g1 = [a * math.cos(k * n1 - om) for (n1, n2, n3) in COORDS]
        return g0, g1
    if prof == "P3":
        g = [a * math.cos(k * (n1 + n2 + n3)) for (n1, n2, n3) in COORDS]
        return g, g
    if prof == "P4":
        g = [0.5 * a * math.cos(k * n1) + 0.0625 * a * math.cos(2 * k * n2)
             for (n1, n2, n3) in COORDS]
        return g, g
    raise ValueError(prof)


def centred(v, c):
    return [((x - c + Q // 2) % Q) - Q // 2 for x in v]


def rule_step(rule, X, Xp):
    """One (xiii) step on canonical residues. Returns (Xnew, Fint list for wrap checks or None)."""
    nbs = gather(X)
    if rule == "LIN":
        F = [a + b + c + d + e + f for a, b, c, d, e, f in zip(*nbs)]
    elif rule == "RQ":
        F = [(a + b + c + d + e + f + 1) // 3 for a, b, c, d, e, f in zip(*nbs)]
    elif rule == "S1":
        F = [max(t) for t in zip(*nbs)]
    elif rule == "XNL":
        F = []
        for a, b, c, d, e, f in zip(*nbs):
            y = a ^ b ^ c ^ d ^ e ^ f
            F.append((y >> 1) | ((y & 1) << (NBITS - 1)))
    elif rule == "S4":
        F = []
        for t in zip(*nbs):
            s = sum(t)
            F.append(((s * s - sum(x * x for x in t)) // 2) % Q)
    elif rule in ("TOS1", "TOS2", "TOS3"):
        j = int(rule[3])
        F = []
        for t in zip(*nbs):
            s = sorted(t)
            F.append(s[j - 1] + s[6 - j])
    else:
        raise ValueError(rule)
    Fint = [f - xp for f, xp in zip(F, Xp)]
    return [v % Q for v in Fint], Fint


def run_cell(task):
    rule, ell, prof, A = task
    T = horizon(ell)
    g0, g1 = profile_slices(prof, ell)
    p0 = [round(A * x) for x in g0]
    p1 = [round(A * x) for x in g1]
    vacuous = not any(p0) and not any(p1)
    # target evolution (float)
    lin = [[float(x) for x in p0], [float(x) for x in p1]]
    for t in range(1, T):
        cur, prev = lin[t], lin[t - 1]
        s = [a + b + c + d + e + f for a, b, c, d, e, f in zip(*gather(cur))]
        lin.append([si / 3 - pv for si, pv in zip(s, prev)])
    c = BACKGROUND[rule]
    wrap_t = None
    if rule == "REAL":
        phis = None
        max3d = Fraction(0)
        dmax = 0.0
        for t in range(1, T):
            cur, prev, nxt = lin[t], lin[t - 1], lin[t + 1]
            s = [a + b + c_ + d + e + f for a, b, c_, d, e, f in zip(*gather(cur))]
            for si, pv, nx in zip(s, prev, nxt):
                dv = abs(nx - (si / 3 - pv))
                if dv > dmax:
                    dmax = dv
        delta = Fraction(dmax) if dmax else Fraction(0)
        tau = 0.0
        extra = {}
        return finish(rule, ell, prof, A, T, vacuous, wrap_t, delta, tau, extra)
    Xp = [(c + x) % Q for x in p0]
    X = [(c + x) % Q for x in p1]
    phis = [list(p0), list(p1)]
    for t in range(1, T):
        if rule in ("S1", "XNL") and wrap_t is None and min(phis[t]) < 0:
            wrap_t = t
        Xn, Fint = rule_step(rule, X, Xp)
        if wrap_t is None:
            if rule in ("RQ", "TOS1", "TOS2", "TOS3"):
                if any(v < 0 or v > Q - 1 for v in Fint):
                    wrap_t = t
            elif rule in ("LIN", "S4"):
                cur, prev = phis[t], phis[t - 1]
                nbs = gather(cur)
                if rule == "LIN":
                    dev = [a + b + c_ + d + e + f - pv
                           for a, b, c_, d, e, f, pv in zip(*nbs, prev)]
                else:
                    dev = []
                    for tt, pv in zip(zip(*nbs), prev):
                        s = sum(tt)
                        dev.append((s * s - sum(x * x for x in tt)) // 2 - pv)
                if any(v < -Q // 2 or v >= Q // 2 for v in dev):
                    wrap_t = t
        Xp, X = X, Xn
        phis.append(centred(X, c))
    # exact defect: 3D = 3 phi(t+1) - Sum phi(t) + 3 phi(t-1), t = 1..T-1
    max3d = 0
    for t in range(1, T):
        s = [a + b + c_ + d + e + f for a, b, c_, d, e, f in zip(*gather(phis[t]))]
        for si, pn, pp in zip(s, phis[t + 1], phis[t - 1]):
            v = abs(3 * pn - si + 3 * pp)
            if v > max3d:
                max3d = v
    delta = Fraction(max3d, 3)
    tau = 0.0
    for t in range(T + 1):
        ss = 0.0
        for x, y in zip(phis[t], lin[t]):
            ss += (x - y) ** 2
        r = math.sqrt(ss / N) / A
        if r > tau:
            tau = r
    extra = {}
    if rule == "RQ":
        # stationarity lemma instance: equal slices with |Lap| <= 1 everywhere => frozen
        if prof in ("P1", "P3", "P4"):
            lap = [a + b + c_ + d + e + f - 6 * y
                   for a, b, c_, d, e, f, y in zip(*gather(p0), p0)]
            pinned = all(abs(v) <= 1 for v in lap)
            frozen = all(phis[t] == p0 for t in range(T + 1))
            extra["pinned"] = pinned
            extra["frozen"] = frozen
    if rule in ("TOS1", "TOS2", "TOS3") and prof in ("P1", "P2"):
        # Theorem 9 instance: delta >= c_j * max |Delta_1 y(1)| over sites weakly between
        cj = Fraction(2, 3) if rule == "TOS1" else Fraction(1, 3)
        yp, ym = GET_AX[0](p1), GET_AX[1](p1)
        lb = 0
        for y, a, b in zip(p1, yp, ym):
            if min(a, b) <= y <= max(a, b):
                v = abs(a + b - 2 * y)
                if v > lb:
                    lb = v
        extra["lb"] = cj * lb
    return finish(rule, ell, prof, A, T, vacuous, wrap_t, delta, tau, extra)


def finish(rule, ell, prof, A, T, vacuous, wrap_t, delta, tau, extra):
    eta = delta * ell * ell / A
    bound = float(delta) * T * (T - 1) / (2 * A)
    regime = (not vacuous) and wrap_t is None and eta <= THETA and tau <= 0.1
    return dict(rule=rule, ell=ell, prof=prof, A=A, T=T, vacuous=vacuous, wrap_t=wrap_t,
                delta=delta, eta=eta, tau=tau, bound=bound, regime=regime, extra=extra)


def fmt(r):
    ex = ""
    if "pinned" in r["extra"]:
        ex += " pinned=%d frozen=%d" % (r["extra"]["pinned"], r["extra"]["frozen"])
    if "lb" in r["extra"]:
        ex += " lb=%s" % r["extra"]["lb"]
    return ("%-5s ell=%2d %s A=%4d T=%2d vac=%d wrap=%s delta=%s eta=%s (%.4e) tau=%.6e "
            "taubound=%.6e regime=%d%s" % (
                r["rule"], r["ell"], r["prof"], r["A"], r["T"], r["vacuous"],
                "-" if r["wrap_t"] is None else str(r["wrap_t"]),
                r["delta"], r["eta"], float(r["eta"]), r["tau"], r["bound"], r["regime"], ex))


def main():
    tasks = [(rule, ell, prof, A) for rule in RULES for ell in ELLS for prof in PROFILES
             for A in AMPS]
    with Pool(4) as pool:
        res = pool.map(run_cell, tasks, chunksize=1)
    out = sys.stdout
    out.write("C1 regime map; q=%d, torus %d^3, ells=%s, amps=%s, T=ceil(2*ell*sqrt3)\n"
              % (Q, LT, ELLS, AMPS))
    out.write("profiles: coefficient a=c0^-3, c0=2*pi*ell/32, lattice k=2*pi/32; "
              "P1 axis cos(k n1) at rest; P2 axis travelling (slice 1 phase -omega, "
              "cos omega=(2+cos k)/3); P3 cos(k(n1+n2+n3)) at rest; "
              "P4 0.5a cos(k n1)+0.0625a cos(2k n2) at rest\n")
    out.write("backgrounds: %s\n" % ", ".join("%s=%d" % (k, BACKGROUND[k]) for k in RULES))
    nonvac = [r for r in res if not r["vacuous"]]
    checks = []
    pc1 = all(r["delta"] == 0 and r["tau"] == 0.0 for r in res if r["rule"] == "REAL")
    checks.append(("PC-1 REAL: delta=0 and tau=0 in every cell", pc1))
    duh = all(r["tau"] <= r["bound"] * (1 + 1e-9) + 1e-12 for r in res)
    checks.append(("DUH Lemma 3: tau <= delta*T*(T-1)/(2A) in every cell", duh))
    ka1 = all(r["delta"] in (Fraction(0), Fraction(1, 3)) for r in nonvac
              if r["rule"] == "RQ" and r["wrap_t"] is None)
    ka1b = all(r["delta"] == Fraction(1, 3) for r in nonvac
               if r["rule"] == "RQ" and r["wrap_t"] is None)
    checks.append(("KA-1 RQ: delta in {0,1/3} in every non-vacuous window cell", ka1))
    checks.append(("KA-1b RQ: delta = 1/3 in every non-vacuous window cell", ka1b))
    pc3 = all(not r["regime"] for r in res if r["rule"] == "LIN")
    checks.append(("PC-3 LIN: no cell in regime", pc3))
    for rule, name in (("S1", "NC-1"), ("XNL", "NC-2"), ("S4", "NC-3")):
        ok = all(r["eta"] > THETA for r in nonvac if r["rule"] == rule)
        checks.append(("%s %s: eta > 1/10 in every non-vacuous cell" % (name, rule), ok))
    sc1 = all(r["eta"] > THETA and not r["regime"] for r in nonvac
              if r["rule"] == "TOS1" and r["prof"] in ("P1", "P2"))
    checks.append(("SC-1 TOS1 on axis waves: eta > 1/10 and not in regime", sc1))
    lbok = all(r["delta"] >= r["extra"]["lb"] for r in res
               if "lb" in r["extra"] and r["wrap_t"] is None)
    checks.append(("TH9 instance: delta >= c_j*max|Delta_1 y(1)| on axis waves (window cells)",
                   lbok))
    st = all((not r["extra"]["pinned"]) or r["extra"]["frozen"] for r in res
             if "pinned" in r["extra"] and r["wrap_t"] is None)
    checks.append(("LM4 instance: RQ pinned equal-slice data stay frozen (window cells)", st))
    out.write("CONTROLS AND INSTANCE CHECKS\n")
    for name, ok in checks:
        out.write("%s: %s\n" % ("PASS" if ok else "FAIL", name))
    out.write("CELLS\n")
    for r in res:
        out.write(fmt(r) + "\n")
    out.write("REGIME CELLS BY RULE\n")
    for rule in RULES:
        cells = [r for r in res if r["rule"] == rule and r["regime"]]
        out.write("%s: %d of %d\n" % (rule, len(cells), len([r for r in res if r["rule"] == rule])))


if __name__ == "__main__":
    main()
