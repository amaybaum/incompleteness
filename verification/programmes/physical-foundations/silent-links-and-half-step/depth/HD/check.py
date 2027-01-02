"""Finite checks for HD (additive capacity and the half-step). Exact arithmetic; questions on n carriers are tuples of letters 0,1=X,2=Z,3=Y."""
import itertools, random, time
from fractions import Fraction as F
t0 = time.time(); random.seed(1); ok = []
def rec(name, v): ok.append(bool(v)); print(('ok   ' if v else 'FAIL ') + name)
cl = lambda a, b: int(a != 0 and b != 0 and a != b)
om = lambda p, q: sum(map(cl, p, q)) % 2
Qs = lambda n: [q for q in itertools.product(range(4), repeat=n) if any(q)]
mul = {(a, b): (b if a == 0 else a if b == 0 else 0 if a == b else 6 - a - b) for a in range(4) for b in range(4)}
add = lambda p, q: tuple(mul[a, b] for a, b in zip(p, q))
LINES = [((1,0),(0,1),(1,1)), ((2,0),(0,2),(2,2)), ((1,0),(0,2),(1,2)), ((2,0),(0,1),(2,1)), ((1,1),(2,2),(3,3)), ((2,1),(1,2),(3,3))]

# ---- worlds: content, ask(content, question, push) -> answer, content; pushes = equally likely unknown digits
# digits per carrier d[1], d[2], d[3] = x, z, y as a 4-tuple (0, x, z, y)
def ansd(w, p): return sum(c[l] for c, l in zip(w, p)) % 2
def kickd(w, p, h): return tuple(tuple(c[l] ^ (h & cl(a, l)) for l in range(4)) for c, a in zip(w, p))
C8 = [(0,) + b for b in itertools.product((0, 1), repeat=3)]
C4 = [(0, x, z, x ^ z) for x in (0, 1) for z in (0, 1)]
class World:
    def __init__(s, contents, ask, pushes): s.C, s.ask, s.H = contents, ask, pushes
    def step(s, D, p):
        """distribution over contents -> {answer: subnormalised distribution}"""
        out = {0: {}, 1: {}}
        for w, x in D.items():
            for h in s.H:
                a, v = s.ask(w, p, h); out[a][v] = out[a].get(v, 0) + x * F(1, len(s.H))
        return out
    def axioms(s, Q):
        """rep, opn, comm on every content; they are linear in the preparation, so this covers all preparations"""
        r = o = c = True
        for w in s.C:
            one = {p: s.step({w: F(1)}, p) for p in Q}
            for p in Q:
                for a in (0, 1):
                    if not one[p][a]: continue
                    if s.step(one[p][a], p)[1 - a]: r = False
                    for q in Q:
                        two = s.step(one[p][a], q)
                        if om(p, q): o = o and all(two.values())
                        else:
                            for b in (0, 1):
                                other = s.step(one[q][b], p)[a] if one[q][b] else {}
                                if two[b] != other: c = False
        return r, o, c
    def recs(s, w, qs):
        S = {((), w)}
        for p in qs: S = {(r + (a,), v) for r, u in S for h in s.H for a, v in [s.ask(u, p, h)]}
        return frozenset(r for r, _ in S)
    def told(s, qs):
        """how many preparations this test tells apart: the sets of possible records are equal or disjoint, so count them"""
        A = {s.recs(w, qs) for w in s.C}
        assert sum(map(len, A)) == len(frozenset().union(*A)); return len(A)
def digits(cont, n, sep=False, disturb=True):
    def ask(w, p, h):
        a = ansd(w, p)
        if not disturb: return a, w
        if sep and sum(1 for l in p if l) == 1:           # a single question turns its two excluded digits separately
            i = [j for j, l in enumerate(p) if l][0]; e = [l for l in (1, 2, 3) if l != p[i]]; c = list(w[i])
            c[e[0]] ^= h & 1; c[e[1]] ^= h >> 1
            return a, w[:i] + (tuple(c),) + w[i+1:]
        return a, kickd(w, p, h & 1)
    return World([tuple(c) for c in itertools.product(cont, repeat=n)], ask, range(4) if sep else range(2) if disturb else range(1))
def linesums(W): return [{ansd(w, p) ^ ansd(w, q) ^ ansd(w, r) for w in W.C} for p, q, r in LINES]
half = lambda c: (0, c[2], 1 ^ c[1], c[3])          # x -> z, z -> not x, y stays
half0 = lambda w: (half(w[0]),) + w[1:]
def exchange_ok(W):
    """the half-step on carrier 1: single answers as wished; commutes with every question on carrier 2 (on every content)"""
    a = all(half0(w) in set(W.C) for w in W.C)
    if not a: return False
    b = all(ansd(half0(w), (l2, 0)) == ansd(w, (l1, 0)) ^ s for w in W.C for l1, l2, s in ((1, 2, 1), (2, 1, 0), (3, 3, 0)))
    c = all((lambda x, y: x[0] == y[0] and x[1] == half0(y[1]))(W.ask(half0(w), (0, q), h), W.ask(w, (0, q), h)) for w in W.C for q in (1, 2, 3) for h in W.H)
    return b and c
Q2 = Qs(2)
def best(W, Q, k): return max(W.told(q) for q in itertools.product(Q, repeat=k))

T, E, E1 = digits(C4, 2), digits(C8, 2), digits(C8, 2, sep=True)
rec('T: repeatable, open, order-free on every content', T.axioms(Q2) == (True,) * 3)
rec('E: the same', E.axioms(Q2) == (True,) * 3)
rec("E' (single questions turn their two digits separately): the same", E1.axioms(Q2) == (True,) * 3)
rec('one carrier, tests of up to 4 questions: T, E, E\' tell apart 2 preparations', all(max(best(digits(c, 1, s), Qs(1), k) for k in (1, 2, 3, 4)) == 2 for c, s in ((C4, 0), (C8, 0), (C8, 1))))
rec('two carriers, all tests of up to 3 questions: T 4', max(best(T, Q2, k) for k in (1, 2, 3)) == 4)
smp = [tuple(random.choice(Q2) for _ in range(5)) for _ in range(250)] + [((1, 1), (2, 2), (3, 3))]
rec("E and E' 8 (XX, ZZ, YY); 5-question samples: T 4, E 8, E' at most 8", E.told(smp[-1]) == E1.told(smp[-1]) == 8 and max(map(T.told, smp)) == 4 and max(map(E.told, smp)) == 8 and max(map(E1.told, smp[-30:])) == 8)
T3, Q3 = digits(C4, 3), Qs(3)
rec('T, three carriers, 5-question samples: 8', max(T3.told(tuple(random.choice(Q3) for _ in range(5))) for _ in range(250)) == 8)
rec('T: six constants, sum 0, no half-step map of the contents', all(len(x) == 1 for x in linesums(T)) and sum(min(x) for x in linesums(T)) % 2 == 0 and not exchange_ok(T))
rec("E, E': half-step on one carrier; the lines XX,ZZ,YY and ZX,XZ,YY have no constant", exchange_ok(E) and exchange_ok(E1) and [len(x) for x in linesums(E)] == [1, 1, 1, 1, 2, 2])

# ---- quantum theory: exact 4x4 matrices (Gaussian integers as complex with integer parts)
I = ((1, 0), (0, 1)); X = ((0, 1), (1, 0)); Z = ((1, 0), (0, -1)); Y = ((0, -1j), (1j, 0)); P1 = (I, X, Z, Y)
def kron(A, B): return tuple(tuple(A[i // 2][j // 2] * B[i % 2][j % 2] for j in range(4)) for i in range(4))
def mm(*M):
    R = M[0]
    for B in M[1:]: R = tuple(tuple(sum(R[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B))) for i in range(len(R)))
    return R
sc = lambda c, A: tuple(tuple(c * x for x in r) for r in A)
P = {p: kron(P1[p[0]], P1[p[1]]) for p in Q2}; I4 = kron(I, I)
rec('quantum: excluded = anticommuting (so an excluded answer is fair, open), compatible = commuting (order-free)', all(mm(P[p], P[q]) == sc(-1 if om(p, q) else 1, mm(P[q], P[p])) for p in Q2 for q in Q2))
k = [0 if mm(P[p], P[q], P[r]) == I4 else 1 for p, q, r in LINES]
rec(f'quantum: six constants {k}, sum 1', all(mm(P[p], P[q], P[r]) == sc((-1) ** s, I4) for (p, q, r), s in zip(LINES, k)) and sum(k) % 2 == 1)
U = ((1, -1), (1, 1)); Ud = ((1, 1), (-1, 1))          # sqrt2 * quarter turn about Y
rec('quantum: quarter turn about Y is a half-step', mm(Ud, X, U) in (sc(2, Z), sc(-2, Z)) and mm(Ud, Z, U) in (sc(2, X), sc(-2, X)) and mm(Ud, Y, U) == sc(2, Y) and (mm(Ud, X, U) == sc(2, Z)) != (mm(Ud, Z, U) == sc(2, X)))
# 5 preparations cannot be told apart in dimension 4: sum of traces of the effects = 4 [standard]

# ---- one hypothesis dropped at a time
N = World([(0, 0), (0, 1)], None, range(1)); val = lambda w, q: w[1] if q == 'YY' else 0
rec('no disturbance: two preparations, XX = ZZ = 0, YY free: capacity 2, no constant', len({val(w, 'XX') ^ val(w, 'ZZ') ^ val(w, 'YY') for w in N.C}) == 2)
def coin(w, p, h): a, v = T.ask(w, p, h & 1); return (h >> 1 if p == (3, 3) else a), v
W = World(T.C, coin, range(4)); r = W.axioms(Q2)
rec('YY a fresh coin each time: only repeatability fails; no constant', r == (False, True, True) and {sum(x) % 2 for x in W.recs(T.C[0], ((1, 1), (2, 2), (3, 3)))} == {0, 1})
def rude(w, p, h):       # E, but every joint question turns the two excluded digits of carrier 1 separately
    if not all(p): return E.ask(w, p, h & 1)
    e = [l for l in (1, 2, 3) if l != p[0]]; c = list(w[0]); c[e[0]] ^= h & 1; c[e[1]] ^= h >> 1 & 1
    return ansd(w, p), (tuple(c),) + kickd(w, p, h >> 2)[1:]
W = World(E.C, rude, range(8)); r = W.axioms(Q2)
rec('E with joint questions that spoil compatible ones: only order-freedom fails; capacity 4 for all tests of up to 2 questions and a sample of 3; records of XX,ZZ,YY have no constant',
    r == (True, True, False) and max(W.told(q) for q in list(itertools.product(Q2, repeat=2)) + [L3 for L3 in itertools.product(Q2, repeat=3) if random.random() < .05]) == 4 and {sum(x) % 2 for x in W.recs(E.C[0], ((1, 1), (2, 2), (3, 3)))} == {0, 1})
dist = lambda W, n: sum(1 for w in W.C for v in W.C if w != v and not any(ansd(w, q) != ansd(v, q) for q in Qs(n)))
rec('told apart only pair by pair (a different test for each pair): E 8 for one carrier, 64 = 8*8 for two: no force', dist(digits(C8, 1), 1) == 0 and dist(E, 2) == 0 and (len(C8), len(E.C)) == (8, 64))
def seq(W, D, qs):
    """distribution of records"""
    S = {(): D}
    for p in qs:
        S2 = {}
        for r, d in S.items():
            for a, e in W.step(d, p).items():
                if e: S2[r + (a,)] = e
        S = S2
    return {r: sum(d.values()) for r, d in S.items()}
L = [(1, 1), (2, 2), (3, 3)]; prog = L + [(1, 0), (0, 1)] + L
same = lambda W: sum(x for r, x in seq(W, {w: F(1, len(W.C)) for w in W.C}, prog).items() if sum(r[:3]) % 2 == sum(r[5:]) % 2)
rec("a mark seen only by comparison with a standard carrier survives single questions in E (1), not in E' (1/2)", (same(E), same(E1)) == (1, F(1, 2)))
rec('E: the sender can set the mark: the half-step on one carrier turns the sum of XX, ZZ, YY in every content', all(sum(ansd(half0(w), q) for q in L) % 2 != sum(ansd(w, q) for q in L) % 2 for w in E.C))

# ---- two equal halves
S4 = list(itertools.permutations(range(4))); ix = {c: i for i, c in enumerate(C4)}
M = tuple(ix[(0, c[2], c[1], c[3])] for c in C4)
rec('T: the silent mirror is not another act done twice (24 permutations; all noisy acts by the determinant, Lean)', all(tuple(s[s[i]] for i in range(4)) != M for s in S4))
clk = lambda s: ((M[s[0]] if s[1] else s[0]), 1 - s[1])
rec('T with a clock digit on the carrier: the silent mirror IS an act done twice', all(clk(clk((i, t))) == (M[i], t) for i in range(4) for t in (0, 1)))

# ---- the answer-sheet room: any contents, all capacities, half-step, quantum sign
def sgn(p, q):
    """0/1: product of the two compatible joint letters turned over? letters multiply as Pauli matrices"""
    ph = 0
    for a, b in zip(p, q):
        if cl(a, b): ph += 1 if (a, b) in ((1, 3), (3, 2), (2, 1)) else 3   # XY = iZ, YZ = iX, ZX = iY
    return (ph % 4) // 2
class Room:
    def __init__(s, n): s.n, s.Q = n, Qs(n)
    def ask(s, w, p, h):
        v, S = dict(w[0]), w[1]; a = v[p]
        for q in S:
            if q != p and not om(p, q): v[add(p, q)] = a ^ v[q] ^ sgn(p, q)
        S2 = {p} | {q for q in S if not om(p, q)}; S2 |= {add(p, q) for q in S2 if q != p}
        for q in s.Q: v[q] ^= h & om(p, q)
        return a, (v, frozenset(S2))
    def half(s, w):
        sw = {0: 0, 1: 2, 2: 1, 3: 3}; f = lambda q: (sw[q[0]],) + q[1:]
        return {f(q): a ^ (q[0] == 1) for q, a in w[0].items()}, frozenset(map(f, w[1]))
    def start(s): return {q: random.randrange(2) for q in s.Q}, frozenset()   # ANY sheet
def room_rule(n, trials, m):
    """any starting sheet: compare the records of all pushes with: forced by the quantum rule / open and fair / one free answer"""
    R = Room(n); good = True; most = 0
    for _ in range(trials):
        qs = [random.choice(R.Q) for _ in range(m)]; w0 = R.start(); hs = [random.randrange(4) == 0 for _ in range(m)]
        runs = {}
        for push in itertools.product((0, 1), repeat=m):
            w, r = w0, ()
            for q, h, g in zip(qs, push, hs):
                a, w = R.ask(w, q, h); r += (a,)
                if g: w = R.half(w)
            runs[r] = runs.get(r, 0) + 1
        def walk(r, S, free):       # S: set lines with their answers in this record
            nonlocal good, most
            if len(r) == m: most = max(most, free); return
            q, j = qs[len(r)], len(r); c = {a: sum(x for t, x in runs.items() if t[:j+1] == r + (a,)) for a in (0, 1)}
            cl_ = any(om(q, p) for p in S)
            if q in S: good &= c[1 - S[q]] == 0
            elif cl_: good &= c[0] == c[1]
            else: free += 1
            for a in (0, 1):
                if c[a]:
                    S2 = {p: b for p, b in S.items() if not om(p, q)}; S2.update({add(p, q): b ^ a ^ sgn(p, q) for p, b in list(S2.items()) if p != q}); S2[q] = a
                    if hs[j]:
                        v, k_ = R.half((S2, frozenset(S2))); S2 = v
                    walk(r + (a,), S2, free)
        walk((), {}, 0)
    return good, most
g2, m2 = room_rule(2, 500, 6); g3, m3 = room_rule(3, 60, 6)
rec('room, 2 and 3 carriers, ANY starting sheet, half-steps mixed in: answers forced by the quantum rule or fair; at most n free ones, so at most 2^n told apart', g2 and g3 and (m2, m3) == (2, 3))
def linesum(R, qs):
    s = set()
    for _ in range(200):
        w, t = R.start(), 0
        for q in qs: a, w = R.ask(w, q, random.randrange(2)); t ^= a
        s.add(t)
    return s
R2, R3 = Room(2), Room(3)
rec('room: XX,ZZ,YY always 1; ZX,XZ,YY always 0 (quantum sign)', linesum(R2, L) == {1} and linesum(R2, [(2, 1), (1, 2), (3, 3)]) == {0})
G = [(1, 2, 2), (2, 1, 2), (2, 2, 1), (1, 1, 1)]
rec('room, three carriers in one place: XZZ, ZXZ, ZZX, XXX always add up to 1', linesum(R3, G) == {1})
rec('parted carriers with own answers: no list x1,z1,x2,z2,x3,z3 gives sum 1', not any((x[0]^z[1]^z[2]) ^ (z[0]^x[1]^z[2]) ^ (z[0]^z[1]^x[2]) ^ (x[0]^x[1]^x[2]) for x in itertools.product((0, 1), repeat=3) for z in itertools.product((0, 1), repeat=3)))
# ---- settling: which value must the relative hand x1+z1+y1+x2+z2+y2 take on the two lines?
hand = lambda w: sum(map(sum, w)) % 2
rec('stored digits: both lines read the SAME mark (the relative hand); a rule that settles it to one value cannot serve both signs', all(hand(w) == sum(ansd(w, q) for q in L) % 2 == sum(ansd(w, q) for q in [(2, 1), (1, 2), (3, 3)]) % 2 for w in E.C))
print(f'{len(ok)} checks, {time.time()-t0:.0f} s'); print('all as expected' if all(ok) else 'SOMETHING FAILED')
