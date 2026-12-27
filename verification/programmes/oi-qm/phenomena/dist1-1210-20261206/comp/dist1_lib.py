"""Shared pieces for DIST-1: native reach of a holder region, Neyman-Pearson regions."""
import os
import sys
from fractions import Fraction as Fr

import numpy as np

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "..", "copy1-1210-20261206", "comp"))
import gfq  # noqa: E402


def inter_basis(V, F, q):
    """Row-reduced basis of rowspace(V) intersected with rowspace(F)."""
    if V.shape[0] == 0 or F.shape[0] == 0:
        return np.zeros((0, F.shape[1]), dtype=np.int64)
    M = np.vstack([V, F]).T
    N = gfq.nullspace(M, q)
    if N.shape[0] == 0:
        return np.zeros((0, F.shape[1]), dtype=np.int64)
    W = gfq.matmul(N[:, :V.shape[0]], V, q)
    R, _ = gfq.rref(W, q)
    return R


def reach(n, Tt, P, J, F, q):
    """Functionals in rowspace(F) determined by part P at the time of Tt, given fixed J."""
    W = gfq.matmul(gfq.part_rows(n, P), Tt, q) if P else np.zeros((0, 2 * n), dtype=np.int64)
    V = np.vstack([W, J]) if np.asarray(J).size else W
    return inter_basis(V, F, q)


def lower_env(pts):
    pts = sorted(set(pts))
    hull = []
    for P in pts:
        while len(hull) >= 2:
            (x1, y1), (x2, y2) = hull[-2], hull[-1]
            if (x2 - x1) * (P[1] - y1) - (y2 - y1) * (P[0] - x1) <= 0:
                hull.pop()
            else:
                break
        hull.append(P)
    return hull


def np_points(mu, nu):
    """Vertices of the Neyman-Pearson curve: alpha = P_mu(decide nu), beta = P_nu(decide mu)."""
    keys = set(mu) | set(nu)

    def key(k):
        m = mu.get(k, 0)
        n_ = nu.get(k, 0)
        return (1, Fr(0)) if m == 0 else (0, Fr(n_) / m)
    order = sorted(keys, key=key, reverse=True)
    a, b = Fr(0), Fr(1)
    pts = [(a, b)]
    for k in order:
        a += mu.get(k, 0)
        b -= nu.get(k, 0)
        pts.append((a, b))
    return pts


def pareto(env):
    """The decreasing part of a lower envelope: from the lowest point on the smallest alpha
    to the first point with the smallest beta."""
    amin = min(v[0] for v in env)
    bmin = min(v[1] for v in env)
    start = min(i for i, v in enumerate(env) if v[0] == amin and v[1] == min(w[1] for w in env if w[0] == amin))
    stop = min(i for i, v in enumerate(env) if v[1] == bmin)
    return env[start:stop + 1]


def cut_of(env):
    """(single_cut, a, b): a single cut has no vertex with alpha > 0 and beta > 0."""
    env = pareto(env)
    interior = [v for v in env if v[0] > 0 and v[1] > 0]
    b = max(v[1] for v in env if v[0] == 0)
    a = min(v[0] for v in env if v[1] == 0)
    return (not interior), a, b
