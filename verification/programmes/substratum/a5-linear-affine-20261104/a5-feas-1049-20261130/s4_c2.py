"""A5-FEAS (#1049), stage S4, step C2: access (TV), record formation (C4 + persistent access) and stable
localized structures, exactly as fixed in CHECKPOINT-S4-C1 (committed at ed572d5e).

Setting (fixed at C1): d = 3, q = 4, torus L = 15, horizon T = 6, ball family (origin + 6 neighbours) with all
4^7 = 16384 current-slice assignments; previous slice and everything outside the ball at the background c.
Readout X_t = digit 0 of the origin's current value, t = 1..T. Deep variable D = digit 1 of the initial current
value at +e1 (ball index 1). Laws are exact counts over the family (uniform prior). Integer arithmetic only.
Members (with their matched control, the linear rule alpha = 3^-1 mod 4 = 3 at the same background):
R_q (c = 2), X-NL (c = 0), S1 (c = 0).
SL: some non-background initial state whose deviation from the background stays within graph distance 2 of the
origin at every t <= T and is non-zero at t = T.
"""
import itertools
from fractions import Fraction
from math import log2
import numpy as np

q = 4; n = 2; L = 15; T = 6; o = L // 2
ball = [(0, 0, 0), (1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
init = np.array(list(itertools.product(range(q), repeat=7)), dtype=np.int64)
D = (init[:, 1] >> 1) & 1

def rot_down(y): return (y >> 1) | ((y & 1) << (n - 1))
def F_lin3(V): return (3 * V.sum(-1)) % q
def F_Rq(V):   return ((V.sum(-1) + 1) // 3) % q
def F_xnl(V):  return rot_down(np.bitwise_xor.reduce(V, axis=-1)) % q
def F_S1(V):   return V.max(-1) % q

idx = np.indices((L, L, L)) - o
gdist = np.abs(idx).sum(0)
inside2 = gdist <= 2

def nbr_stack(X):
    return np.stack([np.roll(X, s, axis=a) for a in (1, 2, 3) for s in (1, -1)], axis=-1)

def run(F, c):
    S = init.shape[0]
    reads = np.zeros((S, T), dtype=np.int64)
    confined = np.ones(S, dtype=bool)
    nonzero_end = np.zeros(S, dtype=bool)
    CH = 2048
    for a in range(0, S, CH):
        b = min(S, a + CH)
        cur = np.full((b - a, L, L, L), c, dtype=np.int64)
        prev = np.full((b - a, L, L, L), c, dtype=np.int64)
        for j, (dx, dy, dz) in enumerate(ball):
            cur[:, o + dx, o + dy, o + dz] = init[a:b, j]
        for t in range(T):
            new = (F(nbr_stack(cur)) - prev) % q
            prev, cur = cur, new
            reads[a:b, t] = cur[:, o, o, o] % 2
            dev = (cur != c) | (prev != c)
            outside = (dev & ~inside2).reshape(b - a, -1).any(1)
            confined[a:b] &= ~outside
            if t == T - 1:
                nonzero_end[a:b] = dev.reshape(b - a, -1).any(1)
    nonbg = (init != c).any(1)
    return reads, confined & nonzero_end & nonbg

def tv_at(reads, t):
    """Exact TV between laws of the history X_1..X_t given D=0 and D=1."""
    key = (reads[:, :t] * (2 ** np.arange(t))).sum(1)
    tot = Fraction(0)
    n0 = int((D == 0).sum()); n1 = int((D == 1).sum())
    for k in range(2 ** t):
        c0 = int(((key == k) & (D == 0)).sum()); c1 = int(((key == k) & (D == 1)).sum())
        tot += abs(Fraction(c0, n0) - Fraction(c1, n1))
    return tot / 2

def cmi_positive(reads, t):
    """M_t = I(X_{<t}; X_{t+1} | X_t) > 0 exactly (t >= 2), via an exact conditional-independence test on counts;
    also returns the value in bits (float, for information)."""
    past = (reads[:, :t - 1] * (2 ** np.arange(t - 1))).sum(1)
    xt = reads[:, t - 1]; xn = reads[:, t]
    N = len(xt)
    pos = False; val = 0.0
    from collections import Counter
    cj = Counter(zip(past.tolist(), xt.tolist(), xn.tolist()))
    cpx = Counter(zip(past.tolist(), xt.tolist())); cxn = Counter(zip(xt.tolist(), xn.tolist())); cx = Counter(xt.tolist())
    for (p, a, b), cnt in cj.items():
        lhs = cnt * cx[a]; rhs = cpx[(p, a)] * cxn[(a, b)]
        if lhs != rhs: pos = True
        val += cnt / N * log2(lhs / rhs)
    # zero-count cells with nonzero product also break independence
    for (p, a), c1 in cpx.items():
        for b in (0, 1):
            if cj.get((p, a, b), 0) == 0 and cxn.get((a, b), 0) > 0:
                pos = True
    return pos, val

cases = [("R_q", F_Rq, 2), ("control lin alpha=3 (c=2)", F_lin3, 2),
         ("X-NL", F_xnl, 0), ("S1", F_S1, 0), ("control lin alpha=3 (c=0)", F_lin3, 0)]
res = {}
for name, F, c in cases:
    reads, sl = run(F, c)
    tvs = [tv_at(reads, t) for t in range(1, T + 1)]
    cmis = [cmi_positive(reads, t) for t in range(2, T)]
    res[name] = (tvs, cmis, int(sl.sum()))
    print("%-28s c=%d" % (name, c))
    print("   TV(history to t | D) t=1..%d: %s" % (T, ", ".join("%s (%.4f)" % (v, float(v)) for v in tvs)))
    print("   C4 M_t>0 for t=2..%d: %s  values(bits): %s" % (T - 1, [p for p, _ in cmis], ["%.6f" % v for _, v in cmis]))
    print("   SL: non-background states confined within distance 2 for t<=%d and non-zero at t=%d: %d of %d" % (T, T, int(sl.sum()), init.shape[0]))
