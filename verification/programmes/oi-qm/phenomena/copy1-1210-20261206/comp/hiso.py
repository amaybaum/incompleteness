"""Broadcast criteria for a line of the system site under the readiness classes.

All statements are exact over Z/q.  Notation as in gfq.  For a part P and
the t-step map, a functional f is determined iff f lies in the row space of
(coordinates of P) T^t plus the fixed functionals J.  Equivalently, in the
time-t frame, iff some j in J has (j - f) T^{-t} supported in P.
"""
import itertools
import numpy as np
import gfq


def offR_embedding(n, R):
    off = [s for s in range(n) if s not in R]
    E = np.array([gfq.coord(n, s, sl) for s in off for sl in (0, 1)],
                 dtype=np.int64).reshape(2 * len(off), 2 * n)
    return off, E


def affine_offR(f, Tinv, P, n, R, q):
    """{u : (u E - f) T^{-t} vanishes off P} as (u0, N) or None."""
    off, E = offR_embedding(n, R)
    cols = [s + sl * n for s in range(n) if s not in P for sl in (0, 1)]
    if not cols:
        u0 = np.zeros(E.shape[0], dtype=np.int64)
        return u0, np.eye(E.shape[0], dtype=np.int64)
    M = gfq.matmul(E, Tinv, q)[:, cols]          # u M = f Tinv[:, cols]
    rhs = gfq.matmul(f, Tinv, q)[cols]
    u0 = gfq.solve_affine(M.T, rhs, q)
    if u0 is None:
        return None
    N = gfq.nullspace(M.T, q)
    return u0, N


def loc_pair(f, Tinv, P1, P2, n, R, q, cap=6):
    """Search u in B1, u' in B2 with per-site parallel components.

    Exact and complete when the enumerated space has dimension <= cap;
    returns ('yes', u, u'), ('no', None, None) or ('skipped', dim, None).
    """
    A1 = affine_offR(f, Tinv, P1, n, R, q)
    A2 = affine_offR(f, Tinv, P2, n, R, q)
    if A1 is None or A2 is None:
        return ('no', None, None)
    if A1[1].shape[0] > A2[1].shape[0]:
        A1, A2 = A2, A1
        swapped = True
    else:
        swapped = False
    u0, N1 = A1
    v0, N2 = A2
    k1 = N1.shape[0]
    if k1 > cap:
        return ('skipped', k1, None)
    m = len(u0) // 2
    for coef in itertools.product(range(q), repeat=k1):
        u = (u0 + (np.array(coef, dtype=np.int64) @ N1 if k1 else 0)) % q
        # per site i: u_p v_c - u_c v_p = 0, linear in v = v0 + beta N2
        rows = []
        rhs = []
        for i in range(m):
            up, uc = u[2 * i], u[2 * i + 1]
            w = np.zeros(len(u0), dtype=np.int64)
            w[2 * i + 1] = up
            w[2 * i] = -uc
            rows.append(gfq.matmul(N2, w, q) if N2.shape[0] else np.zeros(0, dtype=np.int64))
            rhs.append((-(w @ v0)) % q)
        if N2.shape[0]:
            beta = gfq.solve_affine(np.array(rows), np.array(rhs), q)
            if beta is None:
                continue
            v = (v0 + beta @ N2) % q
        else:
            if any(r % q for r in rhs):
                continue
            v = v0
        return ('yes', v, u) if swapped else ('yes', u, v)
    return ('no', None, None)


def lines_from_pair(u, v, q):
    """Per off-R site, the fixed line spanned by u_i or v_i (None if both 0)."""
    out = []
    for i in range(len(u) // 2):
        a = (int(u[2 * i]), int(u[2 * i + 1]))
        b = (int(v[2 * i]), int(v[2 * i + 1]))
        w = a if any(a) else b
        out.append(None if not any(w) else normalize(w, q))
    return out


def normalize(w, q):
    a, b = w
    if a % q == 0:
        return (0, 1)
    inv = pow(a, q - 2, q)
    return (1, (b * inv) % q)
