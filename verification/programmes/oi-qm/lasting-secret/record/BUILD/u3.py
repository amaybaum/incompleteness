# stirred store: all hidden starts counted (2^3 * 2^M), 3 visible cells, reference density matrix
from w import *
import numpy as np, sys, time
from t4 import U
n = 3; A = acts(range(n)); N = np.arange(8)
seen = {blank(n): 0}; todo = [blank(n)]
while todo:
    p = todo.pop()
    for a in A:
        q = info(p, a, n)[0]
        if q not in seen: seen[q] = len(seen); todo.append(q)
idx = {}; L = []
for p in seen:
    for x in range(8):
        if all(r[0] // 2 == par(r[2] & x) for r in p if r[1] == 0):
            for y in range(8):
                if red(y, V(p)) == y: idx[p, x, y] = len(L); L.append((p, x, y))
T = {a: np.array([idx[do(s, a, n)] for s in L]) for a in A}; X = np.array([s[1] for s in L]); Id = np.arange(len(L))
def kick(s, c, e, f):                 # e: sign of the picture, f: reserve
    p, x, y = s; q = canon([((r[0] + 2 * e * (r[1] >> c & 1)) % 4, r[1], r[2]) for r in p], n); return q, x, red(y ^ f << c, V(q))
KK = np.array([[[idx[kick(s, c, e & 1, e >> 1)] for s in L] for e in range(4)] for c in range(n)])
assert all(len(set(k)) == len(L) for kk in KK for k in kk)
UU = {a: U(a, n) for a in A}; PR = [[np.diag((N >> c & 1 == d).astype(float)) for d in (0, 1)] for c in range(n)]
def ref(r, a):
    if a[0] != 'D': return UU[a] @ r @ UU[a].conj().T
    o = 0
    for d in (0, 1):
        u = PR[a[1]][d]
        if d and a[2]: u = UU[a[2]] @ u
        o = o + u @ r @ u.conj().T
    return o
def linmap(M, rng):
    while 1:
        c = rng.integers(1, 2 ** M, M); m = np.zeros(2 ** M, int)
        for i in range(M): m ^= np.where(np.arange(2 ** M) >> i & 1, c[i], 0)
        if len(set(m)) == 2 ** M: return m
def store(kind, M, rng):
    z = np.arange(2 ** M); m = 2 ** M - 1
    if kind == 'random': return rng.permutation(2 ** M)
    if kind == 'none': return z
    if kind == 'places': return (z << 2 | z >> (M - 2)) & m
    if kind == 'linear': return linmap(M, rng)
    if kind == 'built':
        for r in range(3): z = (z * 5 + 3 + 2 * r) & m; z = z ^ z >> max(1, M // 2)
        return z
def step(v, z, a, P, M, add, coin=None):
    if a[0] != 'D': return T[a][v], z
    c = a[1]; e = z >> (M - 2) & 3 if coin is None else coin
    v = KK[c][e, v]; d = X[v] >> c & 1
    if a[2]: v = np.where(d == 1, T[a[2]][v], v)
    if coin is None: z = P[z ^ d if add else z]
    return v, z
def randplan(rng, D, far):            # restricted class: the decider (cell 0) is never linked; it decides about cell 1, which is linked to far cell 2
    B = acts((1, 2)); out = [B[i] for i in rng.integers(len(B), size=8)] + [('H', 1), ('C', 1, 2)]
    own = [('H', 0), ('H', 0), ('H', 0), ('H', 1), ('S', 1)]
    for _ in range(D):
        out += [own[i] for i in rng.integers(5, size=3)] + [('D', 0, [('H', 1), ('S', 1)][rng.integers(2)])]
        if far: out += [[('H', 2), ('S', 2)][rng.integers(2)]]
    return out
def start(M): 
    v0 = np.array([idx[blank(n), 0, y] for y in range(8)]); return np.repeat(v0, 2 ** M), np.tile(np.arange(2 ** M), 8)
if __name__ == '__main__':
    rng = np.random.default_rng(3)
    # control of the kick: all coin values counted, 6 decisions with independent digits
    w = 0
    for t in range(60):
        p = randplan(rng, 7, True); D = sum(a[0] == 'D' for a in p)
        v, z = start(2 * D); r = np.zeros((8, 8), complex); r[0, 0] = 1; k = 0
        for a in p:
            v, z = step(v, z, a, None, 2 * D, 0, z >> 2 * k & 3); k += a[0] == 'D'; r = ref(r, a)
            w = max(w, abs(np.bincount(X[v], minlength=8) / len(v) - np.real(np.diag(r))).max())
    print('independent digits: 60 plans, 7 decisions, all starts: largest error', w, flush=True)
    if w > 1e-9: sys.exit('control failed')
    bins = [(1, 8), (9, 64), (65, 1500)]
    for kind, add in (('random', 1), ('built', 1), ('linear', 1), ('places', 1), ('none', 1)):
        for M in (2, 4, 6, 8, 10):
            R = 5 if M < 10 else 3; E = [[] for _ in bins]; G = [[] for _ in bins]
            for k in range(R):
                P = store(kind, M, rng); p = randplan(rng, 1500, False)
                v, z = start(M); r = np.zeros((8, 8), complex); r[0, 0] = 1; v2, z2 = v, z; D = 0
                for i, a in enumerate(p):
                    v, z = step(v, z, a, P, M, add); v2, z2 = step(v2, z2, a, P, M, add); r = ref(r, a)
                    if i >= 10: b = [('H', 2), ('S', 2), ('H', 2), ('S', 2)][rng.integers(4)]; v2, z2 = step(v2, z2, b, P, M, add)
                    if a[0] == 'D':
                        D += 1; j = next(j for j, b in enumerate(bins) if D <= b[1]); h = np.bincount(X[v], minlength=8) / len(v)
                        E[j].append(abs(h - np.real(np.diag(r))).max()); G[j].append(abs(np.bincount(X[v] & 3, minlength=4) - np.bincount(X[v2] & 3, minlength=4)).max() / len(v))
            print(kind + ('+digit' if add else ''), 'M', M, '| error mean/largest at decisions 1-8, 9-64, 65-1500:', *[f'{np.mean(e):.4f}/{max(e):.3f}' for e in E], '| signal:', *[f'{np.mean(e):.4f}/{max(e):.3f}' for e in G], flush=True)
