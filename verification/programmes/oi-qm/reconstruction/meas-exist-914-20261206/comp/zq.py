"""Exact arithmetic helpers for MEAS-EXIST: linear algebra over Z/p (p prime), the selected
wave rule on the ring, and the binary state-dependent ring of SM section 3.1.

Pure Python integers only; no floating point anywhere.

Coordinates of a pair configuration on Z/L: index 2*i is the previous value of site i and
index 2*i + 1 its current value. One step of the second-order update of posit-ledger item (xiii)
is (p, c) -> (c, F(c)_i - p).
"""

import itertools


# ------------------------------------------------------------------ linear algebra over Z/p

def rref(A, p):
    """Row-reduced echelon form of a list of rows mod p; returns (rows, pivot columns)."""
    A = [[a % p for a in row] for row in A]
    if not A:
        return [], []
    ncols = len(A[0])
    piv, r = [], 0
    for c in range(ncols):
        k = next((i for i in range(r, len(A)) if A[i][c]), None)
        if k is None:
            continue
        A[r], A[k] = A[k], A[r]
        inv = pow(A[r][c], p - 2, p)
        A[r] = [(a * inv) % p for a in A[r]]
        for i in range(len(A)):
            if i != r and A[i][c]:
                m = A[i][c]
                A[i] = [(a - m * b) % p for a, b in zip(A[i], A[r])]
        piv.append(c)
        r += 1
        if r == len(A):
            break
    return A[:r], piv


def rank(rows, p):
    return len(rref(rows, p)[1]) if rows else 0


def nullspace(A, p, ncols=None):
    """Basis of {x : A x = 0} (A given by rows); each basis vector a list."""
    n = ncols if ncols is not None else (len(A[0]) if A else 0)
    if not A:
        return [[1 if j == i else 0 for j in range(n)] for i in range(n)]
    R, piv = rref(A, p)
    free = [c for c in range(n) if c not in piv]
    out = []
    for fcol in free:
        v = [0] * n
        v[fcol] = 1
        for i, pc in enumerate(piv):
            v[pc] = (-R[i][fcol]) % p
        out.append(v)
    return out


def solve(A, b, p):
    """One solution x of A x = b (A by rows), or None."""
    if not A:
        return None
    n = len(A[0])
    aug = [row + [bi] for row, bi in zip(A, b)]
    R, piv = rref(aug, p)
    if n in piv:
        return None
    x = [0] * n
    for i, pc in enumerate(piv):
        x[pc] = R[i][n]
    return x


def matmul(A, B, p):
    Bt = list(zip(*B))
    return [[sum(a * b for a, b in zip(row, col)) % p for col in Bt] for row in A]


def matvec(A, x, p):
    return [sum(a * b for a, b in zip(row, x)) % p for row in A]


def identity(n):
    return [[1 if i == j else 0 for j in range(n)] for i in range(n)]


# ------------------------------------------------------------------ the selected wave rule

def wave_step_matrix(L, q):
    """One step of the selected rule (nearest-neighbour sum, alpha = 1) on Z/L over Z/q,
    kernel `leap (waveF 1 L q 1)`."""
    M = [[0] * (2 * L) for _ in range(2 * L)]
    for i in range(L):
        M[2 * i][2 * i + 1] = 1
        M[2 * i + 1][2 * ((i - 1) % L) + 1] += 1
        M[2 * i + 1][2 * ((i + 1) % L) + 1] += 1
        M[2 * i + 1][2 * i] = (M[2 * i + 1][2 * i] - 1) % q
    return [[a % q for a in row] for row in M]


def wave_step_vec(x, L, q):
    """Direct evaluation of one step (independent of the matrix)."""
    y = [0] * (2 * L)
    for i in range(L):
        y[2 * i] = x[2 * i + 1]
        y[2 * i + 1] = (x[2 * ((i - 1) % L) + 1] + x[2 * ((i + 1) % L) + 1] - x[2 * i]) % q
    return y


def powers(M, p, n):
    out = [identity(len(M))]
    for _ in range(n):
        out.append(matmul(out[-1], M, p))
    return out


def shift_matrix(L, a):
    """(tau_a x)(i) = x(i + a), both slots."""
    T = [[0] * (2 * L) for _ in range(2 * L)]
    for i in range(L):
        for s in range(2):
            T[2 * i + s][2 * ((i + a) % L) + s] = 1
    return T


def coords(sites):
    return [2 * i + s for i in sorted(sites) for s in range(2)]


def unit(n, k):
    return [1 if j == k else 0 for j in range(n)]


def span_elements(B, p, n):
    """All elements of the span of the vectors in B (each of length n)."""
    out = []
    for coef in itertools.product(range(p), repeat=len(B)):
        v = [0] * n
        for c, b in zip(coef, B):
            if c:
                for j in range(n):
                    if b[j]:
                        v[j] = (v[j] + c * b[j]) % p
        out.append(tuple(v))
    return out


# ------------------------------------------------------------------ the binary ring of SM 3.1

def bin_f(X, L):
    """f_i(u) = u_(i-1) XOR (u_(i+1) OR u_(i+2))."""
    return [X[(i - 1) % L] ^ (X[(i + 1) % L] | X[(i + 2) % L]) for i in range(L)]


def bin_step(x, L):
    """F(u, v) = (f(u) XOR v, u) on a pair configuration (index 2i previous, 2i+1 current)."""
    X = [x[2 * i + 1] for i in range(L)]
    Y = [x[2 * i] for i in range(L)]
    fX = bin_f(X, L)
    y = [0] * (2 * L)
    for i in range(L):
        y[2 * i] = X[i]
        y[2 * i + 1] = fX[i] ^ Y[i]
    return tuple(y)


def bin_step_inv(x, L):
    """F^-1(a, b) = (b, a XOR f(b))."""
    A = [x[2 * i + 1] for i in range(L)]
    B = [x[2 * i] for i in range(L)]
    fB = bin_f(B, L)
    y = [0] * (2 * L)
    for i in range(L):
        y[2 * i + 1] = B[i]
        y[2 * i] = A[i] ^ fB[i]
    return tuple(y)
