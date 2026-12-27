"""Shared exact helpers for OI-POSTQM-1060 stage 1 (no output on import).

A law is a dict mapping a readout pair (yA, yB) to a nonnegative integer weight; a box is a law
together with the four setting pairs' readout maps. CHSH values are computed as integers S * N,
N the total weight, and printed as fractions.
"""
import itertools

import numpy as np

FAIL = []


def check(name, ok):
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        FAIL.append(name)
    return ok


_SIGNS = {}


def signs(m):
    """All +-1 vectors of length m, as rows of an int64 matrix."""
    if m not in _SIGNS:
        _SIGNS[m] = np.array(list(itertools.product((1, -1), repeat=m)), dtype=np.int64)
    return _SIGNS[m]


def chsh_box(rows, maxm=12):
    """rows[(a, b)]: list of (weight, yA, yB). Returns the maximum over outcome functions into
    {+1, -1} that may depend on the local setting of |E00 + E01 + E10 - E11| * N, as an integer,
    or None if both wings' alphabets exceed maxm values. One wing's function pairs are
    enumerated; the other wing's functions are optimised in closed form."""
    VA = sorted({r[1] for ab in rows for r in rows[ab]}, key=repr)
    VB = sorted({r[2] for ab in rows for r in rows[ab]}, key=repr)
    ia = {y: i for i, y in enumerate(VA)}
    ib = {y: i for i, y in enumerate(VB)}
    C = {}
    for ab, L in rows.items():
        M = np.zeros((len(VA), len(VB)), dtype=np.int64)
        for w, ya, yb in L:
            M[ia[ya], ib[yb]] += w
        C[ab] = M
    if len(VB) > len(VA):  # enumerate the smaller wing: CHSH is symmetric under exchanging wings
        C = {(a, b): C[(b, a)].T for a in (0, 1) for b in (0, 1)}
        VA, VB = VB, VA
    if len(VB) > maxm:
        return None
    SB = signs(len(VB))
    T = {ab: C[ab] @ SB.T for ab in C}
    n = SB.shape[0]
    X0 = np.zeros((n, n), dtype=np.int64)
    X1 = np.zeros((n, n), dtype=np.int64)
    for i in range(len(VA)):  # row by row, to bound memory
        X0 += np.abs(T[(0, 0)][i][:, None] + T[(0, 1)][i][None, :])
        X1 += np.abs(T[(1, 0)][i][:, None] - T[(1, 1)][i][None, :])
    return int((X0 + X1).max())


def signalling(rows):
    """Total-variation change (times N, doubled) of each wing's complete readout marginal with the
    remote setting; returns the maximum over the four comparisons as an integer 2 * N * TV."""
    def marg(L, idx):
        d = {}
        for r in L:
            d[r[idx]] = d.get(r[idx], 0) + r[0]
        return d

    def tv2(d0, d1):
        return sum(abs(d0.get(k, 0) - d1.get(k, 0)) for k in set(d0) | set(d1))
    out = [tv2(marg(rows[(a, 0)], 1), marg(rows[(a, 1)], 1)) for a in (0, 1)]
    out += [tv2(marg(rows[(0, b)], 2), marg(rows[(1, b)], 2)) for b in (0, 1)]
    return max(out)
