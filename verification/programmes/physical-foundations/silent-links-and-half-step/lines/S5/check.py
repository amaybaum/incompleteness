"""S5: recipes for messages through links without a speed limit. Exact unless marked 'sampled'."""
import itertools as it, math, random
from fractions import Fraction as Fr
from collections import Counter, defaultdict
import numpy as np
ok = True
def expect(name, got, want):
    global ok
    good = got == want; ok &= good
    print(("  " if good else "!!"), name, "=", got, "" if good else f"(expected {want})")

print("== 1 closed box source: ring of m two-valued cells, second order, unread; one pair every 3 ticks")
m = 7; N = 1 << (2*m); full = (1 << m) - 1
rot = lambda v, k: ((v << k) | (v >> (m-k))) & full
def tick(now, bef):            # next_i = (left AND NOT right) + second left - before  (mod 2), one-to-one
    return ((rot(now, 1) & ~rot(now, m-1)) ^ rot(now, 2) ^ bef) & full, now
now = np.arange(N) & full; bef = np.arange(N) >> m
R, V = [], []; runs = 90
for i in range(runs):
    R.append(((now >> 0) & 1).astype(np.uint8)); V.append(((now >> 2) & 1).astype(np.uint8))
    for _ in range(3): now, bef = tick(now, bef)
# answers a = r, b = r + v*x*y : v = 1 link acts (S=4), v = 0 plain (S=2)
expect("every single run silent for an even start, S", {(int((r ^ v).sum()*2 == N), int(r.sum()*2 == N), 2 + 2*v.mean()) for r, v in zip(R, V)}, {(1, 1, 3.0)})
rng = random.Random(5); worst = 0; late = 0; used = 0; miss = 0; trials = 60
for _ in range(trials):
    h = rng.randrange(N); alive = np.ones(N, bool); wrong = 0
    for i in range(runs):
        # B's prediction of the whole table (r, v) by majority of the starts that fit his notes
        c = np.bincount(R[i][alive]*2 + V[i][alive], minlength=4); g = int(c.argmax())
        t = int(R[i][h]*2 + V[i][h]); x, y = rng.randrange(2), rng.randrange(2)
        if g != t: wrong += 1; late = max(late, i+1)
        if i >= 45 and (g & 1):          # B asks 1 and names A's bit from his own answer alone
            b = int(R[i][h] ^ (V[i][h] & x)); used += 1; miss += (b ^ (g >> 1)) != x
        a = int(R[i][h]); b = int(R[i][h] ^ (V[i][h] & x & y))        # told later by ordinary news
        alive &= (R[i] == a) & ((R[i] ^ (V[i] & (x & y))) == b)
    worst = max(worst, wrong)
print(f"   sampled: {trials} unread starts, 2^{2*m} candidates; most wrong tables {worst}, last at run {late}; after run 45: {used} bits named, {miss} wrong")
expect("bits wrong after calibration", miss, 0); expect("mistakes within 4*2m", worst <= 8*m, True)

print("== 2 OI's explicit rule (SM 3.1), ring of L, q values")
def ring(now, bef, q):
    L = len(now)
    return tuple((now[i-1] + (now[(i+2) % L] if now[(i+1) % L] == 0 else now[(i+1) % L]) - bef[i]) % q for i in range(L))
bad = tot = 0
for L, q in ((5, 2), (6, 2), (4, 3)):
    for s in it.product(range(q), repeat=2*L):
        n, b = s[:L], s[L:]; nx = ring(n, b, q)
        for j in range(L):             # holder of j+1 with known j+1 (before), j+2, j+3 (now) names the digit at j
            k = (j+1) % L; r = n[(k+2) % L] if n[(k+1) % L] == 0 else n[(k+1) % L]
            bad += (nx[k] + b[k] - r) % q != n[j]; tot += 1
expect("wrong readings of a site by its right neighbour", bad, 0); print("   cases", tot)
# clean patch of w cells, all else even: how many cells still have a fixed value after t ticks (best contents)
def patch(L, w, T):
    best = [0]*(T+1); even = True; K = L-w
    ext = np.arange(1 << (2*K), dtype=np.int64)
    for c in range(1 << (2*w)):
        n = [np.full(ext.shape, (c >> i) & 1) for i in range(w)] + [(ext >> i) & 1 for i in range(K)]
        b = [np.full(ext.shape, (c >> (w+i)) & 1) for i in range(w)] + [(ext >> (K+i)) & 1 for i in range(K)]
        for t in range(T+1):
            best[t] = max(best[t], sum(int(n[i].min() == n[i].max()) for i in range(w)))
            if 0 < t <= w and t < K: even &= int(n[t-1].sum())*2 == len(ext)
            n, b = [(n[i-1] + np.where(n[(i+1) % L] == 0, n[(i+2) % L], n[(i+1) % L]) + b[i]) & 1 for i in range(L)], n
    return best, even
pb, ev = patch(9, 4, 5)
print("   patch of 4 known cells in even surroundings (ring of 9): cells still certain after 0..5 ticks:", pb)
expect("nothing certain once t >= 4; boundary cell exactly even", (max(pb[4:]), ev), (0, True))

print("== 3 which laws let a laboratory close itself: next = f(left, right) - before, two values")
walls = []
for f in range(16):
    found = None
    for w in range(1, 7):
        for c in range(1 << (2*w)):
            n = [(c >> i) & 1 for i in range(w)]; b = [(c >> (w+i)) & 1 for i in range(w)]; seen = set()
            while True:                       # 2 = unknown; an unknown input is tried with both values
                key = (tuple(n), tuple(b))
                if all(v == 2 for v in n) or key in seen: break
                seen.add(key); e = [2]+n+[2]; nx = []
                for i in range(w):
                    o = {(f >> (2*l+r)) & 1 for l in ((0, 1) if e[i] == 2 else (e[i],)) for r in ((0, 1) if e[i+2] == 2 else (e[i+2],))}
                    nx.append(2 if len(o) == 2 or b[i] == 2 else o.pop() ^ b[i])
                n, b = nx, n
            if any(v != 2 for v in n): found = w; break
        if found: break
    if found: walls.append((f, found))
print("   patterns up to 6 cells that stay certain for ever, whatever is outside (rule, width):", walls)
expect("closing patterns: the four rules 'read one side only if the other shows a given value' and the two constant ones", [f for f, _ in walls], [0, 1, 2, 4, 8, 15])

print("== 4 additive law with even surroundings: independent digits of a patch of w cells still known after t ticks")
def rank(rows):
    piv = {}
    for r in rows:
        while r:
            h = r.bit_length()
            if h in piv: r ^= piv[h]
            else: piv[h] = r; break
    return len(piv)
res = []; w = 8
for t in range(0, 10):
    M = w + 2*t + 4; off = t+2
    n = [1 << i for i in range(M)]; b = [1 << (M+i) for i in range(M)]
    for _ in range(t): n, b = [(n[i-1] if i else 0) ^ (n[i+1] if i < M-1 else 0) ^ b[i] for i in range(M)], n
    out = sum(1 << i for i in range(2*M) if not off <= i % M < off+w)
    res.append(2*w - rank([v & out for v in n[off:off+w] + b[off:off+w]]))
expect("known digits, w=8, t=0..9", res, [max(0, 16-2*t) for t in range(10)])
def outside(D, t):          # cubic lattice: start digits farther than D in the digit at the centre after t ticks
    S = 2*t+3; z = np.zeros((S, S, S), np.uint8); c = t+1; now = z.copy(); now[c, c, c] = 1; bef = z.copy()
    for _ in range(t):
        s = z.copy()
        for ax in range(3): s ^= np.roll(now, 1, ax) ^ np.roll(now, -1, ax)
        now, bef = s ^ bef, now
    g = np.abs(np.indices((S, S, S)) - c).sum(0)
    return int(now[g > D].sum()), int(bef[g > D].sum())
tab = {D: [outside(D, t)[0] for t in range(1, 9)] for D in (0, 2, 4, 6)}
for D in tab: print(f"   clean radius {D}: unknown start digits in the secret after 1..8 ticks: {tab[D]}")
expect("clean radius D: known for D ticks", all(all(v == 0 for v in tab[D][:D]) for D in tab), True)

def tv(p, q): return sum(abs(p.get(k, 0) - q.get(k, 0)) for k in set(p) | set(q)) / 2
def dist(items):
    c = Counter(items); n = sum(c.values()); return {k: Fr(v, n) for k, v in c.items()}

print("== 5 dust lane: digits stream past the link head from outside; an upstream head of the same kind is used first")
def lane(kind, x, known):       # returns the notes of the receiving side
    out = []
    for d in it.product((0, 1), repeat=3):
        cells = [(v, False) for v in d]               # next dust to arrive first
        notes = []
        if known:                                     # upstream head takes the first digit, note 0 -> digit
            v = cells[0][0]; notes.append(v)
            cells[0] = {"copy": (v, False), "swap": (0, False), "mark": (v, True)}[kind]
        r = next(v for v, spent in cells if not spent)     # main head waits for unspent dust
        out.append((tuple(notes), r ^ x))                  # receiver asks 1 : r + x*1
    return dist(out)
for kind, want in (("copy", 1), ("swap", 1), ("mark", 0)):
    expect(f"{kind}: difference for the receiver without / with upstream head",
           (tv(lane(kind, 0, 0), lane(kind, 1, 0)), tv(lane(kind, 0, 1), lane(kind, 1, 1))), (0, want))

print("== 6 threads: the partner is found by following marked cells; the holder of BOTH ends sees a far cut")
D8 = {"N": (0, 1), "S": (0, -1), "E": (1, 0), "W": (-1, 0)}
def follow(cells, start, goal):
    p = start
    for _ in range(10000):
        if p == goal: return True
        if p not in cells: return False
        dx, dy = D8[cells[p]]; p = (p[0]+dx, p[1]+dy)
    return False
R_ = 40; path = {}
for i in range(R_): path[(i, 0)] = "E"
path[(R_, 0)] = "N"
for i in range(R_, 0, -1): path[(i, 1)] = "W"
A, B = (0, 0), (0, 1)                                 # both ends in one hand, the thread runs to distance 40
def table(cells):
    T = {}
    for x, y in it.product((0, 1), repeat=2):
        T[x, y] = dist((r, r ^ (x & y)) if follow(cells, A, B) else (r, s) for r in (0, 1) for s in (0, 1))
    return T
def Sval(T): return sum((-1)**(x*y) * sum((-1)**(a ^ b)*p for (a, b), p in T[x, y].items()) for x, y in T)
whole = table(path); cut = dict(path); del cut[(R_, 0)]; cutT = table(cut)
expect("S whole, S cut, change of the holder's joint chances", (Sval(whole), Sval(cutT), max(tv(whole[k], cutT[k]) for k in whole)), (4, 0, Fr(1, 2)))
expect("each answer alone still even", all(sum(p for (a, b), p in T[k].items() if b) == Fr(1, 2) for T in (whole, cutT) for k in T), True)
# where may the deciding cell lie, if news goes one lattice step per tick?  (plane, ends 6 apart)
def allowed(A, B, W=14):
    d = lambda P, Q: abs(P[0]-Q[0]) + abs(P[1]-Q[1])
    Z = [(i, j) for i in range(-W, W+1) for j in range(-W, W+1)]
    return sorted(X for X in Z if max(map(abs, X)) <= 8 and all(d(X, z) <= max(d(A, z), d(B, z)) for z in Z))
diag = allowed((-3, -3), (3, 3)); axis = allowed((-3, 0), (3, 0))
expect("diagonal ends: only the straight line", diag, [(i, i) for i in range(-3, 4)])
print("   ends along an axis: cells allowed", len(axis), "= a thin diamond" , len(axis) == 25)

print("== 7 addresses: halves name each other's place (handshake), spent dust marked, each half asked once")
def world(actsA, planB, always=True, both=False):
    """two pairs. actsA: list of (time, pair, x) by the far side; planB: view -> next act of the near side, at times 1, 3, 5.
    Each half has its own dust lane; every question burns one digit of its lane (always=True) or only the first of the pair."""
    out = []
    for dust in it.product((0, 1), repeat=4):
        half = {(s, p): None for s in "AB" for p in (0, 1)}; done = {}; view = []
        def ask(side, p, q):
            k = (side, p); o = ("B" if side == "A" else "A", p)
            if k in done: return "burnt"
            if half[k] is None:                       # first question of the pair: fresh digit of this half's lane
                r = dust[2*(side == "B")+p]; half[o] = (r, q); done[k] = r; used = True
            else:
                r, q0 = half[k]; done[k] = r ^ (q0 & q); used = always
            return done[k] if always else (done[k], used)      # own lane: is the digit gone?
        for t in range(7):
            if t % 2 == 0:
                for (tt, p, x) in actsA:
                    if tt == t: ask("A", p, x)
                continue
            act = planB(tuple(view))
            if act is None: continue
            if act[0] == "ask": view.append(ask("B", act[1], act[2]))
            if act[0] == "look": view.append(half[("B", act[1])])               # shows both digits of a half
            if act[0] == "cmp":                                                 # true notes: do the answers to 0 / to 1 agree?
                h0, h1 = half[("B", 0)], half[("B", 1)]
                view.append(None if None in (h0, h1) else (h0[0] ^ h1[0], h0[0] ^ h0[1] ^ h1[0] ^ h1[1]))
        out.append(tuple(sorted(done.items())) if both else tuple(view))
    return dist(out)
first = [None] + [("ask", p, y) for p in (0, 1) for y in (0, 1)]
plans = []                                            # every adaptive plan: first act, then an act for each answer
for f0 in first:
    for g0, g1 in it.product(first, repeat=2):
        plans.append(lambda v, f0=f0, g0=g0, g1=g1: f0 if len(v) == 0 else (g0 if v[0] == 0 else g1) if len(v) == 1 else None)
far = [[]] + [[(t, p, x)] for t in (0, 2, 4) for p in (0, 1) for x in (0, 1)]
far += [[(t, 0, x), (s, 1, z)] for t in (0, 2, 4) for s in (0, 2, 4) for x in (0, 1) for z in (0, 1)]
sig = max(tv(world(far[0], pl), world(f, pl)) for pl in plans for f in far)
expect(f"largest signal over {len(plans)} near plans and {len(far)} far plans", sig, 0)
S2 = []
for order in (0, 4):                                  # far side asks before or after the near side
    for p in (0, 1):
        tot = 0
        for x, y in it.product((0, 1), repeat=2):
            other = lambda v, y=y, p=p: ("ask", p, y) if not v else ("ask", 1-p, 1) if len(v) == 1 else None
            for o, pr in world([(order, p, x), (order, 1-p, 1)], other, both=True).items():
                o = dict(o); tot += (-1)**(x*y) * (-1)**(o["A", p] ^ o["B", p]) * pr
        S2.append(tot)
expect("S of both pairs, far side first / second", S2, [4, 4, 4, 4])
expect("if only the first question of a pair burns a digit, looking at one's own lane shows",
       max(tv(world([], pl, always=False), world(f, pl, always=False)) for pl in plans for f in far), 1)
look = lambda v: ("look", 0) if not v else None
expect("a contact that shows both digits of a half", tv(world([(0, 0, 0)], look), world([(0, 0, 1)], look)), 1)
cmp_ = lambda v: ("cmp",) if not v else None
expect("one true comparison of two halves", tv(world([(0, 0, 0), (0, 1, 0)], cmp_), world([(0, 0, 1), (0, 1, 0)], cmp_)), 1)
# no handshake: a far device that merely carries the address of a half overwrites it; near side holds both halves of a pair
def wild(on):
    T = []
    for r, s in it.product((0, 1), repeat=2):
        a = r; stored = (r, 1); stored = (s, 0) if on else stored; T.append((a, stored[0] ^ (stored[1] & 1)))
    return dist(T)
expect("without handshake: a far device with the same address, holder of both halves sees", tv(wild(0), wild(1)) , Fr(1, 2))

print("== 8 numbers at S = 2*sqrt 2")
s = 2*math.sqrt(2)
print(f"   unknown digits per run (mean S) >= (S-2)/2 = {(s-2)/2:.3f} bit; best live question >= (S-2)/8 = {(s-2)/8:.3f};"
      f" twins for 1% error: {math.ceil(math.log(.01)/math.log(1-(s-2)/8))}; cut runs for 1%: {math.ceil(2*math.log(100)/((s-2)/8)**2)}")
print("all as expected" if ok else "SOMETHING FAILED")
