"""Exact linear algebra over Z/q (q prime) and the additive wave update.

State x = (p_0..p_{n-1}, c_0..c_{n-1}); one step T(p, c) = (c, A c - p).
A functional is a row vector phi with phi(x) = phi . x; its pull-back by
t steps is phi T^t.  The bracket of functionals is
{phi, psi} = phi Omega^{-1} psi^T with Omega = [[0, I], [-I, 0]], which is
site-local; T preserves it exactly when T^T Omega T = Omega.
"""
import itertools
import numpy as np


def red(M, q):
    return np.mod(np.asarray(M, dtype=np.int64), q)


def rref(M, q):
    """Row-reduced echelon form over Z/q; returns (R, pivots)."""
    R = red(M, q).copy()
    if R.ndim == 1:
        R = R.reshape(1, -1)
    rows, cols = R.shape
    piv = []
    r = 0
    for c in range(cols):
        if r >= rows:
            break
        nz = np.nonzero(R[r:, c])[0]
        if nz.size == 0:
            continue
        k = r + nz[0]
        if k != r:
            R[[r, k]] = R[[k, r]]
        inv = pow(int(R[r, c]), q - 2, q)
        R[r] = (R[r] * inv) % q
        others = np.nonzero(R[:, c])[0]
        for o in others:
            if o != r:
                R[o] = (R[o] - R[o, c] * R[r]) % q
        piv.append(c)
        r += 1
    return R[:r], piv


def rank(M, q):
    M = np.asarray(M)
    if M.size == 0:
        return 0
    return len(rref(M, q)[1])


def in_span(v, M, q):
    """v in the row space of M (M may have zero rows)."""
    v = red(v, q).reshape(1, -1)
    if not v.any():
        return True
    M = np.asarray(M)
    if M.size == 0:
        return False
    return rank(np.vstack([M, v]), q) == rank(M, q)


def nullspace(M, q):
    """Basis (rows) of {x : M x = 0}."""
    M = red(M, q)
    n = M.shape[1]
    R, piv = rref(M, q) if M.shape[0] else (np.zeros((0, n), dtype=np.int64), [])
    free = [c for c in range(n) if c not in piv]
    B = []
    for f in free:
        x = np.zeros(n, dtype=np.int64)
        x[f] = 1
        for i, pc in enumerate(piv):
            x[pc] = (-R[i, f]) % q
        B.append(x)
    return np.array(B, dtype=np.int64).reshape(len(B), n)


def solve_affine(M, b, q):
    """One solution x of M x = b, or None."""
    M = red(M, q)
    b = red(b, q).reshape(-1, 1)
    aug = np.hstack([M, b])
    R, piv = rref(aug, q)
    n = M.shape[1]
    if n in piv:
        return None
    x = np.zeros(n, dtype=np.int64)
    for i, pc in enumerate(piv):
        x[pc] = R[i, n]
    return x


def matmul(A, B, q):
    return np.mod(np.asarray(A, dtype=np.int64) @ np.asarray(B, dtype=np.int64), q)


def matpow(M, t, q):
    n = M.shape[0]
    R = np.eye(n, dtype=np.int64)
    P = red(M, q)
    while t:
        if t & 1:
            R = matmul(R, P, q)
        P = matmul(P, P, q)
        t >>= 1
    return R


def ring_adj(L):
    A = np.zeros((L, L), dtype=np.int64)
    for i in range(L):
        A[i, (i + 1) % L] += 1
        A[i, (i - 1) % L] += 1
    return A


def torus_adj(L, d):
    sites = list(itertools.product(range(L), repeat=d))
    idx = {s: k for k, s in enumerate(sites)}
    n = len(sites)
    A = np.zeros((n, n), dtype=np.int64)
    for s in sites:
        for ax in range(d):
            for sg in (1, -1):
                t = list(s)
                t[ax] = (t[ax] + sg) % L
                A[idx[s], idx[tuple(t)]] += 1
    return A, sites


def step_matrix(A, q, B=None):
    """T(p, c) = (c, A c - B p); B = identity gives the selected rule."""
    n = A.shape[0]
    I = np.eye(n, dtype=np.int64)
    if B is None:
        B = I
    T = np.zeros((2 * n, 2 * n), dtype=np.int64)
    T[:n, n:] = I
    T[n:, :n] = -np.asarray(B)
    T[n:, n:] = A
    return red(T, q)


def omega(n):
    I = np.eye(n, dtype=np.int64)
    O = np.zeros((2 * n, 2 * n), dtype=np.int64)
    O[:n, n:] = I
    O[n:, :n] = -I
    return O


def omega_inv(n):
    return -omega(n)


def bracket(phi, psi, n, q):
    return int(np.mod(np.asarray(phi) @ omega_inv(n) @ np.asarray(psi), q))


def order(T, q, bound):
    """Least t >= 1 with T^t = I, searched up to bound (None if not found)."""
    I = np.eye(T.shape[0], dtype=np.int64)
    P = red(T, q)
    for t in range(1, bound + 1):
        if np.array_equal(P, I):
            return t
        P = matmul(P, T, q)
    return None


def coord(n, site, slot):
    """Coordinate functional: slot 0 = p (previous), slot 1 = c (current)."""
    e = np.zeros(2 * n, dtype=np.int64)
    e[site + slot * n] = 1
    return e


def site_vec(n, site, a, b):
    """Functional a p_site + b c_site."""
    e = np.zeros(2 * n, dtype=np.int64)
    e[site] = a
    e[site + n] = b
    return e


def part_rows(n, P):
    return np.array([coord(n, s, sl) for s in sorted(P) for sl in (0, 1)],
                    dtype=np.int64).reshape(2 * len(P), 2 * n)


def lines(q):
    """The q + 1 lines of F_q^2 as (a, b): c, and p + lam c."""
    return [(0, 1)] + [(1, lam) for lam in range(q)]


def line_name(ab):
    a, b = ab
    if a == 0:
        return "c"
    return "p" if b == 0 else "p+%dc" % b


def determined(f, Tt, P, J, n, q):
    """f is determined by part P at the time whose t-step map is Tt,
    on a coset law with fixed functionals spanned by the rows of J."""
    W = matmul(part_rows(n, P), Tt, q) if P else np.zeros((0, 2 * n), dtype=np.int64)
    M = np.vstack([W, J]) if np.asarray(J).size else W
    return in_span(f, M, q)
