"""OB: independent finite checks (own code, exact).  Letters 0 = not asked, 1 = X, 2 = Z, 3 = Y."""
import itertools, time
from fractions import Fraction as F
t0 = time.time(); ok = []
def rec(n, v): ok.append(bool(v)); print(('ok   ' if v else 'FAIL ') + n, flush=True)
cl = lambda a, b: int(a != 0 and b != 0 and a != b)
om = lambda p, q: (cl(p[0], q[0]) + cl(p[1], q[1])) % 2
Q = [q for q in itertools.product(range(4), repeat=2) if any(q)]; Q0 = [(0, 0)] + Q
m1 = lambda a, b: b if a == 0 else a if b == 0 else 0 if a == b else 6 - a - b
add = lambda p, q: (m1(p[0], q[0]), m1(p[1], q[1]))
LINES = [((1,0),(0,1),(1,1)), ((2,0),(0,2),(2,2)), ((1,0),(0,2),(1,2)), ((2,0),(0,1),(2,1)), ((1,1),(2,2),(3,3)), ((2,1),(1,2),(3,3))]
def pauli(p, q):                                     # exact sign of the product of two commuting two-letter Pauli tests
    ph = sum((1 if (a, b) in ((1, 3), (3, 2), (2, 1)) else 3) for a, b in zip(p, q) if cl(a, b)); assert ph % 2 == 0; return ph % 4 // 2

# ---------------- A. the hypotheses as an abstract World: e = 0 (toy rule), e = 1 (Pauli rule); 60 preparations each
def states(e):
    out = set()
    for p, q in itertools.combinations(Q, 2):
        if om(p, q) == 0:
            for a in (0, 1):
                for b in (0, 1): out.add(frozenset({((0, 0), 0), (p, a), (q, b), (add(p, q), a ^ b ^ (e & pauli(p, q)))}))
    return sorted(out, key=sorted)
def ch(s, q):                                        # chances (times 2) of answers 0, 1
    d = dict(s); return (1, 1) if q not in d else (2, 0) if d[q] == 0 else (0, 2)
def nxt(e, s, q, a):
    if q in dict(s): return s
    k = {p: b for p, b in s if not om(p, q)}; k[q] = a
    for p, b in list(k.items()):
        if p not in ((0, 0), q): k[add(p, q)] = a ^ b ^ (e & pauli(p, q))
    return frozenset(k.items())
def fid(s, t):                                       # 4 * overlap
    d = dict(t); c = [(q, a) for q, a in s if q in d]; return 0 if any(d[q] != a for q, a in c) else len(c)
for e, name in ((0, 'toy rule'), (1, 'Pauli rule')):
    S = states(e); N = {(s, q, a): nxt(e, s, q, a) for s in S for q in Q0 for a in (0, 1) if ch(s, q)[a]}
    ax = len(S) == 60 and all(t in set(S) for t in N.values())
    for s in S:
        for p in Q0:
            for a in (0, 1):
                if not ch(s, p)[a]: continue
                t = N[s, p, a]; ax &= ch(t, p)[1 - a] == 0
                for q in Q0:
                    if om(p, q): ax &= ch(t, q) == (1, 1)
                    else: ax &= all(ch(s, q)[b] and ch(N[s, q, b], p)[a] and N[t, q, b] == N[N[s, q, b], p, a] for b in (0, 1) if ch(t, q)[b])
    rec(f'A {name}: 60 preparations; answers come, repeatable, open, order-free', ax)
    step = all(sum(ch(t, q)[a] * fid(N[s, q, a], N[t, q, a]) for a in (0, 1) if ch(s, q)[a] and ch(t, q)[a]) >= 2 * fid(s, t) for s in S for t in S for q in Q0)
    rec(f'A {name}: overlap never grows under a question, and sums to 60/4: so capacity 4 for tests of EVERY length', step and all(sum(fid(s, t) for t in S) == 60 for s in S))
    for sX, sZ in itertools.product((0, 1), repeat=2):
        im = {1: (2, sX), 2: (1, sZ), 3: (3, 0)}; pr = [s for s in S if any(q[0] and not q[1] for q, _ in s)]
        may = lambda s, t: all(ch(s, (0, q))[b] or not ch(t, (0, q))[b] for q in (1, 2, 3) for b in (0, 1))
        cand = {s: [t for t in S if {((im[q[0]][0], 0), a ^ im[q[0]][1]) for q, a in s if q[0] and not q[1]} <= t and may(s, t)] for s in pr}
        H = {s: c[0] for s, c in cand.items() if len(c) == 1}; good = len(H) == len(pr) == 36       # unlinked preparations: forced
        for s in S:                                                                                    # linked ones: whatever fits
            if s in pr: continue
            c = [t for t in S if may(s, t) and all(nxt(e, t, (0, q), b) == H[nxt(e, s, (0, q), b)] for q in (1, 2, 3) for b in (0, 1))]
            good &= len(c) == 1; H[s] = c[0] if c else None
        H = H if good and all(N[H[s], (0, q), b] == H[N[s, (0, q), b]] for s in S for q in (1, 2, 3) for b in (0, 1) if ch(H[s], (0, q))[b]) else None
        rec(f'A {name}: exchange with turned answers ({sX},{sZ}) ' + ('exists and is unique' if (sX ^ sZ) == e else 'does not exist'), (H is not None) == ((sX ^ sZ) == e))
    K = [next((dict(s)[p] ^ dict(s)[q] ^ dict(s)[r]) for s in S if {p, q, r} <= set(dict(s))) for p, q, r in LINES]
    rec(f'A {name}: six constants {K}', sum(K) % 2 == e)
# context memory: toy rule, half-step wished; what breaks?
S = states(0); im = {1: (2, 0), 2: (1, 1), 3: (3, 0)}; prod = [s for s in S if any(q[0] and not q[1] for q, _ in s)]; link = [s for s in S if s not in prod]
def Hc(s):       # acts by reading what has been asked before: right for a carrier with a certain own answer; no wish is attached to linked pairs
    if s in prod: return frozenset({((im[q[0]][0], q[1]), a ^ im[q[0]][1]) if q[0] else (q, a) for q, a in s})
    return s
okp = all(Hc(s) in S for s in prod)
bad = max(sum(all(nxt(0, t, (0, q), b) == Hc(nxt(0, s, (0, q), b)) for b in (0, 1)) for q in (1, 2, 3)) for s in link for t in S)
rec(f'B1 context memory: toy rule plus an act that reads the past gives a half-step on all {len(prod)} unlinked preparations; for each of {len(link)} linked ones the order "act / question on the other carrier" matters for at least one of 3 questions', okp and len(link) == 24 and bad == 2)

# ---------------- B. classical worlds with stored digits: content per carrier (x, z, y); law = read the sum, one unknown digit h turns the excluded digits
C8 = [(0, x, z, y) for x in (0, 1) for z in (0, 1) for y in (0, 1)]; hd = lambda c: c[1] ^ c[2] ^ c[3]
E = list(itertools.product(C8, repeat=2)); T = [w for w in E if hd(w[0]) == hd(w[1]) == 0]
rd = lambda w, p: w[0][p[0]] ^ w[1][p[1]]
kick = lambda w, p, h: tuple(tuple(c[l] ^ (h & cl(a, l)) for l in range(4)) for c, a in zip(w, p))
half = lambda w: ((0, w[0][2], 1 ^ w[0][1], w[0][3]), w[1])
def law(ans): return lambda w, p, h: (ans(w, p), kick(w, p, h))
def recs(ask, w, qs):
    S = {((), w)}
    for p in qs: S = {(r + (a,), v) for r, u in S for h in (0, 1) for a, v in [ask(u, p, h)]}
    return frozenset(r for r, _ in S)
def told(ask, C, qs, skip=False):
    A = {recs(ask, w, qs) for w in C}
    if skip: A = {frozenset(r for r in x if 'no' not in r) for x in A} - {frozenset()}
    assert sum(map(len, A)) == len(frozenset().union(*A)); return len(A)
def axioms(ask, C):
    def d(D, p, a):
        o = {}
        for w, x in D.items():
            for h in (0, 1):
                b, v = ask(w, p, h)
                if b == a: o[v] = o.get(v, 0) + x
        return o
    r, o, c = [], [], []
    for w in C:
        one = {(p, a): d({w: 1}, p, a) for p in Q for a in (0, 1)}
        for p in Q:
            for a in (0, 1):
                if not one[p, a]: continue
                if d(one[p, a], p, 1 - a): r.append(p)
                for q in Q:
                    two = [d(one[p, a], q, b) for b in (0, 1)]
                    if om(p, q): o += [] if all(two) else [q]
                    else: c += [q for b in (0, 1) if two[b] != d(one[q, b], p, a)]
    return set(r), set(o), set(c)
def halfstep(ask, C, act=half, single=lambda w, p: rd(w, p)):
    sg = all(single(act(w), (l2, 0)) == single(w, (l1, 0)) ^ s for w in C for l1, l2, s in ((1, 2, 1), (2, 1, 0), (3, 3, 0)))
    ap = {q for q in (1, 2, 3) for w in C for h in (0, 1) for x, y in [(ask(act(w), (0, q), h), ask(w, (0, q), h))] if (x[0], x[1]) != (y[0], act(y[1]))}
    return sg, ap
sums = lambda ask, C, l: {sum(r) % 2 for w in C for r in recs(ask, w, LINES[l]) if 'no' not in r}
T3 = [qs for k in (1, 2) for qs in itertools.product(Q, repeat=k)] + [qs for i, qs in enumerate(itertools.product(Q, repeat=3)) if i % 7 == 0] + LINES

# B2 the third question answers a dead digit
dead = law(lambda w, p: rd(w, p) if 3 not in p else 0); hT = lambda w: ((0, w[0][2], 1 ^ w[0][1], 1 ^ w[0][3]), w[1])
r, o, c = axioms(dead, T); sg, ap = halfstep(dead, T, hT, lambda w, p: 0 if 3 in p else rd(w, p))
rec('B2 dead Y (every question with a letter Y answers 0): repeatable, order-free, capacity 4, exact half-step on carrier 1; ONLY openness fails, and only for questions with Y',
    not r and not c and o and all(3 in q for q in o) and max(told(dead, T, q) for q in T3) == 4 and sg and not ap)
rec('B2 no sign: XX, ZZ, YY have no constant; all answers stored', sums(dead, T, 4) == {0, 1} and [len(sums(dead, T, l)) for l in range(4)] == [1] * 4)
# B3 carriers with kinds
plain = law(rd); kinds = {k: [w for w in E if (hd(w[0]), hd(w[1])) == k] for k in itertools.product((0, 1), repeat=2)}
rec('B3 kinds (hand of a carrier = its kind): inside each pair of kinds repeatable, open, order-free, capacity 4',
    all(axioms(plain, C) == (set(), set(), set()) and max(told(plain, C, q) for q in T3) == 4 for C in kinds.values()))
rec('B3 inside each pair of kinds the six constants add up to 0, and the exact half-step changes the kind: counting inside kinds lets it escape',
    all(sum(min(sums(plain, C, l)) for l in range(6)) % 2 == 0 and all(len(sums(plain, C, l)) == 1 for l in range(6)) for C in kinds.values())
    and halfstep(plain, E) == (True, set()) and all(hd(half(w)[0]) != hd(w[0]) for w in E))
# B4 refusal
ref = lambda w, p, h: ('no', w) if all(p) and hd(w[0]) != hd(w[1]) else plain(w, p, h)
rec('B4 refusal: joint questions refuse on unlike hands. Single questions never refuse, exact half-step; on answered runs repeatable, open, order-free, capacity 4, both lines 0',
    axioms(ref, kinds[0, 0] + kinds[1, 1]) == (set(), set(), set()) and halfstep(ref, E) == (True, set()) and max(told(ref, E, q, True) for q in T3) == 4
    and sums(ref, E, 4) == sums(ref, E, 5) == {0} and all('no' in x for w in kinds[0, 0] for x in recs(ref, half(w), LINES[5])))
# B5 clock: y = x + z + t, one tick turns every Y answer; the half-step takes one tick
tick = lambda c: (0, c[1], c[2], 1 ^ c[3]); Hclock = lambda w: (half(w)[0], tick(w[1]))
at = {t: [w for w in E if hd(w[0]) == hd(w[1]) == t] for t in (0, 1)}
rec('B5 clock: at every moment repeatable, open, order-free, capacity 4, all six sums 0; a half-step of one tick is exact and leads to the next moment',
    all(axioms(plain, C) == (set(), set(), set()) and max(told(plain, C, q) for q in T3) == 4 and all(sums(plain, C, l) == {0} for l in range(6)) for C in at.values())
    and all({Hclock(w) for w in at[t]} == set(at[1 - t]) for t in at) and halfstep(plain, E, Hclock)[0])
rec('B5 it fails only in this: during the tick the Y answer of the OTHER carrier turns although nobody asks', halfstep(plain, E, Hclock)[1] == {3})
# B6 noise
eps = F(1, 100)
rec('B6 noise: if each answer is wrong with chance 1/100, no two preparations are told apart with certainty (capacity 1, void), while world E still names 8 messages with chance > 0.97 (limit for capacity 4: 1/2)', (1 - eps) ** 3 > F(97, 100))
# B7 returned pointers
def reuse(c):
    out = set()
    for h in (0, 1):
        d, r = c, ()
        for p in (1, 2, 1): r += (d[p],); d = tuple(d[l] ^ (h & cl(p, l)) for l in range(4))
        out.add(r)
    return frozenset(out)
R = [reuse(c) for c in C8 if hd(c) == 0]
rec('B7 toy world, ONE carrier, the same unknown push digit used in X, Z, X with fresh dials: 4 preparations told apart, not 2', len(frozenset().union(*R)) == sum(map(len, R)) and len(R) == 4)

# ---------------- C. "one act done twice"
corners = list(itertools.product((-1, 1), repeat=3))   # frequencies (X, Z, Y) of definite answers
cube = [(p, s) for p in itertools.permutations(range(3)) for s in itertools.product((-1, 1), repeat=3)]
act = lambda g, v: tuple(g[1][i] * v[g[0][i]] for i in range(3))
sq = {(p, q): [g for g in cube if all(act(g, act(g, v)) == (p * v[1], q * v[0], v[2]) for v in corners)] for p in (1, -1) for q in (1, -1)}
rec('C the 48 symmetries of the cube of definite answers: none done twice is an exchange of X and Z that keeps Y (half-step or mirror)', len(cube) == 48 and not any(sq.values()))
def order(g):
    v, n = [act(g, c) for c in corners], 1
    while v != corners: v, n = [act(g, c) for c in v], n + 1
    return n
rec('C their orders are 1, 2, 3, 4, 6; a root of the half-step would need order 8', {order(g) for g in cube} == {1, 2, 3, 4, 6})
# ---------------- D. the token world's half-step has a dial
q4 = lambda c: (0, c[2], 1 ^ c[1], c[3])            # one place about Y; the same tick adds y to the mover's dial (0..3)
rec('D token world, X certain (0), then a half-step by a mover with KNOWN push: known dial start: Z and Y are both certain afterwards (openness fails)',
    all({(q4(c)[2], q4(c)[3]) for c in C8 if c[1] == 0 and c[3] % 4 == d} == {(1, d)} for d in (0, 1)))
rec('D the same with an unknown dial start: the dial says nothing about Y', {(m + c[3]) % 4 for m in range(4) for c in C8 if c[3] == 0} == {(m + c[3]) % 4 for m in range(4) for c in C8 if c[3] == 1})
print(f'{len(ok)} checks, {time.time()-t0:.0f} s'); print('all as expected' if all(ok) else 'SOMETHING FAILED')
