"""BORN-RESTRICT (#1059): the BORN-GEOM quadratic exclusion over all full-support priors on the
record-defined preparation sets.  Exact arithmetic throughout (integers, Fractions, and the number
field Q(sqrt3, i) for the complex control); no floating point, no search, no grid.

Run from the repository root:

    python3 -B verification/programmes/oi-qm/born/born-restrict-1059-20261210/comp/restrict.py

Optional arguments: BORN_NAT_DIR BORN_GEOM_DIR (defaults: the preserved records on main).
The archived rule, preparation and exact linear-algebra code is imported from BORN_NAT_DIR/comp.
"""

import gzip
import json
import sys
from fractions import Fraction as Fr
from itertools import combinations, permutations
from pathlib import Path

NAT_DEFAULT = 'verification/programmes/oi-qm/born/born-nat-1059-20261207'
GEO_DEFAULT = 'verification/programmes/oi-qm/born/born-geom-1059-20261208'


# ------------------------------------------------------------------ the field Q(sqrt3, i)

class K:
    """a + b*r + i*(c + d*r) with r = sqrt(3); all coefficients Fractions."""
    __slots__ = ('a', 'b', 'c', 'd')

    def __init__(self, a=0, b=0, c=0, d=0):
        self.a, self.b, self.c, self.d = Fr(a), Fr(b), Fr(c), Fr(d)

    def __add__(self, o):
        o = K.of(o)
        return K(self.a + o.a, self.b + o.b, self.c + o.c, self.d + o.d)

    __radd__ = __add__

    def __neg__(self):
        return K(-self.a, -self.b, -self.c, -self.d)

    def __sub__(self, o):
        return self + (-K.of(o))

    def __rsub__(self, o):
        return K.of(o) - self

    def __mul__(self, o):
        o = K.of(o)

        def qm(p, q, s, t):          # (p + q r)(s + t r)
            return p * s + 3 * q * t, p * t + q * s
        x1 = qm(self.a, self.b, o.a, o.b)
        x2 = qm(self.c, self.d, o.c, o.d)
        y1 = qm(self.a, self.b, o.c, o.d)
        y2 = qm(self.c, self.d, o.a, o.b)
        return K(x1[0] - x2[0], x1[1] - x2[1], y1[0] + y2[0], y1[1] + y2[1])

    __rmul__ = __mul__

    def conj(self):
        return K(self.a, self.b, -self.c, -self.d)

    def inv(self):
        n = self * self.conj()                  # in Q(r): p + q r
        p, q = n.a, n.b
        den = p * p - 3 * q * q
        ninv = K(p / den, -q / den)
        return self.conj() * ninv

    def __truediv__(self, o):
        return self * K.of(o).inv()

    def iszero(self):
        return self.a == 0 and self.b == 0 and self.c == 0 and self.d == 0

    def __eq__(self, o):
        return (self - K.of(o)).iszero()

    def __hash__(self):
        return hash((self.a, self.b, self.c, self.d))

    @staticmethod
    def of(x):
        return x if isinstance(x, K) else K(x)

    def __repr__(self):
        return f'K({self.a},{self.b},{self.c},{self.d})'


I_ = K(0, 0, 1)
R3 = K(0, 1)


def k_rref(M):
    """Row reduce a list of rows of K elements; returns (rows, pivots)."""
    M = [[K.of(x) for x in row] for row in M]
    rows, cols = len(M), (len(M[0]) if M else 0)
    piv, r = [], 0
    for c in range(cols):
        p = next((i for i in range(r, rows) if not M[i][c].iszero()), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        inv = M[r][c].inv()
        M[r] = [x * inv for x in M[r]]
        for i in range(rows):
            if i != r and not M[i][c].iszero():
                f = M[i][c]
                M[i] = [x - f * y for x, y in zip(M[i], M[r])]
        piv.append(c)
        r += 1
        if r == rows:
            break
    return M[:r], piv


def k_rank(vecs):
    return len(k_rref(vecs)[1]) if vecs else 0


def k_nullspace(M, n):
    R, piv = k_rref(M)
    free = [j for j in range(n) if j not in piv]
    basis = []
    for fj in free:
        v = [K(0)] * n
        v[fj] = K(1)
        for i, pj in enumerate(piv):
            v[pj] = -R[i][fj]
        basis.append(v)
    return basis


def k_det(M):
    M = [[K.of(x) for x in row] for row in M]
    n, d = len(M), K(1)
    for c in range(n):
        p = next((i for i in range(c, n) if not M[i][c].iszero()), None)
        if p is None:
            return K(0)
        if p != c:
            M[c], M[p] = M[p], M[c]
            d = -d
        d = d * M[c][c]
        inv = M[c][c].inv()
        for i in range(c + 1, n):
            if not M[i][c].iszero():
                f = M[i][c] * inv
                M[i] = [x - f * y for x, y in zip(M[i], M[c])]
    return d


# ------------------------------------------------------------------ small exact helpers

def q_rank(vecs):
    return k_rank([[K(x) for x in v] for v in vecs])


def in_span(vecs, v):
    return q_rank(vecs + [v]) == q_rank(vecs) if vecs else all(x == 0 for x in v)


def ldl_psd(M):
    """Exact PSD test of a rational symmetric matrix by symmetric Gaussian elimination."""
    M = [[Fr(x) for x in row] for row in M]
    n = len(M)
    for k in range(n):
        if M[k][k] < 0:
            return False
        if M[k][k] == 0:
            if any(M[k][j] != 0 for j in range(k + 1, n)):
                return False
            continue
        for i in range(k + 1, n):
            f = M[i][k] / M[k][k]
            for j in range(k + 1, n):
                M[i][j] -= f * M[k][j]
    return True


def sym_coords(v):
    """Coordinates of v v^T in Sym_n (upper triangle)."""
    n = len(v)
    return [v[i] * v[j] for i in range(n) for j in range(i, n)]


def quad(M, v):
    return sum(v[i] * M[i][j] * v[j] for i in range(len(v)) for j in range(len(v)))


def no_float(obj):
    if isinstance(obj, float):
        return False
    if isinstance(obj, dict):
        return all(no_float(k) and no_float(v) for k, v in obj.items())
    if isinstance(obj, (list, tuple)):
        return all(no_float(x) for x in obj)
    return True


def positive_solution(rows, nvars):
    """Decide whether the homogeneous system rows . W = 0 (variables: the weights and the common
    normalization sigma, last) has a solution with every coordinate strictly positive, by exact
    elimination only.

    Returns ('empty', row) when the reduced row space contains a nonzero row with all
    coefficients of one sign (then rows . W = 0 has no strictly positive solution), or
    ('point', W) with an exact strictly positive solution verified by substitution, or
    ('undetermined', None) when neither applies (solution set of dimension > 1 at sigma = 1)."""
    M, piv = k_rref([[K(x) for x in r] for r in rows])
    rr = [[x.a for x in row] for row in M]
    for row in rr:
        for sg in (1, -1):
            cand = [sg * x for x in row]
            if all(x >= 0 for x in cand) and any(x > 0 for x in cand):
                assert all(x.b == 0 and x.c == 0 and x.d == 0 for r in M for x in r)
                return 'empty', [str(x) for x in cand]
    aff = [list(r) + [Fr(0)] for r in rows] + [[Fr(0)] * (nvars - 1) + [Fr(1), Fr(1)]]
    A2, piv2 = k_rref([[K(x) for x in r] for r in aff])
    A2 = [[x.a for x in row] for row in A2]
    if nvars in piv2:
        return 'empty', 'inconsistent'
    free = [j for j in range(nvars) if j not in piv2]
    base = [Fr(0)] * nvars
    for i, pj in enumerate(piv2):
        base[pj] = A2[i][nvars]
    if not free:
        W = base
    elif len(free) == 1:
        fj = free[0]
        dirv = [Fr(0)] * nvars
        dirv[fj] = Fr(1)
        for i, pj in enumerate(piv2):
            dirv[pj] = -A2[i][fj]
        lo, hi = None, None
        for b, d in zip(base, dirv):        # need b + s d > 0
            if d == 0:
                if b <= 0:
                    return 'empty', 'coordinate forced nonpositive'
            elif d > 0:
                lo = -b / d if lo is None else max(lo, -b / d)
            else:
                hi = -b / d if hi is None else min(hi, -b / d)
        if lo is not None and hi is not None and lo >= hi:
            return 'empty', 'empty interval'
        if lo is None and hi is None:
            sval = Fr(0)
        elif lo is None:
            sval = hi - 1
        elif hi is None:
            sval = lo + 1
        else:
            sval = (lo + hi) / 2
        W = [b + sval * d for b, d in zip(base, dirv)]
    else:
        return 'undetermined', None
    assert all(w > 0 for w in W)
    assert all(sum(a * w for a, w in zip(r, W)) == 0 for r in rows)
    return 'point', W


# ------------------------------------------------------------------ the fragment at a prior

class Key:
    def __init__(self, key, group, cert, rules):
        self.key = key
        fam, rule, gname, q, car, pi = key
        assert (fam, gname, q, car) == ('R4', 'C4', 2, 'E')
        self.f, self.r, self.states = rules.build(fam, int(rule), gname, q, car)
        spec, laws = rules.prep_sets(fam, gname, q, self.f, self.r, self.states)[pi]
        assert spec == ('sites', (3, 0) if pi == 3 else (0, 1), 'sum') and len(laws) == 2
        self.laws = laws
        self.S = [[x for x, w in enumerate(l) if w] for l in laws]
        self.group, self.cert = group, cert
        self.ray_src = [tuple(rs) for rs in cert['ray_src']]
        assert sorted(self.ray_src) == [(c, t) for c in range(2) for t in range(4)]

    def F(self, x, t=1):
        for _ in range(t % 4):
            x = self.f[x]
        return x

    def bit(self, x, tau):
        """1 if the site-0 read at delay tau after state x is 0."""
        return int(self.r[self.F(x, tau)] == 0)

    def g(self, x):
        return sum((-1) ** tau * self.bit(x, tau) for tau in range(4))

    def a(self, c, mu, tau):
        tot = sum(mu)
        return Fr(sum(w * self.bit(x, tau) for w, x in zip(mu, self.S[c])), tot)

    def signature(self, mu, c, t):
        return [Fr(1)] + [self.a(c, mu[c], t + s) for s in range(4)]

    def rays(self, mu):
        return [self.signature(mu, c, t) for c, t in self.ray_src]

    def uniform(self):
        return [[1] * len(self.S[0]), [1] * len(self.S[1])]


def effect_values(sig):
    """Unit, the four outcome-0 effects and the four outcome-1 effects (delays 0..3)."""
    return [sig[0]] + sig[1:] + [sig[0] - p for p in sig[1:]]


# ------------------------------------------------------------------ C-replay

def replay(k, frag):
    """Uniform completions from the archived code reproduce the stored rays, unit, nine effects
    and action entrywise (coordinates as in prep-extension check_allocations.py)."""
    st, g = k.cert, k.group

    def coords(sig):
        return [sig[t + 1] if y == 0 else sig[0] - sig[t + 1] for t, y in st['psi']]
    try:
        R = [list(map(Fr, row)) for row in g['R']]
        E = [list(map(Fr, row)) for row in g['E']]
        u = list(map(Fr, g['u']))
        A = [list(map(Fr, row)) for row in g['A']]
        assert list(map(Fr, st['unit'])) == u
        assert [list(map(Fr, row)) for row in st['A']] == A
        assert [list(map(Fr, row)) for row in st['effects']] == E
        mu = k.uniform()
        rays = k.rays(mu)
        assert len({tuple(r) for r in rays}) == 8
        assert [coords(r) for r in rays] == R
        for c in range(2):
            for t in range(4):
                v = coords(k.signature(mu, c, t))
                assert frag.dot(u, v) == 1
                assert [frag.dot(e, v) for e in E] == effect_values(k.signature(mu, c, t))
                assert frag.matvec(A, v) == coords(k.signature(mu, c, t + 1))
        assert frag.rank(R) == 4
        return True
    except AssertionError:
        return False


# ------------------------------------------------------------------ Stage A

def zero_sets(k):
    """A priori zero sets (1-based ray labels) of the nine effects on Pi: an effect is zero on a
    ray for one full-support law iff it is zero there for every such law (pure-support lemma)."""
    Z = [[] for _ in range(9)]
    for lab, (c, t) in enumerate(k.ray_src, 1):
        for s in range(4):
            bits = {k.bit(x, t + s) for x in k.S[c]}
            if bits == {0}:
                Z[1 + s].append(lab)          # outcome 0 has probability zero
            if bits == {1}:
                Z[5 + s].append(lab)          # outcome 1 has probability zero
    return Z


def stage_a(k):
    out = {}
    gv = [[k.g(x) for x in k.S[c]] for c in range(2)]
    out['g'] = gv
    out['patterns'] = [[''.join(str(k.bit(x, t)) for t in range(4)) for x in k.S[c]]
                       for c in range(2)]
    out['S'] = [[k.states[x] for x in k.S[c]] for c in range(2)]
    dims, nonempty = [], []
    for c in range(2):
        lo, hi = min(gv[c]), max(gv[c])
        if lo == hi == 0:
            dims.append(len(k.S[c]) - 1)
            nonempty.append(True)
        elif lo < 0 < hi:
            dims.append(len(k.S[c]) - 2)
            nonempty.append(True)
        else:
            dims.append(None)
            nonempty.append(False)
    out['A_nonempty'] = all(nonempty)
    out['dim_Pi'] = len(k.S[0]) + len(k.S[1]) - 2
    out['dim_A'] = sum(dims) if all(nonempty) else None
    out['A_is_point'] = out['dim_A'] == 0
    mu = k.uniform()
    out['uniform_in_A'] = all(sum(gv[c]) == 0 for c in range(2))
    out['route_invariant'] = all(v == 0 for c in range(2) for v in gv[c])
    out['route_label'] = 'ROUTE-INVARIANT' if out['route_invariant'] else 'ROUTE-CONDITIONAL'
    # stored zero incidences against the a priori zero sets (I1, I2, I6 premises)
    Z = zero_sets(k)
    out['zero_sets'] = Z
    out['zero_sets_match_stored'] = Z == k.group['zero_sets']
    out['I2_effect6_positive_on_ray3_on_Pi'] = 3 not in Z[5]
    out['I2_ray3_is'] = list(k.ray_src[2])
    # exceptional set of A: A cap {m_0 = m_1}; existence decided exactly
    n0, n1 = len(k.S[0]), len(k.S[1])

    def m_coeff(x):
        return Fr(sum(k.bit(x, t) for t in range(4)), 4)
    rowN0 = [Fr(k.g(x)) for x in k.S[0]] + [Fr(0)] * n1 + [Fr(0)]
    rowN1 = [Fr(0)] * n0 + [Fr(k.g(x)) for x in k.S[1]] + [Fr(0)]
    norm0 = [Fr(1)] * n0 + [Fr(0)] * n1 + [Fr(-1)]
    norm1 = [Fr(0)] * n0 + [Fr(1)] * n1 + [Fr(-1)]
    rowM = [m_coeff(x) for x in k.S[0]] + [-m_coeff(x) for x in k.S[1]] + [Fr(0)]
    st2, W2 = positive_solution([rowN0, rowN1, norm0, norm1, rowM], n0 + n1 + 1)
    out['exceptional_A_status'] = st2
    out['exceptional_A_certificate'] = W2 if st2 == 'empty' else None
    out['exceptional_A_nonempty'] = st2 == 'point'
    out['exceptional_A_point'] = ([[str(x / W2[-1]) for x in W2[:n0]],
                                   [str(x / W2[-1]) for x in W2[n0:n0 + n1]]]
                                  if st2 == 'point' else None)
    m0 = sum(m_coeff(x) for x in k.S[0]) / n0
    m1 = sum(m_coeff(x) for x in k.S[1]) / n1
    out['P_at_uniform'] = str(m0 - m1)
    out['P_nonzero_at_uniform'] = m0 != m1
    return out


# ------------------------------------------------------------------ detector controls (B4)

def identity_test(k, support):
    """Pointwise (I4) test on a support: 'holds' iff g vanishes on every support point."""
    return 'holds' if all(k.g(x) == 0 for x in support) else 'fails'


def detector_controls(k):
    E = range(len(k.f))
    shift = all(k.g(k.F(x)) == -k.g(x) for x in E)
    x = next((x for x in E if k.g(x) != 0), None)
    pair = None
    if x is not None:
        sup = [x, k.F(x)]
        avg = Fr(sum(k.g(y) for y in sup), len(sup))
        pair = {'support': [k.states[y] for y in sup], 'uniform_average': str(avg),
                'test': identity_test(k, sup),
                'pass': avg == 0 and identity_test(k, sup) == 'fails'}
    zs = [y for y in E if k.g(y) == 0]
    zero = None
    if zs:
        zero = {'support': [k.states[y] for y in zs], 'test': identity_test(k, zs),
                'pass': identity_test(k, zs) == 'holds'}
    return {'C-shift': shift, 'C-pair+': pair, 'C-zero-': zero}


# ------------------------------------------------------------------ Stage B inputs

def coincidences(k):
    """For each pair of ray labels, decide exactly whether the two rays coincide for some prior in
    Pi (all weights strictly positive), by exact elimination.
    Homogenized: a_c(tau) * sigma = sum_x w_x bit(x, tau)."""
    n0, n1 = len(k.S[0]), len(k.S[1])
    nv = n0 + n1 + 1
    norm0 = [Fr(1)] * n0 + [Fr(0)] * n1 + [Fr(-1)]
    norm1 = [Fr(0)] * n0 + [Fr(1)] * n1 + [Fr(-1)]

    def arow(c, tau, sign):
        row = [Fr(0)] * nv
        off = 0 if c == 0 else n0
        for j, x in enumerate(k.S[c]):
            row[off + j] += sign * k.bit(x, tau)
        return row
    res = []
    for (i, (c, t)), (j, (c2, t2)) in combinations(enumerate(k.ray_src, 1), 2):
        rows = [norm0, norm1]
        for s in range(4):
            r1, r2 = arow(c, t + s, 1), arow(c2, t2 + s, -1)
            rows.append([x + y for x, y in zip(r1, r2)])
        st, _ = positive_solution(rows, nv)
        res.append(((i, j), st))
    return res


def consecutive_orbit(k, Z):
    """Find an orbit c* on which the outcome-1 probability vanishes (a_c*(tau) = 1 on all of
    S_c*) exactly at a consecutive pair of delays {tau0, tau0+1}, with a_c* < 1 at the other two
    delays on Pi, and check that each outcome-1 effect then vanishes on exactly the consecutive
    pair of orbit-c* rays and is positive on some ray."""
    for c in range(2):
        ones = [tau for tau in range(4) if all(k.bit(x, tau) == 1 for x in k.S[c])]
        if len(ones) != 2:
            continue
        t0 = next((t for t in ones if (t + 1) % 4 in ones), None)
        if t0 is None:
            continue
        lab = {rs: i for i, rs in enumerate(k.ray_src, 1)}
        ok = True
        for s in range(4):
            Zs = set(Z[5 + s])
            orbit_zero = {lab[(c, t)] for t in range(4) if (c, t) in lab and lab[(c, t)] in Zs}
            want = {lab[(c, (t0 - s) % 4)], lab[(c, (t0 + 1 - s) % 4)]}
            ok &= orbit_zero == want and len(Zs) < 8
        # N_c* = (-1)^t0 (a(t0+2) - a(t0+3)) on the closed simplex: linear, checked on vertices
        lin = all(sum((-1) ** tau * k.bit(x, tau) for tau in range(4))
                  == (-1) ** t0 * (k.bit(x, t0 + 2) - k.bit(x, t0 + 3)) for x in k.S[c])
        return {'orbit': c, 'tau0': t0, 'effects_ok': ok, 'N_formula_on_vertices': lin}
    return None


def fourier_checks(k):
    """Linear identities checked on the vertices of each closed simplex (hence on all of it):
    the omega = -1 component of the orbit-c rays is (N_c/4)(0, 1, -1, 1, -1)."""
    ok = True
    for c in range(2):
        for x in k.S[c]:
            mu = [[0] * len(k.S[0]), [0] * len(k.S[1])]
            mu[c][k.S[c].index(x)] = 1
            sigs = [k.signature(mu, c, t) for t in range(4)]
            comp = [sum((-1) ** t * sigs[t][i] for t in range(4)) / 4 for i in range(5)]
            N = Fr(k.g(x))
            ok &= comp == [0, N / 4, -N / 4, N / 4, -N / 4]
    return ok


def rank_formula_check(k, mus):
    """Implementation check of the rank formula 1 + [m0 != m1] + 2[z != 0] + [N != 0] at the
    given priors (z_c != 0 on Pi is part of the coincidence result)."""
    ok = True
    for mu in mus:
        rays = k.rays(mu)
        a = [[k.a(c, mu[c], t) for t in range(4)] for c in range(2)]
        m = [sum(a[c]) / 4 for c in range(2)]
        z = [(a[c][0] - a[c][2], a[c][3] - a[c][1]) for c in range(2)]
        N = [a[c][0] - a[c][1] + a[c][2] - a[c][3] for c in range(2)]
        pred = 1 + (m[0] != m[1]) + 2 * any(v != (0, 0) for v in z) + any(n != 0 for n in N)
        ok &= q_rank(rays) == pred
    return ok


# ------------------------------------------------------------------ the m = 3 lemma (all keys)

def orbit_checks(lam):
    """For D = diag(lam) and x = (1,1,1), u_t = D^t x (t = 0..3), return the booleans
    (i) any three of u_0..u_3 are independent;
    (ii) for n = u_a x u_{a+1} (so that the PSD form E = conj(n) conj(n)^* vanishes on u_a and
         u_{a+1}), |n.u_{a+2}|^2 = |n.u_{a+3}|^2 != 0 for every a;
    (iii) the omega = -1 Fourier component sum_t (-1)^t u_t u_t^* is nonzero."""
    def u(t):
        v = []
        for l in lam:
            p = K(1)
            for _ in range(t):
                p = p * l
            v.append(p)
        return v
    us = [u(t) for t in range(4)]
    ind = all(not k_det([us[i] for i in tri]).iszero() for tri in combinations(range(4), 3))
    eq = True
    for a0 in range(4):
        p, q = us[a0], us[(a0 + 1) % 4]
        n = [p[1] * q[2] - p[2] * q[1], p[2] * q[0] - p[0] * q[2], p[0] * q[1] - p[1] * q[0]]

        def val(v):
            s = sum((x * y for x, y in zip(n, v)), K(0))
            return s * s.conj()
        eq &= val(p).iszero() and val(q).iszero()
        v2, v3 = val(us[(a0 + 2) % 4]), val(us[(a0 + 3) % 4])
        eq &= v2 == v3 and not v2.iszero()
    Y = [[K(0)] * 3 for _ in range(3)]
    for t in range(4):
        ut = us[t]
        for j in range(3):
            for kk in range(3):
                Y[j][kk] = Y[j][kk] + K((-1) ** t) * ut[j] * ut[kk].conj()
    fourier = any(not Y[j][kk].iszero() for j in range(3) for kk in range(3))
    return ind, eq, fourier


def m3_lemma():
    """Lemma 3 over all 24 ordered choices of three distinct fourth roots of unity, with a
    countercontrol: for diag(1, i, (3+4i)/5) (unimodular, not of order four) and diag(1, 2, 3)
    the equal-value property (ii) must fail."""
    roots = [K(1), I_, K(-1), -I_]
    res = []
    for omit in range(4):
        rs = [roots[j] for j in range(4) if j != omit]
        for order in permutations(range(3)):
            res.append(all(orbit_checks([rs[j] for j in order])))
    counter = [orbit_checks([K(1), I_, K(Fr(3, 5), 0, Fr(4, 5))]),
               orbit_checks([K(1), K(2), K(3)])]
    counter_ok = all(not c[1] for c in counter)
    return {'cases': len(res), 'all_hold': all(res), 'countercontrol_ii_fails': counter_ok}


# ------------------------------------------------------------------ Stage B machinery and controls

def lift_test(amps, perm):
    """Is there a linear B with B a_i = c_i a_perm(i), every c_i != 0 and det B != 0?
    Unknowns (B entries, c_i); the homogeneous system is solved exactly over K."""
    m, n = len(amps[0]), len(amps)
    nv = m * m + n
    rows = []
    for i, a in enumerate(amps):
        tgt = amps[perm[i]]
        for r in range(m):
            row = [K(0)] * nv
            for col in range(m):
                row[r * m + col] = K.of(a[col])
            row[m * m + i] = -K.of(tgt[r])
            rows.append(row)
    basis = k_nullspace(rows, nv)
    if not basis:
        return False
    # a combination with all c_i != 0 exists iff no c_i vanishes on the whole nullspace;
    # try the moment curve (1, s, s^2, ...) for s = 1, 2, ... (finitely many bad s).
    if any(all(b[m * m + i].iszero() for b in basis) for i in range(n)):
        return False
    for s in range(1, 4 * (n + m) * len(basis) + 2):
        coef = [K(s ** j) for j in range(len(basis))]
        v = [sum((cf * b[j] for cf, b in zip(coef, basis)), K(0)) for j in range(nv)]
        if all(not v[m * m + i].iszero() for i in range(n)):
            B = [[v[r * m + col] for col in range(m)] for r in range(m)]
            if not k_det(B).iszero():
                return True
    return False


def incidence_excludes(amps, values):
    """Incidence step: a PSD effect vanishing on rays Z kills span{a_i : i in Z}; if that span
    contains the amplitude of a ray with positive value, no PSD representative exists."""
    Z = [a for a, v in zip(amps, values) if v == 0]
    for a, v in zip(amps, values):
        if v > 0 and Z and in_span(Z, a):
            return True
    return False


def dimension_engine(rank, n_distinct, effect_zero_rays, effect_positive):
    """Generic steps used for every key: m <= rank; m = rank needs at most m distinct rays (axis
    projectors span the image); m <= 2 is excluded by an effect, positive somewhere, vanishing on
    two distinct rays.  Returns the amplitude dimensions not excluded by these steps."""
    open_m = []
    for m in range(1, rank + 1):
        if m == rank and n_distinct > m:
            continue
        if m == 1 and n_distinct > 1:
            continue
        if m == 2 and any(z >= 2 and p for z, p in zip(effect_zero_rays, effect_positive)):
            continue
        open_m.append(m)
    return open_m


def c_qubit():
    cube = [(s1, s2, s3) for s1 in (1, -1) for s2 in (1, -1) for s3 in (1, -1)]
    amp = {s: [R3 + s[2], K(s[0]) + I_ * s[1]] for s in cube}
    amps = [amp[s] for s in cube]
    half = [cube.index((-s[0], -s[1], s[2])) for s in cube]
    refl = [cube.index((s[0], -s[1], s[2])) for s in cube]
    # Pauli readouts (I +- sigma_j)/2 are PSD with expectation (1 +- n_j)/2 >= 0: checked on the
    # normalized Bloch vectors s/sqrt3, |s_j/sqrt3| < 1.
    pos = lift_test(amps, half)
    neg = lift_test(amps, refl)
    return {'half_turn_lift': pos, 'reflection_lift': neg, 'pass': pos and not neg}


def c_rebit():
    u, v = (Fr(3, 5), Fr(4, 5)), (Fr(5, 13), Fr(12, 13))
    amps = [(Fr(1), Fr(0)), (Fr(0), Fr(1)), u, (-u[1], u[0]), v, (-v[1], v[0])]

    def rot(a):
        return (-a[1], a[0])

    def ray_index(a):
        for j, b in enumerate(amps):
            if a[0] * b[1] - a[1] * b[0] == 0:
                return j
    perm = [ray_index(rot(a)) for a in amps]
    lift = lift_test([list(a) for a in amps], perm)
    # exact intertwining: rot(a) = +-a_perm, so B rho B^T = rho_perm exactly
    exact = all(rot(a) == amps[perm[i]] or rot(a) == tuple(-x for x in amps[perm[i]])
                for i, a in enumerate(amps))
    effs = [[[w[0] * w[0], w[0] * w[1]], [w[1] * w[0], w[1] * w[1]]] for w in amps]
    psd = all(ldl_psd(E) for E in effs)
    pairs = all([[effs[2 * j][r][c] + effs[2 * j + 1][r][c] for c in range(2)] for r in range(2)]
                == [[1, 0], [0, 1]] for j in range(3))
    vals = [[quad(E, a) for a in amps] for E in effs]
    rank = q_rank([sym_coords(list(a)) for a in amps])
    open_rebit = dimension_engine(rank, 6, [sum(1 for x in vv if x == 0) for vv in vals],
                                  [any(x > 0 for x in vv) for vv in vals])
    positive = lift and exact and psd and pairs and open_rebit == [2]
    # archived square: X = Z/4, f = x + 1, identity readout, uniform laws on {x, x+1}
    sq_rays = [[Fr(int(y in (x, (x + 1) % 4)), 2) for y in range(4)] for x in range(4)]
    sq_rank = q_rank(sq_rays)
    sq_vals = [[r[y] for r in sq_rays] for y in range(4)]
    open_sq = dimension_engine(sq_rank, 4, [sum(1 for x in vv if x == 0) for vv in sq_vals],
                               [any(x > 0 for x in vv) for vv in sq_vals])
    negative = sq_rank == 3 and open_sq == []
    return {'rebit_certificate': positive, 'rebit_open_dimensions': open_rebit,
            'square_rank': sq_rank, 'square_open_dimensions': open_sq,
            'pass': positive and negative}


def c_rank5():
    def rot(v, t=1):
        for _ in range(t % 4):
            v = (-v[1], v[0], v[2])
        return v
    v0, v1 = (Fr(2, 3), Fr(1, 3), Fr(2, 3)), (Fr(8, 9), Fr(4, 9), Fr(1, 9))
    assert sum(x * x for x in v0) == 1 and sum(x * x for x in v1) == 1
    amps = [list(rot(v0, t)) for t in range(4)] + [list(rot(v1, t)) for t in range(4)]
    rank = q_rank([sym_coords(a) for a in amps])
    general = all(q_rank([amps[i] for i in tri]) == 3 for tri in combinations(range(4), 3))

    def cross(p, q):
        return [p[1] * q[2] - p[2] * q[1], p[2] * q[0] - p[0] * q[2], p[0] * q[1] - p[1] * q[0]]

    def outer(w):
        return [[w[i] * w[j] for j in range(3)] for i in range(3)]
    psd_effects = [[[1, 0, 0], [0, 1, 0], [0, 0, 1]], [[1, 0, 0], [0, 2, 0], [0, 0, 3]],
                   outer(cross(amps[0], amps[1])), outer(cross(amps[0], amps[4]))]
    plus_incidence = all(ldl_psd(E) and not incidence_excludes(amps, [quad(E, a) for a in amps])
                         for E in psd_effects)
    # the m = 3 equal-value relation holds in this genuine representation (B orthogonal)
    plus_m3 = True
    for a0 in range(4):
        n = cross(amps[a0], amps[(a0 + 1) % 4])
        d2 = sum(x * y for x, y in zip(n, amps[(a0 + 2) % 4])) ** 2
        d3 = sum(x * y for x, y in zip(n, amps[(a0 + 3) % 4])) ** 2
        plus_m3 &= d2 == d3 != 0
    # negative: a real functional tr(M rho) vanishing on three rays spanning R^3, positive on a
    # fourth.  M is the form y1*y2 + y1*y3 + y2*y3 in the basis (amps[0], amps[1], amps[4]).
    Bm = [amps[0], amps[1], amps[4]]
    assert q_rank(Bm) == 3
    P = [[Bm[j][i] for j in range(3)] for i in range(3)]       # columns are the basis vectors
    Pinv = [[Fr(x) for x in row] for row in _inverse(P)]
    C = [[0, Fr(1, 2), Fr(1, 2)], [Fr(1, 2), 0, Fr(1, 2)], [Fr(1, 2), Fr(1, 2), 0]]
    M = _matmul(_matmul(_transpose(Pinv), C), Pinv)
    vals = [quad(M, a) for a in amps]
    sgn = 1 if vals[2] > 0 else -1
    vals = [sgn * x for x in vals]
    neg_ok = vals[0] == vals[1] == vals[4] == 0 and vals[2] > 0 and incidence_excludes(
        amps[:3] + [amps[4]], [vals[0], vals[1], vals[2], vals[4]])
    return {'rank': rank, 'orbit0_general_position': general, 'plus_incidence': plus_incidence,
            'plus_m3_relation': plus_m3, 'minus_excluded': neg_ok,
            'pass': rank == 5 and general and plus_incidence and plus_m3 and neg_ok}


def _transpose(A):
    return [list(r) for r in zip(*A)]


def _matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))]
            for i in range(len(A))]


def _inverse(A):
    n = len(A)
    M = [[Fr(x) for x in row] + [Fr(int(i == j)) for j in range(n)] for i, row in enumerate(A)]
    for c in range(n):
        p = next(i for i in range(c, n) if M[i][c] != 0)
        M[c], M[p] = M[p], M[c]
        piv = M[c][c]
        M[c] = [x / piv for x in M[c]]
        for i in range(n):
            if i != c and M[i][c] != 0:
                f = M[i][c]
                M[i] = [x - f * y for x, y in zip(M[i], M[c])]
    return [row[n:] for row in M]


# ------------------------------------------------------------------ main

def main(nat, geo):
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(nat / 'comp'))
    import frag
    import rules

    groups = json.loads((geo / 'comp/certificates.json').read_text())
    keys = [tuple(kk) for g in groups for kk in g['keys']]
    assert len(set(keys)) == 14
    src = {}
    with gzip.open(nat / 'amend3/certs.jsonl.gz', 'rt') as fh:
        for line in fh:
            e = json.loads(line)
            if e['stage'] == '1' and tuple(e['key']) in keys:
                assert tuple(e['key']) not in src
                src[tuple(e['key'])] = e['cert']
    assert set(src) == set(keys)

    report = {'keys': []}
    allk = []
    for g in groups:
        for kk in g['keys']:
            allk.append(Key(tuple(kk), g, src[tuple(kk)], rules))

    # --- C-replay
    rep = {str(k.key): replay(k, frag) for k in allk}
    report['C-replay'] = all(rep.values())
    # --- detector controls
    det = {str(k.key): detector_controls(k) for k in allk}
    shift_ok = all(d['C-shift'] for d in det.values())
    pair_ok = all(d['C-pair+'] is not None and d['C-pair+']['pass'] for d in det.values())
    zero_built = [kk for kk, d in det.items() if d['C-zero-'] is not None]
    zero_ok = bool(zero_built) and all(det[kk]['C-zero-']['pass'] for kk in zero_built)
    report['C-shift'] = shift_ok
    report['C-pair+'] = pair_ok
    report['C-zero-'] = {'pass': zero_ok, 'constructed_at': len(zero_built),
                         'not_constructible': [kk for kk, d in det.items()
                                               if d['C-zero-'] is None]}
    detector_green = pair_ok and zero_ok
    # --- Stage B machinery controls
    cq, cr, c5 = c_qubit(), c_rebit(), c_rank5()
    report['C-qubit'], report['C-rebit'], report['C-rank5'] = cq, cr, c5
    stageB_controls = cq['pass'] and cr['pass'] and c5['pass']
    m3 = m3_lemma()
    report['m3_lemma'] = m3

    for k in allk:
        rec = {'key': list(k.key), 'replay': rep[str(k.key)], 'detector': det[str(k.key)]}
        A = stage_a(k)
        rec['stageA'] = A
        Z = A['zero_sets']
        coin = coincidences(k)
        d8 = all(st == 'empty' for _, st in coin)
        rec['coincidence_pairs_checked'] = len(coin)
        rec['distinct_rays_on_Pi'] = d8
        cons = consecutive_orbit(k, Z)
        rec['consecutive_orbit'] = cons
        rec['fourier_identity_on_simplex'] = fourier_checks(k)
        mus = [k.uniform()]
        if A['exceptional_A_point'] is not None:
            mus.append([[Fr(x) for x in A['exceptional_A_point'][c]] for c in range(2)])
        mus.append([[j + 1 for j in range(len(k.S[0]))], [j + 1 for j in range(len(k.S[1]))]])
        rec['rank_formula_check'] = rank_formula_check(k, mus)
        rec['uniform_rank'] = q_rank(k.rays(k.uniform()))
        # generic engine at rank 5 and rank 4 with eight distinct rays and the stored zero sets
        zc = [len(z) for z in Z]
        pos = [len(z) < 8 for z in Z]
        rec['engine_open_rank5'] = dimension_engine(5, 8, zc, pos)
        rec['engine_open_rank4'] = dimension_engine(4, 8, zc, pos)
        # labels
        stageA_valid = rep[str(k.key)] and detector_green
        rec['stageA_label'] = A['route_label'] if stageA_valid else 'VOID'
        proof_inputs = (d8 and cons is not None and cons['effects_ok']
                        and cons['N_formula_on_vertices'] and rec['fourier_identity_on_simplex']
                        and m3['all_hold'] and A['zero_sets_match_stored']
                        and rec['engine_open_rank5'] == [3, 4] and rec['engine_open_rank4'] == [3])
        rec['stageB_proof_inputs'] = proof_inputs
        valid = rep[str(k.key)] and stageB_controls
        for field in ('R', 'C'):
            if not valid:
                lab = 'VOID'
            elif proof_inputs:
                lab = 'EXCLUSION-SURVIVES'
            else:
                lab = 'UNDECIDED'
            rec['stageB_label_' + field] = lab
        report['keys'].append(rec)

    report['no_float'] = no_float(report)
    assert report['no_float']
    # ---- text
    print('BORN-RESTRICT exact run')
    for name in ('C-replay', 'C-shift', 'C-pair+'):
        print(f'{name}: {"pass" if report[name] else "FAIL"}')
    print(f"C-zero-: {'pass' if zero_ok else 'FAIL'} (constructed at "
          f"{report['C-zero-']['constructed_at']} keys; not constructible: "
          f"{report['C-zero-']['not_constructible']})")
    print(f"C-qubit: {'pass' if cq['pass'] else 'FAIL'} {cq}")
    print(f"C-rebit: {'pass' if cr['pass'] else 'FAIL'} {cr}")
    print(f"C-rank5: {'pass' if c5['pass'] else 'FAIL'} {c5}")
    print(f"m=3 lemma: {m3}")
    for rec in report['keys']:
        A = rec['stageA']
        print()
        print(f"key {tuple(rec['key'])}")
        for c in range(2):
            print(f"  S_{c} states {A['S'][c]} patterns {A['patterns'][c]} g {A['g'][c]}")
        print(f"  dim Pi {A['dim_Pi']}; A nonempty {A['A_nonempty']}; dim A {A['dim_A']}; "
              f"A a point {A['A_is_point']}; uniform in A {A['uniform_in_A']}")
        print(f"  exceptional set A cap (m0 = m1): nonempty {A['exceptional_A_nonempty']} "
              f"point {A['exceptional_A_point']}; m0 - m1 at uniform {A['P_at_uniform']}")
        print(f"  zero sets {A['zero_sets']} match stored {A['zero_sets_match_stored']}; "
              f"effect 6 positive on ray 3 on Pi {A['I2_effect6_positive_on_ray3_on_Pi']}")
        print(f"  detector {rec['detector']}")
        print(f"  ray pairs checked {rec['coincidence_pairs_checked']}; eight distinct rays on Pi "
              f"{rec['distinct_rays_on_Pi']}; consecutive orbit {rec['consecutive_orbit']}")
        print(f"  Fourier identity {rec['fourier_identity_on_simplex']}; rank formula check "
              f"{rec['rank_formula_check']}; uniform rank {rec['uniform_rank']}")
        print(f"  generic engine open m: rank 5 {rec['engine_open_rank5']}, rank 4 "
              f"{rec['engine_open_rank4']}")
        print(f"  Stage A: {rec['stageA_label']}")
        if rec['stageA_label'] == 'ROUTE-CONDITIONAL':
            print(f"    BORN-GEOM's four-dimensional theorem applies on A (dimension "
                  f"{A['dim_A']}) off the stated exceptional set; it does not apply on Pi \\ A, "
                  f"where N_c != 0.")
        for field in ('R', 'C'):
            lab = rec['stageB_label_' + field]
            print(f"  Stage B ({field}): {lab}")
    print()
    print('SUMMARY ' + json.dumps({str(tuple(r['key'])): [r['stageA_label'], r['stageB_label_R'],
                                                         r['stageB_label_C']]
                                   for r in report['keys']}, sort_keys=True))
    print(f"no float in computed quantities: {report['no_float']}")


if __name__ == '__main__':
    args = sys.argv[1:]
    nat = Path(args[0]) if len(args) > 0 else Path(NAT_DEFAULT)
    geo = Path(args[1]) if len(args) > 1 else Path(GEO_DEFAULT)
    main(nat, geo)
