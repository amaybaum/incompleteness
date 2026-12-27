"""Exact rational linear algebra and the exact order test (CTRL-COH, plan §3.1).

All arithmetic is over Python integers and fractions.Fraction; no floating point.
"""
from fractions import Fraction as Fr
from math import gcd


def rref(rows):
    """Reduced row echelon form of a list of rows (Fractions). Returns (R, pivots)."""
    M = [[Fr(v) for v in r] for r in rows]
    if not M:
        return M, []
    nr, nc = len(M), len(M[0])
    piv = []
    r = 0
    for c in range(nc):
        p = None
        for i in range(r, nr):
            if M[i][c] != 0:
                p = i
                break
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        inv = 1 / M[r][c]
        M[r] = [v * inv for v in M[r]]
        for i in range(nr):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv.append(c)
        r += 1
        if r == nr:
            break
    return M, piv


def rank(rows):
    return len(rref(rows)[1])


def nullspace_int(rows):
    """Integer basis (list of integer column vectors) of the right null space."""
    R, piv = rref(rows)
    nc = len(rows[0])
    free = [c for c in range(nc) if c not in piv]
    basis = []
    for f in free:
        v = [Fr(0)] * nc
        v[f] = Fr(1)
        for i, pc in enumerate(piv):
            v[pc] = -R[i][f]
        den = 1
        for x in v:
            den = den * x.denominator // gcd(den, x.denominator)
        basis.append([int(x * den) for x in v])
    return basis


def solve(A, b):
    """Solve A x = b exactly for a consistent system with a unique solution."""
    n = len(A[0])
    aug = [list(map(Fr, r)) + [Fr(bi)] for r, bi in zip(A, b)]
    R, piv = rref(aug)
    if n in piv or len(piv) != n:
        raise ValueError("system not uniquely solvable")
    return [R[i][n] for i in range(n)]


def matmul(A, B):
    return [[sum(a * B[k][j] for k, a in enumerate(row)) for j in range(len(B[0]))] for row in A]


def identity(n):
    return [[Fr(int(i == j)) for j in range(n)] for i in range(n)]


def inverse(A):
    n = len(A)
    aug = [list(map(Fr, A[i])) + [Fr(int(i == j)) for j in range(n)] for i in range(n)]
    R, piv = rref(aug)
    if piv[:n] != list(range(n)):
        return None
    return [r[n:] for r in R]


# ---- polynomials (coefficient lists, lowest degree first) ----

def poly_mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def poly_divmod(a, b):
    a = list(a)
    q = [Fr(0)] * max(1, len(a) - len(b) + 1)
    while len(a) >= len(b) and any(a):
        if a[-1] == 0:
            a.pop()
            continue
        k = len(a) - len(b)
        f = Fr(a[-1]) / b[-1]
        q[k] = f
        for i, y in enumerate(b):
            a[i + k] -= f * y
        a.pop()
    while a and a[-1] == 0:
        a.pop()
    return q, a


def totient(n):
    r, m, p = n, n, 2
    while p * p <= m:
        if m % p == 0:
            while m % p == 0:
                m //= p
            r -= r // p
        p += 1
    if m > 1:
        r -= r // m
    return r


_CYC = {}


def cyclotomic(d):
    """Integer coefficients of the d-th cyclotomic polynomial."""
    if d in _CYC:
        return _CYC[d]
    p = [-1] + [0] * (d - 1) + [1]  # x^d - 1
    for e in range(1, d):
        if d % e == 0:
            p, rem = poly_divmod(p, cyclotomic(e))
            assert not rem
    p = [int(c) for c in p]
    while p and p[-1] == 0:
        p.pop()
    _CYC[d] = p
    return p


def charpoly(A):
    """Characteristic polynomial det(xI - A) by Faddeev-LeVerrier, exact."""
    n = len(A)
    A = [list(map(Fr, r)) for r in A]
    coeffs = [Fr(0)] * (n + 1)
    coeffs[n] = Fr(1)
    M = identity(n)
    c = Fr(1)
    for k in range(1, n + 1):
        AM = matmul(A, M)
        c = -sum(AM[i][i] for i in range(n)) / k
        coeffs[n - k] = c
        M = [[AM[i][j] + (c if i == j else 0) for j in range(n)] for i in range(n)]
    return coeffs


def poly_eval_matrix(p, A):
    n = len(A)
    R = [[Fr(0)] * n for _ in range(n)]
    for c in reversed(p):
        R = matmul(R, A)
        for i in range(n):
            R[i][i] += c
    return R


def finite_order(A):
    """Exact order test: A (rational, n x n) has finite order iff its characteristic polynomial is
    a product of cyclotomic factors Phi_d with phi(d) <= n and its minimal polynomial is squarefree,
    i.e. the product of the distinct Phi_d present annihilates A. Returns (finite, sorted ds)."""
    n = len(A)
    p = charpoly(A)
    ds = []
    for d in range(1, 10 * n * n + 10):
        if totient(d) > n:
            continue
        phi = cyclotomic(d)
        while True:
            q, r = poly_divmod(p, [Fr(c) for c in phi])
            if r:
                break
            p = q
            while p and p[-1] == 0:
                p.pop()
            if d not in ds:
                ds.append(d)
    p = [c for c in p]
    while p and p[-1] == 0:
        p.pop()
    if not (len(p) == 1 and p[0] == 1):
        return False, sorted(ds)
    prod = [1]
    for d in ds:
        prod = poly_mul(prod, cyclotomic(d))
    Z = poly_eval_matrix([Fr(c) for c in prod], A)
    return all(v == 0 for r in Z for v in r), sorted(ds)
