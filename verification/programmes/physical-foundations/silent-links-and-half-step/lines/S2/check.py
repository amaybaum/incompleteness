# World of line S2: explicit law, attacks, exact counts. Runs in under a minute.
import numpy as np, itertools, sys
np.set_printoptions(legacy="1.25"); rng = np.random.default_rng(5); ok = True
def say(name, good, info=""):
    global ok; ok &= bool(good); print(("ok   " if good else "FAIL ") + name, info)
def weight(p):                      # which cells enter the secret of place s: z-s a square mod p (0 included)
    sq = {i*i % p for i in range(p)}; return np.array([d in sq for d in range(p)], dtype=np.uint8)
def rows(p): u = weight(p); return np.array([np.roll(u, s) for s in range(p)], dtype=np.uint8)

# ---------- 1. the law, the same rule at every site ----------
def dust(h, hp, g, gp, nl=1):       # two dust digits, each with its value one tick ago; reversible, reach one site
    return (h, g, hp ^ np.roll(h, 1, 0) ^ np.roll(h, -1, 0) ^ (nl & g & h), gp ^ np.roll(g, 1, 0) ^ np.roll(g, -1, 0) ^ h)
def back(h1, h, g1, g):             # inverse of dust for nl = 1
    return h1 ^ np.roll(h, 1, 0) ^ np.roll(h, -1, 0) ^ (g & h), g1 ^ np.roll(g, 1, 0) ^ np.roll(g, -1, 0) ^ h
def lay(token, addr, s, kind, dist):
    token[s] = kind; b = bin(dist)[2:]
    for i, c in enumerate(b): addr[(s+1+i) % len(token)] = int(c)
    addr[(s+1+len(b)) % len(token)] = 2     # end mark
def partner(token, addr, s):        # read the digits beside the half up to the end mark
    p = len(token); v = 0; i = 1
    while addr[(s+i) % p] in (0, 1) and i < p: v = 2*v + addr[(s+i) % p]; i += 1
    return (s + v) % p if token[s] == 1 else (s - v) % p
def answers(token, addr, setting, h, W):
    """left half: world parity seen from its place. right half: the same if both halves point at each other,
    plus y times partner's setting digit; otherwise the parity seen from its own place."""
    out = {}
    R = W @ h.astype(np.int64) % 2
    for s in np.nonzero(token)[0]:
        if token[s] == 1: out[int(s)] = int(R[s])
        else:
            q = partner(token, addr, s)
            linked = token[q] == 1 and partner(token, addr, q) == s
            out[int(s)] = int(R[q] ^ (setting[s] & setting[q])) if linked else int(R[s])
    return out
p = 101; W = rows(p).astype(np.int64)
token = np.zeros(p, int); addr = np.full(p, 3)
L1, R1, L2, R2 = 10, 60, 30, 85
lay(token, addr, L1, 1, R1-L1); lay(token, addr, R1, 2, R1-L1); lay(token, addr, L2, 1, R2-L2); lay(token, addr, R2, 2, R2-L2)
h, hp, g, gp = [rng.integers(0, 2, p, dtype=np.uint8) for _ in range(4)]
start = tuple(a.copy() for a in (h, hp, g, gp))
T = 20000; rec = np.zeros((T, 8), dtype=int); moved = addr.copy(); lay(token.copy(), moved, L1, 1, 7)
broken = np.zeros((T, 2), dtype=int)
for t in range(T):
    o = answers(token, addr, g, h, W)                     # settings are the g-dust digits at the halves: made inside
    rec[t] = [g[L1], g[R1], o[L1], o[R1], g[L2], g[R2], o[L2], o[R2]]
    if t < 4000: o2 = answers(token, moved, g, h, W); broken[t] = o2[R1], o2[R2]
    n = dust(h, hp, g, gp); h, hp, g, gp = n[2], n[0], n[3], n[1]
def S(x, y, a, b):
    E = [[np.mean(1 - 2.0*((a ^ b)[(x == i) & (y == j)])) for j in (0, 1)] for i in (0, 1)]
    return E[0][0] + E[0][1] + E[1][0] - E[1][1]
x1, y1, a1, b1, x2, y2, a2, b2 = rec.T
say("both pairs, one start, 20000 ticks, settings from dust: S1, S2", S(x1, y1, a1, b1) == 4 and S(x2, y2, a2, b2) == 4, (S(x1, y1, a1, b1), S(x2, y2, a2, b2)))
base = rec[:, [1, 3, 5, 7]] @ np.array([1, 2, 4, 8]); far = x1 + 2*x2
dev = max(abs(np.mean(base[far == i] == v) - 1/16) for i in range(4) for v in range(16))
say("B-team (y1,b1,y2,b2) for each far (x1,x2): largest deviation from 1/16", dev < 5*np.sqrt(1/16/5000), round(dev, 4))
say("A turns the address of its half away: B's share of ones", abs(broken[:4000, 0].mean() - .5) < .04, broken[:4000, 0].mean())
for t in range(T): h1, g1 = h, g; q = back(h1, hp, g1, gp); h, g, hp, gp = hp, gp, q[0], q[1]
say("law runs backwards to the start", all((a == b).all() for a, b in zip((h, hp, g, gp), start)))

# ---------- 2. how much a team must hold ----------
def least(p, q):                    # least number of cells left in a combination of exactly q uses (one tick)
    M = [int("".join(map(str, r)), 2) for r in rows(p)]
    return min(bin(np.bitwise_xor.reduce(np.array([M[0]] + [M[i] for i in c], dtype=object))).count("1") for c in itertools.combinations(range(1, p), q-1))
for P, expect in ((13, [7, 6, 3]), (29, [15, 14, 9]), (101, [51, 50, 41])):
    got = [least(P, q) for q in (1, 2, 3)]; say(f"ring of {P}: cells needed with 1, 2, 3 uses in one tick", got == expect, got)
def distance(p):                    # exact least (uses + cells) for small rings
    M = [int("".join(map(str, r)), 2) for r in rows(p)]; best = 99; acc = 0
    for i in range(1, 2**p):
        low = (i & -i).bit_length()-1; acc ^= M[low]; gray = i ^ (i >> 1); best = min(best, bin(gray).count("1") + bin(acc).count("1"))
    return best
say("ring of 13: distance (uses + cells)", distance(13) == 6)
# brute force: every known set of k cells and 2 uses, exact table for the 2^unknown contents
def brute(p, K, uses):
    U = [z for z in range(p) if z not in K]; M = rows(p)[list(uses)][:, U]
    H = np.array(list(itertools.product((0, 1), repeat=len(U))), dtype=np.uint8); o = (H @ M.T) % 2
    c = np.unique(o @ (1 << np.arange(len(uses))), return_counts=True)[1]; return len(c) == 2**len(uses) and len(set(c)) == 1
say("ring of 13: 3 uses, all sets of 2 known cells: even", all(brute(13, K, (0, 1, 2)) for K in itertools.combinations(range(13), 2)))
bad = [z for z in range(13) if (rows(13)[0] ^ rows(13)[1] ^ rows(13)[2])[z]]
say("ring of 13: 3 uses and the right 3 cells: signal", not brute(13, bad, (0, 1, 2)), bad)

# ---------- 3. attacks on simpler worlds ----------
N = 40000; H = rng.integers(0, 2, (p, N), dtype=np.uint8); X = rng.integers(0, 2, (2, N), dtype=np.uint8)
plain = H.sum(0) % 2; say("plain parity, two pairs, one tick: b1+b2 = x1+x2 always (y=1)", ((plain ^ X[0]) ^ (plain ^ X[1]) == (X[0] ^ X[1])).all())
def run(P, nl, ticks, n):           # list of h over ticks, n packed random starts
    a = [rng.integers(0, 2**63, (P, n), dtype=np.int64)*2 + rng.integers(0, 2, (P, n)) for _ in range(4)]; out = []
    for _ in range(ticks):
        out.append(a[0]); n2 = dust(*a, nl=-1 if nl else 0); a = [n2[2], n2[0], n2[3], n2[1]]
    return out
def sec(P, hs):                     # secrets [tick][place]
    u = weight(P); return [[np.bitwise_xor.reduce(hh[[(s+d) % P for d in range(P) if u[d]]], axis=0) for s in range(P)] for hh in hs]
def meansign(v): return 1 - 2*np.unpackbits(v.view(np.uint8)).mean()
for nl in (0, 1):
    R = sec(p, run(p, nl, 17, 2000)); m = [abs(meansign(R[8+k][0] ^ R[8-k][0] ^ R[8][k] ^ R[8][p-k])) for k in (1, 2, 4, 8)]
    say(("linear" if not nl else "nonlinear") + " dust, 4 uses (s,t±k),(s±k,t), k=1,2,4,8: mean sign", (min(m) == 1) if not nl else max(m) < .015, np.round(m, 4))

# ---------- 4. neighbouring ticks, exact: mean sign 2^-(cells left) ----------
P = 5; bits = 4*P; allc = np.arange(2**bits, dtype=np.uint32)
def exact(P, K, comb):              # start = slices t-1, t ; comb = list of (tick in -1,0,1 ; place). K known zero
    c = [((allc[:, None] >> (k*P + np.arange(P))) & 1).astype(np.uint8).T for k in range(4)]
    for a in c: a[list(K)] = 0
    h, hp, g, gp = c; nh = dust(h, hp, g, gp)[2]; f = {-1: hp, 0: h, 1: nh}; u = weight(P); v = np.zeros(2**bits, dtype=np.uint8)
    for t, s in comb: v ^= np.bitwise_xor.reduce(f[t][[(s+d) % P for d in range(P) if u[d]]], axis=0)
    return 1 - 2.0*v.mean()
rect = [(1, 0), (-1, 0), (0, 1), (0, 4)]
say("ring of 5: rectangle of 4 uses, mean sign 1/8 = 2^-3", exact(5, (), rect) == 1/8); say("... with one of the 3 cells known: 1/4", exact(5, (0,), rect) == 1/4)
worst = max(abs(exact(5, (), c)) for r in (1, 2, 3) for c in itertools.combinations([(t, s) for t in (-1, 0, 1) for s in range(3)], r))
say("ring of 5: up to 3 uses in 3 ticks", worst <= 1/8, worst)

# ---------- 5. longer times, sampled: all combinations of up to 3 uses ----------
P = 13; ticks = 14; R = sec(P, run(P, 1, ticks, 1024)); n = 65536
A = np.array([[r for r in R[t]] for t in range(ticks)]).reshape(ticks*P, -1); sg = (1 - 2*np.unpackbits(A.view(np.uint8), axis=1).astype(np.int8)).astype(np.float32)
two = np.abs(sg @ sg.T)/n; np.fill_diagonal(two, 0); m3 = 0
for s in [i*P for i in range(ticks)]: 
    t3 = np.abs((sg*sg[s]) @ sg.T)/n; np.fill_diagonal(t3, 0); t3[s, :] = 0; t3[:, s] = 0; m3 = max(m3, t3.max())
say("ring of 13, 14 ticks: largest mean sign of 2 and 3 uses (noise about 0.02)", two.max() < .025 and m3 < .025, (round(float(two.max()), 4), round(float(m3), 4)))
# ---------- 6. old note and late change ----------
R0 = rng.integers(0, 2, N); note = R0; flip = rng.integers(0, 2, N)
say("a secret kept after its note has arrived: C's flip is read with certainty", ((R0 ^ flip ^ note) == flip).all())
eps = .9; say("uncertain start, mean sign .9 per cell: 1 use, 51 unknown cells", abs(eps**51 - 0.0046) < 1e-4, round(eps**51, 5))
# ---------- 7. unbounded line: every new secret is flipped by a datum that no earlier secret and no reader's past sees ----------
P = 601; e = 40; T = 30; good = True          # ring so large that nothing wraps in T ticks: an unbounded line
for trial in range(40):
    w = rng.integers(0, 2, 2*e+1); w[0] = w[-1] = 1           # any weights with both ends used
    st = [rng.integers(0, 2, P, dtype=np.uint8) for _ in range(4)]; s1, s2 = 280, 300; B = 320
    def film(a):
        out = []; a = list(a)
        for _ in range(T): out.append(a[0]); n = dust(*a); a = [n[2], n[0], n[3], n[1]]
        return np.array(out)
    f0 = film(st); sec1 = lambda f, s: f[:, s-e:s+e+1] @ w % 2
    for t in (0, 7, 29):
        for s, sign, other in ((s2, 1, s1), (s1, -1, s2)):
            a = [q.copy() for q in st]; a[0][s + sign*(e+t)] ^= 1; f1 = film(a)
            mine = sec1(f0, s) ^ sec1(f1, s); oth = sec1(f0, other) ^ sec1(f1, other)
            cone = all((f0[k, B-(T-1-k):B+(T-1-k)+1] == f1[k, B-(T-1-k):B+(T-1-k)+1]).all() for k in range(T)) if sign*(s-B) + e + t > T-1 else True
            good &= mine[t] == 1 and not mine[:t].any() and not oth[:t+1].any() and cone
say("line: the datum flips the new secret, none earlier, not the other link's, and nothing in B's past", good)
# ---------- 8. closed ring: the unknown digits get used up ----------
P = 5; n5 = 2**20; c = [((np.arange(n5)[:, None] >> (k*P + np.arange(P))) & 1).astype(np.uint8).T for k in range(4)]
film5 = []; a = c; u = weight(P)
for t in range(60):
    film5.append(np.bitwise_xor.reduce(a[0][[d for d in range(P) if u[d]]], axis=0)); n = dust(*a); a = [n[2], n[0], n[3], n[1]]
film5 = np.array(film5); left = []; right = 0; tries = 0; when = []
for true in rng.integers(0, n5, 40):
    alive = np.arange(n5); done = None
    for t in range(60):
        pred = film5[t][alive]; sure = pred.min() == pred.max()
        if t >= 40: tries += 1; x = rng.integers(0, 2); b = film5[t][true] ^ x; right += sure and (b ^ pred[0]) == x   # y=1, x from an independent source
        elif done is None and len(set(alive)) and all(len(set(film5[k][alive])) == 1 for k in range(t, 60)): done = t
        alive = alive[pred == film5[t][true]]
    when.append(done)
say("ring of 5 (20 unknown digits): after 40 uses with y=0 B reads A's setting", right/tries > .9, (right/tries, "secrets known after about", float(np.median([w for w in when if w is not None])), "uses"))
# ---------- 9. late pairs: a world register, spread by a code ----------
from collections import Counter
from fractions import Fraction
def play(order, sets):              # order: string of A/B asks; sets: their settings. exact joint table of answers
    tab = Counter()
    def go(i, st, out, pr):
        if i == len(order): tab[tuple(out)] += pr; return
        w, x = order[i], sets[i]
        if st is not None and st[0] != w: go(i+1, None, out + [st[1] ^ (st[2] & x)], pr); return    # second ask: r + xy, unlock
        for r in (0, 1): go(i+1, st if st is not None else (w, r, x), out + [r], pr/2)               # first ask, or coin while locked
    go(0, None, [], Fraction(1)); return tab
def held_table(order, sets, keep):
    t = Counter()
    for o, pr in play(order, sets).items(): t[tuple(o[i] for i in keep)] += pr
    return t
fine = True; cases = 0
for nA, nB in itertools.product(range(4), repeat=2):
    for pos in itertools.combinations(range(nA+nB), nA):
        order = "".join("A" if i in pos else "B" for i in range(nA+nB))
        for i, j in itertools.product(range(nA+1), range(nB+1)):      # a reader holds A's first i and B's first j records
            keep = [k for k in range(len(order)) if order[:k+1].count(order[k]) <= (i if order[k] == "A" else j)]
            for sets in itertools.product((0, 1), repeat=len(order)):
                ref = play("".join(order[k] for k in keep), [sets[k] for k in keep]); cases += 1
                fine &= held_table(order, sets, keep) == ref
say("register: asks outside the reader's past never show, up to 3 asks a side, all orders", fine, cases)
say("register: A first or B first, S = 4", all(play(o, (x, y))[(r, r ^ (x & y))] == Fraction(1, 2) for o in ("AB", "BA") for x in (0, 1) for y in (0, 1) for r in (0, 1)))
Hm = np.array([[(c >> k) & 1 for c in range(1, 8)] for k in range(3)]); words = np.array(list(itertools.product((0, 1), repeat=7)))
C1 = words[((words @ Hm.T) % 2 == 0).all(1)]; C2 = [tuple(w) for w in C1 if w.sum() % 2 == 0]; code = {0: C2, 1: [tuple(w) for w in C1 if w.sum() % 2]}
unread = all(Counter(tuple(w[k] for k in K) for w in code[0]) == Counter(tuple(w[k] for k in K) for w in code[1]) for K in itertools.combinations(range(7), 2))
def decode(w): s = (Hm @ np.array(w)) % 2; e = int(s @ [1, 2, 4]); v = list(w); v[e-1] ^= (e > 0); return sum(v) % 2
robust = all(decode([v if i == k else c for i, c in enumerate(w)]) == b for b in (0, 1) for w in code[b] for k in range(7) for v in (0, 1))
three = any(Counter(tuple(w[k] for k in K) for w in code[0]) != Counter(tuple(w[k] for k in K) for w in code[1]) for K in itertools.combinations(range(7), 3))
say("seven cells hold one digit: 2 readers learn nothing, 1 reset does nothing, 3 readers can learn", unread and robust and three)
print("all as expected" if ok else "SOMETHING FAILED"); sys.exit(not ok)
