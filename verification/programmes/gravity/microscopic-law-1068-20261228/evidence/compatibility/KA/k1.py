import numpy as np, itertools
r = np.random.default_rng(5); H = lambda A: np.conj(np.swapaxes(A, -1, -2)); L = 4
def haar(sh, N, su=False):
    Q, R = np.linalg.qr(r.normal(size=sh + (N, N)) + 1j * r.normal(size=sh + (N, N))); d = np.einsum('...ii->...i', R); Q = Q * (d / abs(d))[..., None, :]
    if su: Q = Q / (np.linalg.det(Q) ** (1 / N))[..., None, None]
    return Q
nb = lambda x: sum(np.roll(x, s, j) for j in range(3) for s in (1, -1))
E = lambda y, x: -np.sum(y.conj() * nb(x)).real
def chL(y, x): A = np.einsum('abcik,abcjk->ij', y, nb(x).conj()); return A - A.conj().T
def chR(y, x): A = np.einsum('abcki,abckj->ij', y.conj(), nb(x)); return A - A.conj().T
tl = lambda A: A - np.trace(A) / len(A) * np.eye(len(A))
def quat(M):  # real projection on R.SU(2): (M + adj(M)^+)/2
    C = np.empty_like(M); C[..., 0, 0] = M[..., 1, 1].conj(); C[..., 1, 1] = M[..., 0, 0].conj(); C[..., 0, 1] = -M[..., 1, 0].conj(); C[..., 1, 0] = -M[..., 0, 1].conj()
    return (M + C) / 2
def su2frame(y, z):
    p = np.sqrt(np.linalg.det(y))[..., None, None]; S = y / p; Z = quat(z / p); n = np.sum(abs(Z) ** 2, (-1, -2), keepdims=True)
    return p * (2 * np.sum((Z.conj() * S).real, (-1, -2), keepdims=True) / n * Z - S)
def sweep(y, z):
    for (a, b) in ((0, 1), (0, 2), (1, 2), (0, 2), (0, 1)):
        w = z @ H(y); s = quat(w[..., [a, b], :][..., :, [a, b]]); n = np.sqrt(np.linalg.det(s).real)[..., None, None]; v = s / n; g = np.zeros(y.shape, complex); g[...] = np.eye(3)
        g2 = v @ v  # y -> v v y : trace with v^+ kept, reflection in SU(2)
        for i, k in enumerate((a, b)):
            for j, l in enumerate((a, b)): g[..., k, l] = g2[..., i, j]
        y = g @ y
    return y
for name, N, su, law in (("U(2) frame", 2, False, su2frame), ("SU(3) sweep", 3, True, sweep)):
    y, x = haar((L,) * 3, N, su), haar((L,) * 3, N, su); y0, x0 = y, x; e, l, rr = E(y, x), chL(y, x), chR(y, x)
    for t in range(20): y, x = x, law(y, nb(x))
    print(name, "dE", abs(E(y, x) - e), "left su", abs(tl(chL(y, x) - l)).max(), "right su", abs(tl(chR(y, x) - rr)).max(), "phase", abs(np.trace(chL(y, x) - l)))
    a, b = x, y
    for t in range(20): a, b = b, law(a, nb(b))
    print("   reversal", abs(b - y0).max(), abs(a - x0).max(), "unitary", abs(x @ H(x) - np.eye(N)).max())
def onesided(N, diag):
    W = haar((), N); P = r.normal(size=(N, N)) + 1j * r.normal(size=(N, N)); P = P @ H(P) + .3 * np.eye(N)
    if diag: W = np.diag(np.exp(2j * np.pi * r.random(N))); P = np.diag(r.random(N) + .3).astype(complex)
    M = W @ P; h, K = (M + H(M)) / 2, (M - H(M)) / 2; Q = np.linalg.inv(P @ P); A = Q @ K; w, V = np.linalg.eig(np.block([[A, Q], [np.eye(N) + K @ Q @ K, -H(A)]]))
    best, n = 9, 0
    for c in itertools.combinations(range(2 * N), N):
        X = V[N:, c] @ np.linalg.inv(V[:N, c]) if abs(np.linalg.det(V[:N, c])) > 1e-9 else None
        if X is None or abs(X - H(X)).max() > 1e-6: continue
        U = (X - K) @ np.linalg.inv(P)
        if abs(U @ H(U) - np.eye(N)).max() > 1e-6: continue
        n += 1; best = min(best, abs(np.trace(X - h)))
    return n, best
for N, dg in ((2, False), (3, False), (2, True)):
    o = [onesided(N, dg) for _ in range(200)]; print("one-sided", N, "diag" if dg else "generic", "solutions", min(a for a, b in o), max(a for a, b in o), "energy gap median/min", np.median([b for a, b in o]), min(b for a, b in o))
def vec(y, z): n = np.sum(abs(z) ** 2, (-1, -2), keepdims=True); return 2 * np.sum((z.conj() * y).real, (-1, -2), keepdims=True) / n * z - y
lk = np.eye(6); inv = np.kron(np.array([[0, 1], [1, 0]]), np.eye(3)); PT = (lk - inv) / 2; J = np.kron(np.ones((2, 2)), np.ones((3, 3))) / 6; PE = (lk + inv) / 2 - J
for nm, e0 in (("six copies", .45 * PT + .25 * PE + np.sqrt(1 - 3 * .45 ** 2 - 2 * .25 ** 2) * J), ("one copy", np.ones((6, 1)) / np.sqrt(6))):
    f = lambda: (lambda q: q / np.sqrt(np.sum(abs(q) ** 2, (-1, -2), keepdims=True)))(e0 + .02 * (r.normal(size=(6,) * 3 + e0.shape) + 1j * r.normal(size=(6,) * 3 + e0.shape)))
    y, x = f(), f(); e, l, rr = E(y, x), chL(y, x), chR(y, x); S = 0
    for t in range(100): y, x = x, vec(y, nb(x)); S = S + np.einsum('abcik,abcjk->ij', x, x.conj()) / 216 / 100
    print(nm, "dE", abs(E(y, x) - e), "L", abs(chL(y, x) - l).max(), "R", abs(chR(y, x) - rr).max(), "eig", np.round(np.linalg.eigvalsh(S), 4), "off-block", np.round(abs(PT @ S @ (lk - PT)).max(), 4))
