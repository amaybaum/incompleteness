# card 2, points 1 (reach of the limit), 2 (long run), 4 (two links away)
import itertools, random, collections, sys
import numpy as np
from world import World
from law import W
from t1 import U, act
import dig
# --- one digit copied to many notes: does every graph picture have a cell with n-1 links?
for n in range(3, 7):
    prs = [(i, j) for i in range(n) for j in range(i)]
    def nb(E):
        N = [0] * n
        for i, j in E: N[i] |= 1 << j; N[j] |= 1 << i
        return tuple(N)
    seen = {nb([(0, j) for j in range(1, n)])}; todo = list(seen)
    while todo:
        N = todo.pop()
        for a in range(n):
            M = list(N); L = [i for i in range(n) if N[a] >> i & 1]
            for i in L: M[i] ^= sum(1 << j for j in L if j != i)
            M = tuple(M)
            if M not in seen: seen.add(M); todo.append(M)
    print('one digit on', n, 'cells: equivalent graphs', len(seen), 'smallest "largest number of links at a cell"', min(max(bin(x).count('1') for x in N) for N in seen))
rng = random.Random(8)
for g in (2, 3, 6):
    for n in (8, 16, 32):
        R = []
        for tr in range(100):
            w = W(n); k = 0
            while max(bin(x).count('1') for x in w.N) <= g and k < 5000:
                r = rng.random(); a, b = rng.sample(range(n), 2); k += 1
                act(w, ('turn', a) if r < .4 else ('shift', a) if r < .5 else ('add', a, b))
            R.append(k)
        R.sort(); print('limit', g, 'cells', n, 'random contacts until it is exceeded: median', R[50], 'smallest', R[0], flush=True)
# --- growth with fresh supply: same two halves prepared and asked again and again, notes kept
n = 62; w = W(n); out = []
for r in range(30):
    for o in [('turn', 0), ('add', 0, 1), ('turn', 0), ('turn', 1), ('add', 0, 2 + 2 * r), ('add', 1, 3 + 2 * r)]: act(w, o, rng.randrange(2))
    if r + 1 in (1, 5, 10, 20, 30): dg = [bin(x).count('1') for x in w.N]; out.append((r + 1, 'notes', 2 * r + 2, 'turners', 3 * r + 3, 'links', sum(dg) // 2, 'most at one cell', max(dg)))
print('rounds:', *out, sep='\n   ', flush=True)
# --- closed ring
class Rec(W):
    def copy(w): v = Rec(w.n); v.F = w.F[:]; v.N = w.N[:]; v.s = w.s[:]; v.x = w.x[:]; v.log = w.log; return v
    log = None
    def add(w, a, b): w.log.append(('add', a, b)); W.add(w, a, b)
    def shift(w, a): w.log.append(('shift', a)); W.shift(w, a)
    def turn(w, a, t, m): w.log.append(('turn', a)); return W.turn(w, a, t, m)
class Ring(World):
    c0 = 0                                     # 0: turner works at every meeting; c: works once per c meetings (counting digit)
    def touch(w, r, l):
        for e, h in ((w.c[r], w.c[l]), (w.c[l], w.c[r])):
            if e['kind'] == 'T' and h['kind'] in 'RS' and e['mask'] >> h['lab'] & 1:
                e['uses'] = e.get('uses', 0)
                if w.c0: e['u'] = int(e['uses'] % w.c0 == 0)
                if e['u']: w.used[id(e)] = w.used.get(id(e), 0) + 1
                e['uses'] += 1
        World.touch(w, r, l)
def ring(seed, K, M, co, c0):
    q = random.Random(seed); w = Ring(24); w.c0 = c0; w.used = {}
    for k in (0, 1): w.cell('S', 2 * q.randrange(12), -1, lab=k); w.cell('R', 2 * q.randrange(12), 1, lab=k)
    for k in range(K): w.cell('T', 2 * q.randrange(12), q.choice((1, -1)), mask=q.choice((1, 2)), t=co[k])
    for k in range(M): w.cell('N', 2 * q.randrange(12), q.choice((1, -1)), mask=q.choice((1, 2)), lab=5)
    w.start(); g = Rec(w.g.n); g.log = []; w.g = g; return w
for c0 in (0, 16):
    for K in (1, 2, 3, 5):
        first = []; useat = []; never = 0
        for seed in range(25):
            M = 2; ws = [ring(seed, K, M, co, c0) for co in itertools.product((0, 1), repeat=K)]; nn = 4 + M
            v = np.zeros(1 << nn, complex); v[0] = 1; done = 0; hit = None
            for t in range(1, 241):
                for w in ws: w.step()
                L = ws[0].g.log
                if len(L) == done: continue
                for o in L[done:]: v = U(v, nn, o)
                done = len(L); c = np.zeros(1 << nn)
                for w in ws: c[sum(b << i for i, b in enumerate(w.g.x))] += 1 / len(ws)
                if abs(c - abs(v) ** 2).sum() > 1e-9: hit = t; break
            if hit: first.append(hit); useat.append(max(ws[0].used.values(), default=0))
            else: never += 1
        first.sort()
        print('ring of 24, turners', K, 'counting' if c0 else 'plain', '| first wrong chance: median step', first[len(first) // 2] if first else None, 'earliest', first[0] if first else None, '| most uses of one turner then', dict(collections.Counter(useat)), '| none in 240 steps', never, flush=True)
