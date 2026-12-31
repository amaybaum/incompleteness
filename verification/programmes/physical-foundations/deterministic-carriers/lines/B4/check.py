"""Line B4: several copies of an observer under a local deterministic law with finitely many values.
Run with the round's python (numpy, scipy). Ends "all as expected"."""
import sys, os, itertools, math, random
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'control'))
import numpy as np
import qcompat, modal
from fractions import Fraction as Fr
ok = True
def T(name, cond, info=''):
    global ok; ok &= bool(cond); print(('  ok   ' if cond else '  FAIL ') + name, info, flush=True)

# ---------------------------------------------------------------- 1. the cellular law with L layers
print('1. cellular law, one rule for all cells, radius 1, L layers')
def partner(k, i): return (i ^ 1) if i//2 < k else i          # k = number of crossed pairs of layers
class Law:
    """cell = (R, L, S): right-moving slot, left-moving slot, resting slot. No other data, no clock, no address."""
    def __init__(s, layers, cross): s.n, s.cross = layers, cross
    def local(s, c):
        R, Lf, S = c
        if S and S[0] == 'src':                                       # a source fires once, then serves as comparer
            car = ('car', tuple(range(s.n))); return car, car, ('cmp', None)
        if S and S[0] == 'dev':                                       # measuring device: rests, keeps records
            side = S[1]; inc = Lf if side == 'A' else R; other = R if side == 'A' else Lf
            if other and other[0] == 'set': S = ('dev', side, other[1], S[3]); other = None
            if inc and inc[0] == 'car' and S[2] is not None:
                a = tuple(h & 1 for h in inc[1]); msg = ('msg', side, S[2], a, inc[1])
                S = ('dev', side, S[2], a)                            # layer i of the device now holds record a_i
                return (msg, None, S) if side == 'A' else (None, msg, S)
            return (other, inc, S) if side == 'A' else (inc, other, S)
        if S and S[0] == 'cmp' and R and Lf and R[0] == Lf[0] == 'msg':  # comparison: only here do layers meet
            x, a, y, b = R[2], R[3], Lf[2], Lf[3]; k = s.cross[2*x+y]
            return None, None, ('cmp', tuple((x, a[i], y, b[partner(k, i)]) for i in range(s.n)))
        return R, Lf, S
    def step(s, w):
        o = [s.local(c) for c in w]; e = (None, None, None)
        return [((o[p-1] if p else e)[0], (o[p+1] if p+1 < len(o) else e)[1], o[p][2]) for p in range(len(o))]
def run(law, x, y, D=6):
    n = 4*D+1; w = [[None, None, None] for _ in range(n)]; c = 2*D
    w[c][2] = ('src',); w[c-D][2] = ('dev', 'A', None, None); w[c+D][2] = ('dev', 'B', None, None)
    w[c-D-(D-1)][0] = ('set', x); w[c+D+(D-1)][1] = ('set', y)         # settings arrive one tick before the carrier
    w = [tuple(z) for z in w]; recA = recB = None
    for t in range(1, 4*D):
        w = law.step(w)
        if recA is None and w[c-D][2][3] is not None: recA = (t, w[c-D][2][3])
        if recB is None and w[c+D][2][3] is not None: recB = (t, w[c+D][2][3])
    return recA, recB, w[c][2][1]
def E_of(law):
    E = [[0, 0], [0, 0]]; silent = True; A = set(); B = set(); tt = set()
    for x in (0, 1):
        for y in (0, 1):
            ra, rb, r = run(law, x, y); tt.add(ra[0]); A.add((x, ra[1])); B.add((y, rb[1]))
            E[x][y] = Fr(sum((-1)**(q[1]^q[3]) for q in r), len(r))
    return E, len(A) == 2 and len(B) == 2, tt
h = Fr(1, 2)
for name, L, cr, want in (('quantum table', 8, (1, 1, 1, 4), [[h, h], [h, -1]]), ('negative control', 8, (0, 0, 0, 1), [[1, 1], [1, h]]),
                          ('value 4', 2, (0, 0, 0, 1), [[1, 1], [1, -1]])):
    E, sil, tt = E_of(Law(L, cr)); s = qcompat.chsh(E)
    T(name, E == want and sil, f'L={L} S={s} record formed at tick {tt}, far setting starts 17 cells away; unit-correlator rejection={qcompat.exact_reject(E)}'
      f', two-question condition passes={qcompat.correlators(E)[0]}')
T('the quantum table is quantum', all(abs(math.cos(math.pi/3*k) - v) < 1e-12 for k, v in ((1, .5), (3, -1))), 'E=cos(angle), angles 60,60,60,180 degrees')
# all tables for 8 layers, weighted by number of matchings
wt = [math.comb(4, k)**2 for k in range(5)]; tot = le2 = q = beyond = 0
for ks in itertools.product(range(5), repeat=4):
    E = [[1-Fr(ks[0], 2), 1-Fr(ks[1], 2)], [1-Fr(ks[2], 2), 1-Fr(ks[3], 2)]]; m = math.prod(wt[k] for k in ks); tot += m
    if qcompat.chsh(E) <= 2: le2 += m
    elif qcompat.correlators(E, 1e-9)[0]: q += m
    else: beyond += m
T('all matchings of 8 layers', tot == 70**4 and q > 0 and beyond > 0, f'S<=2: {le2/tot:.3f}, quantum above 2: {q/tot:.3f}, beyond quantum: {beyond/tot:.3f}')

# ---------------------------------------------------------------- 2. price of copies
print('2. number of copies for n rounds')
won = lambda a, b, x, y: (a ^ b) == (x & y)
F1 = list(itertools.product((0, 1), repeat=2))
one = np.array([[[won(f[x], g[y], x, y) for x, y in F1] for g in F1] for f in F1], int)
p_, q_ = 2, 1
g1 = (p_**one * q_**(1-one)).sum(2).max(); T('one round: largest weight sum is 3p+q', g1 == 7)
# two rounds, later answer may use all earlier settings: choose first functions, then best continuation per past pair
g2 = max(sum((p_ if one[f, g, s] else q_) for s in range(4))*g1 for f in range(4) for g in range(4)); T('two rounds with memory', g2 == 49)
par = 0; allA = list(itertools.product(range(4), repeat=4))
tab = np.array([[[[won(a >> r & 1, b >> r & 1, x >> r & 1, y >> r & 1) for r in (0, 1)] for y in range(4)] for x in range(4) for b in range(4)] for a in range(4)])
W = tab.all(-1).reshape(4, 4, 4, 4)     # a,x,b,y
for A in allA:
    M = sum(W[A[x], x] for x in range(4)); par = max(par, int(sum(M[:, y].max() for y in range(4))))
T('control: if an answer may use LATER settings the simple count fails (10 > 9 of 16)', par == 10)
w0 = (2+math.sqrt(2))/4; kl = w0*math.log2(w0/.75)+(1-w0)*math.log2((1-w0)/.25)
T('rate at the quantum limit', abs(kl-.0463) < 1e-4, f'{kl:.4f} bits per round; 2^617 copies suffice at most for {617/kl:.0f} rounds')
T('Lean example', 4**15000*2**12750 > 2**617*7**15000)
# the same 8 layers reused: good statistics in each notebook, but notebooks contradict each other
rng = random.Random(5); n = 400; L = 8; book = [[None]*n for _ in range(L)]; bookB = [[None]*n for _ in range(L)]
for t in range(n):
    x, y = rng.getrandbits(1), rng.getrandbits(1); pa = rng.sample(range(L), L); pb = rng.sample(range(L), L); k = (1, 1, 1, 4)[2*x+y]
    inv = {pb[j]: j for j in range(L)}
    for i in range(L):
        j = inv[partner(k, pa[i])]; r = (x, y, pa[i] & 1, pb[j] & 1); book[i][t] = r; bookB[j][t] = r
def Sbook(bk):
    s = 0
    for x, y in F1:
        v = [(-1)**(r[2] ^ r[3]) for r in bk if r[:2] == (x, y)]; s += (-1)**(x & y)*sum(v)/len(v)
    return s
Ss = [Sbook(b) for b in book]; clash = min(sum(u != v for u, v in zip(book[i], bookB[j]))/n for i in range(L) for j in range(L))
T('8 layers for 400 rounds: every notebook shows S near 2.5 ...', min(Ss) > 2.1, f'{min(Ss):.2f}..{max(Ss):.2f}')
T('... but any two notebooks disagree about many past rounds', clash > .4, f'at least {clash:.2f} of the rounds')

# ---------------------------------------------------------------- 3. content of regions
print('3. content: linked carriers')
I2 = np.eye(2); X = np.array([[0, 1], [1, 0]]); Z = np.diag([1, -1])
def kron(l):
    o = np.eye(1)
    for m in l: o = np.kron(o, m)
    return o
for n in (2, 3, 4):
    pr = list(itertools.combinations(range(n), 2)); good = True
    for bits in itertools.product((0, 1), repeat=len(pr)):
        G = [p for p, b in zip(pr, bits) if b]
        psi = np.array([(-1)**sum(v[a] & v[b] for a, b in G) for v in itertools.product((0, 1), repeat=n)])/2**(n/2)
        for u in range(n):
            nb = {b if a == u else a for a, b in G if u in (a, b)}
            for N in itertools.chain.from_iterable(itertools.combinations([v for v in range(n) if v != u], r) for r in range(n)):
                e = psi @ kron([X if i == u else Z if i in N else I2 for i in range(n)]) @ psi
                good &= abs(e - (1 if set(N) == nb else 0)) < 1e-9
    T(f'n={n}: test (u,N) is certain exactly when N = partners of u, else half', good)
# local descriptions for the exact-contact family: each carrier keeps 2 strings of 2n+2 bits
def mul(a, b): return ((a[0]+b[0]+2*bin(a[2] & b[1]).count('1')) % 4, a[1] ^ b[1], a[2] ^ b[2])   # i^p X^x Z^z
def H(d): return (d[1], d[0])
def CZ(d, e): return ((mul(d[0], e[1]), d[1]), (mul(e[0], d[1]), e[1]))
def Sg(d): m = mul(d[0], d[1]); return (((m[0]+1) % 4, m[1], m[2]), d[1])
def start(n): return [((0, 1 << k, 0), (0, 0, 1 << k)) for k in range(n)]
def expect(m): return 0 if m[1] else {0: 1, 2: -1}[m[0]]
rng = random.Random(3); bad = 0; n = 4
hm = np.array([[1, 1], [1, -1]])/math.sqrt(2); sg = np.diag([1, 1j])
at = lambda g, k: kron([g if i == k else I2 for i in range(n)])
def czm(a, b): return np.diag([(-1.)**((v >> (n-1-a) & 1) & (v >> (n-1-b) & 1)) for v in range(2**n)])
for _ in range(60):
    d = start(n); psi = np.zeros(2**n, complex); psi[0] = 1
    for _ in range(25):
        o = rng.randrange(3); a, b = rng.sample(range(n), 2)
        if o == 0: d[a] = H(d[a]); psi = at(hm, a) @ psi
        elif o == 1: d[a] = Sg(d[a]); psi = at(sg, a) @ psi
        else: d[a], d[b] = CZ(d[a], d[b]); psi = czm(a, b) @ psi
    for _ in range(8):
        ks = [k for k in range(n) if rng.random() < .6]; m = (0, 0, 0)
        for k in ks: m = mul(m, d[k][1])
        bad += abs(expect(m) - (psi.conj() @ kron([Z if i in ks else I2 for i in range(n)]) @ psi).real) > 1e-9
T('control: local descriptions of 4n+4 bits per carrier reproduce the exact-contact family (H, S, CZ)', bad == 0, '60 circuits, n=4')

# ---------------------------------------------------------------- 4. linear laws
print('4. linear laws over finite fields')
for p, coef in ((2, (1, 1, 1)), (3, (1, 1, 2)), (5, (2, 0, 1))):
    P = [1, 0, p-1, 1, 1 % p]; N = 700; c = 350; w = np.zeros(N, int); w[c:c+5] = P; k = 1
    while p**k < 20: k += 1
    t = p**k
    for _ in range(t): w = (coef[0]*np.roll(w, 1)+coef[1]*w+coef[2]*np.roll(w, -1)) % p
    want = np.zeros(N, int)
    for sft, cc in ((t, coef[0]), (0, coef[1]), (-t, coef[2])): want[c+sft:c+sft+5] = (want[c+sft:c+sft+5]+cc*np.array(P)) % p
    T(f'values mod {p}: after {t} ticks any pattern is replaced by copies of itself (times a constant)', (w == want).all())
for (p, k) in ((2, 1), (3, 1), (2, 2)):
    F = modal.GF(p, k); M = modal.measurements(F, 'all'); psi = (0, F.one, F.neg(F.one), 0); t = modal.table(F, psi, M, M); m = len(M)
    ns = modal.maxmin(t, m, m, 'ns'); loc = modal.maxmin(t, 3, 3, 'loc') if m == 3 else None
    T(f'field of {F.q}: linked pair, all {m} questions', ns is not None and abs(ns) < 1e-9 and loc is None,
      'silent probabilities only with some possible pair at 0' + ('; no classical ones at all' if m == 3 else ''))
F = modal.GF(2, 1); M = modal.measurements(F, 'all'); o = F.one; t = np.array(modal.table(F, (0, o, o, 0), M, M)).reshape(3, 3, 2, 2)
marg = {(j): [Fr(int(t[0, j, a].sum()), int(t[0, j].sum())) for a in (0, 1)] for j in range(3)}
T('field of 2: "all possible outcomes equally likely" sends signals', len({tuple(v) for v in marg.values()}) > 1, str({j: [str(z) for z in v] for j, v in marg.items()}))
# only silent table for the F2 pair: anticorrelated for equal questions, and forced ties for different ones
s_ = [[None]*3 for _ in range(3)]
for i in range(3):
    for j in range(3):
        z = [(u, v) for u in range(3) for v in range(3) if u != i and v != j and u != v]
        if i != j: z.remove((j, i))                      # forced to 0 (Lean: no_full_probability)
        s_[i][j] = z
val = {}
for i in range(3):
    for j in range(3): val[i, j] = {(sorted({0, 1, 2}-{i}).index(u)) ^ (sorted({0, 1, 2}-{j}).index(v)) for u, v in s_[i][j]}
Es = {k: 1-2*v.pop() for k, v in val.items() if len(v) == 1}
best = max(qcompat.chsh([[Es[a, c], Es[a, d]], [Es[b, c], Es[b, d]]]) for a, b in itertools.permutations(range(3), 2) for c, d in itertools.permutations(range(3), 2))
T('that only silent table reaches the value 4', len(Es) == 9 and best == 4, str(Es))
for (p, k) in ((3, 1), (7, 1), (3, 2)):
    F = modal.GF(p, k); M = modal.measurements(F, 'form'); found = 0; tot = 0
    S = [s for s in modal.states(F) if modal.ent(F, s)]; S = S if len(S) < 60 else random.Random(1).sample(S, 60)
    for psi in S:
        full = {(a, b): modal.table(F, psi, [a], [b]) for a in M for b in M}
        for A in itertools.combinations(M, 2):
            for B in itertools.combinations(M, 2):
                t = np.array([full[a, b] for a in A for b in B]).reshape(2, 2, 2, 2); tot += 1
                if (t.sum((2, 3)) == 3).all():
                    v = modal.maxmin(tuple(t.ravel()), 2, 2, 'ns'); found += v is None or v < 1e-9
    T(f'field of {F.q}, perpendicular questions only: tables without any full silent probability exist', found > 0, f'{found} of {tot}')
print('all as expected' if ok else 'SOMETHING FAILED')
