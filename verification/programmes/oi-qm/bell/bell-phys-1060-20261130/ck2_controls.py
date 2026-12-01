#!/usr/bin/env python3
"""BELL-PHYS CK-2: exact known-answer controls (PLAN rev 1.2, section 5).

Small exact computations only (OQ-6): Fractions, exact arithmetic in Q(sqrt 2),
and arcsines restricted to the exact values asin(0), asin(+-1/sqrt2), asin(+-1)
in units of pi/4. No floating point decides any predicate. Standard library only.

Run:  python3 -I -B ck2_controls.py
Expected: one PASS line per predicate, then "ck2_controls: ALL PASS", exit 0.
"""
import itertools
import re
import sys
from fractions import Fraction as F

RESULTS = []


def check(name, ok, detail=""):
    RESULTS.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name + ((" : " + detail) if detail else ""))


S01 = (0, 1)
SETTINGS = [(x, y) for x in S01 for y in S01]


def chsh_from_E(E):
    return E[(0, 0)] + E[(0, 1)] + E[(1, 0)] - E[(1, 1)]


def correlators(P):
    """P[(x,y)] is a dict {(a,b): prob}; E_xy = P(a=b) - P(a!=b)."""
    return {s: sum(p if a == b else -p for (a, b), p in P[s].items()) for s in SETTINGS}


# Exact arithmetic in Q(sqrt 2): numbers a + b*sqrt2 with a, b Fractions.
class R2:
    __slots__ = ("a", "b")

    def __init__(self, a, b=0):
        self.a, self.b = F(a), F(b)

    def __add__(self, o):
        o = o if isinstance(o, R2) else R2(o)
        return R2(self.a + o.a, self.b + o.b)

    __radd__ = __add__

    def __neg__(self):
        return R2(-self.a, -self.b)

    def __sub__(self, o):
        return self + (-(o if isinstance(o, R2) else R2(o)))

    def __mul__(self, o):
        o = o if isinstance(o, R2) else R2(o)
        return R2(self.a * o.a + 2 * self.b * o.b, self.a * o.b + self.b * o.a)

    __rmul__ = __mul__

    def __eq__(self, o):
        o = o if isinstance(o, R2) else R2(o)
        return self.a == o.a and self.b == o.b

    def __hash__(self):
        return hash((self.a, self.b))

    def sign(self):
        # sign of a + b*sqrt2, exactly
        a, b = self.a, self.b
        if b == 0:
            return (a > 0) - (a < 0)
        if a == 0:
            return (b > 0) - (b < 0)
        if a > 0 and b > 0:
            return 1
        if a < 0 and b < 0:
            return -1
        # opposite signs: compare a^2 with 2 b^2
        d = a * a - 2 * b * b
        return ((a > 0) - (a < 0)) * ((d > 0) - (d < 0))

    def __repr__(self):
        return f"{self.a}+{self.b}*sqrt2"


SQRT2 = R2(0, 1)
INV_SQRT2 = R2(0, F(1, 2))


# ---------------------------------------------------------------------------
# K-L (a) and K-OBS: the 16 deterministic local tables, CHSH in [-2, 2].
vals = set()
for qa in itertools.product((1, -1), repeat=2):
    for rb in itertools.product((1, -1), repeat=2):
        E = {(x, y): F(qa[x] * rb[y]) for (x, y) in SETTINGS}
        vals.add(chsh_from_E(E))
check("K-L(a) the 16 deterministic local tables have CHSH in {-2, 2}; max |CHSH| = 2",
      vals == {F(-2), F(2)}, f"values {sorted(vals)}")


# ---------------------------------------------------------------------------
# PR box: P(a,b|x,y) = 1/2 if a xor b = x*y, else 0.
def pr(x, y):
    return {(a, b): (F(1, 2) if (a ^ b) == (x & y) else F(0)) for a in S01 for b in S01}


PR = {s: pr(*s) for s in SETTINGS}
marg_ok = all(sum(p for (a, b), p in PR[s].items() if a == 1) == F(1, 2)
              and sum(p for (a, b), p in PR[s].items() if b == 1) == F(1, 2) for s in SETTINGS)
check("PR-DEF the PR box has uniform marginals for every (x,y) and CHSH = 4",
      marg_ok and chsh_from_E(correlators(PR)) == 4)


# ---------------------------------------------------------------------------
# K-PR: van Dam protocol, N = 2, m = 1. Alice inputs a0 xor a1 into the box,
# gets A, sends a0 xor A; Bob inputs K, gets B, outputs beta = msg xor B.
def pr_outcomes(x, y):
    return [((a, b), p) for (a, b), p in pr(x, y).items() if p > 0]


def mi_binary(joint):
    """Exact test that I(X:Y) = 1 bit for uniform binary X: Y determines X."""
    px = {x: sum(p for (xx, _), p in joint.items() if xx == x) for x in S01}
    determined = all(not (joint.get((0, y), 0) > 0 and joint.get((1, y), 0) > 0) for y in S01)
    return px == {0: F(1, 2), 1: F(1, 2)} and determined


ic_terms = []
for K in S01:
    joint = {}
    for a0, a1 in itertools.product(S01, repeat=2):
        for (A, B), p in pr_outcomes(a0 ^ a1, K):
            beta = (a0 ^ A) ^ B
            aK = (a0, a1)[K]
            joint[(aK, beta)] = joint.get((aK, beta), 0) + F(1, 4) * p
    ic_terms.append(mi_binary(joint))
check("K-PR with one PR box and one bit Bob reads either of Alice's two bits: I(a_0:beta|K=0) = I(a_1:beta|K=1) = 1, IC sum 2 > m = 1",
      all(ic_terms))


# ---------------------------------------------------------------------------
# K-PR-NTCC: inner product of n = 3 bits with PR boxes and one bit of communication.
n = 3
ok_ip = True
for xs in itertools.product(S01, repeat=n):
    for ys in itertools.product(S01, repeat=n):
        target = sum(a & b for a, b in zip(xs, ys)) % 2
        # every joint outcome of the n boxes
        branches = [pr_outcomes(xs[i], ys[i]) for i in range(n)]
        for combo in itertools.product(*branches):
            msg = 0
            bob = 0
            for (A, B), _ in combo:
                msg ^= A
                bob ^= B
            if (msg ^ bob) != target:
                ok_ip = False
# classical countercontrol: no deterministic one-way one-bit protocol computes IP_2 on all inputs
inputs2 = list(itertools.product(S01, repeat=2))
classical_ok = False
for f_alice in itertools.product(S01, repeat=4):
    for g_bob in itertools.product(S01, repeat=8):
        good = True
        for ix, xs in enumerate(inputs2):
            for iy, ys in enumerate(inputs2):
                if g_bob[2 * iy + f_alice[ix]] != (xs[0] & ys[0]) ^ (xs[1] & ys[1]):
                    good = False
                    break
            if not good:
                break
        if good:
            classical_ok = True
check("K-PR-NTCC PR boxes compute the 3-bit inner product with one bit on all 64 inputs; no deterministic one-bit one-way protocol computes the 2-bit inner product",
      ok_ip and not classical_ok)


# ---------------------------------------------------------------------------
# K-PR-NANLC: nonlocal AND of z1 = x1 xor y1, z2 = x2 xor y2, uniform.
def nlc_success(alice, bob):
    s = F(0)
    for x1, x2, y1, y2 in itertools.product(S01, repeat=4):
        z = (x1 ^ y1) & (x2 ^ y2)
        if (alice[2 * x1 + x2] ^ bob[2 * y1 + y2]) == z:
            s += F(1, 16)
    return s


best = max(nlc_success(al, bo) for al in itertools.product(S01, repeat=4) for bo in itertools.product(S01, repeat=4))
# PR protocol: z1 z2 = x1x2 xor y1y2 xor x1y2 xor y1x2; two boxes for the cross terms.
pr_ok = True
for x1, x2, y1, y2 in itertools.product(S01, repeat=4):
    z = (x1 ^ y1) & (x2 ^ y2)
    for (A1, B1), _ in pr_outcomes(x1, y2):
        for (A2, B2), _ in pr_outcomes(x2, y1):   # Alice inputs x2, Bob inputs y1
            a = (x1 & x2) ^ A1 ^ A2
            b = (y1 & y2) ^ B1 ^ B2
            if (a ^ b) != z:
                pr_ok = False
check("K-PR-NANLC classical deterministic optimum for nonlocal AND is 3/4; two PR boxes give success 1",
      best == F(3, 4) and pr_ok, f"classical optimum {best}")


# ---------------------------------------------------------------------------
# Exact arcsines in units of pi/4 on {0, +-1/sqrt2, +-1}.
def asin_q(e):
    table = {R2(0): 0, INV_SQRT2: 1, -INV_SQRT2: -1, R2(1): 2, R2(-1): -2}
    for k, v in table.items():
        if e == k:
            return v
    raise ValueError(e)


def tlm_ok(E):
    """Masanes's four inequalities: |sum of asin with one minus sign| <= pi (= 4 units)."""
    a = [asin_q(E[s]) for s in SETTINGS]
    for minus in range(4):
        tot = sum(-v if i == minus else v for i, v in enumerate(a))
        if abs(tot) > 4:
            return False
    return True


E_pr = {s: R2(1 if s != (1, 1) else -1) for s in SETTINGS}
pr_chsh = E_pr[(0, 0)] + E_pr[(0, 1)] + E_pr[(1, 0)] - E_pr[(1, 1)]
check("K-PR-ML the PR correlators give CHSH = 4 > 2 sqrt2 (16 > 8) and violate Masanes's inequality (asin sum 2 pi > pi)",
      pr_chsh == R2(4) and (pr_chsh - 2 * SQRT2).sign() == 1 and not tlm_ok(E_pr))


# ---------------------------------------------------------------------------
# K-TSI: the Tsirelson box from |Phi+> with A0=Z, A1=X, B0=(Z+X)/sqrt2, B1=(Z-X)/sqrt2.
def mat(rows):
    return [[x if isinstance(x, R2) else R2(x) for x in r] for r in rows]


def kron(A, B):
    return [[A[i // 2][j // 2] * B[i % 2][j % 2] for j in range(4)] for i in range(4)]


def mv(M, v):
    return [sum((M[i][j] * v[j] for j in range(len(v))), R2(0)) for i in range(len(M))]


def dot(u, v):
    return sum((a * b for a, b in zip(u, v)), R2(0))


Z = mat([[1, 0], [0, -1]])
X = mat([[0, 1], [1, 0]])
A = [Z, X]
B = [[[INV_SQRT2 * (Z[i][j] + X[i][j]) for j in range(2)] for i in range(2)],
     [[INV_SQRT2 * (Z[i][j] - X[i][j]) for j in range(2)] for i in range(2)]]
phi = [INV_SQRT2, R2(0), R2(0), INV_SQRT2]           # (|00> + |11>)/sqrt2
E_q = {(x, y): dot(phi, mv(kron(A[x], B[y]), phi)) for (x, y) in SETTINGS}
norm_ok = dot(phi, phi) == R2(1)
expected = {(0, 0): INV_SQRT2, (0, 1): INV_SQRT2, (1, 0): INV_SQRT2, (1, 1): -INV_SQRT2}
q_chsh = E_q[(0, 0)] + E_q[(0, 1)] + E_q[(1, 0)] - E_q[(1, 1)]
check("K-TSI qubit correlators are (1,1,1,-1)/sqrt2 exactly; CHSH = 2 sqrt2; Masanes's inequality holds with equality",
      norm_ok and E_q == expected and q_chsh == 2 * SQRT2 and tlm_ok(E_q),
      f"CHSH = {q_chsh}")


# ---------------------------------------------------------------------------
# K-ISO direction 1: E > 1/sqrt2 => IC violated. With N = 2^n and P_K = (1+E^n)/2,
# I = 2^n (1 - h(P_K)) >= (2E^2)^n / (2 ln 2) (series bound 1-h((1+t)/2) >= t^2/(2 ln 2)).
# ln 2 < 7/10 because exp(7/10) > sum_{k<=8} (7/10)^k / k! > 2. So (2E^2)^n > 7/5 suffices.
exp_lower = sum(F(7, 10) ** k / F(__import__("math").factorial(k)) for k in range(9))
ln2_ok = exp_lower > 2
iso_ok = True
iso_detail = []
for E in (F(3, 4), F(4, 5), F(1)):
    above = 2 * E * E > 1                              # E > 1/sqrt2
    nmin = next(m for m in range(1, 200) if (2 * E * E) ** m > F(7, 5))
    iso_detail.append(f"E={E}: n={nmin}")
    iso_ok = iso_ok and above
# direction 2: E <= 1/sqrt2 => the isotropic box is lambda*Tsirelson + (1-lambda)*noise,
# lambda = sqrt2 * E in [0,1], P(a xor b = xy) = (1 + lambda/sqrt2)/2 = (1+E)/2.
conv_ok = True
for E in (F(0), F(1, 2), F(7, 10)):
    lam = SQRT2 * R2(E)
    in_range = (lam.sign() >= 0) and ((R2(1) - lam).sign() >= 0)
    p_mix = R2(F(1, 2)) + R2(F(1, 2)) * lam * INV_SQRT2
    conv_ok = conv_ok and in_range and p_mix == R2((1 + E) / 2)
check("K-ISO E>1/sqrt2: an n with (2E^2)^n > 7/5 exists (ln2 < 7/10 certified), so IC is violated; E<=1/sqrt2: the box is a Tsirelson-white-noise mixture, hence quantum",
      ln2_ok and iso_ok and conv_ok, "; ".join(iso_detail))


# ---------------------------------------------------------------------------
# K-TLM: local deterministic correlators satisfy Masanes's inequality; PR does not.
loc_ok = all(tlm_ok({(x, y): R2(qa[x] * rb[y]) for (x, y) in SETTINGS})
             for qa in itertools.product((1, -1), repeat=2) for rb in itertools.product((1, -1), repeat=2))
check("K-TLM Masanes's arcsine inequality holds on all 16 local tables and on the Tsirelson correlators, fails on PR",
      loc_ok and tlm_ok(E_q) and not tlm_ok(E_pr))


# ---------------------------------------------------------------------------
# K-OIPR: the exact finite bijective instance (PLAN section 5; EVIDENCE section 2).
STATES = list(itertools.product(S01, repeat=4))      # (c1, b, rA, rB)


def phi_map(s):
    c1, b, rA, rB = s
    return (c1, b ^ (rA & rB), rA, rB)


def IA(x):
    return lambda s: (s[0], s[1], s[2] ^ x, s[3])


def IB(y):
    return lambda s: (s[0], s[1], s[2], s[3] ^ y)


def is_bij(f):
    return len({f(s) for s in STATES}) == len(STATES)


bij = is_bij(phi_map) and all(is_bij(IA(x)) and is_bij(IB(y)) for x in S01 for y in S01)
prior = {(c, c, 0, 0): F(1, 2) for c in S01}
oi_ok = True
for x, y in SETTINGS:
    law = {}
    for s, p in prior.items():
        t = phi_map(IB(y)(IA(x)(s)))
        law[(t[0], t[1])] = law.get((t[0], t[1]), 0) + p
    full = {(a, b): law.get((a, b), F(0)) for a in S01 for b in S01}
    oi_ok = oi_ok and full == pr(x, y)
reads_both = (phi_map((0, 0, 1, 1))[1] != phi_map((0, 0, 1, 0))[1]) and \
    (phi_map((0, 0, 1, 1))[1] != phi_map((0, 0, 0, 1))[1])
check("K-OIPR phi and the four setting interventions are bijections of the 16 states; every (x,y) gives the PR box with uniform marginals; phi reads both setting registers",
      bij and oi_ok and reads_both)


# ---------------------------------------------------------------------------
# K-IMP: mechanical D-IMP-B screen (PLAN section 3.2), on planted and clean texts.
T_RE = re.compile(r"tsirelson|2\s*√\s*2|2 sqrt ?2|quantum set|\bnpa\b|uffink|\btlm\b|quantum correlations|"
                  r"quantum chsh|reproduc\w* (?:of )?(?:the )?quantum|reproduc\w* qm", re.I)
K_RE = re.compile(r"hilbert space|tensor product of hilbert|operator algebra|commuting observables|projector|"
                  r"\bpovm|kraus|density operator|born rule|trace rule|von neumann entropy|"
                  r"positive[- ]semidefinite|maximal cone|max cone|quantum mechanics holds", re.I)


def dimp(d):
    fired = []
    if T_RE.search(d.get("motivation", "")):
        fired.append("a")
    for role in ("statement", "formalization", "motivation", "bounding_premise", "oi_premise"):
        if K_RE.search(d.get(role, "")):
            fired.append("b")
            break
    if d.get("dossier_commit_order", 0) > d.get("first_eval_commit_order", 10 ** 9):
        fired.append("c")
    return sorted(set(fired))


planted = {
    "P-TUNE": ({"statement": "correlations obey the Uffink inequality",
                "motivation": "because it reproduces the quantum CHSH maximum"}, ["a"]),
    "P-LQM": ({"statement": "local quantum mechanics holds on each wing: a Hilbert space and every local POVM for each party",
               "motivation": "local physics is as observed"}, ["b"]),
    "P-LATE": ({"statement": "a test principle", "motivation": "a test motivation",
                "dossier_commit_order": 5, "first_eval_commit_order": 4}, ["c"]),
}
clean = {
    "NS": {"statement": "the marginal law of each party is independent of the other parties' settings",
           "motivation": "a local setting choice cannot be read off at a distance"},
    "LO": {"statement": "events involving different outcomes of the same local measurement must be exclusive, or orthogonal",
           "motivation": "exclusivity of a measurement's outcomes"},
    "K-TSI-benchmark": {"statement": "no-signalling", "motivation": "none",
                        "benchmark": "the Tsirelson box from a density operator on a Hilbert space with projector measurements; von Neumann entropy in the proof that quantum theory satisfies IC"},
}
imp_ok = all(dimp(d) == exp for d, exp in planted.values()) and all(dimp(d) == [] for d in clean.values())
check("K-IMP D-IMP-B fires (a), (b), (c) on P-TUNE, P-LQM, P-LATE and stays silent on NS, LO and the K-TSI benchmark",
      imp_ok, "; ".join(f"{k}:{dimp(d)}" for k, (d, _) in planted.items()) + "; " +
      "; ".join(f"{k}:{dimp(d)}" for k, d in clean.items()))


# ---------------------------------------------------------------------------
# K-EMP and the section 4.7 data table. Values as read first-hand (CK-2 record).
decisive = [  # (record, S_obs, sigma)
    ("Storz et al. 2023", F("2.0747"), F("0.0033")),
    ("Rosenfeld et al. 2017", F("2.221"), F("0.033")),
    ("Hensen et al. 2015", F("2.42"), F("0.20")),
]
decisive.sort(key=lambda r: r[2])
decisive = decisive[:3]
K = 5


def empirical(S_P):
    if any(S_P < s - K * sg for _, s, sg in decisive):
        return "REJECTED-EMPIRICAL"
    if all(S_P >= s for _, s, _ in decisive):
        return "NOT-REJECTED"
    return "EMPIRICAL-UNDECIDED"


cuts = {r: s - K * sg for r, s, sg in decisive}
# S_P = 2 sqrt2 is NOT-REJECTED iff 2 sqrt2 >= S_obs for every decisive test, i.e. 8 >= S_obs^2.
check("K-EMP S_P = 2 is REJECTED-EMPIRICAL on the decisive table; S_P = 2 sqrt2 is NOT-REJECTED (8 >= S_obs^2 for all)",
      empirical(F(2)) == "REJECTED-EMPIRICAL" and all(F(8) >= s * s for _, s, _ in decisive),
      "cuts " + ", ".join(f"{r}: {c}" for r, c in cuts.items()))
check("K-EMP-ALONE Hensen et al. alone would not discriminate S_P = 2 (cut 1.42 < 2)",
      F("2.42") - 5 * F("0.20") < 2)


failed = [n for n, ok in RESULTS if not ok]
if failed:
    print(f"ck2_controls: {len(failed)} FAILURE(S): {failed}")
    sys.exit(1)
print("ck2_controls: ALL PASS")
