# BORN-WINDOW: exact scans for the pinned-window unit (#1059).
# Update (p, c) -> (c, A c - p) on a finite graph, coefficients Z/q.
# Slice map C_t (p, c) = U_{t+1} c - U_t p, U_0 = 0, U_1 = 1, U_{n+2} = A U_{n+1} - U_n.
# Im_i^(s) = C_s D_i, D_i = configurations supported at i.
# Pinned module N_i^T = {d : C_s d in Im_i^(s) for all s in T}; ell^T_t = cap_i C_t N_i^T.
# Over a prime field: subspaces by bases, intersections through annihilators.
# Over Z/9: modules by enumeration (no linear algebra over a field is used there).
import itertools
import numpy as np


# ---------- linear algebra over Z/p, p prime ----------

def rref(M, p):
    M = np.array(M, dtype=np.int64) % p
    if M.size == 0:
        return M.reshape(0, M.shape[1] if M.ndim == 2 else 0), []
    rows, cols = M.shape
    piv = []
    r = 0
    for c in range(cols):
        if r == rows:
            break
        nz = np.nonzero(M[r:, c])[0]
        if nz.size == 0:
            continue
        k = r + nz[0]
        M[[r, k]] = M[[k, r]]
        M[r] = (M[r] * pow(int(M[r, c]), p - 2, p)) % p
        f = M[:, c].copy()
        f[r] = 0
        M = (M - np.outer(f, M[r])) % p
        piv.append(c)
        r += 1
    return M[:r], piv


def rank(M, p):
    M = np.array(M, dtype=np.int64)
    if M.size == 0:
        return 0
    return len(rref(M, p)[1])


def nullspace(M, p, ncols):
    """Basis (rows) of {v : M v = 0} in (Z/p)^ncols."""
    M = np.array(M, dtype=np.int64).reshape(-1, ncols)
    R, piv = rref(M, p)
    free = [c for c in range(ncols) if c not in piv]
    out = []
    for f in free:
        v = np.zeros(ncols, dtype=np.int64)
        v[f] = 1
        for row, pc in zip(R, piv):
            v[pc] = (-row[f]) % p
        out.append(v)
    return np.array(out, dtype=np.int64).reshape(len(out), ncols)


def annihilator(B, p, n):
    """Rows spanning {y : y . b = 0 for every row b of B}."""
    B = np.array(B, dtype=np.int64).reshape(-1, n)
    if B.shape[0] == 0:
        return np.eye(n, dtype=np.int64)
    return nullspace(B, p, n)


def intersect_dim(bases, p, n):
    """dim of the intersection of the row spaces in `bases`."""
    anns = [annihilator(B, p, n) for B in bases]
    stack = np.vstack(anns) if anns else np.zeros((0, n), dtype=np.int64)
    return n - rank(stack, p)


# ---------- graphs ----------

def adj(n, edges):
    A = np.zeros((n, n), dtype=np.int64)
    for a, b in edges:
        A[a, b] = A[b, a] = 1
    return A


def torus(dims):
    sites = list(itertools.product(*[range(L) for L in dims]))
    idx = {s: k for k, s in enumerate(sites)}
    A = np.zeros((len(sites), len(sites)), dtype=np.int64)
    for s in sites:
        for a in range(len(dims)):
            for e in (1, -1):
                t = list(s)
                t[a] = (t[a] + e) % dims[a]
                A[idx[s], idx[tuple(t)]] = 1
    return A


def cycle(L):
    return adj(L, [(k, (k + 1) % L) for k in range(L)])


def cube():
    return adj(8, [(a, a ^ (1 << k)) for a in range(8) for k in range(3) if a < a ^ (1 << k)])


def kbip(m, n, minus_matching=False):
    return adj(m + n, [(a, m + b) for a in range(m) for b in range(n)
                       if not (minus_matching and a == b)])


def star(m):
    return adj(m + 1, [(0, k) for k in range(1, m + 1)])


GRAPHS = {
    'C4': lambda: cycle(4), 'C6': lambda: cycle(6), 'cube': cube, 'K3,3': lambda: kbip(3, 3),
    'torus4x4': lambda: torus((4, 4)), 'torus4x6': lambda: torus((4, 6)),
    'torus6x6': lambda: torus((6, 6)), 'torus4x4x4': lambda: torus((4, 4, 4)),
}


# ---------- dynamics ----------

def period(A, q):
    n = len(A)
    M = np.zeros((2 * n, 2 * n), dtype=np.int64)
    M[:n, n:] = np.eye(n, dtype=np.int64)          # p' = c
    M[n:, :n] = -np.eye(n, dtype=np.int64)          # c' = A c - p
    M[n:, n:] = A
    M %= q
    X = M.copy()
    I = np.eye(2 * n, dtype=np.int64)
    t = 1
    while not np.array_equal(X, I):
        X = (X @ M) % q
        t += 1
        if t > 10 ** 5:
            raise RuntimeError('period')
    return t


def chebyshev(A, q, tmax):
    n = len(A)
    U = [np.zeros((n, n), dtype=np.int64), np.eye(n, dtype=np.int64)]
    while len(U) < tmax + 3:
        U.append((A @ U[-1] - U[-2]) % q)
    return U


def slice_mat(U, t):
    """Matrix of C_t on d = (p, c): C_t d = U_{t+1} c - U_t p."""
    return np.hstack([-U[t], U[t + 1]])


def img(U, t, i):
    """Im_i^(t) = span{U_{t+1} e_i, U_t e_i} (rows)."""
    return np.array([U[t + 1][:, i], U[t][:, i]], dtype=np.int64)


def pinned(U, T, i, q, n):
    """Basis of N_i^T in (Z/q)^{2n}: rows of the nullspace of ann(Im_i^(s)) C_s, s in T."""
    rows = [annihilator(img(U, s, i), q, n) @ slice_mat(U, s) for s in T]
    return nullspace(np.vstack(rows) % q, q, 2 * n)


def ell_T(Ns, U, t, q, n):
    """dim ell^T_t, from the pinned-module bases Ns[i] = N_i^T."""
    bases = [(Ns[i] @ slice_mat(U, t).T) % q for i in range(n)]
    return intersect_dim(bases, q, n)


def ell(U, t, q, n):
    return intersect_dim([img(U, t, i) for i in range(n)], q, n)


def ell_coord(A, U, t, q, n):
    bases = []
    for i in range(n):
        g = [U[t + 1][:, i], U[t][:, i]] + [U[t][:, k] for k in range(n) if A[i, k]]
        bases.append(np.array(g, dtype=np.int64))
    return intersect_dim(bases, q, n)


def window_cond(A):
    n = len(A)
    return all(any(i != k and i != l and not A[l, i] for i in range(n))
               for k in range(n) for l in range(n))


def same_space(B1, B2, q):
    r1, r2 = rank(B1, q), rank(B2, q)
    return r1 == r2 == rank(np.vstack([B1, B2]), q)


def main():
    print('# BORN-WINDOW scans. Exact arithmetic over Z/q (q prime) and Z/9.')
    print()
    print('# K-coord: ell\'_t = cap_i span{U_{t+1}e_i, U_t e_i, U_t e_k : k ~ i} over one period,')
    print('# independent code; to be compared with BORN-GRAPH comp/scan.out')
    for name, g in GRAPHS.items():
        A = g()
        n = len(A)
        for q in (3, 5, 7):
            P = period(A, q)
            U = chebyshev(A, q, P)
            ts = [t for t in range(P) if ell_coord(A, U, t, q, n)]
            print('%-11s q=%d window_cond=%s P=%d #t(ell\'!=0)=%d t=%s'
                  % (name, q, window_cond(A), P, len(ts), ts[:8]))
    print()

    print('# Pinned modules and pinned common images over one period.')
    print('# dimN01, dimN012: sets of dim N_i^T over sites; t01, t012, t: times with')
    print('# ell^{01}_t, ell^{012}_t, ell_t nonzero (first 8); eq012: ell^{012}_t = ell_t (dims) at all t')
    extra = {'C4': lambda: cycle(4), 'C6': lambda: cycle(6), 'K3,3': lambda: kbip(3, 3),
             'cube': cube, 'K2': lambda: adj(2, [(0, 1)]), 'K5,5-I': lambda: kbip(5, 5, True),
             'star3': lambda: star(3), 'torus4x4': lambda: torus((4, 4)),
             'torus4x6': lambda: torus((4, 6)), 'torus6x6': lambda: torus((6, 6)),
             'torus4x4x4': lambda: torus((4, 4, 4))}
    for name, g in extra.items():
        A = g()
        n = len(A)
        for q in (3, 5, 7):
            P = period(A, q)
            U = chebyshev(A, q, P)
            N01 = [pinned(U, (0, 1), i, q, n) for i in range(n)]
            N012 = [pinned(U, (0, 1, 2), i, q, n) for i in range(n)]
            d01 = sorted({len(N) for N in N01})
            d012 = sorted({len(N) for N in N012})
            t01, t012, tl, eq = [], [], [], True
            for t in range(P):
                a, b, c = ell_T(N01, U, t, q, n), ell_T(N012, U, t, q, n), ell(U, t, q, n)
                if a:
                    t01.append(t)
                if b:
                    t012.append(t)
                if c:
                    tl.append(t)
                eq = eq and (b == c)
            print('%-11s q=%d P=%d dimN01=%s dimN012=%s t01=%s(#%d) t012=%s(#%d) t=%s(#%d) eq012=%s'
                  % (name, q, P, d01, d012, t01[:8], len(t01), t012[:8], len(t012),
                     tl[:8], len(tl), eq))
    print()

    print('# K-formula (L1): C_t N_i^{01} = span{U_{t-1}e_i, U_t e_i, U_{t+1}e_i}, all i, 1 <= t < P')
    for name in ('torus4x4', 'torus4x6', 'C6'):
        A = extra[name]()
        n = len(A)
        for q in (3, 5, 7):
            P = period(A, q)
            U = chebyshev(A, q, P)
            ok = True
            N01 = [pinned(U, (0, 1), i, q, n) for i in range(n)]
            for t in range(1, P):
                for i in range(n):
                    lhs = (N01[i] @ slice_mat(U, t).T) % q
                    rhs = np.array([U[t - 1][:, i], U[t][:, i], U[t + 1][:, i]], dtype=np.int64)
                    ok = ok and same_space(lhs, rhs, q)
            print('%-9s q=%d P=%d L1 holds at all (i, t): %s' % (name, q, P, ok))
    print()

    print('# K-33, K-deg1 (L2): predicted dim N_i^{012} (2 iff A^2e_i notin span{e_i,Ae_i},')
    print('# or deg i = 1 in Z/q, or i isolated; else 3) against the computed dimension, all sites')
    extra['K2+K1'] = lambda: adj(3, [(0, 1)])
    for name in ('K3,3', 'K5,5-I', 'K2', 'K2+K1', 'C4', 'C6', 'cube', 'star3', 'torus4x4'):
        A = extra[name]()
        n = len(A)
        for q in (3, 5, 7):
            U = chebyshev(A, q, 4)
            A2 = (A @ A) % q
            agree = True
            preds, spans = set(), set()
            for i in range(n):
                e = np.zeros(n, dtype=np.int64)
                e[i] = 1
                insp = rank(np.array([e, A[:, i], A2[:, i]]), q) == rank(np.array([e, A[:, i]]), q)
                deg1 = int(A[:, i].sum()) % q == 1
                iso = not A[:, i].any()
                pred = 2 if (not insp or deg1 or iso) else 3
                preds.add(pred)
                spans.add(insp)
                agree = agree and (pred == len(pinned(U, (0, 1, 2), i, q, n)))
            print('%-9s q=%d A^2e_i in span{e_i,Ae_i}: %s predicted=%s agrees=%s'
                  % (name, q, sorted(spans), sorted(preds), agree))
    print()

    print('# K-C4: ell^{01}_2 (dimension)')
    for name in ('C4', 'star3', 'K3,3', 'torus4x4', 'torus4x6', 'torus6x6', 'torus4x4x4'):
        A = extra[name]()
        n = len(A)
        for q in (3, 5, 7):
            U = chebyshev(A, q, 4)
            N01 = [pinned(U, (0, 1), i, q, n) for i in range(n)]
            print('%-11s q=%d dim ell^{01}_2=%d' % (name, q, ell_T(N01, U, 2, q, n)))
    print()

    print('# Non-field check over Z/9 (enumeration): |N_i^T| for T = {0,1}, {0,1,2},')
    print('# L1 as sets at t = 1..6, and whether N_i^{012} = D_i')
    for name, A in (('C4', cycle(4)), ('K3,3', kbip(3, 3)), ('K2', adj(2, [(0, 1)])),
                    ('C6', cycle(6))):
        enum_z9(name, A)


def enum_z9(name, A, m=9):
    n = len(A)
    U = chebyshev(A, m, 10)
    cs = np.array(list(itertools.product(range(m), repeat=n)), dtype=np.int64)
    w = m ** np.arange(n, dtype=np.int64)

    def code(X):
        return (np.asarray(X, dtype=np.int64) % m) @ w

    def members(t, i):
        return np.unique(code([b * U[t + 1][:, i] - a * U[t][:, i]
                               for a in range(m) for b in range(m)]))

    out = []
    for i in range(n):
        im0, im1, im2 = members(0, i), members(1, i), members(2, i)
        Ncs = cs[np.isin(code(cs), im0)]                     # C_0 d = c
        P01, C01 = [], []
        for c in Ncs:
            s1 = (A @ c)[None, :] - cs                       # C_1 d = A c - p, all p
            ok = np.isin(code(s1), im1)
            P01.append(cs[ok])
            C01.append(np.repeat(c[None, :], int(ok.sum()), axis=0))
        P01, C01 = np.vstack(P01), np.vstack(C01)
        s2 = C01 @ U[3].T - P01 @ U[2].T
        k2 = np.isin(code(s2), im2)
        P012, C012 = P01[k2], C01[k2]
        off = [k for k in range(n) if k != i]
        inD = bool(np.all(P012[:, off] % m == 0) and np.all(C012[:, off] % m == 0))
        l1 = True
        for t in range(1, 7):
            lhs = np.unique(code(C01 @ U[t + 1].T - P01 @ U[t].T))
            rhs = np.unique(code([a * U[t - 1][:, i] + b * U[t][:, i] + g * U[t + 1][:, i]
                                  for a in range(m) for b in range(m) for g in range(m)]))
            l1 = l1 and np.array_equal(lhs, rhs)
        out.append((len(P01), len(P012), inD, l1))
    print('%-5s Z/9: |N01|=%s |N012|=%s N012=D_i:%s L1 sets equal:%s'
          % (name, sorted({o[0] for o in out}), sorted({o[1] for o in out}),
             sorted({o[2] for o in out}), sorted({o[3] for o in out})))


if __name__ == '__main__':
    main()
