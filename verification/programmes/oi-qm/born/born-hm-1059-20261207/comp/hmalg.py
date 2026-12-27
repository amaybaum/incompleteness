# BORN-HM (#1059): exact linear algebra over Z/q (q prime) and the graph dynamics.
#
# Configurations d = (p, c) are vectors of length 2n, p first. The update is
# (p, c) -> (c, A c - p); the slice is C_t (p, c) = U_{t+1} c - U_t p with the Chebyshev matrices
# U_0 = 0, U_1 = I, U_{k+2} = A U_{k+1} - U_k. Subspaces are given by spanning rows. All
# arithmetic is in integers reduced mod q.
import numpy as np


def rref(M, q):
    M = np.array(M, dtype=np.int64) % q
    if M.ndim == 1:
        M = M[None, :]
    rows, cols = M.shape
    r, piv = 0, []
    for c in range(cols):
        if r == rows:
            break
        nz = np.nonzero(M[r:, c])[0]
        if len(nz) == 0:
            continue
        p = r + nz[0]
        M[[r, p]] = M[[p, r]]
        M[r] = (M[r] * pow(int(M[r, c]), q - 2, q)) % q
        for k in range(rows):
            if k != r and M[k, c]:
                M[k] = (M[k] - M[k, c] * M[r]) % q
        piv.append(c)
        r += 1
    return M[:r], piv


def rank(M, q):
    M = np.asarray(M)
    if M.size == 0:
        return 0
    return len(rref(M, q)[1])


def nullspace(M, q, ncols):
    """Basis rows of {v : M v = 0}."""
    M = np.asarray(M, dtype=np.int64)
    if M.size == 0:
        return np.eye(ncols, dtype=np.int64)
    R, piv = rref(M, q)
    free = [c for c in range(ncols) if c not in piv]
    out = np.zeros((len(free), ncols), dtype=np.int64)
    for a, f in enumerate(free):
        out[a, f] = 1
        for k, p in enumerate(piv):
            out[a, p] = (-R[k, f]) % q
    return out


def ann(B, q, ncols):
    """Rows e with e . b = 0 for every row b of B (equations of span B)."""
    B = np.asarray(B, dtype=np.int64).reshape(-1, ncols)
    if len(B) == 0:
        return np.eye(ncols, dtype=np.int64)
    return nullspace(B, q, ncols)


def inter(Bs, q, ncols):
    """Basis of the intersection of the spans of the B in Bs."""
    eqs = np.vstack([ann(B, q, ncols) for B in Bs])
    return nullspace(eqs % q, q, ncols)


def ssum(Bs, q, ncols):
    B = np.vstack([np.asarray(b, dtype=np.int64).reshape(-1, ncols) for b in Bs])
    return rref(B, q)[0] if len(B) else B


def contained(B1, B2, q, ncols):
    """span B1 <= span B2."""
    B1 = np.asarray(B1, dtype=np.int64).reshape(-1, ncols)
    if len(B1) == 0:
        return True
    return not ((ann(B2, q, ncols) @ B1.T) % q).any()


def same(B1, B2, q, ncols):
    return contained(B1, B2, q, ncols) and contained(B2, B1, q, ncols)


# ---------- graphs ----------

def adj(n, edges):
    A = np.zeros((n, n), dtype=np.int64)
    for a, b in edges:
        A[a, b] = A[b, a] = 1
    return A


def cycle(L):
    return adj(L, [(k, (k + 1) % L) for k in range(L)])


def path(L):
    return adj(L, [(k, k + 1) for k in range(L - 1)])


def complete(L):
    return adj(L, [(a, b) for a in range(L) for b in range(a + 1, L)])


def kbip(m, k, minus_matching=False):
    return adj(m + k, [(a, m + b) for a in range(m) for b in range(k)
                       if not (minus_matching and a == b)])


def star(m):
    return kbip(1, m)


def cube():
    return adj(8, [(a, a ^ b) for a in range(8) for b in (1, 2, 4) if a < a ^ b])


def torus(dims):
    import itertools
    pts = list(itertools.product(*[range(L) for L in dims]))
    idx = {p: k for k, p in enumerate(pts)}
    edges = []
    for p in pts:
        for a, L in enumerate(dims):
            r = list(p)
            r[a] = (r[a] + 1) % L
            edges.append((idx[p], idx[tuple(r)]))
    return adj(len(pts), edges)


# ---------- dynamics ----------

def chebyshev(A, q, tmax):
    n = len(A)
    U = [np.zeros((n, n), dtype=np.int64), np.eye(n, dtype=np.int64)]
    while len(U) <= tmax + 1:
        U.append((A @ U[-1] - U[-2]) % q)
    return U


def slice_mat(U, t, q):
    """C_t as an n x 2n matrix acting on (p, c)."""
    return np.hstack([(-U[t]) % q, U[t + 1] % q])


def period(A, q):
    n = len(A)
    I = np.eye(n, dtype=np.int64)
    M = np.block([[np.zeros((n, n), dtype=np.int64), I], [-I, A]]) % q
    X = M.copy()
    P = 1
    E = np.eye(2 * n, dtype=np.int64)
    while not np.array_equal(X, E):
        X = (X @ M) % q
        P += 1
    return P


def Dbasis(i, n):
    B = np.zeros((2, 2 * n), dtype=np.int64)
    B[0, i] = 1
    B[1, n + i] = 1
    return B


def img(U, t, i, q, n):
    """Im_i^(t) = C_t D_i, spanning rows in (Z/q)^n."""
    return (Dbasis(i, n) @ slice_mat(U, t, q).T) % q


def pinned(U, T, i, q, n):
    """N_i^T = {d : C_s d in Im_i^(s) for s in T}."""
    eqs = np.vstack([(ann(img(U, s, i, q, n), q, n) @ slice_mat(U, s, q)) % q for s in T])
    return nullspace(eqs % q, q, 2 * n)


def refine(Ks, q, n):
    """One round K_i -> K_i cap bigcap_{j != i} (D_i + K_j)."""
    out = []
    for i in range(n):
        parts = [Ks[i]] + [ssum([Dbasis(i, n), Ks[j]], q, 2 * n) for j in range(n) if j != i]
        out.append(inter(parts, q, 2 * n))
    return out


def common_image(Ks, U, t, q, n):
    """bigcap_i C_t K_i, spanning rows in (Z/q)^n."""
    Ct = slice_mat(U, t, q)
    return inter([(K @ Ct.T) % q for K in Ks], q, n)


def twin_pred(A, i):
    """K_i = D_i predicted: i isolated, or some j != i has N(i) not within {j} and
    N(i) - {j} != N(j) - {i}."""
    n = len(A)
    Ni = {k for k in range(n) if A[i, k]}
    if not Ni:
        return True
    return any(not Ni <= {j} and Ni - {j} != {k for k in range(n) if A[j, k]} - {i}
               for j in range(n) if j != i)
