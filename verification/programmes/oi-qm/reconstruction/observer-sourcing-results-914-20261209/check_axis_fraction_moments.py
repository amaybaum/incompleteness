#!/usr/bin/env python3
"""Axis-fraction moments of free cubic log-determinants (d = n = 3), exact.

Node 3 table and controls C1-C5, C7 in exact rational arithmetic; C6 as a
floating-point diagnostic.  Standard library only; deterministic.  Exit status
0 iff every control passes.  Run from the repository root with python3 -I.
"""
from fractions import Fraction as Fr
from itertools import product
import math, sys

COS = {Fr(0): 1, Fr(1, 6): Fr(1, 2), Fr(1, 4): 0, Fr(1, 3): Fr(-1, 2), Fr(1, 2): -1,
       Fr(2, 3): Fr(-1, 2), Fr(3, 4): 0, Fr(5, 6): Fr(1, 2)}   # exact cos(2 pi r)
def sin2pi(r):                                   # sin^2(pi r), r rational
    return (1 - Fr(COS[Fr(r) % 1])) / 2          # KeyError if r is not in the table
FAMILY = {"staggered": (lambda k, L: sin2pi(Fr(2 * k, L)), "sq"),   # u = sin^2 q
          "wave":      (lambda k, L: sin2pi(Fr(k, L)), "lin")}      # u = sin^2(q/2)
ROWS = [("staggered", 4), ("staggered", 6), ("staggered", 12), ("wave", 4), ("wave", 6)]
D, IDX, ok = 3, range(3), True
def check(name, cond):
    global ok
    ok &= bool(cond); print(f"  {name:44s} {'PASS' if cond else 'FAIL'}")

def moments(modes, t):
    """<u_a/M>, <u_a u_b/M^2>, <1/M>, <u_a/M^2>, <(u_0-u_1)^2/M^2> on S > 0."""
    w, A, inv, uM2, dd, n = [Fr(0)] * D, [[Fr(0)] * D for _ in IDX], Fr(0), [Fr(0)] * D, Fr(0), 0
    for u in modes:
        S = sum(u)
        if S == 0: continue
        M = t + S; n += 1; inv += 1 / M; dd += (u[0] - u[1]) ** 2 / M ** 2
        for a in IDX:
            w[a] += u[a] / M; uM2[a] += u[a] / M ** 2
            for b in IDX: A[a][b] += u[a] * u[b] / M ** 2
    return ([x / n for x in w], [[x / n for x in r] for r in A], inv / n,
            [x / n for x in uM2], dd / n)

def hessian(conv, w, A):     # sq: G = 1/2<log(t+sum y^2 u)>, lin: G = <log(t+sum y u)>
    return [[(w[a] if (a == b and conv == "sq") else 0) - (2 if conv == "sq" else 1) * A[a][b]
             for b in IDX] for a in IDX]

def analyse(modes, conv, t):
    w, A, inv, uM2, dd = moments(modes, t)
    H = hessian(conv, w, A)
    lamA1, lamE = H[0][0] + (D - 1) * H[0][1], H[0][0] - H[0][1]
    return dict(w=w, A=A, inv=inv, uM2=uM2, dd=dd, H=H, lamA1=lamA1, lamE=lamE)

def equivariant(H):
    return len({H[a][a] for a in IDX}) == 1 and len({H[a][b] for a in IDX for b in IDX if a != b}) == 1

res = {}
print("Node 3 table (m -> 0 on the fixed active set S > 0), exact")
for fam, L in ROWS:
    ufun, conv = FAMILY[fam]
    modes = list(product([ufun(k, L) for k in range(L)], repeat=D))
    r = res[(fam, L)] = analyse(modes, conv, Fr(0))
    print(f"{fam} L={L} [{conv}]: w={r['w'][0]}  H_aa={r['H'][0][0]}  H_ab={r['H'][0][1]}"
          f"  lambda_A1={r['lamA1']}  lambda_E={r['lamE']}")
    check("C4 cubic equivariance of H", equivariant(r["H"]))
    Hone = [sum(r["H"][a]) for a in IDX]
    check("C2 sum w = 1 and H.1 = -w (lambda_A1 = -1/3)",
          sum(r["w"]) == 1 and Hone == [-x for x in r["w"]] and r["lamA1"] == Fr(-1, 3))
    P = [[(1 if a == b else 0) - Fr(1, D) for b in IDX] for a in IDX]
    PHP = [[sum(P[a][i] * r["H"][i][j] * P[j][b] for i in IDX for j in IDX) for b in IDX] for a in IDX]
    closed = r["w"][0] - r["dd"] if conv == "sq" else -r["dd"] / 2
    check("Node 2 closed form = PHP scalar", PHP == [[r["lamE"] * x for x in row] for row in P]
          and r["lamE"] == closed)
    if conv == "sq":         # C3: c = y^2, Gc = 1/2<log(t + sum c u)>
        gc, Hc = [x / 2 for x in r["w"]], [[-x / 2 for x in row] for row in r["A"]]
        check("C3 H_y = 4 H_c + 2 diag(dG/dc)", all(r["H"][a][b] == 4 * Hc[a][b] +
              (2 * gc[a] if a == b else 0) for a in IDX for b in IDX))
        check("C3 Euler in c: H_c.1 = -dG/dc", [sum(Hc[a]) for a in IDX] == [-x for x in gc])
        r["lamE_lin"] = 2 * (Hc[0][0] - Hc[0][1])          # full log in c: linear form
        print(f"  C3-mapped linear-form lambda_E = {r['lamE_lin']} = (lambda_E - w)/2")
    for t in (Fr(1, 100), Fr(1, 10 ** 4)):                  # C7, t = m^2
        rt = analyse(modes, conv, t); c = 2 if conv == "sq" else 1
        check(f"C7 t={t}: Euler with O(m^2) terms exact",
              sum(rt["w"]) == 1 - t * rt["inv"] and equivariant(rt["H"]) and
              [sum(rt["H"][a]) for a in IDX] == [-rt["w"][a] + c * t * rt["uM2"][a] for a in IDX])
        r.setdefault("dev", []).append(abs(rt["lamE"] - r["lamE"]) + abs(rt["w"][0] - Fr(1, 3)))
    check("C7 deviation O(m^2): dev(1e-4) <= 2e-2 dev(1e-2)", r["dev"][1] <= r["dev"][0] / 50)

print("C1 reproduction of the accepted staggered L=4 result")
r = res[("staggered", 4)]
check("C1 H_aa=-8/63, H_ab=-13/126, lambda_E=-1/42",
      (r["H"][0][0], r["H"][0][1], r["lamE"]) == (Fr(-8, 63), Fr(-13, 126), Fr(-1, 42)))
print("Overlap: staggered L=12 and wave L=6 sample one u-distribution")
s12, w6 = res[("staggered", 12)], res[("wave", 6)]
check("H_ab(wave 6) = H_ab(staggered 12)/2", w6["H"][0][1] == s12["H"][0][1] / 2)
check("C3-mapped staggered 12 = wave 6 lambda_E", s12["lamE_lin"] == w6["lamE"])
print("C5 constructed point-mass comparator G = log sum_a y_a")
r = analyse([(1, 1, 1)], "lin", Fr(0))
check("C5 lambda_E = 0, lambda_A1 = -1/3", r["lamE"] == 0 and r["lamA1"] == Fr(-1, 3))

print("C6 IR shell |q| < eps (floating point, diagnostic; Node 4 only)")
SPH = {"sq": 1 / 3 - 4 / 15, "lin": -2 / 15}   # Node 4 derived sphere values, d = 3
LIN = {}                                         # linear-form shell values by (family, eps)
def shell(fam, eps, N=40):
    s = 0.0; n = 0; h = 2.0 / N
    for i, j, k in product(range(N), repeat=3):
        x = [-1 + h * (c + 0.5) for c in (i, j, k)]
        if sum(c * c for c in x) >= 1: continue
        u = [math.sin(eps * c) ** 2 if fam == "staggered" else math.sin(eps * c / 2) ** 2 for c in x]
        S = sum(u); s += ((u[0] - u[1]) / S) ** 2; n += 1
    return s / n
for fam, conv in (("staggered", "sq"), ("wave", "lin")):
    lead = shell(fam, 1e-6); vals = []
    for eps in (0.8, 0.4, 0.2):
        dd = shell(fam, eps); lam = (1 / 3 - dd) if conv == "sq" else -dd / 2
        vals.append(lam); LIN[(fam, eps)] = (lam - 1 / 3) / 2 if conv == "sq" else lam; extra = f"  C3-mapped linear {(lam - 1 / 3) / 2:+.6f}" if conv == "sq" else ""
        print(f"  {fam} eps={eps}: lambda_E^shell = {lam:+.6f}{extra}")
    lam0 = (1 / 3 - lead) if conv == "sq" else -lead / 2
    dev = [abs(v - lam0) for v in vals]
    print(f"  {fam} eps->0 on the same grid: {lam0:+.6f}; sphere value {SPH[conv]:+.6f}")
    check(f"C6 {fam}: approach O(eps^2), within 2e-3 of sphere",
          dev[1] < dev[0] / 3 and dev[2] < dev[1] / 3 and abs(lam0 - SPH[conv]) < 2e-3)
check("C6 mapped staggered(eps) = wave(2 eps), eps=0.4,0.2",
      all(abs(LIN[("staggered", e)] - LIN[("wave", 2 * e)]) < 1e-12 for e in (0.4, 0.2)))
print("ALL CONTROLS PASS" if ok else "CONTROL FAILURE"); sys.exit(0 if ok else 1)
