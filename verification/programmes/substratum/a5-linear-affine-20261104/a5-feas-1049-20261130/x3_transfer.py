# X3: does X-NL's cross-level transfer carry usable information about a deep variable to the readout,
# or only scramble it?
# (a) Exact, t = 1: the 27 readouts on R are F2-linear functionals of the digit-1 bits of R and its face
#     neighbours (81 bits). A single hidden bit is recoverable from them iff its unit vector lies in their span.
# (b) Sampling [N], t = 1..T: X-NL with n = 4 on the torus L = 9, P-X preparation (lowest digit of both slices
#     on R set to 0, every other bit uniform). Target: one deep variable. Statistic: total-variation distance
#     between the laws of the centre's readout history (t = 1..T) given target = 0 and target = 1
#     (Bayes advantage of the best decoder = TV / 2). Controls: positive (target = parity of the six centre
#     neighbours' digit-1 bits, read exactly at t = 1) and negative (exact linear rule alpha = 3^-1 mod 16,
#     target digit 3 of the centre: level preservation gives TV = 0, so its estimate is the noise floor).
import itertools
import numpy as np

# (a)
L = 11; o = L // 2
idx = lambda x, y, z: ((x % L) * L + (y % L)) * L + (z % L)
D = ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
R = [(o+a, o+b, o+c) for a in (-1,0,1) for b in (-1,0,1) for c in (-1,0,1)]
rows = []
for (x, y, z) in R:
    m = 0
    for dx, dy, dz in D: m ^= 1 << idx(x+dx, y+dy, z+dz)
    rows.append(m)
def reduce(basis, r):
    for b in basis: r = min(r, r ^ b)
    return r
basis = []
for r in rows:
    r = reduce(basis, r)
    if r: basis.append(r)
support = set()
for r in rows:
    k = 0
    while r:
        if r & 1: support.add(k)
        r >>= 1; k += 1
recoverable = [k for k in sorted(support) if reduce(basis, 1 << k) == 0]
print("(a) t=1: rank %d over %d hidden digit-1 bits; single hidden bits recoverable: %d" % (len(basis), len(support), len(recoverable)))

# (b)
rng = np.random.default_rng(20261130)
n = 4; q = 1 << n; Lb = 9; c = Lb // 2; T = 6; N = 60000
def rolls(a):
    return [np.roll(a, s, axis=ax) for ax in (1, 2, 3) for s in (1, -1)]
def step_xnl(prev, cur):
    s = np.zeros_like(cur)
    for r in rolls(cur): s ^= r
    F = (s >> 1) | ((s & 1) << (n - 1))
    return cur, (F - prev) & (q - 1)
def step_lin(prev, cur):
    s = np.zeros_like(cur, dtype=np.int64)
    for r in rolls(cur): s += r
    return cur, ((11 * s - prev) & (q - 1)).astype(cur.dtype)
def prepare(target_fn, val):
    prev = rng.integers(0, q, size=(N, Lb, Lb, Lb), dtype=np.int64)
    cur = rng.integers(0, q, size=(N, Lb, Lb, Lb), dtype=np.int64)
    sl = (slice(None), slice(c-1, c+2), slice(c-1, c+2), slice(c-1, c+2))
    prev[sl] &= ~1; cur[sl] &= ~1
    target_fn(prev, cur, val)
    return prev, cur
def history(step, prev, cur):
    h = np.zeros(N, dtype=np.int64)
    for t in range(T):
        prev, cur = step(prev, cur)
        h |= (cur[:, c, c, c] & 1) << t
    return h
def tv(h0, h1):
    p0 = np.bincount(h0, minlength=1 << T) / N; p1 = np.bincount(h1, minlength=1 << T) / N
    return 0.5 * np.abs(p0 - p1).sum()
def deep_bit(digit, site):
    def f(prev, cur, val):
        x, y, z = site
        cur[:, x, y, z] = (cur[:, x, y, z] & ~(1 << digit)) | (val << digit)
    return f
def nbr_parity(prev, cur, val):
    par = np.zeros(N, dtype=np.int64)
    for dx, dy, dz in D: par ^= (cur[:, c+dx, c+dy, c+dz] >> 1) & 1
    fix = par ^ val
    cur[:, c+1, c, c] ^= (fix << 1)
cases = [
    ("positive control: X-NL, parity of centre neighbours' digit 1", step_xnl, nbr_parity),
    ("negative control: linear alpha=11, centre digit 3", step_lin, deep_bit(3, (c, c, c))),
    ("X-NL, centre digit 3", step_xnl, deep_bit(3, (c, c, c))),
    ("X-NL, centre digit 2", step_xnl, deep_bit(2, (c, c, c))),
    ("X-NL, neighbour digit 1", step_xnl, deep_bit(1, (c+1, c, c))),
    ("X-NL, neighbour digit 3", step_xnl, deep_bit(3, (c+1, c, c))),
]
print("(b) TV of the centre's readout history (T=%d, N=%d per class)" % (T, N))
for name, step, tf in cases:
    h0 = history(step, *prepare(tf, 0)); h1 = history(step, *prepare(tf, 1))
    print("    %-62s TV = %.4f" % (name, tv(h0, h1)))
