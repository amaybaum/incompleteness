"""Linear algebra over Z/q (q prime) on small dense matrices, plus the native ring update.

Subspaces of (Z/q)^m are stored as tuples of rows in reduced row echelon form.
"""
from itertools import product


def rref(rows, q, m):
    """Reduced row echelon basis of the span of `rows` in (Z/q)^m."""
    A = [list(r) for r in rows if any(x % q for x in r)]
    A = [[x % q for x in r] for r in A]
    out, col = [], 0
    for col in range(m):
        piv = next((i for i, r in enumerate(A) if r[col]), None)
        if piv is None:
            continue
        r = A.pop(piv)
        inv = pow(r[col], q - 2, q)
        r = [(x * inv) % q for x in r]
        A = [[(x - s[col] * y) % q for x, y in zip(s, r)] for s in A]
        out = [[(x - s[col] * y) % q for x, y in zip(s, r)] for s in out]
        out.append(r)
        A = [s for s in A if any(s)]
    out.sort(key=lambda r: next(i for i, x in enumerate(r) if x))
    return tuple(tuple(r) for r in out)


def span_sum(U, V, q, m):
    return rref(list(U) + list(V), q, m)


def contains(U, v, q, m):
    return len(rref(list(U) + [v], q, m)) == len(U)


def subset(U, V, q, m):
    return all(contains(V, u, q, m) for u in U)


def nullspace(rows, q, n):
    """Basis of {x in (Z/q)^n : r . x = 0 for every row r}."""
    R = rref(rows, q, n)
    pivots = [next(i for i, x in enumerate(r) if x) for r in R]
    free = [j for j in range(n) if j not in pivots]
    basis = []
    for f in free:
        x = [0] * n
        x[f] = 1
        for r, p in zip(R, pivots):
            x[p] = (-r[f]) % q
        basis.append(x)
    return basis


def intersect(U, V, q, m):
    """U ∩ V via the kernel of [U; -V]^T."""
    if not U or not V:
        return ()
    k = len(U)
    cols = [[U[i][j] for i in range(k)] + [(-V[i][j]) % q for i in range(len(V))]
            for j in range(m)]
    ker = nullspace(cols, q, k + len(V))
    vecs = []
    for z in ker:
        v = [sum(z[i] * U[i][j] for i in range(k)) % q for j in range(m)]
        vecs.append(v)
    return rref(vecs, q, m)


def matmul(A, B, q):
    n, k, m = len(A), len(B), len(B[0])
    return [[sum(A[i][l] * B[l][j] for l in range(k)) % q for j in range(m)] for i in range(n)]


def ring_T(L, q):
    """One step of the item (xiii) update with additive F = sum of the two ring neighbours.

    Coordinates: 2i is the previous value p_i, 2i+1 the current value c_i;
    (p, c) -> (c, F(c) - p).
    """
    n = 2 * L
    M = [[0] * n for _ in range(n)]
    for i in range(L):
        M[2 * i][2 * i + 1] = 1
        M[2 * i + 1][2 * i] = q - 1
        M[2 * i + 1][2 * ((i - 1) % L) + 1] += 1
        M[2 * i + 1][2 * ((i + 1) % L) + 1] += 1
    return [[x % q for x in r] for r in M]


def ring_step(state, L, q):
    """Direct simulation of one step on a list of (p, c) pairs (independent of ring_T)."""
    return [(c, (state[(i - 1) % L][1] + state[(i + 1) % L][1] - p) % q)
            for i, (p, c) in enumerate(state)]


def powers(L, q, tmax):
    T = ring_T(L, q)
    n = 2 * L
    P = [[int(i == j) for j in range(n)] for i in range(n)]
    out = [P]
    for _ in range(tmax):
        P = matmul(T, P, q)
        out.append(P)
    return out


def imprint_space(Tp, R, A, times, q):
    """Image of the arm-to-record block: arm region A's initial pairs -> R's pairs at `times`.

    Record coordinates are ordered by (time, site in R, slot)."""
    rows_out = [2 * r + s for r in R for s in (0, 1)]
    cols_in = [2 * a + s for a in A for s in (0, 1)]
    m = len(rows_out) * len(times)
    gens = []
    for col in cols_in:
        v = []
        for t in times:
            v.extend(Tp[t][r][col] for r in rows_out)
        gens.append(v)
    return rref(gens, q, m), m
