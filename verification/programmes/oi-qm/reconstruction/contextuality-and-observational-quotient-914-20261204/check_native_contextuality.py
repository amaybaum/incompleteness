#!/usr/bin/env python3
"""Native parity-oblivious multiplexing: exact E and S_max in arms L and N.

Executes the accepted plan 01-NATIVE-CONTEXTUALITY-PLAN.md of this directory
(blob 9d9c86b3). Standard library only; every probability is an exact integer ratio.

Exit status: 0 = every control green and every value equals the recorded result;
2 = every value equals the recorded result and a preregistered control is red
(verdict void); 1 = a value differs from the recorded result or an internal check fails.
Usage: python3 check_native_contextuality.py
"""
import hashlib
import itertools
import json
import random
import sys
import time
from collections import defaultdict
from fractions import Fraction
from math import gcd

T0 = time.time()
FAIL, RED, OUT = [], [], {}


def check(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("  INTERNAL CHECK FAILED:", msg)


# ---------------------------------------------------------------------------------
# K7: preregistered layout, encoding list and deadlines, digested before any E/score
# ---------------------------------------------------------------------------------
HYP = [(f, c) for f in range(1, 16) for c in (0, 1)]     # {b : f.b = c}, bit j of f <-> b_j
MEMB = [[int(bin(f & b).count("1") % 2 == c) for b in range(16)] for f, c in HYP]
ZP, ZM, XP, XM = (HYP.index(x) for x in ((1, 0), (1, 1), (4, 0), (4, 1)))
REF = (ZP, XP, XM, ZM)          # labels in order 00, 01, 10, 11 (a = (a0, a1))
CONST = (ZP, ZP, ZP, ZP)        # label-independent carrier law (countercontrol)
LAYOUT = {
    "arm_L": {"rule": "u'_x=u_{x-1}+u_{x+1}+v_x, v'_x=u_x over F2", "L": 8, "R": [4],
              "Sigma": [0], "label": ["u0", "v0"], "carriers": ["u3", "v3", "u5", "v5"],
              "t_R": 3},
    "arm_N": {"rule": "x(t+1)=floor((x_{i-1}(t)+x_{i+1}(t)+1)/2)-x_i(t-1) mod 4",
              "L": 5, "q": 4, "cell": "(previous,current)", "R": [0], "Sigma": [2],
              "label": ["prev2 mod 2", "cur2 mod 2"],
              "carriers": ["prev1 mod 2", "cur1 mod 2", "prev4 mod 2", "cur4 mod 2"],
              "t_R": 1},
    "hyperplanes": [list(h) for h in HYP], "carrier_bit_j": "j-th listed carrier",
    "list": "itertools.product(range(30), repeat=4) over labels 00,01,10,11",
    "reference": list(REF),
}
lay = json.dumps(LAYOUT, sort_keys=True, separators=(",", ":")).encode()
lst = hashlib.sha256()
for q in itertools.product(range(30), repeat=4):
    lst.update(bytes(q))
K7 = hashlib.sha256(hashlib.sha256(lay).digest() + lst.digest()).hexdigest()
print("K7 layout digest  ", hashlib.sha256(lay).hexdigest())
print("K7 list digest    ", lst.hexdigest())
print("K7 digest         ", K7)
OUT["K7"] = K7

# ---------------------------------------------------------------------------------
# Exact row spaces over Q (rows: integer counts on the 64 classes 16*label + b)
# ---------------------------------------------------------------------------------


class RowSpace:
    def __init__(self):
        self.piv, self.R, self._m = [], [], None

    def _cache(self):
        if self._m is None:
            m = []
            for j in (j for j in range(64) if j not in self.piv):
                col = [r[j] for r in self.R]
                D = 1
                for x in col:
                    D = D * x.denominator // gcd(D, x.denominator)
                m.append((j, D, [int(x * D) for x in col]))
            self._m = m
        return self._m

    def member(self, v):
        return all(D * v[j] == sum(v[p] * c for p, c in zip(self.piv, cs))
                   for j, D, cs in self._cache())

    def add(self, v):
        if self.member(v):
            return
        w = [Fraction(x) for x in v]
        for p, r in zip(self.piv, self.R):
            if w[p]:
                f = w[p]
                w = [x - f * y for x, y in zip(w, r)]
        j = next(i for i, x in enumerate(w) if x)
        w = [x / w[j] for x in w]
        self.R = [[x - r[j] * y for x, y in zip(r, w)] for r in self.R] + [w]
        self.piv.append(j)
        self._m = None


def rowspace(rows):
    S = RowSpace()
    for v in rows:
        S.add(v)
    return S


def proj(rows, a, h):            # sum of each row over label a and b in hyperplane h
    return tuple(sum(r[16 * a + b] for b in range(16) if MEMB[h][b]) for r in rows)


def vadd(x, y):
    return tuple(i + j for i, j in zip(x, y))


# ---------------------------------------------------------------------------------
# Receiver automaton: observation OBS[s]; overwrite-and-update NXT[w][s]
# ---------------------------------------------------------------------------------


def leaf_rows(OBS, NXT, CLS, nobs, nstates):
    """Every open-loop (write word, observation record) -> class counts."""
    out = {}

    def rec(cur, recs, k, word):
        recs = [r + (OBS[x],) for r, x in zip(recs, cur)]
        if k == nobs - 1:
            D = defaultdict(lambda: [0] * 64)
            for r, s0 in zip(recs, range(nstates)):
                D[r][CLS[s0]] += 1
            for r, v in D.items():
                out[word, r] = v
            return
        for w in range(len(NXT)):
            rec([NXT[w][x] for x in cur], recs, k + 1, word + (w,))
    rec(list(range(nstates)), [()] * nstates, 0, ())
    return out


def k3_check(leaves, name):      # every assigned trial has exactly one record per word
    tot = defaultdict(lambda: [0] * 64)
    for (w, r), v in leaves.items():
        tot[w] = [x + y for x, y in zip(tot[w], v)]
    check(all(v == [1024] * 64 for v in tot.values()), f"K3 {name}: denominators")


def tree_from_leaves(leaves, nobs):
    """Adaptive policy tree: observe, then choose the next write, ..., then guess."""
    idx = {k: i for i, k in enumerate(leaves)}

    def build(word, rec):
        k = len(rec)
        if k == nobs:
            return ("leaf", idx[word, rec], 1)
        obs = sorted({r[k] for (w, r) in leaves if w[:len(word)] == word and r[:k] == rec})
        kids = []
        for o in obs:
            r2 = rec + (o,)
            if k + 1 == nobs:
                kids.append(build(word, r2))
            else:
                ws = sorted({w[k] for (w, r) in leaves if w[:k] == word and r[:k + 1] == r2})
                kids.append(("max", [build(word + (x,), r2) for x in ws]))
        return ("sum", kids)
    return build((), ()), list(leaves.values())


def tree_value(node, V):
    """V[i] = (s00, s01, s10, s11) for leaf i; returns (query-0 sum, query-1 sum)."""
    if node[0] == "leaf":
        s, m = V[node[1]], node[2]
        return m * max(s[0] + s[1], s[2] + s[3]), m * max(s[0] + s[2], s[1] + s[3])
    vals = [tree_value(c, V) for c in node[1]]
    if node[0] == "sum":
        return sum(v[0] for v in vals), sum(v[1] for v in vals)
    return max(v[0] for v in vals), max(v[1] for v in vals)


DEN = 2 * 4 * 8 * 1024           # queries x labels x hyperplane size x class size


def survey(Srows, tree, rows, first_check):
    """All 810,000 encodings: E, first check, max S_max (over E-holding and over all)."""
    P = {(a, h): proj(Srows, a, h) for a in range(4) for h in range(30)}
    ids = {}
    ev = {(x, y): ids.setdefault(vadd(P[0, x], P[3, y]), len(ids))
          for x in range(30) for y in range(30)}
    od = {(x, y): ids.setdefault(vadd(P[1, x], P[2, y]), len(ids))
          for x in range(30) for y in range(30)}
    bl = {}
    bev = {(x, y): bl.setdefault(vadd(MEMB[x], MEMB[y]), len(bl))
           for x in range(30) for y in range(30)}
    if tree is not None:
        G = {(a, h): proj(rows, a, h) for a in range(4) for h in range(30)}
        gid = {}
        K = {(a, h): gid.setdefault((a, G[a, h]), len(gid)) for a in range(4) for h in range(30)}
        memo = {}
    nE = nFC = 0
    bestE = bestA = None
    for h0, h1, h2, h3 in itertools.product(range(30), repeat=4):
        E = ev[h0, h3] == od[h1, h2]
        if E:
            nE += 1
            nFC += first_check and bev[h0, h3] != bev[h1, h2]
        if tree is not None:
            key = (K[0, h0], K[1, h1], K[2, h2], K[3, h3])
            s = memo.get(key)
            if s is None:
                V = list(zip(G[0, h0], G[1, h1], G[2, h2], G[3, h3]))
                s = memo[key] = sum(tree_value(tree, V))
            bestA = s if bestA is None or s > bestA else bestA
            if E:
                bestE = s if bestE is None or s > bestE else bestE
    fr = (lambda s: None if s is None else Fraction(s, DEN))
    return nE, nFC, fr(bestE), fr(bestA)


def enc_value(tree, rows, enc):
    V = list(zip(*(proj(rows, a, enc[a]) for a in range(4))))
    return Fraction(sum(tree_value(tree, V)), DEN)


def adaptive_value(OBS, NXT, CLS, nobs, nstates, wt, parity=False):
    """Exact optimum over adaptive receivers by direct search over the full state set.
    wt[c]: integer weight of class c. parity=True guesses the label parity instead."""
    st = [s for s in range(nstates) if wt[CLS[s]]]

    def leaf(group):
        s = [0, 0, 0, 0]
        for x0 in group:
            c = CLS[x0]
            s[c >> 4] += abs(wt[c])
        if parity:
            v = max(s[0] + s[3], s[1] + s[2])
            return v, v
        return max(s[0] + s[1], s[2] + s[3]), max(s[0] + s[2], s[1] + s[3])

    def node(cur, ini, k):
        groups = defaultdict(list)
        for x, i in zip(cur, ini):
            groups[OBS[x]].append((x, i))
        v0 = v1 = 0
        for g in groups.values():
            gi = [i for x, i in g]
            if k == nobs - 1:
                a, b = leaf(gi)
            else:
                a = b = -1
                for w in range(len(NXT)):
                    c0, c1 = node([NXT[w][x] for x, i in g], gi, k + 1)
                    a, b = max(a, c0), max(b, c1)
            v0, v1 = v0 + a, v1 + b
        return v0, v1
    v0, v1 = node(st, st, 0)
    return Fraction(v0, 4 * 8 * 1024) if parity else Fraction(v0 + v1, DEN)


def wts(enc, sign=False):
    return [((1 if a in (0, 3) else -1) if sign else 1) * MEMB[enc[a]][b]
            for a in range(4) for b in range(16)]


def dvec(enc):                   # even-minus-odd mixture difference (scaled by 16)
    return wts(enc, sign=True)


def annihilates(S, d):
    return all(sum(x * y for x, y in zip(r, d)) == 0 for r in S.R)


def ringd(x, y, n):
    return min((x - y) % n, (y - x) % n)


# ---------------------------------------------------------------------------------
# Arm L: Main's F2 update on a ring of 8; R={4}, Sigma={0}, carriers u3,v3,u5,v5
# ---------------------------------------------------------------------------------
print("\n== Arm L ==")
NL = 1 << 16                    # state s = u | v << 8, bit x <-> site x


def stepL(s):
    u, v = s & 0xFF, s >> 8
    return ((((u << 1) | (u >> 7)) ^ ((u >> 1) | (u << 7)) ^ v) & 0xFF) | (u << 8)


def clsL(s):
    u, v = s & 0xFF, s >> 8
    b = ((u >> 3) & 1) | ((v >> 3) & 1) << 1 | ((u >> 5) & 1) << 2 | ((v >> 5) & 1) << 3
    return (2 * (u & 1) + (v & 1)) * 16 + b


STEP_L = [stepL(s) for s in range(NL)]
CLS_L = [clsL(s) for s in range(NL)]
OBS_L = [((s >> 4) & 1) * 2 + ((s >> 12) & 1) for s in range(NL)]
NXT_L = [[STEP_L[(s & ~0x1010) | (w >> 1) << 4 | (w & 1) << 12] for s in range(NL)]
         for w in range(4)]
check(len(set(STEP_L)) == NL, "K1 arm L: update not a bijection")
check(all(CLS_L.count(c) == 1024 for c in range(64)), "K1 arm L: class sizes")
tR_L = max(t for t in range(9) if ringd(0, 4, 8) > t >= max(ringd(3, 4, 8), ringd(5, 4, 8)))
check(tR_L == 3, "arm L: t_R differs from 3")

# Lemma Q: lambda_t = undisturbed reads y_0..y_t; rows = class counts per lambda value
lam, cur, LROWS = [()] * NL, list(range(NL)), []
for t in range(9):
    lam = [l + (OBS_L[x],) for l, x in zip(lam, cur)]
    D = defaultdict(lambda: [0] * 64)
    for i in range(NL):
        D[lam[i]][CLS_L[i]] += 1
    comp = defaultdict(int)
    for v in D.values():
        comp[tuple(v)] += 1
    rows = [list(r) for r in comp]
    LROWS.append((rows, ("sum", [("leaf", i, comp[tuple(r)]) for i, r in enumerate(rows)])))
    cur = [STEP_L[x] for x in cur]

# Exhaustive control of Lemma Q at t <= t_R: span of all write-policy rows = lambda span,
# and the adaptive optimum by direct search equals the lambda value on sampled encodings.
SAMPLES = [REF, CONST, (2, 9, 17, 28), (5, 22, 13, 1)]
for t in range(tR_L + 1):
    leaves = leaf_rows(OBS_L, NXT_L, CLS_L, t + 1, NL)
    k3_check(leaves, f"arm L t={t}")
    Sb, Sl = rowspace(leaves.values()), rowspace(LROWS[t][0])
    check(len(Sb.piv) == len(Sl.piv) and all(Sb.member(r) for r in Sl.R),
          f"Lemma Q arm L t={t}: write-policy span differs from lambda span")
    for enc in SAMPLES:
        check(adaptive_value(OBS_L, NXT_L, CLS_L, t + 1, NL, wts(enc))
              == enc_value(LROWS[t][1], LROWS[t][0], enc),
              f"Lemma Q arm L t={t} enc={enc}: adaptive optimum differs")
# the same span check at the cone arrival t=4 (label site first inside B(R,t))
leaves = leaf_rows(OBS_L, NXT_L, CLS_L, 5, NL)
check(rowspace(leaves.values()).piv.__len__() == len(rowspace(LROWS[4][0]).piv)
      and all(rowspace(LROWS[4][0]).member(v) for v in leaves.values()),
      "Lemma Q arm L t=4: write-policy rows outside the lambda span")
del leaves
print(f"  Lemma Q controls at t=0..{tR_L} and t=4 [{time.time() - T0:.0f}s]")

TAB = {"L": [], "N": []}
for t in range(9):
    rows, tree = LROWS[t]
    S = rowspace(rows)
    nE, nFC, bE, bA = survey(S.R, tree, rows, 1 <= t <= tR_L)
    lab = any(r[16 * a + b] != r[b] for r in rows for a in range(4) for b in range(16))
    TAB["L"].append(dict(t=t, rank=len(S.piv), label=lab, nE=nE, nFC=nFC, maxSE=bE,
                         maxS=bA, refE=annihilates(S, dvec(REF)),
                         refS=enc_value(tree, rows, REF), constE=annihilates(S, dvec(CONST))))

# ---------------------------------------------------------------------------------
# Arm N: 1D rounded rule, L=5, q=4, cells (previous, current); R={0}, Sigma={2}
# ---------------------------------------------------------------------------------
print(f"\n== Arm N == [{time.time() - T0:.0f}s]")


def ring_step(cells, n=5):       # full-ring update on [(p, c)] * n
    return [(cells[i][1], ((cells[i - 1][1] + cells[(i + 1) % n][1] + 1) // 2 - cells[i][0]) % 4)
            for i in range(n)]


# K1: exhaustive bijectivity on the 4^10 ring states
seen = bytearray(1 << 20)
for s in range(1 << 20):
    cells = [((s >> (4 * i)) & 3, (s >> (4 * i + 2)) & 3) for i in range(5)]
    seen[sum((p + 4 * c) << (4 * i) for i, (p, c) in enumerate(ring_step(cells)))] = 1
check(all(seen), "K1 arm N: update not a bijection")
del seen
tR_N = max(t for t in range(6) if ringd(2, 0, 5) > t >= max(ringd(1, 0, 5), ringd(4, 0, 5)))
check(tR_N == 1, "arm N: t_R differs from 1")

# Reduction: the receiver overwrites site 0 every tick (a no-write equals rewriting the
# value just read), so the unknown state is sites 1..4 (65,536 states). The read at tick
# k+1 is (w_c, g(h_k) - w_p) with g = floor((c1 + c4 + 1)/2) mod 4, and h_{k+1} depends
# on h_k and w_c only. The read at tick 0 is uniform and independent of everything else.
NN = 1 << 16


def dec(h):
    return [((h >> (4 * j)) & 3, (h >> (4 * j + 2)) & 3) for j in range(4)]


def enc_h(cells):
    return sum((p + 4 * c) << (4 * j) for j, (p, c) in enumerate(cells))


OBS_N, CLS_N, NXT_N = [0] * NN, [0] * NN, [[0] * NN for _ in range(4)]
for h in range(NN):
    s = dec(h)                   # s[j] = site j+1
    OBS_N[h] = (s[0][1] + s[3][1] + 1) // 2 % 4
    b = (s[0][0] & 1) | (s[0][1] & 1) << 1 | (s[3][0] & 1) << 2 | (s[3][1] & 1) << 3
    CLS_N[h] = (2 * (s[1][0] & 1) + (s[1][1] & 1)) * 16 + b
    for wc in range(4):
        NXT_N[wc][h] = enc_h(ring_step([(0, wc)] + s)[1:])
rng = random.Random(20261204)
for _ in range(3000):            # reduction against the full ring with arbitrary writes
    cells = [(rng.randrange(4), rng.randrange(4)) for _ in range(5)]
    h = enc_h(cells[1:])
    for k in range(5):
        wp, wc = rng.randrange(4), rng.randrange(4)
        g = OBS_N[h]
        cells = ring_step([(wp, wc)] + cells[1:])
        h = NXT_N[wc][h]
        check(cells[0] == (wc, (g - wp) % 4) and enc_h(cells[1:]) == h,
              "arm N: hidden-automaton reduction disagrees with the full ring")
check(all(CLS_N.count(c) == 1024 for c in range(64)), "K1 arm N: class sizes")

prev = None
for t in range(6):
    if t == 0:
        leaves = {((), ()): [1024] * 64}
    else:
        leaves = leaf_rows(OBS_N, NXT_N, CLS_N, t, NN)
    k3_check(leaves, f"arm N t={t}")
    rows = list(leaves.values())
    S = rowspace(set(tuple(r) for r in rows)) if t < 5 else None
    if t == 5:                   # span grows monotonically: start from t=4's basis
        S = prev
        for r in set(tuple(r) for r in rows):
            S.add(r)
    prev = S
    tree = tree_from_leaves(leaves, t)[0] if 1 <= t <= 3 else None
    if t == 0:
        tree = ("sum", [("leaf", 0, 1)])
    nE, nFC, bE, bA = survey(S.R, tree, rows, 1 <= t <= tR_N)
    lab = any(r[16 * a + b] != r[b] for r in rows for a in range(4) for b in range(16))
    refS = (adaptive_value(OBS_N, NXT_N, CLS_N, t, NN, wts(REF)) if t else Fraction(1, 2))
    TAB["N"].append(dict(t=t, rank=len(S.piv), label=lab, nE=nE, nFC=nFC, maxSE=bE,
                         maxS=bA, refE=annihilates(S, dvec(REF)), refS=refS,
                         constE=annihilates(S, dvec(CONST))))
    print(f"  t={t} done [{time.time() - T0:.0f}s]")

# ---------------------------------------------------------------------------------
# Controls
# ---------------------------------------------------------------------------------
print("\n== Controls ==")


class Q2:                        # exact numbers a + b*sqrt(2)
    def __init__(self, a, b=0):
        self.a, self.b = Fraction(a), Fraction(b)

    def __add__(self, o):
        return Q2(self.a + o.a, self.b + o.b)

    def __mul__(self, o):
        return Q2(self.a * o.a + 2 * self.b * o.b, self.a * o.b + self.b * o.a)

    def __eq__(self, o):
        return self.a == o.a and self.b == o.b

    def __repr__(self):
        return f"{self.a}+{self.b}*sqrt2"


# K5: qubit reference, Bloch vectors (z, x): 00->Z+, 01->X+, 10->X-, 11->Z-
BL = {(0, 0): (1, 0), (0, 1): (0, 1), (1, 0): (0, -1), (1, 1): (-1, 0)}
ISQ = Q2(0, Fraction(1, 2))      # 1/sqrt2


def qscore(n0, n1):              # read n_y for query y; outcome + guesses bit 0
    tot = Q2(0)
    for y, n in ((0, n0), (1, n1)):
        for a, (z, x) in BL.items():
            dot = n[0] * Q2(z) + n[1] * Q2(x)
            pplus = Q2(Fraction(1, 2)) + dot * Q2(Fraction(1, 2))
            tot = tot + (pplus if a[y] == 0 else Q2(1) + pplus * Q2(-1))
    return tot * Q2(Fraction(1, 8))


q_int = qscore((ISQ, ISQ), (ISQ, ISQ * Q2(-1)))
q_zx = qscore((Q2(1), Q2(0)), (Q2(0), Q2(-1)))
mix_eq = all(sum(BL[a][i] for a in ((0, 0), (1, 1))) == sum(BL[a][i] for a in ((0, 1), (1, 0)))
             for i in (0, 1))
K5 = q_int == Q2(Fraction(1, 2), Fraction(1, 4)) and q_zx == Q2(Fraction(3, 4)) and mix_eq
print(f"  K5 quantum reference: intermediate reads {q_int} (cos^2(pi/8)), Z/X reads {q_zx}, "
      f"parity mixtures equal {mix_eq} -> {'green' if K5 else 'RED'}")

# K6a: tap fixture, Pr(B,T,D|s) = (1 + (-1)^(b+t+d+s) (2p-1)^2)/8 with p = (1+1/sqrt2)/2
p = Q2(Fraction(1, 2), Fraction(1, 4))
e2 = (p * Q2(2) + Q2(-1)) * (p * Q2(2) + Q2(-1))
check(e2.b == 0, "tap: (2p-1)^2 not rational")
tv = sum(abs((1 + (-1) ** (k + 0) * e2.a) / 8 - (1 + (-1) ** (k + 1) * e2.a) / 8)
         for k in range(8)) / 2
K6tap = tv == Fraction(1, 2)
print(f"  K6 tap fixture separation {tv} -> {'green' if K6tap else 'RED'}")

# K6b: native countercontrol past cone arrival (arrival t=4 in arm L, t=2 in arm N):
# with a label-independent carrier law, does any procedure recover the label parity?
cc = {}
for arm, arrival, T in (("L", 4, 8), ("N", 2, 5)):
    ts = [r["t"] for r in TAB[arm] if r["t"] >= arrival and not r["constE"]]
    cc[arm] = ts[0] if ts else None
pv = adaptive_value(OBS_N, NXT_N, CLS_N, cc["N"], NN, wts(CONST, True), parity=True) \
    if cc["N"] is not None else None
print(f"  K6 native, arm L: first t>=4 with label parity recoverable: {cc['L']} -> "
      f"{'green' if cc['L'] is not None else 'RED'}")
print(f"  K6 native, arm N: first t>=2 with label parity recoverable: {cc['N']}, "
      f"optimal parity guess {pv} -> {'green' if cc['N'] is not None else 'RED'}")

# K4: classical positive control, reference S_max = 3/4 exactly at t_R
K4 = {arm: TAB[arm][tr]["refS"] for arm, tr in (("L", tR_L), ("N", tR_N))}
for arm in K4:
    print(f"  K4 arm {arm}: reference S_max at t_R = {K4[arm]} -> "
          f"{'green' if K4[arm] == Fraction(3, 4) else 'RED'}")
# Lemma Q prediction (arm L): S_max <= 3/4 whenever E holds, at every t
check(all(r["maxSE"] is None or r["maxSE"] <= Fraction(3, 4) for r in TAB["L"]),
      "Lemma Q violated in arm L")

for name, ok in (("K4 arm L", K4["L"] == Fraction(3, 4)), ("K4 arm N", K4["N"] == Fraction(3, 4)),
                 ("K5", K5), ("K6 tap", K6tap), ("K6 native arm L", cc["L"] is not None),
                 ("K6 native arm N", cc["N"] is not None)):
    if not ok:
        RED.append(name)

# ---------------------------------------------------------------------------------
# Table, recorded values, verdict text generated from the table
# ---------------------------------------------------------------------------------
print("\n== Per-deadline table (810,000 encodings per row) ==")
print("arm t rank labeldep #E #firstcheck maxS|E maxS(all) ref:E ref:S const:E   (-: not applicable, nc: not computed)")
lines = []
for arm in ("L", "N"):
    for r in TAB[arm]:
        fc = r["nFC"] if r["t"] <= (tR_L if arm == "L" else tR_N) else "-"
        se = r["maxSE"] if r["nE"] else "-"
        sa = r["maxS"] if r["maxS"] is not None else "nc"
        ln = (f"{arm} {r['t']} {r['rank']} {int(r['label'])} {r['nE']} {fc} {se} "
              f"{sa} {int(r['refE'])} {r['refS']} {int(r['constE'])}")
        lines.append(ln)
        print(ln)
OUT["table_sha256"] = hashlib.sha256("\n".join(lines).encode()).hexdigest()
OUT["K6_parity_guess_N"] = str(pv)
print("table digest", OUT["table_sha256"])

RECORDED = {
    "K7": "6af8a13828c3c00b1a36760e563952d5d1e9aac101d9c949a3e3a8a57a125048",
    "table_sha256": "12af28aac5772c4e149d93c3623d1796e42a9842ed5184c9e462af40cf6df0d0",
    "K6_parity_guess_N": "4251/8192",
}
for k, v in RECORDED.items():
    check(OUT[k] == v, f"recorded value {k}: computed {OUT[k]} != recorded {v}")

if RED:
    print("\nVERDICT: none. Red preregistered control(s): " + ", ".join(RED)
          + ". The plan voids the verdict; the table is reported without a verdict.")
else:
    for arm, tr in (("L", tR_L), ("N", tR_N)):
        r = TAB[arm][tr]
        if r["nE"] and r["maxSE"] > Fraction(3, 4):
            print(f"VERDICT arm {arm}: preparation contextual on this menu (S_max {r['maxSE']})")
        elif r["nE"]:
            cond = ("no non-jointly-simulable pair of procedures" if r["nFC"]
                    else "no parity-different reachable substratum law with E")
            print(f"VERDICT arm {arm}: classical agreement; first unmet condition: {cond}")
        else:
            print(f"VERDICT arm {arm}: E fails for every listed encoding")
print(f"\nruntime {time.time() - T0:.1f}s")
if FAIL:
    print("EXIT 1:", len(FAIL), "internal check(s) or recorded value(s) failed")
    sys.exit(1)
sys.exit(2 if RED else 0)
