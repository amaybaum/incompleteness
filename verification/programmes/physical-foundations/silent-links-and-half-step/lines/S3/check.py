"""S3 checks: exact numbers (Fractions) unless marked. Ends 'all as expected'."""
from fractions import Fraction as Fr
from itertools import product, combinations
import math, random, time
T0 = time.time(); ok = []
def want(name, got, exp):
    ok.append(got == exp); print(("ok   " if got == exp else "FAIL ") + name + ": " + str(got))
half = Fr(1, 2)

# 1. largest S for a hidden block of n equally likely contents (both sides may depend on the far setting, both silent)
def block_max(n):
    opts = {}
    for t in product((1, -1), repeat=8):
        A = {(x, y): t[2*x+y] for x in (0, 1) for y in (0, 1)}; B = {(x, y): t[4+2*x+y] for x in (0, 1) for y in (0, 1)}
        D = (A[0, 0]-A[0, 1], A[1, 0]-A[1, 1], B[0, 0]-B[1, 0], B[0, 1]-B[1, 1])
        S = sum((-1 if x and y else 1)*A[x, y]*B[x, y] for x in (0, 1) for y in (0, 1))
        opts[D] = max(S, opts.get(D, -9))
    st = {(0, 0, 0, 0): 0}
    for _ in range(n):
        new = {}
        for a, s in st.items():
            for d, v in opts.items():
                k = tuple(i+j for i, j in zip(a, d)); new[k] = max(new.get(k, -99), s+v)
        st = new
    return Fr(st[0, 0, 0, 0], n)
want("largest silent S for blocks of 1..5 equal contents", [str(block_max(n)) for n in range(1, 6)], [str(2+Fr(4*(n//2), n)) for n in range(1, 6)])

# 2. the world: 4 places; place = [sealed?, first digit, second digit, tag, partner, shown]; any distance between partners
PARTNER = {0: 1, 1: 0, 2: 3, 3: 2}
def tick(cells, act, partner=PARTNER):
    """act: place -> setting for the places that open now. One tick of the law; partner may be any table of links."""
    cells = [list(c) for c in cells]; op = {i: q for i, q in act.items() if cells[i][0]}
    for j, q in op.items():                       # link: turns the second digit of the sealed partner
        i = partner[j]
        if q and cells[i][0] and (i not in op or cells[i][3] == 1): cells[i][2] ^= 1
    out = {}
    for i, q in op.items():
        out[i] = cells[i][2] if q else cells[i][1]; cells[i] = [0, 0, 0, cells[i][3]]
    return tuple(tuple(c) for c in cells), out
def pairs(n5=5, N=32):
    """hidden start: per pair a fair digit s and an error digit w with chance n5/N (n5 of N equally likely contents)"""
    for s, w, s2, w2 in product((0, 1), repeat=4):
        p = Fr(1, 4)*(Fr(n5, N) if w else 1-Fr(n5, N))*(Fr(n5, N) if w2 else 1-Fr(n5, N))
        if p: yield p, ((1, s, s, 0), (1, s ^ w, s ^ w, 1), (1, s2, s2, 0), (1, s2 ^ w2, s2 ^ w2, 1))
def S_of(pair, order):
    S = Fr(0)
    for x, y in product((0, 1), repeat=2):
        e = Fr(0)
        for p, c in pairs():
            i, j = 2*pair, 2*pair+1; r = {}
            for acts in {"both": [{i: x, j: y}], "ij": [{i: x}, {j: y}], "ji": [{j: y}, {i: x}]}[order]:
                c, o = tick(c, acts); r.update(o)
            e += p*(-1)**(r[i] ^ r[j])
        S += -e if x and y else e
    return S
want("S of pair 1 and pair 2, opened together / first one / other first", {str(S_of(k, o)) for k in (0, 1) for o in ("both", "ij", "ji")}, {"11/4"})

def strategies(places, T):
    """all deterministic plans of a cooperating group: (what is known) -> what to open now with which setting; as decision trees"""
    if T == 0: return [None]
    res = []
    for k in range(len(places)+1):
        for sub in combinations(places, k):
            rest = tuple(p for p in places if p not in sub); later = strategies(rest, T-1)
            for qs in product((0, 1), repeat=k):
                outs = list(product((0, 1), repeat=k))
                for ch in product(later, repeat=len(outs)): res.append((dict(zip(sub, qs)), sub, dict(zip(outs, ch))))
    return res
def readers_view(R, Fq, start, partner=PARTNER):
    c, h = start, []
    while R is not None or Fq is not None:
        c, o = tick(c, {**(R[0] if R else {}), **(Fq[0] if Fq else {})}, partner)
        if R: v = tuple(o[i] for i in R[1]); h.append(v); R = R[2][v]
        if Fq: Fq = Fq[2][tuple(o[i] for i in Fq[1])]
    return tuple(h)
starts = [(int(p*4096), c) for p, c in pairs()]
def spread(rd, fr, T, partner=PARTNER):
    """number of (reader plan) for which some far plan changes the readers' chances"""
    bad = 0; n = 0; FS = strategies(fr, T)
    for R in strategies(rd, T):
        seen = set()
        for G in FS:
            d = {}
            for p, c in starts:
                v = readers_view(R, G, c, partner); d[v] = d.get(v, 0)+p
            seen.add(tuple(sorted(d.items()))); n += 1
        bad += len(seen) > 1
    return bad, n
for rd, fr, T in (((0, 2), (1, 3), 2), ((0, 3), (1, 2), 2), ((1, 3), (0, 2), 2), ((0, 1), (2, 3), 2), ((0,), (1,), 3), ((1,), (0,), 3)):
    b, n = spread(rd, fr, T); want(f"readers {rd} against far {fr}, {T} ticks, {n} pairs of plans: signals", b, 0)
b, n = spread((0, 2, 3), (1,), 1); want(f"three places against one, {n} pairs of plans: signals", b, 0)
print("     time", round(time.time()-T0, 1))

# 3. dropping one condition at a time (signal = change of a frequency by a far setting)
def signal(start_list, partner, plan, target, far):
    f = []
    for q in (0, 1):
        t = Fr(0)
        for p, c in start_list:
            r = {}
            for a in plan(q): c, o = tick(c, a, partner); r.update(o)
            t += p*target(r)
        f.append(t)
    return abs(f[1]-f[0])
clean = [(half, ((1, s, s, 0), (1, s, s, 1), (1, s, s, 0), (1, s, s, 1))) for s in (0, 1)]          # pair 2 = second copy of pair 1
want("a second copy of the same sealed digit (old record): signal", str(signal(clean, PARTNER, lambda q: [{0: q}, {1: 1, 2: 0}], lambda r: r[1] ^ r[2], 0)), "1")
two = [(Fr(1, 4), ((1, s, s, 0), (1, s, s, 1), (1, t, t, 0), (1, t, t, 1))) for s in (0, 1) for t in (0, 1)]
want("a second link onto one half (0 -> 3 while 2 -> 3): signal", str(signal(two, {0: 3, 1: 0, 2: 3, 3: 2}, lambda q: [{0: q}, {2: 0}, {3: 1}], lambda r: r[2] ^ r[3], 0)), "1")
want("the same readers with one partner each: signal", str(signal(two, PARTNER, lambda q: [{0: q}, {2: 0}, {3: 1}], lambda r: r[2] ^ r[3], 0)), "0")
for e in (Fr(1, 10), Fr(1, 100)):
    st = [(half+e if s else half-e, ((1, s, s, 0), (1, s, s, 1), (1, 0, 0, 0), (1, 0, 0, 1))) for s in (0, 1)]
    sg = signal(st, PARTNER, lambda q: [{0: q}, {1: 1}], lambda r: r[1], 0)
    kl = sum(float(p)*math.log(float(2*p)) for p in (half+e, half-e))
    want(f"sealed digit with chance 1/2+{e}: signal {sg}, knowledge bound {math.sqrt(2*kl):.5f} holds and is nearly reached", (sg == 2*e, float(sg) <= math.sqrt(2*kl) <= 1.02*float(sg)), (True, True))
# true comparisons of two halves (not in the law): notes 'first digits agree', 'second digits agree' on halves 1 and 3
f = {}
for q, q2 in product((0, 1), repeat=2):
    d = {}
    for p, c in two:
        c, _ = tick(c, {0: q, 2: q2}); n = (c[1][1] ^ c[3][1]) ^ (c[1][2] ^ c[3][2]); d[n] = d.get(n, 0)+p
    f[q, q2] = d.get(1, 0)
want("both comparisons true: product of notes shows sum of the two far settings", [str(f[k]) for k in sorted(f)], ["0", "1", "1", "0"])
# one-to-one seal: contact = (mark turns, digits stay); two contacts return the sealed state, the reader has seen the digit
def toggle(z): return (1-z[0],)+z[1:]
want("one-to-one contact: every sealed state comes back while its digit is noted", all(toggle(toggle((1, s, s))) == (1, s, s) for s in (0, 1)), True)

# 4. full counting measure: readers' cell r copies hidden h by a one-to-one contact r -> r+h; no knowledge without a known blank
tab = {}
for r, h in product((0, 1), repeat=2): tab[(r ^ h, h)] = tab.get((r ^ h, h), 0)+1
want("copy into an unknown cell: joint counts (note, hidden)", sorted(tab.values()), [1, 1, 1, 1])
want("copy into a known blank: note = hidden", all((0 ^ h) == h for h in (0, 1)), True)

# 5. veil in a finite closed world: supply. A register of k sealed digits, one opened per tick, then the register is empty
def fresh(k, ticks):
    cnt = {}
    for reg in product((0, 1), repeat=k):
        h = tuple((reg[t] if t < k else 0) for t in range(ticks)); cnt[h] = cnt.get(h, 0)+1
    return len(cnt)
want("possible visible histories with k = 1, 2, 3 sealed digits after 6 ticks", [fresh(k, 6) for k in (1, 2, 3)], [2, 4, 8])

# 6. quantum description of the outcome tables of W: isotropic table 11/16, i.e. a mixed linked pair (numerical)
v = 11/16*math.sqrt(2); want("share of the pure linked pair needed <= 1", v <= 1, True); print("     share", round(v, 4), "S =", 2*math.sqrt(2)*v)

# 7. how special is such a law? one half of B with 4 contents, two questions (answer, new content), link = any map of contents, even start
random.seed(5); N = 200000; sil = big = both = 0
for _ in range(N):
    L = [random.randrange(4) for _ in range(4)]; Q = [[(random.randrange(2), random.randrange(4)) for _ in range(4)] for _ in (0, 1)]
    S = sum(abs((-1)**Q[0][l][0]+(-1)**Q[1][l][0])+abs((-1)**Q[0][L[l]][0]-(-1)**Q[1][L[l]][0]) for l in range(4))
    big += S > 8
    def silent():
        def hist(l, w, k):
            o = ()
            for j, y in enumerate(w):
                if j == k: l = L[l]
                a, l = Q[y][l]; o += (a,)
            return o
        for n in (1, 2, 3):
            for w in product((0, 1), repeat=n):
                ref = sorted(hist(l, w, -1) for l in range(4))
                if any(sorted(hist(l, w, k) for l in range(4)) != ref for k in range(n)): return False
        return True
    if L != [0, 1, 2, 3] or True:
        s = silent(); sil += s; both += s and S > 8
print(f"     counting, sample of {N} laws with 4 contents and no seal: S>2 in {big}, silent (3 questions) in {sil}, both in {both}")
want("S>2 is common, silence is rare", (big > N//5, sil < N//20), (True, True))
# the same half with a fifth content (seal broken): questions show digit u or v, the link turns v; all 5^8 rules for what is left behind
C4 = [(0, 0), (0, 1), (1, 0), (1, 1)]; flip = [1, 0, 3, 2, 4]; good = []
words = [(w, k) for n in (1, 2, 3) for w in product((0, 1), repeat=n) for k in range(n)]
def run(post, l, w, k):
    o = 0
    for j, y in enumerate(w):
        if j == k: l = flip[l]
        o = 2*o+(C4[l][y] if l < 4 else 0); l = post[4*y+l] if l < 4 else 4
    return o
for post in product(range(5), repeat=8):
    if all(sorted((run(post, 0, w, k), run(post, 3, w, k))) == sorted((run(post, 0, w, -1), run(post, 3, w, -1))) for w, k in words): good.append(post)
print("     rules left:", len(good), "of", 5**8, "")
want("in all of them both questions on a fresh half break the seal", all(p[0] == p[3] == p[4] == p[7] == 4 for p in good), True)
want("silent rules among 5^8 (S = 4 for all): some, below 1 in 1000", 0 < len(good) < 390, True)
print("time", round(time.time()-T0, 1)); print("all as expected" if all(ok) else "SOMETHING FAILED")
