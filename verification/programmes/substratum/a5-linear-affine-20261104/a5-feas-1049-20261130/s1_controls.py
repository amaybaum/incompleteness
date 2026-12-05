"""A5-FEAS (#1049), stage S1: known-answer controls of the frozen plan (47964c9d, sec. 7).

Exact integer arithmetic only (Fractions where a rational is needed); standard library; no randomness
except a fixed-seed choice of test vectors in the Koopman block, recorded below.
Resource bounds (plan sec. 7): q <= 16; at most 2^24 states per exhaustive run; d <= 3; horizons <= 16.
"""
import itertools, functools, random
from fractions import Fraction

OUT = []
def rec(*a):
    OUT.append(" ".join(str(x) for x in a))

def inv3(q):
    return pow(3, -1, q)

# ---- site maps F on the six neighbour values (canonical representatives 0..q-1) ----
def F_lin(alpha):
    return lambda v, q: (alpha * sum(v)) % q
def F_aff(alpha, b):
    return lambda v, q: (alpha * sum(v) + b) % q
def F_e2(v, q):
    s = 0
    for a, b in itertools.combinations(v, 2):
        s += a * b
    return s % q
def F_Rq(v, q):            # R_q's site map (SM:294): floor((sum of representatives + 1)/3)
    return ((sum(v) + 1) // 3) % q
def rot_down(y, n):        # X-NL's rho: digit k of rho(y) is digit k+1 of y; digit n-1 is digit 0
    return (y >> 1) | ((y & 1) << (n - 1))
def F_xnl(v, q):
    n = q.bit_length() - 1
    x = 0
    for a in v:
        x ^= a
    return rot_down(x, n)
def F_max(v, q):           # S1
    return max(v) % q

# ---- C-LP: level preservation, exhaustive single-site census over all six-neighbour inputs ----
def preserves_levels(F, q, nnb=6):
    n = q.bit_length() - 1
    for m in range(1, n):
        mod = 1 << m
        seen = {}
        for v in itertools.product(range(q), repeat=nnb):
            key = tuple(a % mod for a in v)
            val = F(v, q) % mod
            if seen.setdefault(key, val) != val:
                return False, m
    return True, None

rec("== C-LP level preservation (exhaustive over (Z/q)^6, every level m < n) ==")
for q in (4, 8):
    a = inv3(q)
    for name, F in (("linear alpha=1", F_lin(1)), ("linear alpha=3^-1=%d" % a, F_lin(a)),
                    ("affine alpha=1,b=1", F_aff(1, 1)), ("polynomial e2 (S4 form)", F_e2),
                    ("R_q (non-preserving control)", F_Rq)):
        ok, m = preserves_levels(F, q)
        rec("q=%d %-32s preserves every level: %s%s" % (q, name, ok, "" if ok else " (first failing m=%d)" % m))
rec("states per run: q=4 -> 4^6 = 4096; q=8 -> 8^6 = 262144 (each <= 2^24)")

# ---- C-W1: W1 for R_q at every q = 2^n, 2 <= n <= 16, and the q=4 single-site census ----
rec("== C-W1 R_q: neighbour 0 vs 2^m (others 0, previous 0); output differs mod 2^m? ==")
allok = True
for n in range(2, 17):
    q = 1 << n
    for m in range(1, n):
        mod = 1 << m
        o0 = (F_Rq((0,) * 6, q) - 0) % q
        o1 = (F_Rq((mod,) + (0,) * 5, q) - 0) % q
        if o0 % mod == o1 % mod:
            allok = False
            rec("  no difference at n=%d m=%d" % (n, m))
rec("every n in 2..16, every m < n: differs =", allok)
def census_low_bit(F, q):
    classes = {}
    for prev in range(q):
        for v in itertools.product(range(q), repeat=6):
            key = (prev % 2,) + tuple(a % 2 for a in v)
            out = (F(v, q) - prev) % q
            classes.setdefault(key, set()).add(out % 2)
    return len(classes), sum(1 for s in classes.values() if len(s) > 1)
for name, F in (("R_q", F_Rq), ("linear alpha=1", F_lin(1)), ("linear alpha=3^-1=3", F_lin(3))):
    nc, nonconst = census_low_bit(F, 4)
    rec("q=4 census %-22s mod-2 classes %d, with non-constant low output bit %d" % (name, nc, nonconst))
rec("census states: 4^7 = 16384")

# ---- C-PHYS: A5-PHYS sec. 5.1 on one small instance (q=16, d=3, scalar linear members) ----
rec("== C-PHYS A5-PHYS 5.1, q=16, d=3, scalar linear members ==")
q = 16
for alpha in (1, inv3(q)):
    a = alpha if alpha < q // 2 else alpha - q          # the unique integer = alpha mod q in (-q/2, q/2)
    # 5.1 step 6: y = A e_k needs |a|A < q/4.  (L3) on the whole box, at y = A on all six neighbours,
    # needs |L y| < q/4 with |L y| >= (6|a| - eps)A > (6|a| - 1/2)A by the row-sum bound of step 4.
    A_ek = [A for A in range(1, q) if abs(a) * A < q // 4]
    A_box = [A for A in range(1, q) if Fraction(12 * abs(a) - 1, 2) * A < Fraction(q, 4)]
    rec("alpha=%d: a=%d; A>=1 with |a|A < q/4: %s; A>=1 meeting (L3) on the box: %s" % (alpha, a, A_ek or "none", A_box or "none"))
    s = 6 * a   # k=0 symbol 2d*a of the would-be leading-order rule
    rec("  paper branch: 2d*a = %d, s^2-4 = %d > 0 -> a real root |lambda| > 1 if a lift existed: %s" % (s, s * s - 4, abs(s) > 2))
rec("known answer (A5-PHYS 5.1): no admissible leading-order lift for either member at q=16 (window branch);")
rec("the instability branch needs q >= 32 for alpha=1 and is carried as paper (A5-PHYS 5.1, on main)")

# ---- C-KOOP: Koopman identity (NL4) and Theorem 1a's projected identity, on a d=1 reduction ----
# d=1 ring of L=2 sites, two neighbour reads per site (both neighbours are the other site), q=4:
# state (u_0,u_1,v_0,v_1), 4^4 = 256 states. The identity does not depend on d [EA].
rec("== C-KOOP Koopman (d=1 reduction: ring L=2, q=4, 256 states) ==")
q = 4; Lr = 2
states = list(itertools.product(range(q), repeat=2 * Lr))
idx = {s: i for i, s in enumerate(states)}
def step(s, F):
    u, v = s[:Lr], s[Lr:]
    nb = lambda i: ((v[(i - 1) % Lr], v[(i + 1) % Lr]))
    new = tuple((F(nb(i), q) - u[i]) % q for i in range(Lr))
    return tuple(v) + new
rules1d = {"linear alpha=1": lambda v, q: sum(v) % q,
           "R_q-type floor((s+1)/3)": lambda v, q: ((sum(v) + 1) // 3) % q,
           "X-NL-type rho(xor)": lambda v, q: rot_down(v[0] ^ v[1], 2),
           "S1-type max": lambda v, q: max(v) % q}
rng = random.Random(1049)  # fixed seed for test vectors
for name, F in rules1d.items():
    perm = [idx[step(s, F)] for s in states]
    bij = len(set(perm)) == len(perm)
    # U f = f o phi; check linearity on integer vectors and that U is a permutation (U^T U = I)
    f = [rng.randrange(-9, 10) for _ in states]; g = [rng.randrange(-9, 10) for _ in states]
    U = lambda h: [h[perm[i]] for i in range(len(states))]
    lin = U([2 * x - 3 * y for x, y in zip(f, g)]) == [2 * x - 3 * y for x, y in zip(U(f), U(g))]
    # Theorem 1a: P = conditional expectation onto functions of v_0 (uniform measure), Q = I - P.
    def P(h):
        sums = {}; cnt = {}
        for i, s in enumerate(states):
            k = s[Lr]; sums[k] = sums.get(k, 0) + Fraction(h[i]); cnt[k] = cnt.get(k, 0) + 1
        return [sums[s[Lr]] / cnt[s[Lr]] for s in states]
    Q = lambda h: [x - y for x, y in zip(h, P(h))]
    add = lambda x, y: [a + b for a, b in zip(x, y)]
    h0 = [Fraction(x) for x in f]
    p = [P(h0)]; qq = Q(h0); hist = h0
    ok1a = True
    qcur = qq
    for t in range(6):
        hnext = U(hist)                       # exact evolution
        pn = P(hnext)
        # identity: p_{t+1} = A p_t + sum_s B D^{t-1-s} C p_s + B D^t q_0, with A=PUP, B=PUQ, C=QUP, D=QUQ
        A_ = lambda h: P(U(P(h))); B_ = lambda h: P(U(Q(h))); C_ = lambda h: Q(U(P(h))); D_ = lambda h: Q(U(Q(h)))
        rhs = A_(p[t])
        for s in range(t):
            w = C_(p[s])
            for _ in range(t - 1 - s):
                w = D_(w)
            rhs = add(rhs, B_(w))
        w = qq
        for _ in range(t):
            w = D_(w)
        rhs = add(rhs, B_(w))
        if rhs != pn:
            ok1a = False; break
        p.append(pn); hist = hnext
    rec("%-26s bijective %s; U linear on test vectors %s; Theorem 1a identity exact for t<=6: %s" % (name, bij, lin, ok1a))

# countercontrols for C-KOOP (non-vacuity): a non-(xiii) first-order map is not bijective; the Theorem 1a
# formula without its memory and initial-condition terms does not reproduce the exact evolution.
F = rules1d["S1-type max"]
first = [idx[tuple(s[Lr:]) + tuple(F(((s[Lr:][(i - 1) % Lr], s[Lr:][(i + 1) % Lr])), q) for i in range(Lr))] for s in states]
rec("countercontrol: first-order map (v -> F(v)) on S1-type max: bijective %s" % (len(set(first)) == len(first)))
perm = [idx[step(s, F)] for s in states]
U = lambda h: [h[perm[i]] for i in range(len(states))]
def P(h):
    sums = {}; cnt = {}
    for i, s in enumerate(states):
        k = s[Lr]; sums[k] = sums.get(k, 0) + Fraction(h[i]); cnt[k] = cnt.get(k, 0) + 1
    return [sums[s[Lr]] / cnt[s[Lr]] for s in states]
h0 = [Fraction(rng.randrange(-9, 10)) for _ in states]
markov_only = P(U(P(P(U(h0)))))      # A applied to p_1, omitting memory and q_0 terms
exact = P(U(U(h0)))
rec("countercontrol: Markov term alone reproduces p_2 for S1-type max: %s" % (markov_only == exact))

# ---- C-XNL: X-NL's definitional checks, repeated under the frozen plan ----
rec("== C-XNL definitional checks ==")
for n in (2, 3, 4, 16):
    q = 1 << n
    one = (1,) + (0,) * 5; two = (2,) + (0,) * 5
    defect = (F_xnl(two, q) - 2 * F_xnl(one, q)) % q
    trans = all((F_xnl((0,) * 6, q) % (1 << m)) != (F_xnl(((1 << m),) + (0,) * 5, q) % (1 << m)) for m in range(1, n))
    rec("n=%2d F(0)=%d additivity defect F(1+1)-2F(1)=%d (nonzero: not additive) downward transfer every m<n: %s" % (n, F_xnl((0,) * 6, q), defect, trans))
# bijectivity of X-NL in d=1 reduction (above) and by the (xiii) form; AFF_* status via the joint-review witness
for n in (2, 3, 4, 5, 16):
    q = 1 << n
    f = lambda u, a, b: (rot_down(a ^ b, n) - u) % q
    w = (f(0, 0, 0) == f(1, 2, 0)) and (f(0, 0, 2) != f(1, 2, 2))
    rec("n=%2d separability witness f(0,0,0)=f(1,2,0)=%d, f(0,0,2)=%d, f(1,2,2)=%d -> not in AFF_*: %s" % (n, f(0, 0, 0), f(0, 0, 2), f(1, 2, 2), w))

print("\n".join(OUT))
