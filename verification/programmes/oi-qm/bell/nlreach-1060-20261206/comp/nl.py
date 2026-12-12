"""Shared exact helpers for NLREACH-1060 (no output on import).

All arithmetic is integer. A law is the uniform law on a set of initial states (a boolean mask);
counts are integers, and a CHSH value over a support of size N is the exact fraction of the integer
max |sum_ab sgn_ab C_ab| over outcome functions and N.

The update is the second-order form of ledger item (xiii) on a graph,
    (p_i, c_i) -> (c_i, F_i(c restricted to the neighbours of i) - p_i),
with F_i a table of the neighbours' current values (no read of the site's own value, A5).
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


def site_signs(q):
    """O-site outcome functions on a complete pair index y = p*q + c: +-1 functions of c alone."""
    rows = []
    for s in itertools.product((1, -1), repeat=q):
        rows.append([s[y % q] for y in range(q * q)])
    return np.array(rows, dtype=np.int64)


# ---------- Z_2 neighbour-reading rules on the ring ----------

def z2_rule_table(r):
    """Rule number r in 0..15: F(l, r') = bit (2*l + r') of r."""
    return np.array([[(r >> (2 * l + rr)) & 1 for rr in (0, 1)] for l in (0, 1)], dtype=np.int64)


Z2_NAMES = {0: "0", 15: "1", 12: "l", 3: "not l", 10: "r", 5: "not r", 6: "l xor r", 9: "l xnor r",
            8: "l and r", 7: "l nand r", 14: "l or r", 1: "l nor r", 4: "l and not r", 2: "not l and r",
            13: "l or not r", 11: "not l or r"}
Z2_AFFINE = {0, 15, 12, 3, 10, 5, 6, 9}
Z2_SYMMETRIC_NONAFFINE = {8, 7, 14, 1}


def sum_table(q):
    return np.array([[(l + r) % q for r in range(q)] for l in range(q)], dtype=np.int64)


class Graph:
    """Sites 0..n-1 with neighbour lists nb[i] (ordered); site values in Z_q; F[i] is an integer
    array indexed by the tuple of neighbour current values. A state is a vector of length 2n:
    entries 2i (prev) and 2i+1 (cur)."""

    def __init__(self, nb, q, F, states=None):
        self.nb, self.q, self.F = nb, q, F
        self.L = len(nb)
        self.n = 2 * self.L
        self.states = (np.array(list(itertools.product(range(q), repeat=self.n)), dtype=np.int64)
                       if states is None else states)

    def step(self, X):
        q = self.q
        Y = np.empty_like(X)
        for i in range(self.L):
            Y[..., 2 * i] = X[..., 2 * i + 1]
            args = tuple(X[..., 2 * j + 1] for j in self.nb[i])
            Y[..., 2 * i + 1] = (self.F[i][args] - X[..., 2 * i]) % q
        return Y

    def evolve(self, X, k):
        for _ in range(k):
            X = self.step(X)
        return X

    def index(self, X):
        idx = np.zeros(X.shape[:-1], dtype=np.int64)
        for j in range(self.n):
            idx = idx * self.q + X[..., j]
        return idx

    def pair_index(self, X, site):
        return X[..., 2 * site] * self.q + X[..., 2 * site + 1]

    def region_index(self, X, sites):
        idx = np.zeros(X.shape[:-1], dtype=np.int64)
        for s in sites:
            idx = idx * (self.q * self.q) + self.pair_index(X, s)
        return idx

    def site_vec(self, site, pair):
        v = np.zeros(self.n, dtype=np.int64)
        v[2 * site], v[2 * site + 1] = pair
        return v

    def zero_mask(self, sites):
        S = self.states
        m = np.ones(len(S), dtype=bool)
        for s in sites:
            m &= (S[:, 2 * s] == 0) & (S[:, 2 * s + 1] == 0)
        return m


def ring(L, q, table):
    """Translation-invariant ring: F_i(c_{i-1}, c_{i+1}) = table[c_{i-1}, c_{i+1}]."""
    return Graph([((i - 1) % L, (i + 1) % L) for i in range(L)], q, [table] * L)


class Wings:
    """Single-site wings A (site iA) and B (site iB). Settings at time t are kicks added to the
    wing pairs; the readouts are the complete pairs k steps later, computed by iterating the
    update. RO[(kA, kB)] is the readout index yA*m + yB over the initial states."""

    def __init__(self, g, iA, iB, t, k):
        self.g, self.iA, self.iB, self.t, self.k = g, iA, iB, t, k
        q = g.q
        self.m = q * q
        self.pairs = [(u, v) for u in range(q) for v in range(q)]
        St = g.evolve(g.states, t)
        self.RO = {}
        for kA in self.pairs:
            for kB in self.pairs:
                X = (St + g.site_vec(iA, kA) + g.site_vec(iB, kB)) % q
                Y = g.evolve(X, k)
                self.RO[(kA, kB)] = g.pair_index(Y, iA) * self.m + g.pair_index(Y, iB)


def tables(w, mask, comp, ncomp, cells=()):
    """Count tensors over the masked initial states, for every kick combination (kA, kB):
    T[u, ka, kb, yA, yB] by component u. For each refinement cell array c (with nc values) also
    returns ref[u, k1, l1]: True iff every nonempty cell {component u} and {c = v} of the law is
    no-signalling in the complete readout states for the kick pair (k1, l1) (see ns_flags); only
    occupied cells are formed."""
    m = w.m
    P = len(w.pairs)
    T = np.zeros((ncomp, P, P, m, m), dtype=np.int64)
    cm = comp[mask]
    keys = []
    for c, nc in cells:
        uniq, inv = np.unique(cm * nc + c[mask], return_inverse=True)
        keys.append((uniq // nc, inv, np.zeros((len(uniq), P, P, m, m), dtype=np.int64)))
    for ia, kA in enumerate(w.pairs):
        for ib, kB in enumerate(w.pairs):
            y = w.RO[(kA, kB)][mask]
            T[:, ia, ib] = np.bincount(cm * m * m + y, minlength=ncomp * m * m).reshape(ncomp, m, m)
            for uo, inv, R in keys:
                R[:, ia, ib] = np.bincount(inv * m * m + y, minlength=len(uo) * m * m).reshape(len(uo), m, m)
    refs = []
    for uo, inv, R in keys:
        bad = (~ns_flags(R)).reshape(len(uo), P * P).astype(np.int64)
        badu = np.zeros((ncomp, P * P), dtype=np.int64)
        np.add.at(badu, uo, bad)
        refs.append((badu == 0).reshape(ncomp, P, P))
    return T, refs


def ns_flags(X):
    """X[..., ka, kb, yA, yB]: count tensor over all kick combinations (kick index 0 is the zero
    kick). Returns F[..., k1, l1] for the setting kicks kappa_0 = lambda_0 = 0, kappa_1 = k1,
    lambda_1 = l1: True iff wing A's complete-readout marginal does not depend on b and wing B's
    does not depend on a."""
    mA = X.sum(-1)  # [..., ka, kb, yA]
    mB = X.sum(-2)  # [..., ka, kb, yB]
    EA = (mA[..., :, :1, :] == mA).all(-1)  # A's marginal at (ka, kb) equals that at (ka, 0)
    EB = (mB[..., :1, :, :] == mB).all(-1)  # B's marginal at (ka, kb) equals that at (0, kb)
    return EA[..., :1, :] & EA & EB[..., :, :1] & EB


def chsh_matrices(X):
    """X[..., ka, kb, yA, yB] -> M[..., k1, l1, yA, yB] = C00 + C01 + C10 - C11 with kappa_0 =
    lambda_0 = 0."""
    return X[..., :1, :1, :, :] + X[..., :1, :, :, :] + X[..., :, :1, :, :] - X


def chsh_value(M, SA, SB):
    """M[..., yA, yB] integer CHSH matrices; SA, SB sign matrices (outcome functions as rows).
    Returns the integer max |sA^T M sB| over outcome functions, for each leading index."""
    lead = M.shape[:-2]
    flat = M.reshape((-1,) + M.shape[-2:])
    out = np.empty(len(flat), dtype=np.int64)
    step = max(1, (1 << 22) // (len(SA) * len(SB)))
    for i in range(0, len(flat), step):
        v = np.abs(SA @ flat[i:i + step] @ SB.T)
        out[i:i + step] = v.reshape(len(v), -1).max(-1)
    return out.reshape(lead)


def herald_sum(T, Hs):
    """T[u, ...]; Hs a list of lists of components. Returns X[h, ...] = sum over u in Hs[h]."""
    ind = np.zeros((len(Hs), T.shape[0]), dtype=np.int64)
    for h, vals in enumerate(Hs):
        ind[h, vals] = 1
    return np.tensordot(ind, T, axes=(1, 0)), ind.astype(bool)
