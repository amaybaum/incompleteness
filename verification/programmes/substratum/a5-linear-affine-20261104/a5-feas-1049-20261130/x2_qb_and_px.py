# X2: (a) X-NL's response at its declared background c = 0 (centred representatives, n = 16):
#     a single +1 neighbour deviation and a smooth B-LW-admissible deviation (l = 8) give |F(c+y) - F(c)| = q/2.
# (b) P-X countercontrol: exact linear rule with alpha odd (alpha = 3^-1 mod 2^n), lowest digit, on the torus;
#     prepared low digits on a 3x3x3 cube R (both slices), every other bit uniform. The lowest digit evolves
#     autonomously mod 2 (level preservation): x(t+1) = sum_nbrs x(t) + x(t-1) mod 2.
#     The readout law is uniform iff the readout functional involves an unprepared bit; the joint law of the
#     27 readouts is uniform iff their restrictions to unprepared bits have rank 27.
# (c) X-NL at t = 1: lowest digit of x(1)_i = digit 1 of XOR_j v_j(0)  XOR  digit 0 of u_i(0); rank over the
#     (uniform) digit-1 bits.
import math, itertools

n = 16; q = 1 << n
def rho(y): return (y >> 1) | ((y & 1) << (n - 1))
def F(vals):
    s = 0
    for v in vals: s ^= v % q
    return rho(s)
def centred(x): x %= q; return x - q if x >= q // 2 else x

print("(a) F(0)=%d, F(e_j)=%d (centred %d), q/2=%d" % (F([0]*6), F([1,0,0,0,0,0]), centred(F([1,0,0,0,0,0])), q // 2))
l = 8
g = lambda x1: (0.5 + 0.5 * math.sin(x1)) / 1.0   # A = 1: values in [0,1], |g'|,|g''| <= 1/2
y = lambda k: int(math.floor(g(k / l) + 0.5))
hit = None
for k in range(0, 200):
    nb = [y(k - 1), y(k + 1)] + [y(k)] * 4   # neighbours along x1 and the four transverse ones
    if sum(nb) % 2 == 1:
        hit = (k, nb, centred(F(nb) - F([0]*6))); break
print("    smooth y (l=8, A=1): first site with odd neighbour sum k=%s, neighbours=%s, F(c+y)-F(c) centred=%s; q/4=%d" % (hit[0], hit[1], hit[2], q // 4))

def run(L, T):
    N = L ** 3
    idx = lambda x, yv, z: ((x % L) * L + (yv % L)) * L + (z % L)
    nbrs = [[idx(x+dx, yv+dy, z+dz) for dx, dy, dz in ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))]
            for x in range(L) for yv in range(L) for z in range(L)]
    o = L // 2
    R = [idx(o+a, o+b, o+c) for a in (-1,0,1) for b in (-1,0,1) for c in (-1,0,1)]
    Rset = set(R); centre = idx(o, o, o)
    # variables: bit k = prev slice site k, bit N+k = current slice site k; prepared = sites in R (both slices)
    prepared = 0
    for s in R: prepared |= (1 << s) | (1 << (N + s))
    unprep = ~prepared
    prev = [1 << k for k in range(N)]; cur = [1 << (N + k) for k in range(N)]
    out = []
    for t in range(1, T + 1):
        new = []
        for i in range(N):
            m = prev[i]
            for j in nbrs[i]: m ^= cur[j]
            new.append(m)
        prev, cur = cur, new
        centre_random = (cur[centre] & unprep) != 0
        rows = [cur[s] & unprep for s in R]
        # rank over F2
        basis = []
        for r in rows:
            for b in basis: r = min(r, r ^ b)
            if r: basis.append(r)
        out.append((t, centre_random, len(basis)))
    return out
print("(b) linear countercontrol, torus L=11: (t, centre readout uniform?, rank of 27 readouts over unprepared bits)")
for row in run(11, 4): print("   ", row)

# (c) X-NL at t=1: readout_i = XOR_{j~i} d1(v_j) XOR d0(u_i); d1 bits uniform everywhere (only digit 0 prepared on R)
L = 11; N = L ** 3; o = L // 2
idx = lambda x, yv, z: ((x % L) * L + (yv % L)) * L + (z % L)
R = [(o+a, o+b, o+c) for a in (-1,0,1) for b in (-1,0,1) for c in (-1,0,1)]
rows = []
for (x, yv, z) in R:
    m = 0
    for dx, dy, dz in ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)): m ^= 1 << idx(x+dx, yv+dy, z+dz)
    rows.append(m)
basis = []
for r in rows:
    for b in basis: r = min(r, r ^ b)
    if r: basis.append(r)
print("(c) X-NL t=1: rank of the 27 readouts over digit-1 bits =", len(basis))
