"""Exact controls for PREP-SHAPE-1060, plan section 7 step 1 and section 4.

CHSH scenario, settings x, y in {0, 1}, outcomes +1/-1. A deterministic response table is a
pair (q, r) with q(x, y) the first wing's outcome and r(x, y) the second wing's outcome; the
table is local when q does not depend on y and r does not depend on x, one-way when only r
depends on the remote setting. A law is a finite probability vector on tables, the same for
every setting pair (measurement independence). Arithmetic is exact in Q(sqrt 2), with no
floating point. Exit status 0 iff every control passes.
"""
from fractions import Fraction as F
from itertools import product
import sys


class Q2:
    """a + b*sqrt(2) with rational a, b."""

    def __init__(self, a, b=0):
        self.a, self.b = F(a), F(b)

    def _c(self, o):
        return o if isinstance(o, Q2) else Q2(o)

    def __add__(self, o):
        o = self._c(o)
        return Q2(self.a + o.a, self.b + o.b)

    __radd__ = __add__

    def __neg__(self):
        return Q2(-self.a, -self.b)

    def __sub__(self, o):
        return self + (-self._c(o))

    def __rsub__(self, o):
        return self._c(o) - self

    def __mul__(self, o):
        o = self._c(o)
        return Q2(self.a * o.a + 2 * self.b * o.b, self.a * o.b + self.b * o.a)

    __rmul__ = __mul__

    def inv(self):
        n = self.a * self.a - 2 * self.b * self.b
        return Q2(self.a / n, -self.b / n)

    def __truediv__(self, o):
        return self * self._c(o).inv()

    def __eq__(self, o):
        o = self._c(o)
        return self.a == o.a and self.b == o.b

    def sign(self):
        # exact sign of a + b sqrt2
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
        return (1 if a > 0 else -1) * ((d > 0) - (d < 0))

    def __ge__(self, o):
        return (self - o).sign() >= 0

    def __le__(self, o):
        return (self - o).sign() <= 0

    def __repr__(self):
        return f"{self.a}+{self.b}*sqrt2"


R2 = Q2(0, 1)
S = list(product((0, 1), repeat=2))  # setting pairs (x, y)
FAIL = []


def check(name, ok, detail=""):
    print(("PASS " if ok else "FAIL ") + name + (f"  [{detail}]" if detail else ""))
    if not ok:
        FAIL.append(name)


# All 256 deterministic response tables.
FUNCS = [dict(zip(S, v)) for v in product((1, -1), repeat=4)]
TABLES = [(q, r) for q in FUNCS for r in FUNCS]


def q_dep(q):
    return any(q[(x, 0)] != q[(x, 1)] for x in (0, 1))


def r_dep(r):
    return any(r[(0, y)] != r[(1, y)] for y in (0, 1))


def dep(t):
    return q_dep(t[0]) or r_dep(t[1])


def s_tab(t):
    q, r = t
    return q[0, 0] * r[0, 0] + q[0, 1] * r[0, 1] + q[1, 0] * r[1, 0] - q[1, 1] * r[1, 1]


def box(law):
    """law: list of (weight, table). Returns P[(x,y)][(a,b)]."""
    P = {s: {(a, b): Q2(0) for a in (1, -1) for b in (1, -1)} for s in S}
    for w, (q, r) in law:
        for s in S:
            P[s][(q[s], r[s])] = P[s][(q[s], r[s])] + w
    return P


def corr(P):
    return {s: sum((a * b * P[s][(a, b)] for (a, b) in P[s]), Q2(0)) for s in S}


def chsh(E):
    return E[0, 0] + E[0, 1] + E[1, 0] - E[1, 1]


def is_ns(P):
    ok = all(v >= 0 for s in S for v in P[s].values())
    ok &= all(sum(P[s].values(), Q2(0)) == 1 for s in S)
    for x in (0, 1):  # first wing's marginal independent of y
        for a in (1, -1):
            m = [sum((P[x, y][(a, b)] for b in (1, -1)), Q2(0)) for y in (0, 1)]
            ok &= m[0] == m[1]
    for y in (0, 1):
        for b in (1, -1):
            m = [sum((P[x, y][(a, b)] for a in (1, -1)), Q2(0)) for x in (0, 1)]
            ok &= m[0] == m[1]
    return ok


def p_dep(law):
    return sum((w for w, t in law if dep(t)), Q2(0))


def same_box(P1, P2):
    return all(P1[s][o] == P2[s][o] for s in S for o in P1[s])


def mix(c1, P1, c2, P2):
    return {s: {o: c1 * P1[s][o] + c2 * P2[s][o] for o in P1[s]} for s in S}


# --- C1 / L-a pointwise / C4 (exhaustive over 256 tables) ---
loc = [t for t in TABLES if not dep(t)]
oneway = [t for t in TABLES if r_dep(t[1]) and not q_dep(t[0])]
check("TABLES count 256, local 16, one-way 48", (len(TABLES), len(loc), len(oneway)) == (256, 16, 48))
check("C1 every local table has |s| <= 2", all(abs(s_tab(t)) <= 2 for t in loc))
check("L-a pointwise: |s(t)| <= 2 + 2*[t dependent] for all 256 tables",
      all(abs(s_tab(t)) <= 2 + 2 * dep(t) for t in TABLES))
check("C4 some dependent table reaches |s| = 4", max(abs(s_tab(t)) for t in TABLES if dep(t)) == 4)
check("L-c pointwise: some one-way table reaches |s| = 4", max(abs(s_tab(t)) for t in oneway) == 4)


def const(v):
    return {s: v for s in S}


def oneway_table(a, sign):
    """first wing outputs a for every setting; second outputs a*sign(x,y)."""
    return (const(a), {s: a * sign(*s) for s in S})


# --- C2 / L-c: each of the 8 PR boxes is a measurement-independent law on two one-way tables ---
ok_pr = True
for al, be, ga in product((0, 1), repeat=3):
    sg = lambda x, y, al=al, be=be, ga=ga: (-1) ** ((x * y + al * x + be * y + ga) % 2)
    law = [(Q2(F(1, 2)), oneway_table(a, sg)) for a in (1, -1)]
    P = box(law)
    E = corr(P)
    target = {s: {(a, b): Q2(F(1, 2)) if a * b == sg(*s) else Q2(0) for a in (1, -1) for b in (1, -1)} for s in S}
    ok_pr &= same_box(P, target) and is_ns(P)
    ok_pr &= all(r_dep(t[1]) and not q_dep(t[0]) for _, t in law)
check("C2/L-c each of the 8 PR boxes = uniform law on two one-way tables, NS, uniform marginals", ok_pr)

# --- L-b at the Tsirelson point: decomposition with PR weight (S-2)/2 = sqrt2 - 1 ---
e = R2 / 2  # 1/sqrt2
ET = {(0, 0): e, (0, 1): e, (1, 0): e, (1, 1): -e}
PT = {s: {(a, b): (1 + a * b * ET[s]) / 4 for a in (1, -1) for b in (1, -1)} for s in S}
check("TSI box is NS with CHSH 2 sqrt2", is_ns(PT) and chsh(corr(PT)) == 2 * R2)
w = (chsh(corr(PT)) - 2) / 2
check("TSI PR weight (S-2)/2 equals sqrt2 - 1", w == R2 - 1)
sg0 = lambda x, y: (-1) ** (x * y)
PRlaw = [(Q2(F(1, 2)), oneway_table(a, sg0)) for a in (1, -1)]
# local part: the eight deterministic local strategies listed, uniform
strategies = [(1, 1, 1, 1), (1, -1, 1, 1), (1, 1, 1, -1), (-1, 1, 1, -1)]  # (a0, a1, b0, b1)
loclaw = []
for (a0, a1, b0, b1) in strategies:
    for g in (1, -1):
        q = {(x, y): g * (a0, a1)[x] for (x, y) in S}
        r = {(x, y): g * (b0, b1)[y] for (x, y) in S}
        loclaw.append((Q2(F(1, 8)), (q, r)))
PL = box(loclaw)
check("TSI local part: law on 8 local tables with E = (1/2, 1/2, 1/2, -1/2), zero marginals, CHSH 2",
      all(not dep(t) for _, t in loclaw) and is_ns(PL)
      and corr(PL) == {(0, 0): Q2(F(1, 2)), (0, 1): Q2(F(1, 2)), (1, 0): Q2(F(1, 2)), (1, 1): Q2(F(-1, 2))}
      and chsh(corr(PL)) == 2)
law_T = [(c * (1 - w), t) for c, t in loclaw] + [(c * w, t) for c, t in PRlaw]
check("L-b TSI box = (1-w) local + w PR exactly, as a law on tables with p_dep = sqrt2 - 1",
      same_box(box(law_T), PT) and p_dep(law_T) == R2 - 1 and sum((c for c, _ in law_T), Q2(0)) == 1)
check("L-b least budget: L-a gives p_dep >= (2 sqrt2 - 2)/2 = sqrt2 - 1 at TSI, attained above",
      (2 * R2 - 2) / 2 == p_dep(law_T))

# --- Rigidity witness: shared-sign mixture, E11 = 1 - 2p ---
allplus = (const(1), const(1))
flip11 = lambda x, y: -1 if (x, y) == (1, 1) else 1
ok_rig = True
for p in (Q2(F(1, 4)), R2 - 1, Q2(1)):
    law = []
    for a in (1, -1):
        law.append(((1 - p) / 2, (const(a), const(a))))
        law.append((p / 2, oneway_table(a, flip11)))
    P = box(law)
    E = corr(P)
    ok_rig &= is_ns(P) and E[0, 0] == 1 and E[0, 1] == 1 and E[1, 0] == 1 and E[1, 1] == 1 - 2 * p
    ok_rig &= chsh(E) == 2 + 2 * p and p_dep(law) == p
check("RIG shared-sign mixture: NS, E00=E01=E10=1, E11 = 1-2p, CHSH = 2+2p = 2+2 p_dep (p = 1/4, sqrt2-1, 1)", ok_rig)

# --- Countercontrols: each must come out false, showing the checks above can fail ---
check("CC1 dropping the dependence budget fails: not all tables satisfy |s| <= 2",
      not all(abs(s_tab(t)) <= 2 for t in TABLES))
w_bad = Q2(F(1, 2))
law_bad = [(c * (1 - w_bad), t) for c, t in loclaw] + [(c * w_bad, t) for c, t in PRlaw]
check("CC2 a PR weight other than sqrt2 - 1 does not reproduce the TSI box", not same_box(box(law_bad), PT))
check("CC3 a single table whose second-wing outcome follows the remote setting is caught by is_ns as signalling",
      not is_ns(box([(Q2(1), (const(1), {s: (-1) ** s[0] for s in S}))])))

if __name__ == "__main__":
    print("RESULT", "ALL CONTROLS PASS" if not FAIL else "FAILED: " + ", ".join(FAIL))
    sys.exit(1 if FAIL else 0)
