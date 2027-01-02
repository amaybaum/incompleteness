# (a) signals between sides: far plan changed, own plan fixed. (b) store that is stirred by a hidden recipe. (c) independence of the marks
from t4 import *
def runp(p, M, st, n):
    ptr = [0, 0]
    for a in p:
        note = None
        if a[0] == 'D' and M: k = a[1] // 2; note = nv + k * M + ptr[k] % M; ptr[k] += 1
        st = [world(s, a, n, note, 0) for s in st]
    return st
rng = random.Random(9)
for M in (0, 1, 2):
    n = nv + 2 * M; sig = 0; big = 0; early = 0; ne = 0; st0 = [(blank(n), 0, y) for y in range(2 ** n)]
    for t in range(150):
        pre = [rng.choice(acts(range(nv))) for _ in range(12)]; own = plan(rng, 14, ((0, 1),))[12:]
        f = [plan(rng, 14, ((2, 3),))[12:] for _ in range(2)]; ds = []
        for g in f:
            w = []; o = list(own); g = list(g); q = random.Random(t)
            while o or g:
                l = o if (o and (not g or q.random() < .5)) else g; w.append(l.pop(0))
            h = np.bincount([s[1] & 3 for s in runp(pre + w, M, st0, n)], minlength=4) / len(st0); ds.append(h)
        few = max(sum(a[0] == 'D' for a in z) for z in (own, *f)) <= M
        d = abs(ds[0] - ds[1]).max(); sig += d > 1e-9; big = max(big, d); ne += few; early += few and d > 1e-9
    print('store', M, 'per side: far plan visible in', sig, 'of 150 plans, largest', big, '| plans with at most', M, 'decisions per side', ne, 'of them visible', early, flush=True)
# (b) two visible cells: turn 0, decide on 0 (turn 1 if digit is 1), again and again; note always the same place, store stirred by recipe k between uses
nv2 = 2; U2 = {a: U(a, 2) for a in acts(range(2))}; N2 = np.arange(4)
def refd(r, a):
    if a[0] != 'D': return U2[a] @ r @ U2[a].conj().T
    o = 0
    for d in (0, 1):
        u = np.diag((N2 >> a[1] & 1 == d).astype(float)).astype(complex)
        if d == a[3]: u = U2[a[2]] @ u
        o = o + u @ r @ u.conj().T
    return o
for M in (1, 2, 3, 4, 5):
    n = 2 + M; K = 40; T = 24; rng = random.Random(5); prng = random.Random(77); p = []
    for t in range(T): p.append([prng.choice(acts(range(2))) for _ in range(3)] + [('D', c := prng.randrange(2), ('H', 1 - c), prng.randrange(2))])
    r = np.diag([1, 0, 0, 0]).astype(complex); R = []
    for b in p:
        for a in b: r = refd(r, a)
        R.append(np.real(np.diag(r)).copy())
    wrong = np.zeros(T); mean = np.zeros((T, 4)); firsts = []
    for k in range(K):
        A = acts(range(2, n)); stir = [rng.choice(A) for _ in range(6 * M)]; st = [(blank(n), 0, y) for y in range(2 ** n)]; f = None
        for t, b in enumerate(p):
            for a in b: st = [world(s, a, n, 2, 0) for s in st]
            for a in stir: st = [do(s, a, n) for s in st]
            h = np.bincount([s[1] & 3 for s in st], minlength=4) / len(st) - R[t]; mean[t] += h / K
            if abs(h).max() > 1e-9: wrong[t] += 1 / K; f = f or t + 1
        firsts.append(f or 99)
    firsts.sort(); print('stirred store', M, 'cells,', K, 'recipes: first wrong at decision, least', firsts[0], 'median', firsts[K // 2], '| share of recipes wrong at a given time, decisions 9-24:', round(wrong[8:].mean(), 3), '| size after averaging over recipes', round(abs(mean[8:]).max(), 3), flush=True)
