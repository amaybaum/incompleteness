exec(open("base.py").read())
def lawM(y, z):
    M = y @ H(z); N = y.shape[-1]; w, V = np.linalg.eig(M); Vi = np.linalg.inv(V)   # M Y + Y M^+ = 1
    C = Vi @ H(Vi) / (w[..., :, None] + w[..., None, :].conj()); D = np.linalg.inv(V @ C @ H(V)); return (D - M) @ np.linalg.inv(H(z))
for N in (3, 6):
    y, x = haar((L,) * 3, N), haar((L,) * 3, N); y0, x0 = y, x; e, l, rr = E(y, x), chL(y, x), chR(y, x)
    for t in range(10):
        y, x = x, lawM(y, nb(x))
        if t == 2:
            a, b = x, y
            for s in range(3): a, b = b, lawM(a, nb(b))
            print("law M", N, "reversal 3", abs(b - y0).max(), abs(a - x0).max())
    print("   dE", abs(E(y, x) - e), "left", abs(chL(y, x) - l).max(), "right", abs(chR(y, x) - rr).max(), "unitary", abs(x @ H(x) - np.eye(N)).max())
    G = haar((), N); z = nb(x0); print("   covariance", abs(lawM(G @ y0, G @ z) - G @ lawM(y0, z)).max(), abs(lawM(y0 @ G, z @ G) - lawM(y0, z) @ G).max())
B = [np.array(m, complex) / np.sqrt(2) for m in ([[1, 0], [0, 1]], [[1, 0], [0, -1]], [[0, 1], [1, 0]], [[0, -1j], [1j, 0]])]
for _ in range(5):
    y = haar((), 2); z = sum(haar((), 2) for _ in range(6)); f = lawM(y, z); h = 1e-5; J = np.zeros((4, 4))
    ex = lambda A: np.linalg.inv(np.eye(2) - A / 2) @ (np.eye(2) + A / 2)
    for j in range(4):
        d = (lawM(ex(1j * h * B[j]) @ y, z) - lawM(ex(-1j * h * B[j]) @ y, z)) @ H(f) / (2 * h)
        for i in range(4): J[i, j] = np.trace(B[i] @ (d / 1j)).real
    print("det J", np.linalg.det(J), end=" ")
print()
y, x = haar((L,) * 3, 3, True), haar((L,) * 3, 3, True); y0, x0 = y, x
for t in range(3): y, x = x, sweep(y, nb(x))
a, b = x, y
for t in range(3): a, b = b, sweep(a, nb(b))
print("SU(3) sweep reversal 3", abs(b - y0).max(), abs(a - x0).max())
lk = np.eye(6); inv = np.kron(np.array([[0, 1], [1, 0]]), np.eye(3)); PT = (lk - inv) / 2; J = np.ones((6, 6)) / 6; PE = (lk + inv) / 2 - J
for nm, e0 in (("six copies", .45 * PT + .25 * PE + np.sqrt(1 - 3 * .45 ** 2 - 2 * .25 ** 2) * J), ("one copy", np.ones((6, 1)) / np.sqrt(6))):
    x = e0 + .02 * (r.normal(size=(6,) * 3 + e0.shape) + 1j * r.normal(size=(6,) * 3 + e0.shape)); x = x / np.sqrt(np.sum(abs(x) ** 2, (-1, -2), keepdims=True)); y = x; S = 0; e = E(y, x)
    for t in range(200): y, x = x, vec(y, nb(x)); S = S + np.einsum('abcik,abcjk->ij', x, x.conj()) / 216 / 200
    print(nm, "dE", abs(E(y, x) - e), "charges", abs(chL(y, x)).max(), abs(chR(y, x)).max(), "eig", np.round(np.linalg.eigvalsh(S), 4))
