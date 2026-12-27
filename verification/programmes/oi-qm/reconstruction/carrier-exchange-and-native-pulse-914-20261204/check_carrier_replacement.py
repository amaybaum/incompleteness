#!/usr/bin/env python3
"""Carrier-replacement comparison on the centered menu of 01-COHERENCE-ACCESS-RESULT.md.

Exact algebra in sympy over the symbol s, evaluated at s = 0.67245846...
Prints the stated values, the controls and the verdict; exits nonzero on a failed control.
Run: python3 check_carrier_replacement.py
"""
import sys
import sympy as sp
from sympy.physics.quantum import TensorProduct as kron

I2 = sp.eye(2)
X = sp.Matrix([[0, 1], [1, 0]])
Y = sp.Matrix([[0, -sp.I], [sp.I, 0]])
Z = sp.Matrix([[1, 0], [0, -1]])
s = sp.Symbol("s", positive=True)

# s from the top eigenvector of w w^T - 1 1^T / 4
w = sp.Matrix([3, sp.sqrt(3), sp.sqrt(3)]) / 4
one = sp.Matrix([1, 1, 1])
top = max((w * w.T - one * one.T / 4).eigenvects(), key=lambda t: float(t[0]))
yv = top[2][0]
S_VAL = sp.N((w.T * yv)[0] / (one.T * yv)[0], 40)

ea = (sp.sqrt(2) + sp.I) / sp.sqrt(3)
u, v = 1 / sp.sqrt(2), sp.Rational(1, 2)
a = (1 + s) * sp.sqrt(2) / sp.sqrt(3) / 2
b = (1 + s) / sp.sqrt(3) / 2
kappa = (1 - s) * sp.sqrt(2) / sp.sqrt(3) / 2

# Plus-branch Choi block (output-first; output Z = e, input Z = d^T), minus by spin flip.
C0 = sp.Matrix(4, 4, lambda i, j: (s if (i == 3) != (j == 3) else 1) / sp.Integer(4))
D = sp.diag(1, ea, ea, ea**2)
CP = D * C0 * D.H
CM = kron(Y, Y) * CP.conjugate() * kron(Y, Y)

# A vector r = (t, m, d, e) denotes the operator (t I + m s_m + d s_d + e s_e)/2.
def to_in(r):
    t, m, d, e = r
    return (t * I2 + m * X + d * Z - e * Y) / 2

def from_out(M):
    return [sp.simplify(sp.expand_complex((M * P).trace())) for P in (I2, X, Y, Z)]

def apply_choi(C, r):
    T = C * kron(I2, to_in(r).T)
    M = sp.Matrix(2, 2, lambda p, q: T[2 * p, 2 * q] + T[2 * p + 1, 2 * q + 1])
    return from_out(M)

Hd = lambda r: [r[0], r[1], -r[2], -r[3]]  # exact Hadamard: fixes m, negates d, e

def branch(setting, flag, r):
    C = CP if flag > 0 else CM
    return apply_choi(C, r) if setting == "X" else Hd(apply_choi(C, Hd(r)))

def plus_prob(setting, r):  # terminal plus probability on the operator r
    return sp.simplify(branch(setting, 1, r)[0])

PREPS = {
    "X+": [1, u, v, 0], "Z+": [1, u, -v, 0],
    "X-": [1, -u, -v, 0], "Z-": [1, -u, v, 0],
}
num = lambda x: sp.N(sp.simplify(x).subs(s, S_VAL), 12)

failures = []
def control(name, ok):
    print(f"  [{'green' if ok else 'FAILED'}] {name}")
    if not ok:
        failures.append(name)

def zero(x):
    return sp.simplify(sp.expand_complex(x)) == 0

# --- the instrument as reused (sanity: stated gains and responses) ---
print("instrument")
print("  s =", sp.N(S_VAL, 12), " a =", num(a), " b =", num(b), " kappa =", num(kappa))
control("E_X = (I + a s_m + b s_e)/2",
        all(zero(x - y) for x, y in zip(
            [plus_prob("X", r) for r in ([2, 0, 0, 0], [0, 2, 0, 0], [0, 0, 2, 0], [0, 0, 0, 2])],
            [1, a, 0, b])))
control("K_{m<-d} = K_{e<-m} = kappa, tr B(s_d) = 0, e-part of B(I) = 0",
        zero(branch("X", 1, [0, 0, 2, 0])[1] - kappa) and zero(branch("X", 1, [0, 2, 0, 0])[3] - kappa)
        and zero(branch("X", 1, [0, 0, 2, 0])[0]) and zero(branch("X", 1, [2, 0, 0, 0])[3]))

# --- arms ---
sm, sd, se = sp.symbols("sigma_m sigma_d sigma_e", real=True)
SIG = [1, sm, sd, se]

def arm(arm_name, sigma=SIG, leak=0, sigma_of=None):
    """h_i, q_i^t for t = X, Z; replacement R = (1-leak) tr(.) sigma + leak id."""
    out = {}
    for i, r in PREPS.items():
        tau = branch("X", 1, r)
        h = sp.simplify(tau[0])
        q = {}
        for t in ("X", "Z"):
            pass_q = plus_prob(t, tau)
            if arm_name == "pass":
                q[t] = pass_q
            else:
                sig = sigma_of(i, 1) if sigma_of else sigma
                q[t] = sp.simplify((1 - leak) * h * plus_prob(t, sig) + leak * pass_q)
        out[i] = (h, q)
    return out

def witness(A, t):
    return sp.simplify(A["X+"][1][t] * A["Z+"][0] - A["Z+"][1][t] * A["X+"][0])

def flag_summed_gap(arm_name, t, sigma=SIG):
    g = {}
    for i in ("X+", "Z+"):
        tot = 0
        for f in (1, -1):
            tau = branch("X", f, PREPS[i])
            tot += plus_prob(t, tau) if arm_name == "pass" else tau[0] * plus_prob(t, sigma)
        g[i] = sp.simplify(tot)
    return sp.simplify(g["X+"] - g["Z+"])

def rank_det(A, t):
    cols = ("X+", "Z+", "X-")
    M = sp.Matrix([[1, 1, 1], [A[c][0] for c in cols], [A[c][1][t] for c in cols]])
    return sp.simplify(M.det())

P = arm("pass")
R = arm("replace")
print("\nper-preparation counts (pass arm | replacement arm, sigma symbolic)")
for i in PREPS:
    h, q = P[i]
    print(f"  {i}: h = {num(h)}  q^X = {num(q['X'])}  q^Z = {num(q['Z'])}"
          f"   | q^X_R = h*({sp.simplify(R[i][1]['X'] / R[i][0])})")

W_pass = {t: witness(P, t) for t in ("X", "Z")}
W_rep = {t: witness(R, t) for t in ("X", "Z")}
hplus = P["X+"][0]
print("\nwitness q_X+ h_Z+ - q_Z+ h_X+")
for t in ("X", "Z"):
    print(f"  terminal {t}: pass = {sp.simplify(W_pass[t] / hplus)} * h = {num(W_pass[t])};"
          f"  replacement = {W_rep[t]}")
gap_pass = sp.simplify(P["X+"][1]["X"] - P["Z+"][1]["X"])
print("  pass gap q_X+ - q_Z+ (terminal X) =", sp.factor(gap_pass), "=", num(gap_pass))
print("  h_X+ = h_Z+ =", sp.simplify(hplus), "=", num(hplus), "; h_X- =", num(P["X-"][0]))
print("flag-summed terminal gap X+ minus Z+")
for t in ("X", "Z"):
    print(f"  terminal {t}: pass = {num(flag_summed_gap('pass', t))};"
          f"  replacement = {flag_summed_gap('replace', t)}")
print("terminal responses on sigma: p_X =", plus_prob("X", SIG), "; p_Z =", plus_prob("Z", SIG))

# --- controls ---
print("\ncontrols")
# positive control: first-read two-state classical construction
def classical_first(i):
    x = PREPS[i][1]
    return (1 + x) / 2 * (1 + a) / 2 + (1 - x) / 2 * (1 - a) / 2
control("two-state classical construction reproduces first X and Z read marginals (all four preparations)",
        all(zero(classical_first(i) - plus_prob(t, PREPS[i])) for i in PREPS for t in ("X", "Z")))
# the same construction reproduces the whole replacement arm when sigma lies in e-perp
def classical_replacement(i, t, sm_):
    return classical_first(i) * ((1 + sm_) / 2 * (1 + a) / 2 + (1 - sm_) / 2 * (1 - a) / 2)
control("two-state construction reproduces every replacement-arm count for sigma in e-perp",
        all(zero(classical_replacement(i, t, sm) - R[i][1][t].subs(se, 0)) for i in PREPS for t in ("X", "Z")))
# countercontrol: non-vacuity
control("pass gap equals (1-s^2)/24 = 0.02282498 (known value)",
        zero(gap_pass - (1 - s**2) / 24) and abs(num(gap_pass) - sp.Float("0.02282498")) < 5e-9)
control("pass flag-summed gap equals 2(1-s^2)/24 = 0.04564997",
        zero(flag_summed_gap("pass", "X") - (1 - s**2) / 12))
control("pass witness nonzero", num(W_pass["X"]) != 0)
ident = arm("replace", sigma_of=lambda i, f: [x / branch("X", f, PREPS[i])[0] for x in branch("X", f, PREPS[i])])
control("identity 'replacement' with sigma = actual post-read state reproduces the pass arm",
        all(zero(ident[i][1][t] - P[i][1][t]) for i in PREPS for t in ("X", "Z")))
d_pass, d_rep = rank_det(P, "X"), rank_det(R, "X")
control("rank test discriminates: det nonzero on pass arm, zero on replacement arm",
        num(d_pass) != 0 and d_rep == 0)
print("  rank det (pass, terminal X) =", sp.factor(d_pass), "=", num(d_pass))

# --- classical models (ii): persistent preparation tag ---
print("\nclassical tag models")
def tag_model(route, replaced):
    """Classical carrier state (i, flag); terminal conditional probability supplied from the pass arm.
    route='carrier': tag travels with the carrier; route='side': tag held by a side channel."""
    out = {}
    for i in PREPS:
        h = P[i][0]
        q = {}
        for t in ("X", "Z"):
            cond = P[i][1][t] / h
            if replaced and route == "carrier":
                cond = plus_prob(t, SIG)
            q[t] = sp.simplify(h * cond)
        out[i] = (h, q)
    return out
for route in ("carrier", "side"):
    Pt, Rt = tag_model(route, False), tag_model(route, True)
    same_pass = all(zero(Pt[i][1][t] - P[i][1][t]) for i in PREPS for t in ("X", "Z"))
    print(f"  tag on {route}: reproduces pass arm = {same_pass};"
          f" replacement witness = {num(witness(Rt, 'X'))}")
    control(f"tag-on-{route} model reproduces pass arm exactly", same_pass)
tag_carrier_rep = witness(tag_model("carrier", True), "X")
tag_side_rep = witness(tag_model("side", True), "X")

# --- robustness ---
print("\nrobustness")
eps = sp.Symbol("epsilon", nonnegative=True)
W_leak = witness(arm("replace", leak=eps), "X")
print("  leakage through switch, R = (1-eps) R_sigma + eps id: witness =",
      sp.simplify(W_leak / W_pass["X"]), "* W_pass")
delta_needed = sp.simplify(W_pass["X"] / hplus**2)
print("  preparation-dependent delivered state: |W| <= h_X+ h_Z+ * D_tr(sigma_X+, sigma_Z+);"
      " mimicking W_pass needs D_tr >=", num(delta_needed))
A_ = abs(num(P["Z+"][0] - P["X+"][0])); B_ = abs(num(P["X-"][1]["X"] - P["X+"][1]["X"]))
C_ = abs(num(P["X-"][0] - P["X+"][0])); E_ = abs(num(P["Z+"][1]["X"] - P["X+"][1]["X"]))
k1 = 2 * (A_ + B_ + C_ + E_)
eta = sp.nsolve(8 * sp.Symbol("x")**2 + k1 * sp.Symbol("x") - abs(num(d_pass)), sp.Symbol("x"), 0.001)
print("  uniform frequency error eta on each h, q keeping the rank det nonzero: eta <", sp.N(eta, 6))

# --- verdict (only over green controls) ---
print()
if failures:
    print("CONTROL FAILURE:", "; ".join(failures))
    print("no verdict")
    sys.exit(1)
rep_ok = all(W_rep[t] == 0 for t in ("X", "Z")) and all(
    zero(R[i][1][t] / R[i][0] - plus_prob(t, SIG)) for i in PREPS for t in ("X", "Z"))
iso_quant = zero(W_leak - eps * W_pass["X"])
cal_ok = zero(W_rep["X"])  # independent of sigma: a preparation-independent miscalibration of sigma leaves zero
mem_ok = not (num(tag_carrier_rep) == 0 and zero(W_rep["X"]))  # classical carrier memory matches both arms
links = [("replacement", rep_ok), ("isolation", iso_quant), ("calibration", cal_ok), ("memory bound", mem_ok)]
first = next((n for n, ok in links if not ok), None)
for n, ok in links:
    print(f"  link {n}: {'supplied in the model' if ok else 'not supplied by the model'}")
print("VERDICT (model): first unsupported link =", first)
print("  tag-on-carrier replacement witness =", num(tag_carrier_rep),
      "; tag-on-side replacement witness =", num(tag_side_rep))
