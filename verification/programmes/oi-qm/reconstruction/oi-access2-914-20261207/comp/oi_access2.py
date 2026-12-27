"""OI-ACCESS-2: readiness laws and operational nonclassicality, exact arithmetic.

Standard library only. Exact rationals (fractions.Fraction) for every probability, rank and
linear program; exact arithmetic mod q for class S. The OI-ACCESS battery and controls are
imported unchanged from oi_access.py (a byte-identical copy of the predecessor script).
Controls are printed first; labels and verdicts are printed only if every control is green.
"""
from fractions import Fraction as Fr
from itertools import combinations, product, permutations
from math import comb
import sys
import time

import oi_access as P

rank_q, indep_rows, nullvec = P.rank_q, P.indep_rows, P.nullvec

CAP_DIM = 9

# ---------------------------------------------------------------- exact simplex with solution and duals


def lp_solve(A, b, basis0=None):
    """Feasibility of A x = b, x >= 0 (b >= 0 required), phase-1 simplex, exact. The reduced
    costs are kept as a tableau row; the entering column is the largest reduced cost, switching
    to Bland's rule (smallest index) after a run of degenerate pivots, which excludes cycling.
    Returns ('feasible', x) or ('infeasible', y) with y . A[:, j] >= 0 for all j and y . b < 0
    (phase-1 simplex multipliers). Every returned certificate is checked by exact substitution
    by the caller."""
    m, n = len(A), len(A[0]) if A else 0
    A = [list(map(Fr, r)) for r in A]
    b = list(map(Fr, b))
    assert all(x >= 0 for x in b)
    T = [A[i] + [Fr(1) if j == i else Fr(0) for j in range(m)] + [b[i]] for i in range(m)]
    basis = [n + i for i in range(m)]
    N = n + m
    cost = [Fr(0)] * n + [Fr(-1)] * m
    if basis0 is not None:
        # warm start: the tableau B^-1 [A | I | b] of a candidate basis, used only when it is
        # nonsingular and primal feasible in exact arithmetic
        Bm = [[T[i][j] for j in basis0] for i in range(m)]
        if rank_q(Bm) == m:
            cols = [[T[i][j] for i in range(m)] for j in range(N + 1)]
            inv_cols = [solve_sq(Bm, [Fr(1) if i == r else Fr(0) for i in range(m)])
                        for r in range(m)]
            Binv = [[inv_cols[r][i] for r in range(m)] for i in range(m)]
            T2 = [[sum(Binv[i][r] * cols[j][r] for r in range(m) if cols[j][r] != 0)
                   for j in range(N + 1)] for i in range(m)]
            if all(T2[i][N] >= 0 for i in range(m)):
                T, basis = T2, list(basis0)
    cb0 = [cost[j] for j in basis]
    z = [cost[j] - sum(cb0[i] * T[i][j] for i in range(m) if cb0[i] != 0) for j in range(N)] + \
        [Fr(0)]
    for j in basis:
        z[j] = Fr(0)

    def pivot(r, col):
        pv = T[r][col]
        if pv != 1:
            T[r] = [x / pv for x in T[r]]
        Tr = T[r]
        nzc = [j for j in range(N + 1) if Tr[j] != 0]
        for i in range(m):
            if i != r and T[i][col] != 0:
                f = T[i][col]
                Ti = T[i]
                for j in nzc:
                    Ti[j] -= f * Tr[j]
        f = z[col]
        if f != 0:
            for j in nzc:
                z[j] -= f * Tr[j]
        basis[r] = col

    bland, stall = False, 0
    while True:
        bset = set(basis)
        enter = None
        if bland:
            enter = next((j for j in range(N) if j not in bset and z[j] > 0), None)
        else:
            best = 0
            for j in range(N):
                if z[j] > best and j not in bset:
                    best, enter = z[j], j
        if enter is None:
            break
        best, row = None, None
        for i in range(m):
            if T[i][enter] > 0:
                ratio = T[i][N] / T[i][enter]
                if best is None or ratio < best or (ratio == best and basis[i] < basis[row]):
                    best, row = ratio, i
        if best == 0:
            stall += 1
            if stall > 50:
                bland = True
        else:
            stall = 0
        pivot(row, enter)
    val = sum(T[i][N] for i in range(m) if basis[i] >= n)
    if val != 0:
        cb = [cost[j] for j in basis]
        y = [sum(cb[i] * T[i][n + j] for i in range(m)) for j in range(m)]
        return 'infeasible', y
    x = [Fr(0)] * n
    for i in range(m):
        if basis[i] < n:
            x[basis[i]] = T[i][N]
    return 'feasible', x

def _float_basis(A, b, eps=1e-9):
    """Phase-1 simplex in floating point, used only to choose a basis; the basis is then
    certified or rejected in exact arithmetic by _exact_from_basis."""
    m, n = len(A), len(A[0])
    N = n + m
    T = [[float(x) for x in A[i]] + [1.0 if j == i else 0.0 for j in range(m)] + [float(b[i])]
         for i in range(m)]
    basis = [n + i for i in range(m)]
    z = [sum(T[i][j] for i in range(m)) for j in range(n)] + [0.0] * m + \
        [sum(T[i][N] for i in range(m))]
    stall, bland, it = 0, False, 0
    while it < 4000:
        it += 1
        bset = set(basis)
        enter = None
        if bland:
            enter = next((j for j in range(N) if j not in bset and z[j] > eps), None)
        else:
            best = eps
            for j in range(N):
                if z[j] > best and j not in bset:
                    best, enter = z[j], j
        if enter is None:
            return basis
        row, best = None, None
        for i in range(m):
            if T[i][enter] > eps:
                ratio = T[i][N] / T[i][enter]
                if best is None or ratio < best - eps or (abs(ratio - best) <= eps and
                                                          basis[i] < basis[row]):
                    best, row = ratio, i
        if best <= eps:
            stall += 1
            bland = bland or stall > 50
        else:
            stall = 0
        pv = T[row][enter]
        T[row] = [x / pv for x in T[row]]
        Tr = T[row]
        for i in range(m):
            if i != row and T[i][enter] != 0.0:
                f = T[i][enter]
                T[i] = [a - f * c for a, c in zip(T[i], Tr)]
        f = z[enter]
        z = [a - f * c for a, c in zip(z, Tr)]
        basis[row] = enter
    return basis


def _exact_from_basis(A, b, basis):
    """Exact certificate from a candidate basis of [A | I]: ('feasible', x) when the basic
    solution is nonnegative with zero artificial part, ('infeasible', y) when the phase-1
    multipliers y = c_B B^-1 satisfy y . A[:, j] >= 0 for all j and y . b < 0; else None."""
    m, n = len(A), len(A[0])
    col = lambda j: [A[i][j] if j < n else (Fr(1) if i == j - n else Fr(0)) for i in range(m)]
    Bm = [col(j) for j in basis]          # columns of the basis
    BmT = [list(r) for r in zip(*Bm)]     # m x m matrix B
    if rank_q(BmT) < m:
        return None
    xB = solve_sq(BmT, list(b))
    if all(x >= 0 for x in xB) and all(x == 0 for x, j in zip(xB, basis) if j >= n):
        x = [Fr(0)] * n
        for v, j in zip(xB, basis):
            if j < n:
                x[j] = v
        return 'feasible', x
    # y B = c_B, with c = 0 on A, -1 on the artificials
    cB = [Fr(-1) if j >= n else Fr(0) for j in basis]
    y = solve_sq(Bm, cB)
    if all(sum(y[i] * A[i][j] for i in range(m) if A[i][j] != 0) >= 0 for j in range(n)) and \
            sum(yi * bi for yi, bi in zip(y, b)) < 0:
        return 'infeasible', y
    return None


def lp_fast(A, b):
    """Floating point chooses the basis, exact arithmetic certifies it; the exact simplex
    decides whenever the candidate basis does not certify."""
    A = [list(map(Fr, r)) for r in A]
    b = list(map(Fr, b))
    bas = _float_basis(A, b)
    if bas is not None:
        r = _exact_from_basis(A, b, bas)
        if r is not None:
            return r
    return lp_solve(A, b, basis0=bas)


def lp_solve_cg(A, b):
    """lp_solve by column generation: solve on a subset of columns; a feasible restricted
    solution is feasible for A (zero elsewhere); an infeasible one returns multipliers y, and
    the columns with y . A[:, j] < 0 are added until none remains, so the final y is a Farkas
    vector for the whole of A. Same return convention as lp_solve."""
    m, n = len(A), len(A[0]) if A else 0
    cols = list(range(0, n, max(1, n // (3 * m))))[:3 * m]
    while True:
        sub = [[r[j] for j in cols] for r in A]
        st, v = lp_fast(sub, b)
        if st == 'feasible':
            x = [Fr(0)] * n
            for a, j in zip(v, cols):
                x[j] = a
            return st, x
        cs = set(cols)
        viol = []
        for j in range(n):
            if j in cs:
                continue
            d = sum(v[i] * A[i][j] for i in range(m) if A[i][j] != 0)
            if d < 0:
                viol.append((d, j))
        if not viol:
            return st, v
        viol.sort()
        cols = sorted(cs | {j for _, j in viol[:2 * m]})

# ---------------------------------------------------------------- GPT coordinates and facets


def transpose(T):
    return [list(c) for c in zip(*T)]


def solve_sq(Mm, rhs):
    n = len(Mm)
    aug = [list(Mm[i]) + [rhs[i]] for i in range(n)]
    for c in range(n):
        p = next(i for i in range(c, n) if aug[i][c] != 0)
        aug[c], aug[p] = aug[p], aug[c]
        pv = aug[c][c]
        aug[c] = [x / pv for x in aug[c]]
        for i in range(n):
            if i != c and aug[i][c] != 0:
                f = aug[i][c]
                aug[i] = [a - f * bb for a, bb in zip(aug[i], aug[c])]
    return [aug[i][n] for i in range(n)]


def gpt(T, readouts):
    """GPT coordinates: states (rows of T on independent columns), effects solving
    states . f = T, unit, and every complement u - f of a readout outcome is a sum of the
    readout's other outcomes (checked). Returns states, effects, unit, r."""
    I = indep_rows(T)
    cols = indep_rows(transpose(T))
    r = len(I)
    Mm = [[T[i][j] for j in cols] for i in I]
    states = [[T[i][j] for j in cols] for i in range(len(T))]
    effects = [solve_sq(Mm, [T[i][k] for i in I]) for k in range(len(T[0]))]
    unit = solve_sq(Mm, [Fr(1)] * r)
    for i in range(len(T)):
        for k in range(len(T[0])):
            assert sum(a * b for a, b in zip(states[i], effects[k])) == T[i][k]
        assert sum(a * b for a, b in zip(states[i], unit)) == 1
    for ro in readouts:
        s = [sum(effects[k][a] for k in ro) for a in range(r)]
        assert s == unit, 'readout outcomes do not sum to the unit'
    return states, effects, unit, r


def normalize(h):
    nz = next(x for x in h if x != 0)
    return tuple(x / abs(nz) for x in h)


def facets(gens):
    """Facet normals of the cone generated by gens (full-dimensional), by the double
    description method, exact. Returns a list of h with h . g >= 0 for every generator."""
    seen_g, g2 = set(), []
    for g in gens:
        if any(x != 0 for x in g):
            key = normalize(g)
            if key not in seen_g:
                seen_g.add(key)
                g2.append(list(g))
    gens = g2
    r = len(gens[0])
    idx = indep_rows(gens)
    assert len(idx) == r
    B = [gens[i] for i in idx]
    # inverse of B: columns h_i with B h_i = e_i
    H = []
    for i in range(r):
        e = [Fr(1) if j == i else Fr(0) for j in range(r)]
        H.append(solve_sq(B, e))
    processed = list(idx)
    dot = lambda h, g: sum(a * b for a, b in zip(h, g))
    for gi in range(len(gens)):
        if gi in idx:
            continue
        g = gens[gi]
        s = [dot(h, g) for h in H]
        if all(x >= 0 for x in s):
            processed.append(gi)
            continue
        Pp = [i for i in range(len(H)) if s[i] > 0]
        Nn = [i for i in range(len(H)) if s[i] < 0]
        Z = [i for i in range(len(H)) if s[i] == 0]
        zero = {i: {j for j in processed if dot(H[i], gens[j]) == 0} for i in Pp + Nn}
        new = []
        for p in Pp:
            for q_ in Nn:
                common = zero[p] & zero[q_]
                if len(common) < r - 2:
                    continue
                if rank_q([gens[j] for j in common]) != r - 2:
                    continue
                h = [s[p] * b_ - s[q_] * a_ for a_, b_ in zip(H[p], H[q_])]
                new.append(h)
        H = [H[i] for i in Pp + Z] + new
        processed.append(gi)
    out = []
    seen = set()
    for h in H:
        hn = normalize(h)
        if hn not in seen:
            seen.add(hn)
            out.append(list(hn))
    for h in out:
        assert all(dot(h, g) >= 0 for g in gens)
    return out

# ---------------------------------------------------------------- B2 with certificates


def ontic_certificate(T, D, E):
    """T1a's hypotheses for the native model: rank D = rank T and rank E = rank T, with
    T = D E^T checked by exact substitution."""
    for i in range(len(T)):
        for k in range(len(T[0])):
            assert sum(a * b for a, b in zip(D[i], E[k])) == T[i][k]
    rT = rank_q(T)
    return rank_q(D) == rT and rank_q(E) == rT


def b2_cert(T, readouts, D=None, E=None, cap=CAP_DIM, force_lp=False):
    """Simplex embeddability (B2) with an exact certificate.
    Returns (status, how, data): status 'holds' | 'fails' | 'undecided'.
    'holds' by the native model (T1a ranks) or by an explicit embedding from the facet linear
    program, checked by exact substitution; 'fails' by a Farkas vector of the facet linear
    program, checked by exact substitution."""
    if D is not None and not force_lp and ontic_certificate(T, D, E):
        return 'holds', 'ontic', None
    rT = rank_q(T)
    if cap is not None and rT > cap:
        return 'undecided', 'dimension %d' % rT, None
    states, effects, unit, r = gpt(T, readouts)
    if r == 1:
        # one operational state: the one-point carrier embeds it
        return 'holds', 'dimension 1', None
    HS = facets(states)
    HE = facets(effects + [unit])
    dot = lambda h, g: sum(a * b for a, b in zip(h, g))
    nv = len(HE) * len(HS)
    A, bb = [], []
    for a_ in range(r):
        for b_ in range(r):
            A.append([HE[k][a_] * HS[l][b_] for k in range(len(HE)) for l in range(len(HS))])
            bb.append(Fr(1) if a_ == b_ else Fr(0))
    st, sol = lp_solve_cg(A, bb)
    if st == 'feasible':
        # explicit embedding: carrier (k, l) with sigma_kl > 0 and HE_k . u > 0
        carrier = [(k, l) for k in range(len(HE)) for l in range(len(HS))
                   if sol[k * len(HS) + l] != 0]
        mu = []
        for s in states:
            mu.append([sol[k * len(HS) + l] * dot(HE[k], unit) * dot(HS[l], s)
                       for (k, l) in carrier])
        xi = []
        for f in effects:
            row = []
            for (k, l) in carrier:
                hu = dot(HE[k], unit)
                if hu == 0:
                    assert dot(HE[k], f) == 0
                    row.append(Fr(0))
                else:
                    row.append(dot(HE[k], f) / hu)
            xi.append(row)
        ok = all(x >= 0 for m in mu for x in m) and all(sum(m) == 1 for m in mu) and \
            all(0 <= x <= 1 for row in xi for x in row) and \
            all(sum(a * c for a, c in zip(mu[i], xi[k])) == T[i][k]
                for i in range(len(T)) for k in range(len(T[0])))
        assert ok, 'embedding certificate failed exact substitution'
        return 'holds', 'facet-LP embedding (carrier %d)' % len(carrier), (carrier, mu, xi)
    # Farkas: Y (r x r) with <Y, HE_k (x) HS_l> >= 0 for all k, l and trace Y < 0
    Y = [[sol[a_ * r + b_] for b_ in range(r)] for a_ in range(r)]
    ok = all(sum(Y[a_][b_] * HE[k][a_] * HS[l][b_] for a_ in range(r) for b_ in range(r)) >= 0
             for k in range(len(HE)) for l in range(len(HS))) and \
        sum(Y[a_][a_] for a_ in range(r)) < 0
    assert ok, 'Farkas certificate failed exact substitution'
    return 'fails', 'facet-LP Farkas (dimension %d, %d x %d facets)' % (r, len(HE), len(HS)), Y

# ---------------------------------------------------------------- fragments


class Frag:
    """A fragment with a native classical model on a finite configuration set X: preparation
    laws D (rows on X) and readouts (lists of response vectors on X). T = D E^T."""

    def __init__(self, name, D, readouts, prov='generated'):
        self.name, self.prov = name, prov
        self.D = [list(d) for d in D]
        self.E, self.ro = [], []
        for ro in readouts:
            idx = []
            for e in ro:
                idx.append(len(self.E))
                self.E.append(list(e))
            self.ro.append(idx)
        self.T = [[sum(a * b for a, b in zip(d, e)) for e in self.E] for d in self.D]
        self._rank = None

    def rank(self):
        if self._rank is None:
            self._rank = rank_q(self.T)
        return self._rank

    def theory(self):
        return P.Theory(self.name, self.T, self.ro, self.D, self.E)


def is_sharp(ro, E):
    return all(x in (0, 1) for k in ro for x in E[k])


def pair_status(fr):
    """'all-compatible' | ('incompatible', i, j) | 'undecided'. Exact.
    Dimension 1: every pair is compatible. With rank D = |X| the effects are functions on X and
    (o) a readout whose effects are each supported on one point, or (i) a sharp readout of which every readout is a post-processing makes every pair compatible;
    (ii) two sharp readouts are incompatible iff no readout has each effect supported in one cell
    of their common refinement. Otherwise the theory's own joint-measurability LP
    (oi_access.compatible) decides each pair, for fragments with at most 40 readouts, and for
    larger ones the pairs among the five sharpest readouts."""
    th = fr.theory()
    if fr.rank() == 1:
        return 'all-compatible'
    nX = len(fr.D[0]) if fr.D is not None else 0
    E = fr.E
    full = fr.D is not None and rank_q(fr.D) == nX
    if full:
        # a readout each of whose effects is supported on one point: every point indicator is a
        # coarse-graining of it, so every readout is a post-processing of it
        for ro in fr.ro:
            if all(sum(1 for x in range(nX) if E[k][x] != 0) <= 1 for k in ro):
                return 'all-compatible'
        for ro in fr.ro:
            if not is_sharp(ro, E):
                continue
            blocks = [frozenset(x for x in range(nX) if E[k][x] == 1) for k in ro]
            blocks = [b for b in blocks if b]
            if all(all(len(set(E[k][x] for x in b)) == 1 for b in blocks) for ro2 in fr.ro
                   for k in ro2):
                return 'all-compatible'
        sharp = [i for i, ro in enumerate(fr.ro) if is_sharp(ro, E)]
        for i, j in combinations(sharp, 2):
            cell = {}
            for x in range(nX):
                a = next(k for k in fr.ro[i] if E[k][x] == 1)
                b = next(k for k in fr.ro[j] if E[k][x] == 1)
                cell[x] = (a, b)
            ok = any(all(len({cell[x] for x in range(nX) if E[k][x] != 0}) <= 1 for k in ro)
                     for ro in fr.ro)
            if not ok:
                return ('incompatible', i, j)
    if len(fr.ro) > 40:
        # too many readouts for every pair: the linear program is tried on the pairs of the
        # sharpest readouts (most entries in {0, 1}) only; an infeasible one decides
        # 'incompatible', and otherwise the pairs stay undecided
        sharp_score = lambda i: -sum(1 for k in fr.ro[i] for x in E[k] if x in (0, 1)) \
            if E is not None else 0
        order = sorted(range(len(fr.ro)), key=sharp_score)[:5]
        for i, j in combinations(order, 2):
            if not P.compatible(th, [i, j]):
                return ('incompatible', i, j)
        return 'undecided'
    for i, j in combinations(range(len(fr.ro)), 2):
        if not P.compatible(th, [i, j]):
            return ('incompatible', i, j)
    return 'all-compatible'


def label_of(acc, cap_rank, exts, b2acc=None):
    """Decision rule of plan section 6 on the accessible fragment acc, the rank of the capped
    fragment (same preparations, every readout within the caps) and the register extensions
    exts (list of (fragment, its capped rank)). Returns (label, info dict)."""
    info = {}
    info['dim'] = acc.rank()
    # cap_rank None: N2 not evaluated, which is admissible only where B2 holds (the label
    # then does not depend on N2); a failing B2 with N2 unevaluated is an error
    info['N2'] = None if cap_rank is None else acc.rank() == cap_rank
    if acc.rank() > CAP_DIM:
        # above the cap (plan section 5) the label is undecided; the cheap ontic certificate
        # and N2 are recorded, since either excludes the nonclassical label
        b = b2acc if b2acc is not None else (
            ('holds', 'ontic', None) if acc.D is not None and
            ontic_certificate(acc.T, acc.D, acc.E) else ('undecided', 'dimension %d' % acc.rank()))
        info['B2'] = b[:2]
        info['can_be_nonclassical'] = b[0] != 'holds' and info['N2'] is not False
        return 'undecided', info
    b = b2acc if b2acc is not None else b2_cert(acc.T, acc.ro, acc.D, acc.E)
    info['B2'] = b[:2]
    if b[0] == 'holds':
        ps = pair_status(acc)
        info['pairs'] = ps
        if ps == 'all-compatible':
            return 'classical', info
        if ps == 'undecided':
            info['can_be_nonclassical'] = False   # B2 holds
            return 'undecided', info
        return 'noncontextual-incompatible', info
    if b[0] == 'undecided':
        info['can_be_nonclassical'] = info['N2']
        return 'undecided', info
    assert info['N2'] is not None and exts is not None, 'B2 fails with N2 or N3 unevaluated'
    # N3, with operational closure enforced at every register size (owner decision): at each
    # extension the closure (its rank equals its capped rank) is checked first; N1 (B2) is
    # evaluated at every size where closure holds and the dimension is within the cap. A size
    # where closure fails cannot carry the nonclassical label, so N1 is not evaluated there.
    n3 = []
    for ext, extcap in exts:
        if ext.rank() != extcap:
            n3.append(('closure fails', ext.rank(), extcap))
            continue
        be = b2_cert(ext.T, ext.ro, ext.D, ext.E)
        n3.append((be[0], ext.rank(), extcap))
    info['N3'] = n3
    n3ok = all(s == 'fails' and r == acc.rank() and rc == r for s, r, rc in n3)
    info['N3ok'] = n3ok
    info['N1cert'] = b[1]
    if info['N2'] and n3ok:
        return 'nonclassical', info
    return 'restricted-artifact', info


def descent(fr):
    """Native preparation descent (rank D = rank T): the plan's diagnostic."""
    return rank_q(fr.D) == fr.rank()

# ---------------------------------------------------------------- control fragments


def rebit_table():
    """Six rebit states at 0, 60, ..., 300 degrees; measurements along 0, 120, 240 degrees,
    outcome 0 along the axis: p = (1 + cos(theta - phi)) / 2, exact."""
    cosd = {0: Fr(1), 60: Fr(1, 2), 120: Fr(-1, 2), 180: Fr(-1), 240: Fr(-1, 2), 300: Fr(1, 2)}
    T = []
    for k in range(6):
        row = []
        for t in range(3):
            p0 = (1 + cosd[(60 * k - 120 * t) % 360]) / 2
            row += [p0, 1 - p0]
        T.append(row)
    return T


def rebit_native():
    """Native deterministic model: Lambda = outcome triples, product preparations."""
    T = rebit_table()
    lam = list(product((0, 1), repeat=3))
    D = []
    for k in range(6):
        D.append([T[k][0 + l[0]] * T[k][2 + l[1]] * T[k][4 + l[2]] for l in lam])
    ros = [[[Fr(1) if l[t] == b else Fr(0) for l in lam] for b in (0, 1)] for t in range(3)]
    return Frag('rebit-native', D, ros, prov='supplied')


class TabFrag(Frag):
    """A fragment given by its table only (no native model)."""

    def __init__(self, name, T, ro):
        self.name, self.prov = name, 'supplied'
        self.T, self.ro = T, ro
        self.D = self.E = None
        self._rank = None

    def theory(self):
        return P.Theory(self.name, self.T, self.ro)


def class_C_points(M, k, omit_full=False):
    """Class C with supplied point preparations: the 2^M points of the system; readouts the
    register's view after moving in a set T of at most k system cells (register ready at zero),
    one readout per moved-in set (sum_{s <= k} C(M, s) readouts). omit_full drops the readouts of
    sets of size k (the K-HIDDEN enumerator variant)."""
    X = list(product((0, 1), repeat=M))
    D = [[Fr(1) if l == i else Fr(0) for l in range(len(X))] for i in range(len(X))]
    return Frag('C(M=%d,k=%d,points)' % (M, k), D, C_readouts(M, k, omit_full), prov='supplied')


def C_readouts(M, k, omit_full=False, noise=None):
    """Readouts of class C at register size k: one per moved-in set T, |T| <= min(k, M).
    noise(m) gives the law of the m ready register cells left in register positions, as a dict
    pattern -> probability (None: count zero)."""
    X = list(product((0, 1), repeat=M))
    ros = []
    for s in range(min(k, M) + 1):
        if omit_full and s == k:
            continue
        for T in combinations(range(M), s):
            pats = noise(k - s) if noise is not None else {(0,) * (k - s): Fr(1)}
            ro = []
            for v in product((0, 1), repeat=s):
                for z, pz in sorted(pats.items()):
                    if pz == 0:
                        continue
                    ro.append([pz if tuple(x[c] for c in T) == v else Fr(0) for x in X])
            ros.append(ro)
    return ros


def C_effect_count(M, k):
    """The count fixed by the class definition: moved-in system-cell sets of size <= k."""
    return sum(comb(M, s) for s in range(min(k, M) + 1))


def check_effects(passed, enumerated, count):
    """K-HIDDEN checker: the set passed to the battery must equal the full enumeration, and the
    enumeration must have the count fixed by the class definition."""
    key = lambda ros: sorted(tuple(tuple(e) for e in ro) for ro in ros)
    return len(enumerated) == count and key(passed) == key(enumerated)


def k_rebit():
    T = rebit_table()
    ro = [[0, 1], [2, 3], [4, 5]]
    vals = {x for r in T for x in r}
    c1 = vals <= {Fr(0), Fr(1, 4), Fr(3, 4), Fr(1)}
    mix = lambda ks: [sum(T[k][j] for k in ks) / len(ks) for j in range(6)]
    c2 = mix([0, 3]) == mix([1, 4]) == mix([2, 5]) and mix([0, 2, 4]) == mix([1, 3, 5])
    c3 = all(sum(T[k][2 * t] for t in range(3)) / 3 == Fr(1, 2) for k in range(6))
    fr = TabFrag('rebit', T, ro)
    b = b2_cert(T, ro)
    A = sum(T[(2 * t + 3 * bb) % 6][2 * t + bb] for t in range(3) for bb in (0, 1)) / 6
    lab, info = label_of(fr, fr.rank(), [(fr, fr.rank())], b2acc=b)
    ok = c1 and c2 and c3 and b[0] == 'fails' and A == 1 and A > Fr(5, 6) and lab == 'nonclassical'
    return ok, 'values in {0,1/4,3/4,1}=%s ; preparation equivalences=%s ; measurement ' \
        'equivalence=%s ; B2=%s (%s) ; A=%s > 5/6 ; label=%s' % (c1, c2, c3, b[0], b[1], A, lab)


def k_rebit_native():
    fr = rebit_native()
    same = fr.T == rebit_table()
    rD, rT = rank_q(fr.D), fr.rank()
    lab, info = label_of(fr, fr.rank(), [(fr, fr.rank())])
    ok = same and rD == 6 and rT == 3 and not descent(fr) and lab == 'nonclassical'
    return ok, 'table equal to K-REBIT=%s ; rank D=%d rank T=%d native descent=%s ; B2=%s (%s) ; ' \
        'label=%s' % (same, rD, rT, 'holds' if descent(fr) else 'fails', info['B2'][0],
                      info['B2'][1], lab)


def k_rebit_stab():
    # |0>, |1>, |+>, |->; Z and X, outcome 0 along the axis
    T = [[Fr(1), Fr(0), Fr(1, 2), Fr(1, 2)], [Fr(0), Fr(1), Fr(1, 2), Fr(1, 2)],
         [Fr(1, 2), Fr(1, 2), Fr(1), Fr(0)], [Fr(1, 2), Fr(1, 2), Fr(0), Fr(1)]]
    fr = TabFrag('rebit-stab', T, [[0, 1], [2, 3]])
    b = b2_cert(T, fr.ro)
    lab, info = label_of(fr, fr.rank(), [(fr, fr.rank())], b2acc=b)
    return lab == 'noncontextual-incompatible' and b[0] == 'holds', \
        'B2=%s (%s) ; Z, X compatible=%s ; label=%s' % (b[0], b[1], P.compatible(fr.theory(), [0, 1]),
                                                       lab)


def C_points_label(M, k):
    """Class C with supplied point preparations: accessible at k, capped rank (k + 2 cells and two
    gate times read every set of at most 2(k + 2) cells), extensions k + 1, k + 2."""
    acc = class_C_points(M, k)
    capf = Frag('cap', acc.D, C_readouts(M, min(M, 2 * (k + 2))))
    exts = []
    for kk in (k + 1, k + 2):
        e = class_C_points(M, kk)
        exts.append((e, capf.rank()))
    return label_of(acc, capf.rank(), exts)


def k_artifact():
    lab, info = C_points_label(2, 1)
    b_k2 = b2_cert(class_C_points(2, 2).T, class_C_points(2, 2).ro,
                   class_C_points(2, 2).D, class_C_points(2, 2).E)
    ok = lab == 'restricted-artifact' and info['B2'][0] == 'fails' and b_k2[0] == 'holds'
    return ok, 'B2 at k=1: %s (%s) ; B2 at k=2: %s (%s) ; N2=%s ; label=%s' % (
        info['B2'][0], info['B2'][1], b_k2[0], b_k2[1], info['N2'], lab)


def k_hidden():
    M, k = 2, 2
    count = C_effect_count(M, k)
    full = C_readouts(M, k)
    fr = class_C_points(M, k)
    acc1 = check_effects(fr_readouts(fr), full, count)
    lab1, _ = C_points_label(M, k)
    # (ii) the two-cell readout removed from the set passed to the battery
    passed = [ro for ro in full if not (len(ro) == 4 and all(sum(e) == 1 for e in ro))]
    acc2 = check_effects(passed, full, count)
    frm = Frag('C(M=2,k=2) minus two-cell readout', fr.D, passed, prov='supplied')
    b_alone = b2_cert(frm.T, frm.ro, frm.D, frm.E)
    # (iii) an enumerator variant that omits the two-cell readout
    variant = C_readouts(M, k, omit_full=True)
    acc3 = check_effects(variant, variant, count)
    ok = acc1 and lab1 == 'classical' and not acc2 and b_alone[0] == 'fails' and not acc3
    return ok, 'closed-form count %d ; (i) full set accepted=%s label=%s ; (ii) two-cell readout ' \
        'removed: accepted=%s, battery alone B2=%s ; (iii) enumerator variant count %d accepted=%s' % (
            count, acc1, lab1, acc2, b_alone[0], len(variant), acc3)


def fr_readouts(fr):
    return [[fr.E[k] for k in ro] for ro in fr.ro]


def k_hidim():
    X3 = list(product((0, 1), repeat=3))
    D = [[Fr(1) if l == i else Fr(0) for l in range(8)] for i in range(8)]
    full = [[[Fr(1) if X3[l] == v else Fr(0) for l in range(8)] for v in X3]]
    f3 = Frag('three bits, full readout', D, full, prov='supplied')
    b3 = b2_cert(f3.T, f3.ro, cap=None, force_lp=True)
    # square bit (x) classical trit
    sq = P.square_bit().T
    T = []
    for s in range(4):
        for t in range(3):
            T.append([sq[s][a] * (1 if t == j else 0) for a in range(4) for j in range(3)])
    ro = [[a * 3 + j for a in (0, 1) for j in range(3)], [a * 3 + j for a in (2, 3) for j in range(3)]]
    b9 = b2_cert(T, ro, cap=None, force_lp=True)
    ok = rank_q(f3.T) == 8 and b3[0] == 'holds' and rank_q(T) == 9 and b9[0] == 'fails'
    return ok, 'three bits dim %d: %s (%s) ; square bit x trit dim %d: %s (%s)' % (
        rank_q(f3.T), b3[0], b3[1], rank_q(T), b9[0], b9[1])

# ---------------------------------------------------------------- T1c search


def t1c_family():
    """|Lambda| in {3, 4}; two to four distinct preparations, each uniform on a nonempty subset
    of Lambda; two or three distinct nontrivial binary measurements {S, Lambda - S}; one
    representative per orbit under relabelling of Lambda (lexicographically least image)."""
    out = []
    for n in (3, 4):
        L = range(n)
        subs = [frozenset(c) for r in range(1, n + 1) for c in combinations(L, r)]
        meas = []
        for r in range(1, n):
            for c in combinations(L, r):
                Sx = frozenset(c)
                m = frozenset([Sx, frozenset(L) - Sx])
                if m not in meas:
                    meas.append(m)
        perms = list(permutations(L))
        seen = set()
        for npp in (2, 3, 4):
            for Pp in combinations(subs, npp):
                for nm in (2, 3):
                    for Mm in combinations(meas, nm):
                        key = None
                        for p in perms:
                            PP = tuple(sorted(tuple(sorted(p[i] for i in s)) for s in Pp))
                            MM = tuple(sorted(tuple(sorted(tuple(sorted(p[i] for i in s))
                                                           for s in m)) for m in Mm))
                            kk = (PP, MM)
                            if key is None or kk < key:
                                key = kk
                        if key not in seen:
                            seen.add(key)
                            out.append((n, key))
    return out


def t1c_frag(n, key):
    PP, MM = key
    D = [[Fr(1, len(s)) if l in s else Fr(0) for l in range(n)] for s in PP]
    ros = [[[Fr(1) if l in blk else Fr(0) for l in range(n)] for blk in m] for m in MM]
    return Frag('T1c', D, ros, prov='supplied')

# ---------------------------------------------------------------- class C (search family)


def group_marg(kind, n, m):
    """Law of m cells drawn from an exchangeable group of n cells: kind ('const', v),
    ('count', c) (uniform over configurations with exactly c ones) or ('iid',) (uniform)."""
    out = {}
    for w in product((0, 1), repeat=m):
        j = sum(w)
        if kind[0] == 'const':
            p = Fr(1) if all(b == kind[1] for b in w) else Fr(0)
        elif kind[0] == 'count':
            c = kind[1]
            p = Fr(comb(n - m, c - j), comb(n, c)) if 0 <= c - j <= n - m else Fr(0)
        else:
            p = Fr(1, 2 ** m)
        out[w] = p
    return out


def fill_system(groups, M):
    """Every system law obtained by placing, in the M system positions, cells drawn from the
    exchangeable groups [(kind, n)], all placements."""
    X = list(product((0, 1), repeat=M))
    laws = set()
    G = len(groups)
    for asg in product(range(G), repeat=M):
        cnt = [asg.count(g) for g in range(G)]
        if any(cnt[g] > groups[g][1] for g in range(G)):
            continue
        margs = [group_marg(groups[g][0], groups[g][1], cnt[g]) for g in range(G)]
        pos = [[i for i in range(M) if asg[i] == g] for g in range(G)]
        law = []
        for x in X:
            p = Fr(1)
            for g in range(G):
                p *= margs[g][tuple(x[i] for i in pos[g])]
            law.append(p)
        laws.add(tuple(law))
    return laws


def ready_kind(law, k):
    if law == 'Z':
        return ('const', 0)
    if law == 'U':
        return ('iid',)
    return ('count', law[1])


def C_preps(M, k, law, form):
    """Generated preparations of class C: system marginals of ready-product laws
    rho (x) sigma_c' (sigma_c' uniform at fixed count c' on the system, every c'), pushed by cell
    permutations (form a); and (form b) also conditioned on one actual earlier record (the
    register's view after a cell permutation moving s system cells in), propagated by a further
    cell permutation, without re-readying the register."""
    laws = set()
    rk = ready_kind(law, k)
    for cs in range(M + 1):
        laws |= fill_system([(rk, k), (('count', cs), M)], M)
        if form == 'a':
            continue
        for s in range(min(k, M) + 1):
            for js in range(s + 1):
                if not (0 <= cs - js <= M - s):
                    continue
                for jr in range(k - s + 1):
                    if law == 'Z':
                        if jr != 0:
                            continue
                        A = (('const', 0), s)
                    elif law == 'U':
                        A = (('iid',), s)
                    else:
                        c = law[1]
                        if not (0 <= c - jr <= s and jr <= c):
                            continue
                        A = (('count', c - jr), s)
                    groups = [(('const', 0), k - js - jr), (('const', 1), js + jr), A,
                              (('count', cs - js), M - s)]
                    groups = [g for g in groups if g[1] > 0]
                    laws |= fill_system(groups, M)
    return sorted(laws)


def C_noise(law, kk):
    """Law of the m ready register cells left in register positions (register of kk cells)."""
    def f(m):
        if law == 'Z':
            return {(0,) * m: Fr(1)}
        if law == 'U':
            return group_marg(('iid',), kk, m)
        return {w: p for w, p in group_marg(('count', law[1]), kk, m).items() if p}
    return f


def C_frag(M, k, law, preps, kk=None):
    kk = k if kk is None else kk
    return Frag('C', preps, C_readouts(M, kk, noise=C_noise(law, kk)))


def law_name(law):
    return 'count-zero' if law == 'Z' else ('uniform' if law == 'U' else 'count %d' % law[1])


def C_cost_bits(law, k):
    """R3: relative entropy of the register law against the uniform law, in bits:
    k for count zero, k - log2 C(k, c) for uniform at count c, 0 for uniform."""
    from math import log2
    if law == 'Z':
        return '%.3f (= %d)' % (k, k)
    if law == 'U':
        return '0.000'
    return '%.3f (= %d - log2 %d)' % (k - log2(comb(k, law[1])), k, comb(k, law[1]))


def run_class_C(out, budget):
    res = []
    for k in (1, 2, 3):
        for M in range(1, 6 - k + 1):
            for law in ['Z'] + [('F', c) for c in range(1, k + 1)] + ['U']:
                for form in ('a', 'b'):
                    t0 = time.time()
                    preps = C_preps(M, k, law, form)
                    acc = C_frag(M, k, law, preps)
                    enum = C_readouts(M, k, noise=C_noise(law, k))
                    hid = check_effects(fr_readouts(acc), enum, C_effect_count(M, k))
                    capr = rank_q(preps)  # capped: every set of <= 2(k+2) >= M cells is read
                    exts = [(C_frag(M, k, law, preps, kk=kk), capr) for kk in (k + 1, k + 2)]
                    lab, info = label_of(acc, capr, exts) if hid else ('rejected', {})
                    res.append(dict(cls='C', M=M, k=k, law=law, form=form, label=lab, info=info,
                                    nprep=len(preps), neff=len(acc.E), nro=len(acc.ro),
                                    rD=rank_q(preps), hid=hid, desc=descent(acc),
                                    secs=time.time() - t0))
                    out('C ring N=%d M=%d k=%d readiness=%s form=%s: generated preparations %d (rank %d), '
                        'readouts %d (count fixed by the class %d, K-HIDDEN %s), effects %d :: '
                        'dim %d, B2=%s (%s), N2=%s%s :: label=%s [R3 %s bits; %.1fs]' % (
                            M + k, M, k, law_name(law), form, len(preps), rank_q(preps),
                            len(acc.ro), C_effect_count(M, k), 'accepted' if hid else 'REJECTED',
                            len(acc.E), info.get('dim', 0), info.get('B2', ('-', '-'))[0],
                            info.get('B2', ('-', '-'))[1], info.get('N2'),
                            (' ; N3 ' + str(info['N3'])) if 'N3' in info else '', lab,
                            C_cost_bits(law, k), time.time() - t0))
                    budget()
    return res

# ---------------------------------------------------------------- class U (search family)


def U_readouts(nO, r):
    """Class U, register Fin nO ready uniformly on R (|R| = r), system X = two bits, every
    bijection of O x X available. A readout is the register value after one bijection applied
    to R x {x}: its outcome-o effect is n[o][x] / r, where n[o][x] counts the points of R x {x}
    sent into {o} x X. The achievable matrices are exactly those with column sums r and row sums
    at most |X| = 4 (each target point is hit once). One readout per matrix up to relabelling
    of outcomes, zero rows dropped."""
    comps = [c for c in product(range(r + 1), repeat=nO) if sum(c) == r]
    seen = set()
    ros = []
    for cols in product(comps, repeat=4):
        rows = [tuple(cols[x][o] for x in range(4)) for o in range(nO)]
        if any(sum(rw) > 4 for rw in rows):
            continue
        key = tuple(sorted(rw for rw in rows if any(rw)))
        if key in seen:
            continue
        seen.add(key)
        ros.append([[Fr(v, r) for v in rw] for rw in key])
    return ros


def U_preps(nO, r, form):
    """Form (a): system marginals of rho_R (x) uniform(X) pushed by a bijection: uniform on a
    subset S of O x X with |S| = 4r, marginal n_x / 4r with 0 <= n_x <= nO (mixtures lie in the
    convex hull and change no rank, embedding or compatibility). Form (b): (a) conditioned on
    one actual register outcome o (uniform on S intersected with {o} x X, of size m) and
    propagated by a further bijection: n_x / m with 0 <= n_x <= min(nO, m); m ranges over the
    sizes that occur, max(1, 4r - 4(nO - 1)) <= m <= min(4, 4r)."""
    laws = set()

    def add(m):
        for n in product(range(min(nO, m) + 1), repeat=4):
            if sum(n) == m:
                laws.add(tuple(Fr(v, m) for v in n))
    add(4 * r)
    if form == 'b':
        for m in range(max(1, 4 * r - 4 * (nO - 1)), min(4, 4 * r) + 1):
            add(m)
    return sorted(laws)


def run_class_U(out, budget):
    from math import log2
    res = []
    for nO in (2, 3, 4):
        for r in range(1, nO + 1):
            for form in ('a', 'b'):
                t0 = time.time()
                preps = U_preps(nO, r, form)
                enum = U_readouts(nO, r)
                acc = Frag('U', preps, enum)
                hid = check_effects(fr_readouts(acc), enum, len(enum))
                rD = rank_q(preps)
                # rank T_cap <= rank D, so N2 holds when the accessible rank equals rank D
                capr = rD if acc.rank() == rD else None
                lab, info = label_of(acc, capr, None)
                res.append(dict(cls='U', nO=nO, r=r, form=form, label=lab, info=info,
                                nprep=len(preps), nro=len(acc.ro), neff=len(acc.E), rD=rD,
                                hid=hid, desc=descent(acc), secs=time.time() - t0))
                out('U |O|=%d |R|=%d form=%s: generated preparations %d (rank %d), readouts %d (count of the '
                    'closure under every bijection, K-HIDDEN %s), effects %d :: dim %d, B2=%s (%s), '
                    'N2=%s, pairs %s :: label=%s [R3 %.3f bits = log2(%d/%d); %.1fs]' % (
                        nO, r, form, len(preps), rD, len(acc.ro),
                        'accepted' if hid else 'REJECTED', len(acc.E), info['dim'],
                        info['B2'][0], info['B2'][1], info['N2'], fmt_pairs(info.get('pairs')),
                        lab, log2(nO / r), nO, r, time.time() - t0))
                budget()
    return res


def fmt_pairs(ps):
    if ps is None:
        return 'n/a'
    if isinstance(ps, tuple):
        return 'incompatible pair (readouts %d, %d)' % (ps[1], ps[2])
    return ps

# ---------------------------------------------------------------- class S (search family)

# Representative readiness subspaces, in the cell coordinates (u, p) (one cell) and
# (u1, p1, u2, p2) (two cells), one per symplectic class; the verdict is confined to these.
S_REPS = [
    (1, 'dim 0', []),
    (1, 'dim 1 (isotropic)', [(0, 1)]),
    (1, 'dim 2', [(1, 0), (0, 1)]),
    (2, 'dim 0', []),
    (2, 'dim 1', [(0, 1, 0, 0)]),
    (2, 'dim 2 isotropic (Lagrangian)', [(0, 1, 0, 0), (0, 0, 0, 1)]),
    (2, 'dim 2 symplectic', [(1, 0, 0, 0), (0, 1, 0, 0)]),
    (2, 'dim 3', [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 0, 1)]),
    (2, 'dim 4', [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]),
]


def span_elems(basis, q, n):
    out = set()
    for cs in product(range(q), repeat=len(basis)):
        out.add(tuple(sum(c * b[i] for c, b in zip(cs, basis)) % q for i in range(n)))
    return out if basis else {tuple([0] * n)}


def mat_pow(A, t, q):
    n = len(A)
    Mx = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    for _ in range(t):
        Mx = P.matmul(A, Mx, q)
    return Mx


def S_instance(q, c, W):
    """Class S on the native ring leap (waveRule 1 4 q 1) (system Z_q^8, coordinates
    prev_i = 2i, cur_i = 2i + 1), register cells (u_j, p_j) ready uniformly on the subspace W,
    the gate u_j += cur_0 then prev_0 += p_j at cell j's gate time. p_j is never changed; u_j
    ends as u_j + cur_0(A^{s_j} s) + (terms in p); the system ends as A^t s + (terms in p).
    Reading the whole register therefore determines, and is a post-processing of, the coset of
    K = {s : C s in W_0}, C the rows e_cur0 A^{s_j}, W_0 = {u : (u, 0) in W}. Effects: the
    indicators of the cosets of K for every schedule (gate times distinct, taken mod the period,
    A^period = 1). Preparations: form (a), the system marginal of the pushed ready-product law,
    is uniform (the system part s -> A^t s + B p is onto); form (b) conditions on the register
    reading of one schedule, giving every coset of K, propagated by the ring: every coset of
    A^t K. Ranks by character counting: preparations span the characters Xi_P (annihilators of
    the A^t K, and the trivial one), effects Xi_E (annihilators of the K), and
    rank D = |Xi_P|, rank E = |Xi_E|, rank T = |Xi_P & Xi_E|."""
    A = P.ring_step(4, q)
    n = 8
    I = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    pw = [I]
    while True:
        nx = P.matmul(A, pw[-1], q)
        if nx == I:
            break
        pw.append(nx)
    per = len(pw)
    Wel = span_elems(W, q, 2 * c)
    W0 = [tuple(w[2 * j] for j in range(c)) for w in Wel if all(w[2 * j + 1] == 0 for j in range(c))]
    W0perp = [eta for eta in product(range(q), repeat=c)
              if all(sum(a * b for a, b in zip(eta, w)) % q == 0 for w in W0)]
    if c == 1:
        scheds = [(s,) for s in range(per)]
    else:
        scheds = [(s1, s2) for s1 in range(per) for s2 in range(per) if s1 != s2]
    Kperps = []
    for sc in scheds:
        Crows = [pw[s][1] for s in sc]       # row cur_0 of A^s
        Kp = frozenset(tuple(sum(e * Cr[i] for e, Cr in zip(eta, Crows)) % q for i in range(n))
                       for eta in W0perp)
        Kperps.append(Kp)
    XiE = set().union(*Kperps)
    Ainv = [pw[(per - t) % per] for t in range(per)]   # A^{-t}
    XiP_b = {tuple([0] * n)}
    for Kp in set(Kperps):
        for t in range(per):
            for xi in Kp:
                XiP_b.add(tuple(sum(xi[k] * Ainv[t][k][i] for k in range(n)) % q for i in range(n)))
    return dict(A=A, per=per, scheds=scheds, Kperps=Kperps, XiE=XiE, XiP_b=XiP_b, W0=W0,
                pw=pw)


def S_native(q, inst, form):
    """The explicit native model of an S instance on Lambda = Z_q^8 (used for q = 2, 256
    points): preparations the uniform laws on every coset of every A^t K (form b) or the
    uniform law (form a), readouts the coset partitions of every K. Its ranks are compared with
    the character count, and its table decides the pairs."""
    n = 8
    pts = list(product(range(q), repeat=n))
    idx = {x: i for i, x in enumerate(pts)}

    def cosets(Kp):
        # cosets of K = annihilator of the character set Kp: classes of x -> (xi . x)_xi
        cls = {}
        for x in pts:
            key = tuple(sum(a * b for a, b in zip(xi, x)) % q for xi in sorted(Kp))
            cls.setdefault(key, []).append(idx[x])
        return [cls[k] for k in sorted(cls)]
    ros, seen = [], set()
    for Kp in inst['Kperps']:
        if Kp in seen:
            continue
        seen.add(Kp)
        ros.append([[Fr(1) if i in set(cl) else Fr(0) for i in range(len(pts))]
                    for cl in cosets(Kp)])
    D = [[Fr(1, len(pts))] * len(pts)]
    if form == 'b':
        rows = set()
        pw, per = inst['pw'], inst['per']
        for Kp in seen:
            for t in range(per):
                Ainv = pw[(per - t) % per]
                Kt = frozenset(tuple(sum(xi[k] * Ainv[k][i] for k in range(n)) % q
                                     for i in range(n)) for xi in Kp)
                for cl in cosets(Kt):
                    rows.add(tuple(Fr(1, len(cl)) if i in set(cl) else Fr(0)
                                   for i in range(len(pts))))
        D += [list(r) for r in sorted(rows)]
    return Frag('S-native', D, ros)


def run_class_S(out, budget):
    res = []
    for q in (2, 3, 5):
        for (c, name, W) in S_REPS:
            inst = S_instance(q, c, W)
            for form in ('a', 'b'):
                t0 = time.time()
                XiP = {tuple([0] * 8)} if form == 'a' else inst['XiP_b']
                XiE = inst['XiE']
                rD, rE, rT = len(XiP), len(XiE), len(XiP & XiE)
                ontic = rD == rT == rE
                n_ro = len(set(inst['Kperps']))
                info = dict(dim=rT, rD=rD, rE=rE)
                if rT == 1:
                    lab = 'classical'
                    info['B2'] = ('holds', 'dimension 1')
                    info['N2'] = True
                elif ontic:
                    info['B2'] = ('holds', 'T1a ranks (character count)')
                    info['N2'] = True   # rank T_cap <= rank D = rank T
                    if rT > CAP_DIM:
                        lab = 'undecided'
                        info['can_be_nonclassical'] = False
                    else:
                        lab = None
                else:
                    lab = None
                if q == 2:
                    # explicit native model: its ranks must equal the character count
                    fr = S_native(q, inst, form)
                    ex = (rank_q(fr.D), fr.rank(), rank_q(fr.E))
                    assert ex == (rD, rT, rE), 'character count disagrees with the native model'
                    info['native_check'] = ex
                    if lab is None:
                        lab, inf2 = label_of(fr, rank_q(fr.D) if fr.rank() == rank_q(fr.D)
                                             else None, None)
                        info.update(inf2)
                assert lab is not None, 'S instance left unlabelled'
                res.append(dict(cls='S', q=q, c=c, W=name, form=form, label=lab, info=info,
                                nro=n_ro, period=inst['per'], secs=time.time() - t0))
                out('S q=%d cells=%d readiness %s (W_0 dim %d) form=%s, generated preparations: period %d, schedules %d, '
                    'readouts %d (count of the closure under the generated family) :: rank D=%d '
                    'rank E=%d dim=rank T=%d, B2=%s (%s), N2=%s :: label=%s [R3 %d log2 q bits; '
                    '%.1fs]' % (q, c, name, len(P.span_mod([w for w in inst['W0'] if any(w)], q)),
                                form, inst['per'], len(inst['scheds']), n_ro, rD, rE, rT,
                                info.get('B2', ('-', '-'))[0], info.get('B2', ('-', '-'))[1],
                                info.get('N2'), lab, 2 * c - len(W), time.time() - t0) +
                    ('' if 'native_check' not in info else
                     ' [native model on Z_2^8: ranks D, T, E = %s; pairs %s]' % (
                         info['native_check'], fmt_pairs(info.get('pairs')))))
                budget()
    return res

# ---------------------------------------------------------------- controls reused from OI-ACCESS


def reused_controls(p, lean_out):
    """K-SPEK, K-BOX, K-SPECKER, K-CLASS, K-CAP, K-IMPORT-SEMANTIC: the predecessor's control
    code, unchanged, on the predecessor's functions. K-IMPORT-STATIC reads this unit's kernel
    output: every root of the walk with zero hits (BornNat added to the forbidden list) and a
    nonzero countercontrol."""
    ctl = {}
    fmt = P.fmt
    sb = P.spekkens_bit()
    r = P.battery(sb)
    ctl['K-SPEK'] = (r['B2'][0] == 'holds' and not any(r['pairs'].values()) and
                     not r['specker_viol'] and r['eta'] == Fr(1, 2))
    p('K-SPEK %s :: %s' % ('green' if ctl['K-SPEK'] else 'RED', fmt(r)))
    bx = P.square_bit()
    r = P.battery(bx)
    smp = P.battery(P.simplex_trit())
    lp_smp = P.b2(P.simplex_trit(), force_lp=True)
    lp_spek = P.b2(P.spekkens_bit(), force_lp=True)
    ctl['K-BOX'] = (r['eta'] == Fr(1, 2) and r['B2'] == ('fails', 'facet-LP') and
                    smp['eta'] == Fr(1) and smp['B2'][0] == 'holds' and
                    lp_smp == ('holds', 'facet-LP') and lp_spek == ('holds', 'facet-LP'))
    p('K-BOX %s :: square %s :: simplex %s :: facet LP alone: simplex %s, Spekkens bit %s' % (
        'green' if ctl['K-BOX'] else 'RED', fmt(r), fmt(smp), lp_smp[0], lp_spek[0]))

    def specker_theory(full):
        X3 = list(product((0, 1), repeat=3))
        dist = [[Fr(1) if l == i else Fr(0) for l in range(8)] for i in range(8)]
        cellsets = [(0, 1), (0, 2), (1, 2), (0,), (1,), (2,)] + ([(0, 1, 2)] if full else [])
        ros = [[[Fr(1) if tuple(X3[l][c] for c in T) == v else Fr(0) for l in range(8)]
                for v in product((0, 1), repeat=len(T))] for T in cellsets]
        return P.theory_from_ontic('specker-%s' % full, dist, ros)
    sk = []
    for full in (False, True):
        ths = specker_theory(full)
        tg = [3, 4, 5]
        comp = {(i, j): P.compatible(ths, [i, j]) for i, j in combinations(tg, 2)}
        trip = P.joint_lp(ths, [P.cols_of(ths, ths.readouts[i]) for i in tg])
        sk.append((all(comp.values()), trip,
                   P.specker_violations(tg, comp, lambda t: P.joint_lp(
                       ths, [P.cols_of(ths, ths.readouts[i]) for i in t]))))
    ctl['K-SPECKER'] = (sk[0][0] and not sk[0][1] and sk[0][2] == [(3, 4, 5)] and
                        sk[1][0] and sk[1][1] and sk[1][2] == [])
    p('K-SPECKER %s :: three bits, pair readouts: singles pairwise compatible=%s, triple LP '
      'feasible=%s, flagged=%s ; with the full readout: triple LP feasible=%s, flagged=%s' % (
          'green' if ctl['K-SPECKER'] else 'RED', sk[0][0], sk[0][1], bool(sk[0][2]), sk[1][1],
          bool(sk[1][2])))
    quantsX = [lambda x: x[0], lambda x: x[1], lambda x: x[0] ^ x[1]]
    thU, tgU = P.class_U(4, 2, quantsX)
    rU = P.battery(thU, tgU)
    ctl['K-CLASS'] = P.label(rU) == 'classical'
    p('K-CLASS %s :: %s %s label=%s' % ('green' if ctl['K-CLASS'] else 'RED', thU.name, fmt(rU),
                                        P.label(rU)))
    th1, tg1 = P.class_U(2, 2, quantsX[:2])
    c1 = P.compatible(th1, tg1)
    th2, tg2 = P.class_U(4, 2, quantsX[:2])
    c2 = P.compatible(th2, tg2)
    ctl['K-CAP'] = (not c1) and c2
    p('K-CAP %s :: |O|=2 compatible=%s ; |O|=4 compatible=%s' % (
        'green' if ctl['K-CAP'] else 'RED', c1, c2))
    ki = P.k_import_semantic()
    nmaps = nok = 0
    for q in (3, 5):
        for L in (4, 6, 8):
            for arm in ('H-ISO', 'arm-A'):
                th = P.class_S(L, q, arm, tmax=400)
                a, b = P.word_check(th)
                nmaps += a
                nok += b
    ctl['K-IMPORT-SEMANTIC'] = (ki['menu_out'] == ki['menu_n'] and ki['fam_in'] == ki['fam_n']
                                and ki['f0_out'] and ki['f0_symp'] and nok == nmaps > 0)
    p('K-IMPORT-SEMANTIC %s :: L=2 ring over Z/3: generated order %d ; planted displacement menu '
      '%d/%d outside (imported-menu) ; planted on-site Fourier map symplectic=%s outside=%s ; '
      'generated family %d/%d inside ; class S readout maps equal to words in the native step '
      'and the declared gate: %d/%d' % (
          'green' if ctl['K-IMPORT-SEMANTIC'] else 'RED', ki['order'], ki['menu_out'],
          ki['menu_n'], ki['f0_symp'], ki['f0_out'], ki['fam_in'], ki['fam_n'], nok, nmaps))
    try:
        lo = open(lean_out).read().splitlines()
        st = [l for l in lo if 'K-IMPORT-STATIC ' in l]
        cc = [l for l in lo if 'K-IMPORT-STATIC-COUNTERCONTROL' in l]
        ok = (len(st) == 33 and all(l.rstrip().endswith('hits=0') for l in st) and
              len(cc) == 1 and not cc[0].rstrip().endswith('hits=0'))
    except OSError:
        ok = False
    ctl['K-IMPORT-STATIC'] = ok
    p('K-IMPORT-STATIC %s :: 33 roots (14 new, 19 predecessor), walk through types and proof '
      'bodies, forbidden Complex, InnerProductSpace, Matrix.unitaryGroup, BornNat, zero hits ; '
      'countercontrol nonzero' % ('green' if ok else 'RED'))
    return ctl


def k_tables():
    """K-TABLES: the T2 predicates (joint access iff |supp f u supp g| <= k; exclusion iff a
    record exists and the rest cannot keep g, which by the T2 theorems is |supp f| <= k and
    supp f meets supp g) reproduce all twelve predecessor tables exactly."""
    n, ok = 0, True
    for graph in ('ring', 'star'):
        for N in (4, 6, 8):
            for k in (1, 2):
                tb = P.class_C_tables(N, graph, k)
                M = N - k
                X = list(product((0, 1), repeat=M))
                quants = {'n%d' % j: (lambda j: lambda x: x[j])(j) for j in range(M)}
                quants['count'] = lambda x: sum(x)
                quants['parity'] = lambda x: sum(x) % 2
                if M >= 2:
                    quants['n0+n1'] = lambda x: x[0] + x[1]
                supp = {}
                for fn, f in quants.items():
                    supp[fn] = {c for c in range(M)
                                if any(f(x) != f(tuple(1 - x[i] if i == c else x[i]
                                                       for i in range(M))) for x in X)}
                for fn in tb['names']:
                    for gn in tb['names']:
                        je = len(supp[fn] | supp[gn]) <= k
                        ee = len(supp[fn]) <= k and bool(supp[fn] & supp[gn])
                        ok = ok and tb['joint'][(fn, gn)] == je and tb['excl'][(fn, gn)] == ee
                n += 1
    return ok and n == 12, n


def compositions(n, parts):
    """Every way of writing n as an ordered sum of len(parts) nonnegative integers."""
    if not parts:
        if n == 0:
            yield ()
        return
    if len(parts) == 1:
        yield (n,)
        return
    for i in range(n + 1):
        for rest in compositions(n - i, parts[1:]):
            yield (i,) + rest


def t2_scope(Nmax=5):
    """Scope check, not a verdict. N = k + M <= Nmax cells, register cells ready at zero, and
    the family enlarged to every count-preserving bijection w of {0,1}^N. The prepared points
    (0, x) of count c go injectively to points of count c, and any such injection extends to a
    count-preserving bijection. So w records h (the register word determines h(x)) iff the
    register words can be labelled with values of h so that, in every count class c, the x with
    h(x) = a fit into the points whose register word carries a; and w also keeps g in the rest
    iff in addition the system words carry g-labels with, per class and per label pair (a, b),
    enough points. Only the number of words of each weight carrying each label matters, so the
    check enumerates those numbers exactly (count-based feasibility): no sampling, no
    relaxation. Rows: (N, k, f, g, rule joint, joint here, rule exclusion, exclusion here)."""
    rows = []
    for N in range(2, Nmax + 1):
        for k in range(1, N):
            M = N - k
            X = list(product((0, 1), repeat=M))
            quants = {'n%d' % j: (lambda j: lambda x: x[j])(j) for j in range(M)}
            quants['count'] = lambda x: sum(x)
            quants['parity'] = lambda x: sum(x) % 2
            if M >= 2:
                quants['n0+n1'] = lambda x: x[0] + x[1]

            def label_choices(h, nwords, width_other):
                # per word weight v: relevant labels (values of h on x with count in
                # [v, v + width_other]) and every split of the C(nwords, v) words among them
                out = []
                for v in range(nwords + 1):
                    rel = sorted({h(x) for x in X if v <= sum(x) <= v + width_other})
                    out.append((rel, [cmp for cmp in compositions(comb(nwords, v), rel)]
                                if rel else [()]))
                return out

            def need(hs):
                nd = {}
                for x in X:
                    key = (sum(x),) + tuple(h(x) for h in hs)
                    nd[key] = nd.get(key, 0) + 1
                return nd

            def rec_feasible(h):
                ch = label_choices(h, k, M)
                nd = need([h])
                for pick in product(*[c[1] for c in ch]):
                    have = {}
                    for v, (rel, _) in enumerate(ch):
                        for a, cnt in zip(rel, pick[v]):
                            for c in range(v, v + M + 1):
                                have[(c, a)] = have.get((c, a), 0) + cnt * comb(M, c - v)
                    if all(have.get(kk, 0) >= vv for kk, vv in nd.items()):
                        return True
                return False

            def both_feasible(f, g):
                chf = label_choices(f, k, M)
                chg = label_choices(g, M, k)
                nd = need([f, g])
                for pf in product(*[c[1] for c in chf]):
                    mf = [dict(zip(chf[v][0], pf[v])) for v in range(k + 1)]
                    for pg in product(*[c[1] for c in chg]):
                        ng = [dict(zip(chg[w][0], pg[w])) for w in range(M + 1)]
                        ok = True
                        for (c, a, b), vv in nd.items():
                            hv = sum(mf[v].get(a, 0) * ng[c - v].get(b, 0)
                                     for v in range(k + 1) if 0 <= c - v <= M)
                            if hv < vv:
                                ok = False
                                break
                        if ok:
                            return True
                return False
            supp = {fn: {c for c in range(M)
                         if any(f(x) != f(tuple(1 - x[i] if i == c else x[i] for i in range(M)))
                                for x in X)} for fn, f in quants.items()}
            brute = brute_factory(N, k) if N <= 4 else None
            for fn, f in quants.items():
                for gn, g in quants.items():
                    rule_j = len(supp[fn] | supp[gn]) <= k
                    big_j = rec_feasible(lambda x: (f(x), g(x)))
                    rule_e = len(supp[fn]) <= k and bool(supp[fn] & supp[gn])
                    big_e = rec_feasible(f) and not both_feasible(f, g)
                    if N <= 4:
                        # exactness check: brute force over every count-preserving injection
                        assert (big_j, big_e) == brute(f, g), 'count-based check disagrees'
                    rows.append((N, k, fn, gn, rule_j, big_j, rule_e, big_e))
    return rows


def _injections(src, dst):
    if not src:
        yield {}
        return
    for d in dst:
        rest = [e for e in dst if e != d]
        for m in _injections(src[1:], rest):
            m = dict(m)
            m[src[0]] = d
            yield m


def brute_factory(N, k):
    """Every injection of the prepared points (0, x) into {0,1}^N preserving the count (each
    extends to a count-preserving bijection), enumerated explicitly."""
    M = N - k
    X = list(product((0, 1), repeat=M))
    pts = list(product((0, 1), repeat=N))
    classes = [[x for x in X if sum(x) == c] for c in range(M + 1)]
    targets = [[q for q in pts if sum(q) == c] for c in range(M + 1)]
    maps = []
    for parts in product(*[list(_injections(classes[c], targets[c])) for c in range(M + 1)]):
        m = {}
        for part in parts:
            m.update(part)
        maps.append(m)

    def det(m, h, sel):
        seen = {}
        for x in X:
            key = sel(m[x])
            if key in seen and seen[key] != h(x):
                return False
            seen[key] = h(x)
        return True

    def brute(f, g):
        reg = lambda q: q[:k]
        sys_ = lambda q: q[k:]
        joint = any(det(m, lambda x: (f(x), g(x)), reg) for m in maps)
        recf = [m for m in maps if det(m, f, reg)]
        excl = bool(recf) and not any(det(m, g, sys_) for m in recf)
        return joint, excl
    return brute

# ---------------------------------------------------------------- kernel output

KERNEL = {
    'T1a': ['factor', 'lin_of_desc', 'T1a'],
    'T1b': ['T1b_i', 'sq_ineq', 'T1b_ii'],
    'T1c': ['T1c_refuted'],
    'T1d': ['points_descent', 'T1d'],
    'T2': ['depOn_supp', 'depOn_iff', 'rec_iff', 'rest_iff', 'movedIn_card', 'exists_movedIn',
           'C_joint_mp', 'C_joint_mpr', 'C_joint_iff', 'C_excl_mp', 'C_excl_mpr', 'C_excl_iff',
           'C_excl_vacuous', 'ring_closure', 'star_closure'],
}


def kernel2(path):
    """Build exit status (last line, written by the recipe), error lines, and per target the
    axiom line of every named theorem within {propext, Classical.choice, Quot.sound}."""
    try:
        lines = open(path).read().splitlines()
    except OSError:
        return None, None, {}
    status = None
    if lines and lines[-1].startswith('lean exit status '):
        status = int(lines[-1].split()[-1])
    err = any(': error' in l or 'declaration uses' in l for l in lines)
    ax = {}
    for l in lines:
        if l.startswith("'OIAccess2.") and 'depends on axioms:' in l:
            name = l.split("'")[1].split('.', 1)[1]
            used = l.split('[', 1)[1].rstrip().rstrip(']')
            ax[name] = {a.strip() for a in used.split(',') if a.strip()}
    ok = {t: status == 0 and not err and all(n in ax and ax[n] <= P.ALLOWED for n in names)
          for t, names in KERNEL.items()}
    return status, err, ok

# ---------------------------------------------------------------- main


def main():
    T0 = time.time()
    LIMIT = 6 * 3600
    out = []

    def p(s=''):
        out.append(s)
        print(s, flush=True)
    lean_out = '../lean/OIAccess2.out'
    p('== controls ==')
    ctl = reused_controls(p, lean_out)
    for name, f in (('K-REBIT', k_rebit), ('K-REBIT-NATIVE', k_rebit_native),
                    ('K-REBIT-STAB', k_rebit_stab), ('K-ARTIFACT', k_artifact),
                    ('K-HIDDEN', k_hidden), ('K-HIDIM', k_hidim)):
        ok, msg = f()
        ctl[name] = ok
        p('%s %s :: %s' % (name, 'green' if ok else 'RED', msg))
    okt, nt = k_tables()
    ctl['K-TABLES'] = okt
    p('K-TABLES %s :: the T2 predicates reproduce %d/12 predecessor tables exactly (consistency, '
      'not support for T2)' % ('green' if okt else 'RED', nt if okt else 0))
    green = all(ctl.values())
    p('CONTROLS %s (%d/%d green)' % ('GREEN' if green else 'RED', sum(ctl.values()), len(ctl)))
    if not green:
        p('VOID: a control failed; no label or verdict is printed.')
        return 1
    # ---------------- T1c
    p('')
    p('== T1c search ==')
    fam = t1c_family()
    n3 = sum(1 for n, _ in fam if n == 3)
    p('T1c family count %d (|Lambda| = 3: %d, |Lambda| = 4: %d)' % (len(fam), n3, len(fam) - n3))
    if len(fam) != 5319 or len(fam) > 20000:
        p('STOP: T1c count differs from the preregistered 5319.')
        return 1
    nd = nf = 0
    first = None
    for n, key in fam:
        fr = t1c_frag(n, key)
        if not descent(fr):
            continue
        nd += 1
        b = b2_cert(fr.T, fr.ro, fr.D, fr.E)
        if b[0] == 'fails':
            nf += 1
            if first is None:
                first = (n, key, b[1])
    p('instances with native preparation descent (rank D = rank T): %d ; of these B2 fails: %d' %
      (nd, nf))
    if first:
        n, (PP, MM), how = first
        p('first: |Lambda|=%d preparations uniform on %s ; measurements %s ; B2 fails by %s, '
          'Farkas vector checked by exact substitution' % (
              n, ', '.join('{%s}' % ','.join(map(str, s)) for s in PP),
              ', '.join('|'.join('{%s}' % ','.join(map(str, b_)) for b_ in m) for m in MM), how))
    p('elapsed %.0fs' % (time.time() - T0))
    # ---------------- search family
    p('')
    p('== T1e search family (section 5) ==')
    counts = {}
    for k in (1, 2, 3):
        for M in range(1, 6 - k + 1):
            for law in ['Z'] + [('F', c) for c in range(1, k + 1)] + ['U']:
                for form in ('a', 'b'):
                    key = ('C', law_name(law) if law in ('Z', 'U') else 'count c', form)
                    counts[key] = counts.get(key, 0) + 1
    for nO in (2, 3, 4):
        for r in range(1, nO + 1):
            for form in ('a', 'b'):
                key = ('U', 'uniform on R', form)
                counts[key] = counts.get(key, 0) + 1
    for q in (2, 3, 5):
        for rep in S_REPS:
            for form in ('a', 'b'):
                key = ('S', 'uniform on a representative subspace', form)
                counts[key] = counts.get(key, 0) + 1
    total = sum(counts.values())
    p('support levels (every law): mathematical, well defined and consistent with the family; '
      'physical, symmetry only (base laws admitted by R1: uniform on R for U, uniform on a '
      'representative subspace of a symplectic class for S, count zero, uniform at fixed count, '
      'uniform for C), with form (b) preparations produced by R2 (conditioning on an actual '
      'record outcome, propagated by the native family); empirical, none. Labels carry the '
      'provisional status of laws supported at the mathematical level only.')
    p('instance count %d: %s' % (total, ' ; '.join('%s %s form %s: %d' % (k_[0], k_[1], k_[2], v)
                                                    for k_, v in sorted(counts.items()))))
    state = {'n': 0, 't': time.time()}

    def budget():
        state['n'] += 1
        el = time.time() - T0
        if state['n'] == 10:
            rate = (time.time() - state['t']) / 10
            proj = el + rate * (total - 10)
            p('projection after the first ten instances: %.0fs total (limit %d s)' % (proj, LIMIT))
            if proj > LIMIT:
                raise SystemExit('STOP: projected compute above 6 h')
        if el > LIMIT:
            raise SystemExit('STOP: compute above 6 h')
    res = []
    res += run_class_U(p, budget)
    res += run_class_S(p, budget)
    res += run_class_C(p, budget)
    p('elapsed %.0fs' % (time.time() - T0))
    # ---------------- T3
    p('')
    p('== T3: class C, M = 3, k = 2, supplied point preparations, lifted LP ==')
    import signal

    class Timeout(Exception):
        pass

    def on_alarm(*_):
        raise Timeout()
    signal.signal(signal.SIGALRM, on_alarm)
    signal.alarm(3600)
    t3 = None
    try:
        t3s = time.time()
        fr3 = class_C_points(3, 2)
        b3 = b2_cert(fr3.T, fr3.ro, cap=None, force_lp=True)
        lab3, info3 = C_points_label(3, 2)
        t3 = (fr3.rank(), b3, lab3, info3, time.time() - t3s)
    except Timeout:
        t3 = None
    signal.alarm(0)
    if t3 is None:
        p('T3 undecided: the one-hour limit was reached.')
    else:
        p('T3: dimension %d ; B2 %s by %s ; N2=%s ; N3 %s ; label %s [%.1fs]' % (
            t3[0], t3[1][0], t3[1][1], t3[3]['N2'], t3[3].get('N3'), t3[2], t3[4]))
    # ---------------- T2 scope check
    p('')
    p('== T2 scope check (not a verdict): every count-preserving bijection, N <= 5 ==')
    rows = t2_scope(5)
    dj = [r for r in rows if r[4] != r[5]]
    de = [r for r in rows if r[6] != r[7]]
    p('pairs checked %d (N = 2..5, k = 1..N-1, the predecessor quantities) ; joint-access rule '
      'survives in %d, fails in %d ; exclusion rule survives in %d, fails in %d ; brute force over '
      'every count-preserving injection agrees with the count-based check for N <= 4' % (
          len(rows), len(rows) - len(dj), len(dj), len(rows) - len(de), len(de)))
    for r in (dj + de)[:20]:
        p('  deviation N=%d k=%d (%s, %s): rule joint %s here %s ; rule exclusion %s here %s' % r)
    # ---------------- verdicts
    status, err, kok = kernel2(lean_out)
    p('')
    p('== verdicts ==')
    p('KERNEL build exit status %s ; error or sorry lines: %s ; axioms within {propext, '
      'Classical.choice, Quot.sound}: %s' % (status, err, ', '.join(
          '%s=%s' % kv for kv in sorted(kok.items()))))
    for t, txt in (('T1a', 'T1a (sufficiency): a table with an ontic model whose preparations and '
                    'responses satisfy every linear relation of the table (rank D = rank T and '
                    'rank E = rank T) has a simplex embedding into the ontic carrier; '
                    'kernel-checked.'),
                   ('T1b', 'T1b: neither condition of T1a is necessary on its own: (i) a table '
                    'with failing preparation-side descent that embeds; (ii) the square bit, '
                    'with failing preparation-side descent and no embedding into any finite '
                    'carrier; kernel-checked.'),
                   ('T1d', 'T1d: in class U with every bijection available, at the capacity of '
                    'A1_extend, the record readout effects are the point indicators and every '
                    'fragment with all point preparations and point effects embeds; '
                    'kernel-checked.'),
                   ('T2', 'T2: class C, register ready at zero, every cell permutation, every k '
                    'and M: joint access of (f, g) iff |supp f u supp g| <= k (C_joint_mp, '
                    'C_joint_mpr); a record of f exists and the exclusion of g is necessary iff '
                    '|supp f| <= k and supp f meets supp g (C_excl_mp, C_excl_mpr); NecExcl is '
                    'vacuous when |supp f| > k (C_excl_vacuous); rings and stars generate every '
                    'cell permutation (ring_closure, star_closure); kernel-checked.')):
        p(txt if kok.get(t) else '%s: not established (kernel output did not certify it).' % t)
    if first and kok.get('T1c'):
        p('T1c: refuted. Native preparation descent alone does not imply embeddability: the first '
          'instance of the exhaustive search (|Lambda| = 4) has rank D = rank T and no simplex '
          'embedding into any finite carrier (T1c_refuted, kernel-checked; facet-LP Farkas '
          'certificate checked by exact substitution).')
    elif first:
        p('T1c: refuted by the search (exact Farkas certificate); kernel statement not certified.')
    else:
        p('T1c: no counterexample in the family; open.')
    p('T1f: not pursued (optional; no general persistence theorem emerged within the line '
      'budget).')
    nonc = [r for r in res if r['label'] == 'nonclassical']
    open_und = [r for r in res if r['label'] == 'undecided' and
                r['info'].get('can_be_nonclassical', True)]
    labs = {}
    for r in res:
        labs[(r['cls'], r['label'])] = labs.get((r['cls'], r['label']), 0) + 1
    p('T1e labels (generated preparations, effect sets enumerated in full): %s' % ' ; '.join(
        '%s %s: %d' % (k_[0], k_[1], v) for k_, v in sorted(labs.items())))
    if nonc:
        for r in nonc:
            p('T1 nonclassical: %s' % r)
    elif open_und:
        p('T1: not decided on the whole family: %d undecided instances are not excluded from the '
          'nonclassical label (B2 not certified and N2 not failing): %s' % (
              len(open_und), '; '.join(str({k_: r[k_] for k_ in r if k_ not in ('info',)})
                                       for r in open_und)))
    else:
        p('T1: No admitted readiness law in the stated family, with generated preparations, '
          'yields a nonclassical accessible fragment; supplied preparations were not searched. '
          'Every undecided instance (dimension above the cap) is excluded from the nonclassical '
          'label by a certified embedding or a failing N2. The verdict is confined to the family '
          'and the caps; it asserts nothing about quantum structure.')
    p('elapsed %.0fs' % (time.time() - T0))
    return 0


if __name__ == '__main__':
    sys.exit(main())
