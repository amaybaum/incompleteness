"""Exact linear algebra over GF(p), p prime, and the selected rule on the ring.

Coordinates of a pair configuration on Z/L: index 2*i is the previous value of site i,
index 2*i + 1 its current value. One step is (p, c) -> (c, c_{i-1} + c_{i+1} - p): the
second-order update of posit-ledger item (xiii) with the nearest-neighbour sum (kernel
`leap (waveF 1 L q 1)`).
"""

import itertools

import numpy as np


def rref(A, p):
    """Row-reduced echelon form of A mod p; returns (R, pivot columns)."""
    A = np.array(A, dtype=np.int64) % p
    rows, cols = A.shape
    piv = []
    r = 0
    for c in range(cols):
        if r == rows:
            break
        nz = np.nonzero(A[r:, c])[0]
        if nz.size == 0:
            continue
        k = r + nz[0]
        if k != r:
            A[[r, k]] = A[[k, r]]
        inv = pow(int(A[r, c]), p - 2, p)
        A[r] = (A[r] * inv) % p
        for k2 in range(rows):
            if k2 != r and A[k2, c]:
                A[k2] = (A[k2] - A[k2, c] * A[r]) % p
        piv.append(c)
        r += 1
    return A[:r], piv


def rank(A, p):
    A = np.asarray(A)
    if A.size == 0:
        return 0
    return len(rref(A, p)[1])


def nullspace(A, p):
    """Basis of {x : A x = 0} mod p, as the columns of the returned matrix."""
    A = np.asarray(A, dtype=np.int64)
    n = A.shape[1]
    if A.shape[0] == 0:
        return np.eye(n, dtype=np.int64)
    R, piv = rref(A, p)
    free = [c for c in range(n) if c not in piv]
    basis = []
    for f in free:
        v = np.zeros(n, dtype=np.int64)
        v[f] = 1
        for i, pc in enumerate(piv):
            v[pc] = (-R[i, f]) % p
        basis.append(v)
    if not basis:
        return np.zeros((n, 0), dtype=np.int64)
    return np.array(basis, dtype=np.int64).T


def in_span(cols_big, cols_small, p):
    """Is the column span of cols_small contained in that of cols_big?"""
    if cols_small.shape[1] == 0:
        return True
    if cols_big.shape[1] == 0:
        return rank(cols_small, p) == 0
    return rank(cols_big, p) == rank(np.hstack([cols_big, cols_small]), p)


def step_matrix(L, q):
    """The one-step map M of the selected rule on Z/L over Z/q."""
    M = np.zeros((2 * L, 2 * L), dtype=np.int64)
    for i in range(L):
        M[2 * i, 2 * i + 1] = 1
        M[2 * i + 1, 2 * ((i - 1) % L) + 1] += 1
        M[2 * i + 1, 2 * ((i + 1) % L) + 1] += 1
        M[2 * i + 1, 2 * i] = (M[2 * i + 1, 2 * i] - 1) % q
    return M % q


def shift_matrix(L, a):
    """Translation: (tau_a x)(i) = x(i + a), both slots."""
    T = np.zeros((2 * L, 2 * L), dtype=np.int64)
    for i in range(L):
        for s in range(2):
            T[2 * i + s, 2 * ((i + a) % L) + s] = 1
    return T


def matpow_list(M, q, n):
    """[M^0, ..., M^n] mod q."""
    out = [np.eye(M.shape[0], dtype=np.int64)]
    for _ in range(n):
        out.append((out[-1] @ M) % q)
    return out


def coords(sites):
    return [2 * i + s for i in sorted(sites) for s in range(2)]


def step_vec(x, L, q):
    """Direct evaluation of one step on a configuration (independent of step_matrix)."""
    y = [0] * (2 * L)
    for i in range(L):
        p_, c = x[2 * i], x[2 * i + 1]
        y[2 * i] = c
        y[2 * i + 1] = (x[2 * ((i - 1) % L) + 1] + x[2 * ((i + 1) % L) + 1] - p_) % q
    return y


def span_elements(B, p):
    """All elements of the column span of B (exhaustive; small B only)."""
    n = B.shape[0]
    k = B.shape[1]
    out = set()
    for coef in itertools.product(range(p), repeat=k):
        v = tuple(int(z) for z in (B @ np.array(coef, dtype=np.int64)) % p) if k else (0,) * n
        out.add(v)
    return out
