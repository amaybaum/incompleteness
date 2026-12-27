"""A5-FEAS (#1049), stage S4, step C2: RC (real conserved quantity), as fixed in CHECKPOINT-S4-C1 and corrected by
CHECKPOINT-S4-C2-METHOD (committed at f2e02ff9).

Rules, in this order (the control first): linear alpha = 3^-1 mod q (control), R_q, X-NL, S1. Identical cells, seed,
prime and ansatz for every rule. d = 3, six nearest neighbours, torus L = 5 for the absence equations.
Cells: (n=2, 1x1x1), (n=2, 2x1x1), (n=3, 1x1x1), (n=3, 2x1x1), (n=4, 1x1x1).
Absence: rank mod p = 2^31 - 1 of the conservation equations sum_i [rho(window after) - rho(window before)] = 0 from
L = 5 torus states drawn with numpy default_rng(1049) (the same states for every rule); #equations = #unknowns + 256.
ABSENT iff rank = #unknowns - trivial dimension (1 for 1x1x1; q^2 for 2x1x1: constants plus h(a) - h(b)).
Presence (1x1x1 at n = 2, 3 only, run only if not ABSENT): nullspace mod p of the local identity
  rho(v_i, F_i(v) - u_i) - rho(u_i, v_i) + sum_k [j_k(v_i, v_{i+e_k}) - j_k(v_{i-e_k}, v_i)] = 0
on window configurations; a non-constant rho candidate is reconstructed over Q and verified exactly on all q^8
configurations; PRESENT only if that verification passes. Otherwise UNRESOLVED.
"""
import sys, time
import numpy as np

P = 2147483647
SEED = 1049
L = 5

def rot_down(y, n): return (y >> 1) | ((y & 1) << (n - 1))
def rules(q):
    n = q.bit_length() - 1
    inv3 = pow(3, -1, q)
    return [("control linear alpha=3^-1=%d" % inv3, lambda V: (inv3 * V.sum(-1)) % q),
            ("R_q", lambda V: ((V.sum(-1) + 1) // 3) % q),
            ("X-NL", lambda V: rot_down(np.bitwise_xor.reduce(V, axis=-1), n) % q),
            ("S1", lambda V: V.max(-1) % q)]

def nbrs(X):  # X: (K, L, L, L) -> (K, L, L, L, 6)
    return np.stack([np.roll(X, s, axis=a) for a in (1, 2, 3) for s in (1, -1)], axis=-1)

def window_index(u, v, q, win):
    a = u * q + v                                   # pair symbol at each site, 0..q^2-1
    if win == 1:
        return a
    b = np.roll(a, -1, axis=1)                      # pair symbol at i + e1
    return a * (q * q) + b

def equations(F, q, win, states):
    u, v = states
    nu, nv = v, (F(nbrs(v)) - u) % q
    K = u.shape[0]
    m = (q * q) ** win
    before = window_index(u, v, q, win).reshape(K, -1)
    after = window_index(nu, nv, q, win).reshape(K, -1)
    rows = np.zeros((K, m), dtype=np.int64)
    for k in range(K):
        rows[k] = np.bincount(after[k], minlength=m) - np.bincount(before[k], minlength=m)
    return rows % P

def rank_mod_p(M, cap_s=1800.0):
    """Rank mod P by row reduction on the trailing submatrix; returns (rank, completed)."""
    M = M.copy() % P
    t0 = time.time()
    r = 0; rows, cols = M.shape
    for c in range(cols):
        if r == rows: break
        if time.time() - t0 > cap_s: return r, False
        col = M[r:, c]
        nz = np.nonzero(col)[0]
        if nz.size == 0: continue
        piv = r + nz[0]
        if piv != r: M[[r, piv], c:] = M[[piv, r], c:]
        inv = pow(int(M[r, c]), P - 2, P)
        M[r, c:] = (M[r, c:] * inv) % P
        below = np.nonzero(M[r + 1:, c])[0] + r + 1
        if below.size:
            f = M[below, c][:, None]
            M[below, c:] = (M[below, c:] - (f * M[r, c:]) % P) % P
        r += 1
    return r, True

def nullspace_mod_p(M):
    """Basis of the right nullspace mod P (row-reduced echelon)."""
    M = M.copy() % P
    rows, cols = M.shape
    piv_cols = []; r = 0
    for c in range(cols):
        if r == rows: break
        nz = np.nonzero(M[r:, c])[0]
        if nz.size == 0: continue
        piv = r + nz[0]
        if piv != r: M[[r, piv]] = M[[piv, r]]
        M[r] = (M[r] * pow(int(M[r, c]), P - 2, P)) % P
        others = np.nonzero(M[:, c])[0]; others = others[others != r]
        if others.size:
            f = M[others, c][:, None]
            M[others] = (M[others] - (f * M[r]) % P) % P
        piv_cols.append(c); r += 1
    free = [c for c in range(cols) if c not in set(piv_cols)]
    basis = []
    for fc in free:
        x = np.zeros(cols, dtype=np.int64); x[fc] = 1
        for i, pc in enumerate(piv_cols):
            x[pc] = (-M[i, fc]) % P
        basis.append(x)
    return basis

def ratrec(a, m=P):
    """Rational reconstruction of a mod m."""
    a %= m
    r0, r1, s0, s1 = m, a, 0, 1
    bound = int((m // 2) ** 0.5)
    while r1 > bound:
        qq = r0 // r1
        r0, r1 = r1, r0 - qq * r1
        s0, s1 = s1, s0 - qq * s1
    if s1 == 0 or abs(s1) > bound: return None
    from fractions import Fraction
    return Fraction(r1, s1) if s1 > 0 else Fraction(-r1, -s1)

def local_configs(q, rng, K=None):
    # columns: u_i, v_i, v_{+e1}, v_{-e1}, v_{+e2}, v_{-e2}, v_{+e3}, v_{-e3}
    if K is None:
        grids = np.indices((q,) * 8).reshape(8, -1).T
        return grids.astype(np.int64)
    return rng.integers(0, q, size=(K, 8), dtype=np.int64)

def local_rows(F, q, C):
    u, vi, nb = C[:, 0], C[:, 1], C[:, 2:]
    new = (F(nb) - u) % q
    m = q * q
    nunk = m + 3 * m
    R = np.zeros((C.shape[0], nunk), dtype=np.int64)
    ar = np.arange(C.shape[0])
    np.add.at(R, (ar, vi * q + new), 1)             # rho(after) = rho(v_i, new)
    np.add.at(R, (ar, u * q + vi), -1)              # - rho(before)
    for k in range(3):
        plus, minus = nb[:, 2 * k], nb[:, 2 * k + 1]
        np.add.at(R, (ar, m + k * m + vi * q + plus), 1)     # + j_k(v_i, v_{i+e_k})
        np.add.at(R, (ar, m + k * m + minus * q + vi), -1)   # - j_k(v_{i-e_k}, v_i)
    return R

def presence(F, q, rng):
    m = q * q
    Csample = local_configs(q, rng, K=4 * (4 * m) + 512)
    basis = nullspace_mod_p(local_rows(F, q, Csample) % P)
    # does some null vector have a non-constant rho part?  rho part mod constants:
    rhos = [b[:m] for b in basis]
    nonconst = [b for b in basis if len(set((b[:m] - b[0]) % P)) > 1]
    if not nonconst:
        return "UNRESOLVED", "no non-constant rho in the sampled nullspace (dim %d)" % len(basis)
    # reconstruct each non-constant basis vector over Q and verify exactly on all q^8 configurations
    from fractions import Fraction
    from math import lcm
    for b in nonconst:
        fr = [ratrec(int(x)) for x in b]
        if any(f is None for f in fr): continue
        den = 1
        for f in fr: den = lcm(den, f.denominator)
        vec = [int(f * den) for f in fr]
        rho = np.array(vec[:m], dtype=object)
        J = [np.array(vec[m + k * m: m + (k + 1) * m], dtype=object) for k in range(3)]
        ok = True; total = 0
        NC = q ** 8
        for a in range(0, NC, 1 << 18):
            idx = np.arange(a, min(NC, a + (1 << 18)), dtype=np.int64)
            C = np.stack([(idx // (q ** k)) % q for k in range(8)], axis=1)
            u, vi, nb = C[:, 0], C[:, 1], C[:, 2:]
            new = (F(nb) - u) % q
            res = rho[vi * q + new] - rho[u * q + vi]
            for k in range(3):
                res = res + J[k][vi * q + nb[:, 2 * k]] - J[k][nb[:, 2 * k + 1] * q + vi]
            total += C.shape[0]
            if any(x != 0 for x in res):
                ok = False; break
        if ok:
            return "PRESENT", "verified on all %d configurations; rho = %s" % (total, [str(f) for f in fr[:m]])
    return "UNRESOLVED", "non-constant candidates found mod p but none verified exactly"

cells = [(2, 1), (2, 2), (3, 1), (3, 2), (4, 1)]
for n, win in cells:
    q = 1 << n
    m = (q * q) ** win
    triv = 1 if win == 1 else q * q
    rng = np.random.default_rng(SEED)
    K = m + 256
    u = rng.integers(0, q, size=(K, L, L, L), dtype=np.int64)
    v = rng.integers(0, q, size=(K, L, L, L), dtype=np.int64)
    for name, F in rules(q):
        t0 = time.time()
        rk, done = rank_mod_p(equations(F, q, win, (u, v)))
        absent = done and rk == m - triv
        if not done:
            res, note = "UNRESOLVED", "elimination exceeded the 30-minute cap"
        elif absent:
            res, note = "ABSENT", ""
        elif win == 1 and n in (2, 3):
            res, note = presence(F, q, np.random.default_rng(SEED))
        else:
            res, note = "UNRESOLVED", "rank deficit; presence not certifiable at this cell"
        print("n=%d window=%s %-28s unknowns=%d trivial=%d rank=%d -> %s %s (%.0fs)" % (
            n, "1x1x1" if win == 1 else "2x1x1", name, m, triv, rk, res, note, time.time() - t0), flush=True)
