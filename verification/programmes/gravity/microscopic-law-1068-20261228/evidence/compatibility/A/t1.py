import numpy as np
rng = np.random.default_rng(1)
L = 4; d = 3; sh = (L, L, L)
def ru(n, s, su=False):
    a = rng.normal(size=s + (n, n)) + 1j * rng.normal(size=s + (n, n))
    q, r = np.linalg.qr(a); q = q * (np.diagonal(r, axis1=-2, axis2=-1) / abs(np.diagonal(r, axis1=-2, axis2=-1)))[..., None, :]
    if su: q[..., :, 0] /= np.linalg.det(q)[..., None]
    return q
dag = lambda a: np.conj(np.swapaxes(a, -1, -2))
def Z(U, x):
    s = 0
    for j in range(d):
        s = s + U[j] @ np.roll(x, -1, j) + np.roll(dag(U[j]) @ x, 1, j)
    return s
def refl(z, y):
    n2 = np.sum(abs(z) ** 2, axis=(-1, -2), keepdims=True)
    return 2 * np.sum((np.conj(z) * y).real, axis=(-1, -2), keepdims=True) / n2 * z - y
def E(U, y, x): return -np.sum((np.conj(y) * Z(U, x)).real)
def Q(U, A, y, x): return np.sum((np.conj(y) * (A @ Z(U, x))).real)
def vec(K):
    v = rng.normal(size=sh + (K, 1)) + 1j * rng.normal(size=sh + (K, 1))
    return v / np.sqrt(np.sum(abs(v) ** 2, axis=(-1, -2), keepdims=True))
K = 3
# links: block diag(U(2), 1) in a random gauge
U = []
for j in range(d):
    u = np.zeros(sh + (K, K), complex); u[..., :2, :2] = ru(2, sh); u[..., 2, 2] = 1; U.append(u)
G = ru(K, sh)
Ug = [G @ U[j] @ dag(np.roll(G, -1, j)) for j in range(d)]
y0, x0 = vec(K), vec(K); y, x = y0, x0; yg, xg = G @ y, G @ x
A0 = np.diag([1j, 1j, 0]); A1 = np.diag([1j, 0, 0]); Ap = np.diag([1j,1j,1j])
r0 = [E(U, y, x), Q(U, A0, y, x), Q(U, A1, y, x), Q(U, Ap, y, x)]
for t in range(20):
    y, x = x, refl(Z(U, x), y); yg, xg = xg, refl(Z(Ug, xg), yg)
r1 = [E(U, y, x), Q(U, A0, y, x), Q(U, A1, y, x), Q(U, Ap, y, x)]
print("vector: dE, dQ(U(1) of block), dQ(control generator), dQ(all phases)", np.subtract(r1, r0))
print("gauge covariance error", abs(xg - G @ x).max())
a, b = x, y
for t in range(20): a, b = b, refl(Z(U, b), a)
print("reversal error", abs(a - x0).max(), abs(b - y0).max())
# matrix laws, trivial links
def polar(z):
    w, s, v = np.linalg.svd(z); return w @ v
for name, n, su in (("SU2", 2, True), ("U2", 2, False), ("U3", 3, False), ("SU3start", 3, True)):
    I = [np.broadcast_to(np.eye(n), sh + (n, n))] * d
    y, x = ru(n, sh, su), ru(n, sh, su)
    LQ = lambda y, x: (lambda m: np.sum(m - dag(m), axis=(0, 1, 2)))(y @ dag(Z(I, x)))
    e0, l0 = E(I, y, x), LQ(y, x)
    for t in range(5):
        V = polar(Z(I, x)); y, x = x, V @ dag(y) @ V
    l1 = LQ(y, x)
    print(name, "dE", E(I, y, x) - e0, "|d left charge|", abs(l1 - l0).max(), "d trace part", abs(np.trace(l1 - l0)), "unitary", abs(x @ dag(x) - np.eye(n)).max(), "|det|-1", abs(np.linalg.det(x) - 1).max())
