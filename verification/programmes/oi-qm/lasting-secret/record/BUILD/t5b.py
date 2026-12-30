from t4 import *
U2 = {a: U(a, 2) for a in acts(range(2))}; N2 = np.arange(4)
def refd(r, a):
    if a[0] != 'D': return U2[a] @ r @ U2[a].conj().T
    o = 0
    for d in (0, 1):
        u = np.diag((N2 >> a[1] & 1 == d).astype(float)).astype(complex)
        if d == a[3]: u = U2[a[2]] @ u
        o = o + u @ r @ u.conj().T
    return o
def size(M, K, T=16):
    n = 2 + M
    for stirred in (False, True):
        big = []; first = []
        for k in range(K):
            prng = random.Random(1000 + k); p = []
            for t in range(T): p.append([prng.choice(acts(range(2))) for _ in range(3)] + [('D', c := prng.randrange(2), ('H', 1 - c), prng.randrange(2))])
            r = np.diag([1, 0, 0, 0]).astype(complex); A = acts(range(2, n)); stir = [prng.choice(A) for _ in range(5 * M)]; st = [(blank(n), 0, y) for y in range(2 ** n)]; f = None
            for t, b in enumerate(p):
                for a in b: r = refd(r, a); st = [world(s, a, n, 2 if stirred else 2 + t % M, 0) for s in st]
                if stirred:
                    for a in stir: st = [do(s, a, n) for s in st]
                e = abs(np.bincount([s[1] & 3 for s in st], minlength=4) / len(st) - np.real(np.diag(r))).max()
                if e > 1e-9 and f is None: f = t + 1
                if t >= T // 2: big.append(e)
            first.append(f or 99)
        first.sort(); print('store', M, 'stirred' if stirred else 'ring   ', ': first wrong at decision, least', first[0], 'median', first[K // 2], '| mean size of the error, decisions', T // 2 + 1, 'to', T, ':', round(float(np.mean(big)), 3), flush=True)
