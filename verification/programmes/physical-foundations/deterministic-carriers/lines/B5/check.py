"""Checks for the closed-world record. Exact enumeration or convex programmes; no sampling of experiments.
Needs numpy and cvxpy. Ends 'all as expected'."""
import itertools as it, math, random
from fractions import Fraction as F
from collections import defaultdict
import numpy as np, cvxpy as cp
bad = []
def ok(name, c, info=""):
    print(("ok  " if c else "BAD ")+name, info)
    if not c: bad.append(name)
B2 = list(it.product((0, 1), repeat=2)); log2 = math.log2
def D2(w, p=.75):
    return (w*log2(w/p) if w else 0)+((1-w)*log2((1-w)/(1-p)) if w < 1 else 0)
def chsh_of(runs):
    """runs: list of (weight, a, b, q, r); conditional correlators; None if a setting pair never occurs"""
    n = defaultdict(F); e = defaultdict(F)
    for w, a, b, q, r in runs: n[a, b] += w; e[a, b] += w*(-1)**(q ^ r)
    if any(n[k] == 0 for k in B2): return None
    E = {k: e[k]/n[k] for k in B2}
    return max(abs(sum(E.values())-2*E[k]) for k in B2), E, n

# 1. budget: bits per run
print("1. Bits of departure from an independent start needed per run")
vals = {S: D2((S+4)/8) for S in (2, 2.5, 2*math.sqrt(2), 4)}
for S, d in vals.items(): print(f"   mean CHSH {S:.3f}: win share {(S+4)/8:.4f}, {d:.4f} bits per run")
ok("quantum value 0.0463, value four 0.415", abs(vals[2*math.sqrt(2)]-.0463) < 1e-4 and abs(vals[4]-.4150) < 1e-4)
n = 2000; w = (2+math.sqrt(2))/4; m = math.ceil(w*n)
tail = sum(math.exp(math.lgamma(n+1)-math.lgamma(k+1)-math.lgamma(n-k+1)+k*math.log(.75)+(n-k)*math.log(.25)) for k in range(m, n+1))
ok("the exponent is sharp: best local devices reach it", D2(m/n) < -log2(tail)/n < D2(m/n)+.004, f"{-log2(tail)/n:.4f}")
N = 1e80; bits = .5*log2(math.pi*N/2)
print(f"   one conserved sum of 1e80 two-valued cells: {bits:.0f} bits = {bits/vals[2*math.sqrt(2)]:.0f} runs; a parity law: 1 bit = {1/vals[2*math.sqrt(2)]:.1f} runs")

# 2. costs of tables: common-cause and retrocausal form
print("2. Least dependence for a given table, settings uniform")
TT = list(it.product((0, 1), repeat=4))
def table(E): return np.array([[(1+(-1)**(q ^ r)*E[x][y])/4 for q, r in B2] for x, y in B2])
def causal(P):   # least I(shared part; settings), sixteen deterministic tables
    p = cp.Variable((4, 16), nonneg=True); av = cp.sum(p, axis=0)/4
    con = [cp.sum(p[k, [t for t, T in enumerate(TT) if (T[x], T[2+y]) == qr]]) == P[k, j]
           for k, (x, y) in enumerate(B2) for j, qr in enumerate(B2)]
    pr = cp.Problem(cp.Minimize(cp.sum([cp.sum(cp.rel_entr(p[k], av)) for k in range(4)])/4), con); pr.solve(solver=cp.CLARABEL)
    return pr.value/math.log(2)
def retro(P):
    l = cp.Variable(16, nonneg=True); obj = 0
    for k, (x, y) in enumerate(B2):
        for j, qr in enumerate(B2):
            if P[k, j] > 0: obj += cp.rel_entr(P[k, j], cp.sum(l[[t for t, T in enumerate(TT) if (T[x], T[2+y]) == qr]]))/4
    pr = cp.Problem(cp.Minimize(obj), [cp.sum(l) == 1]); pr.solve(solver=cp.CLARABEL)
    return pr.value/math.log(2)
c = 1/math.sqrt(2); cost = {}
for name, E in (("quantum maximum", [[c, c], [c, -c]]), ("negative control 2.5", [[1, 1], [1, .5]]),
                ("also not quantum: 1, 1, 1, 0.95", [[1, 1], [1, .95]]), ("value four", [[1, 1], [1, -1]])):
    P = table(E); cost[name] = (causal(P), retro(P)); print(f"   {name}: least information {cost[name][0]:.4f}, least distance to a local table {cost[name][1]:.4f} bits")
q = cost["quantum maximum"]
ok("0.0463 for the quantum maximum when the shared part may depend on both settings together", abs(q[0]-.0463) < 3e-4)
ok("least information = least distance to a local table", all(abs(x-y) < 3e-4 for x, y in cost.values()))
ok("tables outside quantum theory cost less than the quantum maximum", cost["also not quantum: 1, 1, 1, 0.95"][0] < q[0]/5)

# 3. parity law over the whole world
print("3. One parity law on an otherwise uniform start")
def parity_world(unread):
    runs = []
    for a, b, coin, z in it.product((0, 1), repeat=4):
        for u in it.product((0, 1), repeat=unread):
            if (a+b+coin+z+sum(u)) % 2: continue
            s = a ^ (z ^ coin)          # = b if nothing is unread
            runs.append((F(1), a, b, coin, coin ^ ((b ^ z ^ coin) & b)))
    return chsh_of(runs)[0]
v = [parity_world(u) for u in (0, 1, 2)]
ok("all cells read: 4; one cell unread: at most 2", v[0] == 4 and v[1] <= 2 and v[2] <= 2, [str(x) for x in v])
def parity_best(unread):   # best over all shared strategies
    tot = defaultdict(int)
    for a, b, z in it.product((0, 1), repeat=3):
        for u in it.product((0, 1), repeat=unread):
            if (a+b+z+sum(u)) % 2 == 0: tot[z, a, b] += 1
    S = 0; Z = sum(tot.values())
    for z in (0, 1): S += max(sum(tot[z, a, b]*(1 if (T[a] ^ T[2+b]) == (a & b) else 0) for a, b in B2) for T in TT)
    return F(8*S, Z)-4
ok("best over every device", [parity_best(u) for u in (0, 1, 2)] == [4, 2, 2])

# 4. conserved total
print("4. Conserved total of n two-valued cells, half filled; wings know the sum of all but `m` unread cells and the settings")
def total_best(n, m):
    k = n-m-2; S = 0; Z = math.comb(n, n//2)
    for z in range(k+1):
        W = {(a, b): math.comb(k, z)*(math.comb(m, n//2-z-a-b) if 0 <= n//2-z-a-b <= m else 0) for a, b in B2}
        S += sum(W.values())-min(W.values())
    return float(F(8*S, Z)-4)
for n in (20, 100, 1000): print("   n =", n, [(m, round(total_best(n, m), 4)) for m in (0, 1, n//10, n//2, n-3)])
ok("falls with the unread part", total_best(1000, 0) > 3.4 and total_best(1000, 100) < 2.35 and total_best(1000, 997) < 2.01)

# 5. local constraints (parity Gauss law on a plane, links and charges)
print("5. Local constraints: checks shared by a ball and a far shell")
def rank(rows):
    piv = {}
    for r in rows:
        while r:
            h = r.bit_length()-1
            if h in piv: r ^= piv[h]
            else: piv[h] = r; break
    return len(piv)
def shared(n, X, Y, frozen):
    """number of independent checks supported on X u Y that are not a check on X times one on Y"""
    ids = {}; idx = lambda c: ids.setdefault(c, len(ids)); checks = []
    for i, j in it.product(range(n), repeat=2):
        cells = [("l", min(p, q), max(p, q)) for q in ((i+1, j), (i-1, j), (i, j+1), (i, j-1)) for p in ((i, j),) if 0 <= min(q) and max(q) < n]
        if (i, j) not in frozen: cells.append(("c", (i, j)))
        checks.append(sum(1 << idx(c) for c in cells))
    r = rank(checks); allc = set(ids)
    def supported(Z):  # dimension of the space of checks supported on Z
        out = [c for c in allc if c not in Z]
        mask = {ids[c]: k for k, c in enumerate(out)}
        proj = [sum(1 << mask[b] for b in range(len(ids)) if (row >> b) & 1 and b in mask) for row in checks]
        return r-rank(proj)
    return supported(X | Y)-supported(X)-supported(Y)
n = 9; mid = 4
def cells_of(sites, n=9):
    out = set()
    for (i, j) in sites:
        out.add(("c", (i, j)))
        for q in ((i+1, j), (i-1, j), (i, j+1), (i, j-1)):
            if 0 <= min(q) and max(q) < n: p = (i, j); out.add(("l", min(p, q), max(p, q)))
    return out
d = lambda s: max(abs(s[0]-mid), abs(s[1]-mid)); sites = list(it.product(range(n), repeat=2))
ball = cells_of([s for s in sites if d(s) <= 0]); shell = cells_of([s for s in sites if d(s) == 3])
gap = {s for s in sites if 1 <= d(s) <= 2}
res = (shared(n, ball, shell, set()), shared(n, ball, shell, gap), shared(n, ball, shell, gap-{(mid+1, mid)}),
       shared(n, ball, cells_of([s for s in sites if s[1] == 8]), gap))
ok("free charges between: 0; certain vacuum between and closed shell: 1; one unread free charge between: 0; region that does not enclose: 0", res == (0, 1, 0, 0), res)

# 6. mixing
print("6. Settings mixed from k sources")
k0 = 1-math.sqrt(2-math.sqrt(2)); h = lambda x: -sum(t*log2(t) for t in ((1+x)/2, (1-x)/2) if t > 0)
print(f"   needed correlation of the guess with each setting: {k0:.4f}; bits known: {2*(1-h(k0)):.4f}")
ok("known 0.080 when the settings are independent given the shared part", abs(2*(1-h(k0))-.0802) < 1e-3)
for k in (1, 2, 5, 10, 100, 1000):
    x = k0**(1/k); print(f"   k={k}: each source known with correlation {x:.5f} (wrong {100*(1-x)/2:.3f} %), {2*k*(1-h(x)):.3f} bits in all")
random.seed(1); k = 6; P = np.array([random.random()**4 for _ in range(2**k)]); P /= P.sum()
bits_ = [[(s >> i) & 1 for i in range(k)] for s in range(2**k)]
lhs = sum(sum(P[s]*(-1)**bin(s & dd).count("1") for s in range(2**k))**2 for dd in range(2**k))
ok("identity for all parity devices", abs(lhs-2**k*(P**2).sum()) < 1e-9)

# 7. an explicit law with stations: the only chance comes from the source
print("7. One-dimensional law with a source and two stations")
def run_law(M, f, g, dist=4, late=9):
    """cells: (kind, own store, right mover, left mover). kinds: 0 empty, 1 source, 2 station A, 3 station B. Reach one cell."""
    n = 2*dist+3; o = dist+1
    c = [(0, None, None, None)]*n
    c[o] = (1, M, None, None); c[o-dist] = (2, ("free", f), None, None); c[o+dist] = (3, ("free", g), None, None)
    for _ in range(late):
        new = []
        for i in range(n):
            kind, st, _, _ = c[i]
            rm = c[i-1][2] if i else None; lm = c[i+1][3] if i+1 < n else None
            if kind == 1: rm = lm = st
            if kind == 2 and lm and st[0] == "free":
                x, y, co = lm; st = ("done", x ^ st[1], co ^ (y & st[1]))
            if kind == 3 and rm and st[0] == "free":
                x, y, co = rm; st = ("done", y ^ st[1], co ^ (x & y) ^ (x & st[1]))
            new.append((kind, st, rm, lm))
        c = new
    return c[o-dist][1][1:], c[o+dist][1][1:]
def S_law(e):
    runs = []
    for M in it.product((0, 1), repeat=3):
        for f, g in B2:
            w = F(1, 8)*(e if f else 1-e)*(e if g else 1-e)
            (a, q), (b, r) = run_law(M, f, g); runs.append((w, a, b, q, r))
    return chsh_of(runs)[0]
s = [S_law(F(e, 20)) for e in (0, 1, 2, 5, 10)]
print("   chance that the own cell of a station changes the setting: 0, .05, .1, .25, .5 ->", [str(x) for x in s])
ok("S = 4 - 2(1-kappa)^2, exactly 2 with a fair own cell", all(x == 4-8*F(e, 20)**2 for x, e in zip(s, (0, 1, 2, 5, 10))) and s[-1] == 2)

# 8. equilibrium start: strip of two-valued spins, exact transfer matrix
print("8. Equilibrium (nearest-neighbour energy) on a ring of 5 rows: dependence of one spin on a full screen column")
def strip(beta, d, W=5):
    st = list(it.product((1, -1), repeat=W))
    V = np.array([math.exp(beta*sum(s[i]*s[(i+1) % W] for i in range(W))) for s in st])
    T = np.array([[math.exp(beta*sum(a*b for a, b in zip(s, t))) for t in st] for s in st])
    M = np.diag(np.ones(len(st)))
    for _ in range(d): M = M @ T @ np.diag(V)
    free = np.ones(len(st))
    for _ in range(60): free = T @ (V*free); free /= free.sum()
    up = np.array([s[0] == 1 for s in st])
    w = M*free[None, :]; pr = (w*up).sum(1)/w.sum(1)
    return np.abs(pr-.5).max()
for beta in (.1, .2, .25):
    kap = 2*math.tanh(2*beta); row = [strip(beta, dd) for dd in range(1, 9)]
    print(f"   beta {beta}, kappa {kap:.3f}:", [f"{x:.1e}" for x in row])
    ok("  within kappa^d", all(x <= kap**(i+1)+1e-12 for i, x in enumerate(row)))
def chain(beta, d):
    """best CHSH when settings are two spins of a chain and the wings know the spin halfway"""
    t = math.tanh(beta)**d; P = {(l, a, b): (1+l*t*a)*(1+l*t*b)/8 for l in (1, -1) for a in (1, -1) for b in (1, -1)}
    ab = {(a, b): P[1, a, b]+P[-1, a, b] for a in (1, -1) for b in (1, -1)}
    best = 0
    for T1, T2 in it.product(it.product((1, -1), repeat=4), repeat=2):
        E = {(a, b): sum(P[l, a, b]/ab[a, b]*T[(1-a)//2]*T[2+(1-b)//2] for l, T in ((1, T1), (-1, T2))) for a, b in ab}
        best = max(best, max(sum(E.values())-2*E[k] for k in E))
    return best
row = [chain(.5, d) for d in (1, 2, 4, 8, 16)]; print("   chain, beta 0.5, distance 1, 2, 4, 8, 16: best CHSH", [round(x, 5) for x in row])
ok("excess decays like 4 tanh^d", all(0 <= x-2 <= 4*math.tanh(.5)**d+1e-12 for x, d in zip(row, (1, 2, 4, 8, 16))) and row[0] > 2.8)

# 9. reversible block laws, disordered but not equilibrium start
print("9. Reversible block laws (two cells of 4 values), 12 random ones: how much the cells within the other wing's reach say about a setting")
rng = np.random.default_rng(3)
def known(perm, T, m, p):
    """setting = low bit of a cell after T ticks; the m outermost cells on the far side are out of the other wing's reach.
    returns E|mean of (-1)^a given the other cells|"""
    n = 2*T; st = np.indices((4,)*n).reshape(n, -1).astype(np.int8)
    w = np.ones(st.shape[1]); bitp = np.array([(1-p)**2, p*(1-p), p*(1-p), p*p])
    for i in range(n): w = w*bitp[st[i]]
    c = st.copy()
    for t in range(T):
        lo = t
        for i in range(lo, n-lo-1, 2):
            v = perm[4*c[i]+c[i+1]]; c[i] = v//4; c[i+1] = v % 4
    a = 1-2*(c[T-1] & 1)
    s = (w*a).reshape((4**m, -1)).sum(0)
    return np.abs(s).sum()
rows = {}
perms = [rng.permutation(16) for _ in range(12)]
for p in (.5, .2):
    for T, m in ((2, 2), (3, 2), (4, 2), (5, 2), (3, 3), (4, 4), (5, 5)):
        rows[p, T, m] = np.mean([known(q, T, m, p) for q in perms])
        print(f"   bias {p}, age {T}, {m} cells out of reach: mean correlation {rows[p, T, m]:.3f}")
ok("falls when the out-of-reach part grows with the age", rows[.2, 5, 5] < rows[.2, 5, 2] and rows[.5, 5, 5] < rows[.5, 5, 2])
# 10. final conditions
print("10. A condition on the end of the world, each part local to one wing")
runs = [(F(1), a, b, coin, coin ^ (z & y)) for a, b, coin, z, y in it.product((0, 1), repeat=5) if a == z and b == y]
ok("'the setting agrees with the message from the source' at both ends: S = 4, met by chance 1/4", chsh_of(runs)[0] == 4 and len(runs) == 8)
worst = 0
for _ in range(20000):
    k = random.randint(2, 6); mu = np.array([random.random()**3 for _ in range(k)]); hh = np.array([random.uniform(-3, 3) for _ in range(k)])
    mu /= mu.sum(); nu = mu*np.exp(hh); nu /= nu.sum(); worst = max(worst, .5*abs(mu-nu).sum()-math.tanh((hh.max()-hh.min())/4))
ok("influence bound tanh(range/4)", worst <= 1e-12)
print(f"   three-kind energy, six neighbours: bound applies above T = {1/(2*math.atanh(1/6)):.2f}")
print("all as expected" if not bad else "FAILED: "+str(bad))
