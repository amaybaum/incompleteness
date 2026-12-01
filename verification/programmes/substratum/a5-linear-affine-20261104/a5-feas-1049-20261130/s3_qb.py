"""A5-FEAS (#1049), stage S3 (Q-B): exact instance checks supporting the paper derivations.

Integer arithmetic only; standard library; n = 4 (q = 16, the frozen alphabet bound), d = 3, six nearest neighbours.
Each member is evaluated at its declared background and through its declared extension:
  linear control alpha = 1 and S1, X-NL: background c = 0, centred representatives [-q/2, q/2);
  R_q: background c = q/2, canonical representatives {0..q-1} (A5-PHYS sec. 4, sec. 5.4).
The quantity is n(y) = F~(c + y) - F~(c), the centred integer response of the site map to a
neighbour deviation y (the centre and previous value do not enter F).
These are instances; they support only themselves. The labels rest on the paper derivations of CHECKPOINT-S3.
"""
n = 4; q = 1 << n

def cen(x):
    x %= q
    return x - q if x >= q // 2 else x
def rot_down(y):
    return (y >> 1) | ((y & 1) << (n - 1))

def F_lin(v):  return sum(v) % q
def F_Rq(v):   return ((sum(v) + 1) // 3) % q          # on canonical representatives
def F_xnl(v):
    x = 0
    for a in v: x ^= a % q
    return rot_down(x)
def F_S1(v):   return max(a % q for a in v) % q        # max over canonical representatives

members = [("linear alpha=1 (control)", F_lin, 0),
           ("R_q (MS3)", F_Rq, q // 2),
           ("X-NL", F_xnl, 0),
           ("S1", F_S1, 0)]

def resp(F, c, y):
    base = [(c + 0) % q] * 6
    dev = [(c + t) % q for t in y]
    return cen(F(dev) - F(base))

print("== k = 0 response: n(A*1)/A for constant neighbour deviations (fixes L^(0) to within eps) ==")
for name, F, c in members:
    vals = []
    for A in (1, 2):
        vals.append("A=%d: n(+A1)=%d n(-A1)=%d" % (A, resp(F, c, [A] * 6), resp(F, c, [-A] * 6)))
    print("%-26s c=%-6d %s" % (name, c, "  ".join(vals)))

print("== S1: the B-H contradiction instance (single-neighbour and all-six deviations) ==")
for A in (1, 2):
    single_p = resp(F_S1, 0, [A, 0, 0, 0, 0, 0])
    single_m = resp(F_S1, 0, [-A, 0, 0, 0, 0, 0])
    all6 = resp(F_S1, 0, [A] * 6)
    pair = resp(F_S1, 0, [A, A, 0, 0, 0, 0])
    print("A=%5d  n(+A e_j)=%d  n(-A e_j)=%d  n(A(e_j+e_k))=%d  n(A*all six)=%d" % (A, single_p, single_m, pair, all6))

print("== R_q: deviation identity about c = q/2 (UNIV-1 Lemma 2.1): n(y) = floor((sum y + 1)/3), exhaustive |y_j| <= 2 ==")
import itertools
ok = True; worst = 0
for y in itertools.product(range(-2, 3), repeat=6):
    r = resp(F_Rq, q // 2, list(y))
    if r != (sum(y) + 1) // 3:
        ok = False; break
    worst = max(worst, abs(3 * r - sum(y)))
print("identity holds on all 5^6 = 15625 deviations:", ok, "; max |3 n(y) - sum y| =", worst, "(so |n(y) - sum(y)/3| <= 1/3)")
