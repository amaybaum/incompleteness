"""A5-FEAS (#1049), stage S4, step C1 (frozen plan 47964c9d, Q-C).

C1 (i):  level preservation of each member's site map, exhaustive over (Z/q)^6, q = 4 and 8, every level m < n.
C1 (ii): multi-step downward dependence, exhaustive over the ball family at q = 4 (n = 2, level m = 1), d = 3:
         previous slice and every site outside the radius-1 ball (origin + 6 neighbours) at the member's background c;
         the current values on the 7 ball sites range over all 4^7 = 16384 assignments.
         Readout: digit 0 of the origin's current value at t = 1..6 (torus L = 15; no wrap within t <= 6).
         Dependence at t: some class of initial states that agree mod 2 has a non-constant readout.
Exact integer arithmetic (numpy integer arrays, values reduced mod q); no randomness.
Resource bound (plan sec. 7): q <= 16; at most 2^24 states per exhaustive run; d <= 3; horizons <= 16.
"""
import itertools
import numpy as np

OUT = []
def rec(*a): OUT.append(" ".join(str(x) for x in a))

# ---------- site maps on six neighbour values (canonical representatives), vectorized over the last axis ----------
def rot_down(y, n):
    return (y >> 1) | ((y & 1) << (n - 1))
def make_members(q):
    n = q.bit_length() - 1
    inv3 = pow(3, -1, q)
    def lin(alpha):   return lambda V: (alpha * V.sum(-1)) % q
    def aff(alpha, b):return lambda V: (alpha * V.sum(-1) + b) % q
    def e2(V):
        s = V.sum(-1); s2 = (V * V).sum(-1)
        return ((s * s - s2) // 2) % q
    def Rq(V):        return ((V.sum(-1) + 1) // 3) % q
    def xnl(V):
        x = np.bitwise_xor.reduce(V, axis=-1)
        return rot_down(x, n) % q
    def S1(V):        return V.max(-1) % q
    return [  # (name, F, background c, role)
        ("linear alpha=3^-1=%d (matched control)" % inv3, lin(inv3), 0, "control"),
        ("linear alpha=1", lin(1), 0, "control"),
        ("affine alpha=1, b=1", aff(1, 1), 0, "control"),
        ("polynomial e2 (preserving control)", e2, 0, "control"),
        ("R_q", Rq, q // 2, "member"),
        ("X-NL", xnl, 0, "member"),
        ("S1", S1, 0, "member"),
    ]

# ---------- C1 (i) ----------
rec("== C1 (i) level preservation of the site map, exhaustive over (Z/q)^6 ==")
for q in (4, 8):
    n = q.bit_length() - 1
    V = np.array(list(itertools.product(range(q), repeat=6)), dtype=np.int64)
    for name, F, c, role in make_members(q):
        out = F(V)
        res = []
        for m in range(1, n):
            mod = 1 << m
            key = ((V % mod) * (mod ** np.arange(6))).sum(-1)
            val = out % mod
            # non-constant classes: compare each class's min and max of val
            order = np.lexsort((val, key))
            k, v = key[order], val[order]
            starts = np.r_[0, np.nonzero(np.diff(k))[0] + 1]
            ends = np.r_[starts[1:], len(k)]
            nonconst = int(np.sum(v[starts] != v[ends - 1]))
            res.append("m=%d preserved=%s" % (m, nonconst == 0))
        rec("q=%d %-38s %s" % (q, name, "; ".join(res)))
rec("states per run: 4^6 = 4096 and 8^6 = 262144")

# ---------- C1 (ii) ----------
q = 4; n = 2; L = 15; T = 6
o = L // 2
ball = [(0, 0, 0), (1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
init = np.array(list(itertools.product(range(q), repeat=7)), dtype=np.int64)   # 16384 x 7
lowkey = ((init % 2) * (2 ** np.arange(7))).sum(-1)                              # class: agree mod 2
rec("== C1 (ii) multi-step downward dependence, q=4, d=3, ball family (16384 states), torus L=15, t<=6 ==")

def nbr_stack(X):
    # X: (S, L, L, L) -> (S, L, L, L, 6) neighbour values
    return np.stack([np.roll(X, s, axis=a) for a in (1, 2, 3) for s in (1, -1)], axis=-1)

def class_nonconst(read):
    order = np.lexsort((read, lowkey))
    k, v = lowkey[order], read[order]
    starts = np.r_[0, np.nonzero(np.diff(k))[0] + 1]
    ends = np.r_[starts[1:], len(k)]
    return int(np.sum(v[starts] != v[ends - 1]))

for name, F, c, role in make_members(q):
    S = init.shape[0]
    reads = np.zeros((T, S), dtype=np.int64)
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
            reads[t, a:b] = cur[:, o, o, o] % 2
    row = [class_nonconst(reads[t]) for t in range(T)]
    rec("%-38s c=%d  non-constant classes (of 128) at t=1..%d: %s" % (name, c, T, row))

print("\n".join(OUT))
