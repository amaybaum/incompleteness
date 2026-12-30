# Additive rule, closed L^3 lattice, digits mod q: can x and p of one cell BOTH be facts at one moment, in overlapping regions? exact arithmetic mod q
import numpy as np, itertools, sys
L, q, T = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); rng = np.random.default_rng(int(sys.argv[4])); tries = int(sys.argv[5])
S = list(itertools.product(range(L), repeat=3)); ix = {s: i for i, s in enumerate(S)}; n = len(S)
A = np.zeros((n, n), dtype=np.int64)
for s in S:
    for d in range(3):
        for e in (1, -1):
            m = list(s); m[d] = (m[d] + e) % L; A[ix[s], ix[tuple(m)]] += 1
I = np.eye(n, dtype=np.int64); O = 0 * I
St = np.block([[A, -I], [I, O]]) % q; M = np.eye(2 * n, dtype=np.int64)
for _ in range(T): M = (St @ M) % q
def solve(B, b):  # B y = b mod q, or None
    C = np.concatenate([B, b[:, None]], 1) % q; r = 0; piv = []
    for c in range(B.shape[1]):
        nz = np.nonzero(C[r:, c])[0]
        if len(nz) == 0: continue
        j = r + nz[0]; C[[r, j]] = C[[j, r]]; C[r] = C[r] * pow(int(C[r, c]), -1, q) % q
        f = C[:, c].copy(); f[r] = 0; C = (C - np.outer(f, C[r])) % q; piv.append(c); r += 1
        if r == len(C): break
    if C[r:, -1].any(): return None
    y = np.zeros(B.shape[1], dtype=np.int64); y[piv] = C[:len(piv), -1]; return y
J = np.block([[O, I], [-I, O]]) % q  # pair(a, z) = a J z
def carrier(e, K, R):  # e + (span of K) with later content only in R
    out = np.array([i for i in range(n) if not R[i]]); rows = np.concatenate([out, n + out])
    y = solve((M[rows] @ K), -(M[rows] @ e))
    return None if y is None else (e + K @ y) % q
def klass(kind):
    par = np.array([sum(s) % 2 for s in S])
    if kind == 0: now = par == 0
    elif kind == 1: now = par == 1
    else: now = rng.random(n) < .5
    K = np.zeros((2 * n, n - 1), dtype=np.int64)
    for c, i in enumerate(range(1, n)): K[(n + i) if now[i] else i, c] = 1   # known "now" of i is paired with "before" of i
    return now, K
ex = np.zeros(2 * n, dtype=np.int64); ex[n] = q - 1   # pair(ex, z) = z.now[0]
ep = np.zeros(2 * n, dtype=np.int64); ep[0] = 1       # pair(ep, z) = z.before[0]
def check(a, now, R, want):  # read only R later, random starts of the class
    for _ in range(20):
        z = rng.integers(0, q, 2 * n)
        for i in range(1, n): z[i if now[i] else n + i] = 0
        w = (M @ z) % q; w = w * np.concatenate([R, R]); b = (M @ a) % q
        if (b @ J @ w) % q != z[want]: return False
    return True
stat = {}; cert = {}
for t in range(tries):
    now, K = klass(2); found = {}
    for _ in range(12):
        R = rng.random(n) < .5; Rc = ~R
        for name, e, want in (("x", ex, 0), ("p", ep, n)):
            if name in found: continue
            a = carrier(e, K, R)
            if a is None: continue
            b = carrier(e, K, Rc)
            if b is None: continue
            assert check(a, now, R, want) and check(b, now, Rc, want); found[name] = R; cert[name] = (a, b)
            other = ep if name == "x" else ex   # control, theorem: no disjoint region settles the partner
            assert carrier(other, K, R) is None and carrier(other, K, Rc) is None
    k = "".join(sorted(found)); stat[k] = stat.get(k, 0) + 1
    if len(found) == 2:
        print("BOTH FACTS, overlapping regions; sizes", int(found["x"].sum()), int(found["p"].sum()))
        import json; json.dump(dict(now=[int(v) for v in now], x=[c.tolist() for c in cert["x"]], p=[c.tolist() for c in cert["p"]]), open("cert_%d_%d_%d.json" % (L, q, T), "w")); break
print("L", L, "q", q, "T", T, "facts found per random class", stat)
