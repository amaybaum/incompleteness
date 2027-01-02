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
def vec(y, z): n = np.sum(abs(z) ** 2, (-1, -2), keepdims=True); return 2 * np.sum((z.conj() * y).real, (-1, -2), keepdims=True) / n * z - y
lk = np.eye(6); inv = np.kron(np.array([[0, 1], [1, 0]]), np.eye(3)); PT = (lk - inv) / 2; J = np.kron(np.ones((2, 2)), np.ones((3, 3))) / 6; PE = (lk + inv) / 2 - J
