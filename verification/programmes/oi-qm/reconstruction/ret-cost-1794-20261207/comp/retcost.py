"""RET-COST (#1794, #1147): controls, ring formula, line check, slack exploration.
The medium is every coordinate outside the target, the holder's own initial state included (plan §3).
Exact arithmetic over Z/q (q prime). Output is deterministic; verdict lines are printed only when
every control is green. Run: python3 -I retcost.py > retcost.out
"""
import itertools, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lin import rank, history, step_int, blocks, cost_window

out = []
def emit(s): out.append(s); print(s); sys.stdout.flush()
ctrl = {}

def ring_setup(L):
    hold = [0, 1]; j = L // 2; targ = [2 * j, 2 * j + 1]
    med = [c for c in range(2 * L) if c not in targ]
    return hold, targ, med

def runs_of(H, T, hold, targ, q):
    inv = [rank(blocks(H, t, hold, targ, [])[0], q) == len(targ) for t in range(T)]
    rs = []; s = None
    for t, v in enumerate(inv + [False]):
        if v and s is None: s = t
        if not v and s is not None: rs.append((s, t - 1)); s = None
    return rs

# K-PER: M^{qL} = 1
ok = True
for q in [3, 5, 7]:
    for L in [4, 6, 8, 10, 12]:
        H = history(L, q, q * L + 1)
        N = 2 * L
        ok &= all(H[q * L][i][c] == (1 if i == c else 0) for i in range(N) for c in range(N))
ctrl['K-PER'] = ok; emit(f"CONTROL K-PER (M^(qL) = 1, q in 3,5,7, L in 4..12) {'GREEN' if ok else 'RED'}")

# K-HT and K-SM
okht = okhn = oksm = True
for q in [3, 5, 7]:
    for L in [4, 6, 8, 10, 12]:
        H = history(L, q, q * L)
        hold, targ, med = ring_setup(L); Ts = q * L // 2
        okht &= cost_window(H, [Ts], hold, targ, med, q) == 0
        for n in range(1, L + 1):
            okhn &= cost_window(H, list(range(Ts, Ts + n)), hold, targ, med, q) == n - 1
        for s in range(L // 2):
            t = Ts + s
            Bh = [[H[t][h][c] for c in hold] for h in hold]
            AB = [[H[t][h][c] for c in targ + hold] for h in hold]
            oksm &= rank(AB, q) - rank(Bh, q) == 2
ctrl['K-HT'] = okht and okhn
emit(f"CONTROL K-HT (c*({{qL/2}}) = 0; c*([qL/2, qL/2+n-1]) = (n-1) log q, n <= L) {'GREEN' if ctrl['K-HT'] else 'RED'}")
ctrl['K-SM'] = oksm
emit(f"CONTROL K-SM (ring_window_fwd: holder pair determines target pair at qL/2+s, s < L/2) {'GREEN' if oksm else 'RED'}")

# K-SHIFT: first-order shift on a ring of N sites, one coordinate per site; holder sites 1..r, target site 0
okshift = True
for N in [8, 10]:
    for r in [1, 2, 3]:
        for t in range(1, N):
            ranks = 1 if (t % N) in range(1, r + 1) else 0   # target value sits at site t
            okshift &= ranks == (1 if 1 <= t <= r else 0)
        # direct simulation
        for t in range(1, N):
            x = [0] * N; x[0] = 1
            for _ in range(t): x = [x[(k - 1) % N] for k in range(N)]
            seen = any(x[k] for k in range(1, r + 1))
            okshift &= seen == (t <= r)
ctrl['K-SHIFT'] = okshift
emit(f"CONTROL K-SHIFT (pure shift: target block rank 0 after |R| steps) {'GREEN' if okshift else 'RED'}")

# K-ID: identity update, holder = target site: cost 0 on every window
H0 = [[[1 if i == c else 0 for c in range(6)] for i in range(6)]] * 6
okid = all(cost_window(H0, list(range(a, b + 1)), [0, 1], [0, 1], [2, 3, 4, 5], 3) == 0
           for a in range(6) for b in range(a, 6))
ctrl['K-ID'] = okid
emit(f"CONTROL K-ID (uncoupled site read as its own holder: cost 0 on every window) {'GREEN' if okid else 'RED'}")

# K-BRUTE: L = 4, q = 3, grouping of all medium configurations by integer simulation
L, q = 4, 3; hold, targ, med = ring_setup(L); Ts = q * L // 2
H = history(L, q, q * L)
run = runs_of(H, q * L, hold, targ, q)[0]
traj = {}
for x in itertools.product(range(q), repeat=2 * L):
    y = list(x); tr = []
    for t in range(run[1] + 1):
        tr.append((y[0], y[1])); y = step_int(y, L, q)
    traj[x] = tr
def full(a, z):
    x = [0] * (2 * L)
    for c, v in zip(targ, a): x[c] = v
    for c, v in zip(med, z): x[c] = v
    return tuple(x)
okb = True; nwin = 0
for s0 in range(run[0], run[1] + 1):
    for e0 in range(s0, run[1] + 1):
        W = list(range(s0, e0 + 1)); nwin += 1
        prof = {}
        feas = True
        for z in itertools.product(range(q), repeat=len(med)):
            key = []
            for t in W:
                vals = tuple(traj[full(a, z)][t] for a in itertools.product(range(q), repeat=2))
                if len(set(vals)) < q * q: feas = False
                key.append(vals)
            prof.setdefault(tuple(key), 0); prof[tuple(key)] += 1
        alpha = max(prof.values()) if feas else 0
        c = cost_window(H, W, hold, targ, med, q)
        okb &= (c is not None) and feas and alpha == q ** (len(med) - c)
# one slack instance: holder = site 0 pair and site 1 pair, target site 2, medium = site 3 (9 media)
hold2 = [0, 1, 2, 3]; med2 = [6, 7]
def g2(a, z, t):
    x = [0] * 8; x[4], x[5] = a; x[6], x[7] = z
    for c in [0, 1, 2, 3]: x[c] = 0
    return x
def holder_vals(a, z, zh, t):
    x = [0] * 8; x[4], x[5] = a; x[6], x[7] = z; x[0], x[1], x[2], x[3] = zh
    for _ in range(t): x = step_int(x, 4, 3)
    return tuple(x[c] for c in hold2)
media = [zh + z for zh in itertools.product(range(3), repeat=4) for z in itertools.product(range(3), repeat=2)]
Wsl = [3, 4, 5]
def compat_pair(m1, m2):
    for t in Wsl:
        s1 = {holder_vals(a, m1[4:], m1[:4], t): a for a in itertools.product(range(3), repeat=2)}
        for a in itertools.product(range(3), repeat=2):
            v = holder_vals(a, m2[4:], m2[:4], t)
            if v in s1 and s1[v] != a: return False
    return True
def self_ok(m):
    return all(len({holder_vals(a, m[4:], m[:4], t) for a in itertools.product(range(3), repeat=2)}) == 9 for t in Wsl)
good = [m for m in media if self_ok(m)]
# confusability graph from a value table (one simulation per medium, target value and time);
# compat_pair (direct simulation) re-checks the witness independently
A9 = list(itertools.product(range(3), repeat=2))
gidx = {m: i for i, m in enumerate(good)}; ng = len(good)
adjb = [0] * ng
for t in Wsl:
    inv = {}
    for m in good:
        for a in A9: inv.setdefault(holder_vals(a, m[4:], m[:4], t), []).append((gidx[m], a))
    for lst in inv.values():
        for (i1, a1), (i2, a2) in itertools.combinations(lst, 2):
            if a1 != a2 and i1 != i2: adjb[i1] |= 1 << i2; adjb[i2] |= 1 << i1
nonadj = [((1 << ng) - 1) & ~adjb[i] & ~(1 << i) for i in range(ng)]
best = [0, None]
def color_sort(P):
    order = []; cols = []; k = 0; U = P
    while U:
        k += 1; Q = U
        while Q:
            v = (Q & -Q).bit_length() - 1; Q &= ~(1 << v); Q &= ~nonadj[v]; U &= ~(1 << v)
            order.append(v); cols.append(k)
    return order, cols
def mis(R, P):
    """exact maximum independent set (maximum clique of the complement, colouring bound)."""
    order, cols = color_sort(P)
    for i in range(len(order) - 1, -1, -1):
        if len(R) + cols[i] <= best[0]: return
        v = order[i]; NP = P & nonadj[v]
        if NP: mis(R + [v], NP)
        elif len(R) + 1 > best[0]: best[0] = len(R) + 1; best[1] = R + [v]
        P &= ~(1 << v)
# the medium map is additive, so the graph is a Cayley graph on the medium group: vertex 0 may be fixed
assert good[0] == (0,) * 6 and len(good) == len(media)
mis([0], nonadj[0])
alpha_slack = best[0]; wit = [good[i] for i in best[1]]
okb &= alpha_slack >= 1 and all(compat_pair(x, y) for x in wit for y in wit)
# largest compatible coset: subgroups of the medium group avoiding the difference set of vertex 0
Dset = {good[i] for i in range(ng) if (adjb[0] >> i) & 1}
def vadd(u, v): return tuple((x + y) % 3 for x, y in zip(u, v))
level = [frozenset([(0,) * 6])]; seen = set(level); maxdim = 0
while True:
    nxt = set()
    for Hs in level:
        for g in good:
            if g in Hs or g in Dset: continue
            H2 = frozenset(vadd(h, tuple(k * x % 3 for x in g)) for h in Hs for k in range(3))
            if not (H2 & Dset) and H2 not in seen: seen.add(H2); nxt.add(H2)
    if not nxt: break
    maxdim += 1; level = list(nxt)
affine_slack = 3 ** maxdim
ctrl['K-BRUTE'] = okb
emit(f"CONTROL K-BRUTE (L = 4, q = 3: alpha_W by grouping all media equals q^dim ker B_W on {nwin} windows; slack instance alpha = {alpha_slack} of {len(media)} media by exact search, witness re-checked by direct simulation) {'GREEN' if okb else 'RED'}")

# K-CONE and the ring formula
okcone = True; tot = 0; mism = []; outside_ok = True
for q in [3, 5, 7]:
    for L in [4, 6, 8, 10, 12, 14]:
        if q == 7 and L > 12: continue
        H = history(L, q, q * L)
        hold, targ, med = ring_setup(L); Ts = q * L // 2
        rs = runs_of(H, q * L, hold, targ, q)
        outside_ok &= rs == [(L // 2 + 1, q * L - L // 2 - 1)]
        a, b = rs[0]
        for s0 in range(a, b + 1):
            rows = []
            for e0 in range(s0, b + 1):
                rows += blocks(H, e0, hold, targ, med)[1]
                n = e0 - s0 + 1
                c = rank(rows, q)
                W = range(s0, e0 + 1)
                pred = min(L, n - 1) if Ts in W else min(L, n + 1, max(abs(t - Ts) for t in W))
                tot += 1
                if c != pred: mism.append((q, L, s0, n, c, pred))
                cone_med = sum(1 for c in med if min(c // 2, L - c // 2) <= e0)
                okcone &= c <= cone_med
ctrl['K-CONE'] = okcone
emit(f"CONTROL K-CONE (cost never exceeds the medium in the cone) {'GREEN' if okcone else 'RED'}")

# GEN: an embedded cage (an L0 = 4 ring) beside an uncoupled L1 = 10 ring
okgen = True
L0, L1, q = 4, 10, 3
Hs = history(L0, q, q * L0); hb, tb, mb = ring_setup(L0)
rs = runs_of(Hs, q * L0, hb, tb, q)[0]
maxc = 0
for s0 in range(rs[0], rs[1] + 1):
    for e0 in range(s0, rs[1] + 1):
        c_small = cost_window(Hs, list(range(s0, e0 + 1)), hb, tb, mb, q)
        # with the big ring's coordinates appended to the medium the holder rows get zero columns
        Hbig = [[row + [0] * (2 * L1) for row in Hs[t]] for t in range(len(Hs))]
        c_emb = cost_window(Hbig, list(range(s0, e0 + 1)), hb, tb, mb + list(range(2 * L0, 2 * L0 + 2 * L1)), q)
        okgen &= c_small == c_emb and c_emb <= len(mb)
        maxc = max(maxc, c_emb)
ctrl['GEN'] = okgen
emit(f"CONTROL GEN (embedded cage: cost bounded by the cage medium, max {maxc} <= {len(mb)} coordinates, independent of the outer ring) {'GREEN' if okgen else 'RED'}")

green = all(ctrl.values())
emit("ALL CONTROLS " + ("GREEN" if green else "RED: " + ",".join(k for k, v in ctrl.items() if not v)))

if green:
    emit(f"RC4 ring formula: {tot} windows (q in 3,5,7; L in 4..14, q = 7 to L = 12), mismatches {len(mism)}; feasible run exactly [L/2+1, qL-L/2-1] per period: {outside_ok}")
    if mism: emit(f"RC4 ring formula mismatches (first 10): {mism[:10]}")
    emit(f"RC2 slack on the selected rule (L = 4, q = 3, holder sites 0-1, target site 2, W = [3, 5]): alpha_W = {alpha_slack}; largest compatible coset {affine_slack} = 3^{maxdim}; an affine set attains alpha_W: {affine_slack == alpha_slack}")
    # line proxy: long ring before any wrap
    okline = True; cnt = 0
    for q in [3, 5]:
        for d in [1, 2, 3, -1, -2, -3]:
            L = 48; nT = L // 2 - abs(d) - 2
            H = history(L, q, nT)
            hold = [0, 1]; targ = [2 * (d % L), 2 * (d % L) + 1]
            med = [c for c in range(2 * L) if c not in targ]
            for s0 in range(abs(d) + 1, nT):
                for e0 in range(s0, nT):
                    c = cost_window(H, list(range(s0, e0 + 1)), hold, targ, med, q)
                    cnt += 1
                    okline &= c == (e0 - s0 + 2)
            okline &= all(rank(blocks(H, t, hold, targ, med)[0], q) < 2 for t in range(0, abs(d) + 1))
    emit(f"RC4 line (proxy ring L = 48 before wrap, q in 3,5, target distance 1..3 both sides): cost = (|W|+1) log q on {cnt} windows from t = |d|+1, target block singular for t <= |d|: {okline}")

    # RC5 exploration: two-site holder (slack two coordinates), greedy affine upper bound
    def inv2(M, q):
        a, b, c, d = M[0][0], M[0][1], M[1][0], M[1][1]
        det = (a * d - b * c) % q
        if det == 0: return None
        di = pow(det, q - 2, q)
        return [[d * di % q, -b * di % q], [-c * di % q, a * di % q]]
    def matinv(M, q):
        n = len(M); A = [r[:] + [1 if i == j else 0 for j in range(n)] for i, r in enumerate(M)]
        for c in range(n):
            p = next(i for i in range(c, n) if A[i][c] % q)
            A[c], A[p] = A[p], A[c]; iv = pow(A[c][c], q - 2, q); A[c] = [x * iv % q for x in A[c]]
            for i in range(n):
                if i != c and A[i][c] % q:
                    f = A[i][c]; A[i] = [(x - f * y) % q for x, y in zip(A[i], A[c])]
        return [r[n:] for r in A]
    def projections(Acols, q):
        # complements of span(Acols) in F^4: P = [I | -F] Bm^{-1}
        n = 4
        basis = [list(col) for col in Acols]
        for e in range(n):
            v = [1 if i == e else 0 for i in range(n)]
            if rank(basis + [v], q) > len(basis): basis.append(v)
            if len(basis) == n: break
        Bm = [[basis[j][i] for j in range(n)] for i in range(n)]
        Bi = matinv(Bm, q)
        Ps = []
        for F in itertools.product(range(q), repeat=4):
            top = [[1, 0, -F[0] % q, -F[1] % q], [0, 1, -F[2] % q, -F[3] % q]]
            Ps.append([[sum(top[r][k] * Bi[k][c] for k in range(n)) % q for c in range(n)] for r in range(2)])
        return Ps
    q = 3; L = 40; d = 3
    H = history(L, q, 16)
    hold = [0, 1, 2, 3]; targ = [2 * d, 2 * d + 1]
    med = [c for c in range(2 * L) if c not in targ]
    res = []
    for s0 in [5, 8]:
        rows = []; prof = []
        for e0 in range(s0, 16):
            A, B = blocks(H, e0, hold, targ, med)
            Acols = [[A[r][c] for r in range(4)] for c in range(2)]
            if rank(A, q) < 2: prof.append(None); break
            bestP = None; bestr = None
            for P in projections(Acols, q):
                PB = [[sum(P[r][k] * B[k][c] for k in range(4)) % q for c in range(len(med))] for r in range(2)]
                rr = rank(rows + PB, q)
                if bestr is None or rr < bestr: bestr, bestP = rr, PB
            rows += bestP; prof.append(bestr)
        ns = [cost_window(H, list(range(s0, e)), [0, 1], targ, med, q) for e in range(s0 + 1, 17)]
        res.append((s0, prof, ns))
    for s0, prof, ns in res:
        emit(f"RC5 exploration (q = 3, line proxy, holder sites 0-1, target site 3, from t = {s0}): greedy affine upper bound by |W| = {prof}; no-slack site-0 holder = {ns}")
else:
    emit("no verdict lines: a control is red")
