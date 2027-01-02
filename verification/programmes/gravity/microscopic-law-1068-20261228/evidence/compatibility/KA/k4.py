exec(open("base.py").read())
lk = np.eye(6); inv = np.kron(np.array([[0, 1], [1, 0]]), np.eye(3)); PT = (lk - inv) / 2; J = np.ones((6, 6)) / 6; PE = (lk + inv) / 2 - J
ev = np.indices((6, 6, 6)).sum(0) % 2 == 0
for nm, e0 in (("six copies", .45 * PT + .25 * PE + np.sqrt(1 - 3 * .45 ** 2 - 2 * .25 ** 2) * J), ("one copy", np.ones((6, 1)) / np.sqrt(6))):
    n = .02 * (r.normal(size=(6,) * 3 + e0.shape) + 1j * r.normal(size=(6,) * 3 + e0.shape)); n = n - (n[ev].mean(0) * ev[..., None, None] + n[~ev].mean(0) * ~ev[..., None, None]); x = e0 + n; x = x / np.sqrt(np.sum(abs(x) ** 2, (-1, -2), keepdims=True)); y = x; S = 0; e = E(y, x)
    for t in range(200): y, x = x, vec(y, nb(x)); S = S + np.einsum('abcik,abcjk->ij', x, x.conj()) / 216 / 200
    print(nm, "dE", abs(E(y, x) - e), "charges", abs(chL(y, x)).max(), abs(chR(y, x)).max(), "eig", np.round(np.linalg.eigvalsh(S), 4))

x = np.zeros((6, 6, 6, 6, 1), complex); y = x.copy(); x[ev, 0] = 1; y[~ev, 0] = 1; x[~ev, 1] = 1; y[ev, 1] = 1; x1 = vec(y, nb(x))
print("two orders: E + 6n", E(y, x) + 6 * 216, "static", abs(x1 - y).max(), "eig", np.linalg.eigvalsh(np.einsum('abcik,abcjk->ij', x, x.conj()) / 216))
