"""BORN-NAT (#1059), resumed run: exact record-level classification of one instance.

Uses the exact primitives of natalg.py (echelon bases over Q, ranks modulo two primes, the exact
phase-I simplex, the label system) and the label reduction of RESULT.md section 2. Differences
from natalg.classify, for speed only: readouts are applied sparsely; extreme points are found by
exposing directions (each certified by an exact separating functional) before the exact LP; the
extreme rays are computed only when the label depends on them (non-monomial, A invertible).

Outputs, per instance: dim Q, ranks modulo two primes, dim M, the monomial flag (and whether the
sum is direct), G1's condition, invertibility of A, the label, the extreme rays, the
simplex-embeddability sub-label (G5 when dim M = dim Q, else the exact cone-separability LP), and
for 'mixing' the fragment (rays, A, unit, time-0 measurement, effects) for the exponent analysis.
"""

from fractions import Fraction as Fr
from math import gcd
import random

from natalg import Basis, rank_q, rank_mod, lp_feasible, label_system, PRIMES
import frag as FG


GEN_CAP = 20000


class OrbitCap(Exception):
    """An orbit set reached GEN_CAP vectors; the instance reads undecided (resource limit)."""


class Base:
    """The label system of (f, r), shared by every preparation set of one model."""

    def __init__(self, f, r):
        self.f, self.r = f, r
        self.cls, self.sigma, self.r0 = label_system(f, r)
        self.L = len(self.sigma)
        outs = sorted(set(r), key=repr)
        self.outcomes = outs
        # readout functionals (t, y) on the labels, by Krylov iteration: S_T = span of the rows
        # at times <= T; once a full time step adds nothing, S_T is shift-invariant and contains
        # every readout at every time (row_{t+1, y} = row_{t, y} o sigma).
        B = Basis(self.L)
        self.Phi = []
        self.effects = []
        self.maps = []
        mp = list(range(self.L))
        t = 0
        while True:
            self.maps.append(mp)
            grew = False
            for y in outs:
                row = tuple(1 if self.r0[mp[l]] == y else 0 for l in range(self.L))
                if any(row):
                    self.effects.append((row, (t, y)))
                    if B.add(row):
                        self.Phi.append((row, (t, y)))
                        grew = True
            if not grew and t > 0:
                break
            mp = [self.sigma[c] for c in mp]
            t += 1
        self.T = t
        self.D = len(self.Phi)
        # sparse readout: for each label, the Phi rows containing it
        self.col = [[k for k, (row, _) in enumerate(self.Phi) if row[l]] for l in range(self.L)]


class Inst:
    def __init__(self, f, r, preps, base=None):
        b = base if base is not None else Base(f, r)
        self.__dict__.update({k: v for k, v in b.__dict__.items()})
        self.preps = preps
        self.prep_masses = [self.push_lab(p) for p in preps]
        # Krylov generators of Q: sigma^s m_i until its readout image lies in the span so far.
        # The span Q_cur is then invariant under the induced map A (N = V cap NX is invariant), so
        # it is Q = Phi(V).
        KB = Basis(self.D)
        self.kry, self.kry_src = [], []
        for i, m in enumerate(self.prep_masses):
            v, s = list(m), 0
            while KB.add(self.phi(v)):
                self.kry.append(tuple(v))
                self.kry_src.append((i, s))
                v = self.sig_push(v)
                s += 1
        self.gens = None

    def orbits(self, cols):
        """The orbit vectors sigma^s m_i, each orbit followed until its point of Q (readout
        coordinates `cols`, normalized by mass) repeats a point already listed; A is well defined
        on Q, so every later point is then listed too. GEN_CAP bounds the count."""
        self.gens, self.gen_src = [], []
        seen = set()
        for i, m in enumerate(self.prep_masses):
            v, s = list(m), 0
            while True:
                ph = self.phi(v)
                tot = sum(v)
                key = tuple(Fr(ph[c], tot) for c in cols)
                if key in seen:
                    break
                if len(self.gens) >= GEN_CAP:
                    raise OrbitCap()
                seen.add(key)
                self.gens.append(tuple(v))
                self.gen_src.append((i, s))
                v = self.sig_push(v)
                s += 1

    def push_lab(self, v):
        out = [0] * self.L
        for x, a in (v.items() if isinstance(v, dict) else enumerate(v)):
            if a:
                out[self.cls[x]] += a
        return out

    def sig_push(self, m):
        out = [0] * self.L
        for l, a in enumerate(m):
            if a:
                out[self.sigma[l]] += a
        return out

    def phi(self, m):
        out = [0] * self.D
        for l, a in enumerate(m):
            if a:
                for k in self.col[l]:
                    out[k] += a
        return out

    def label_col(self, l):
        out = [0] * self.D
        for k in self.col[l]:
            out[k] = 1
        return out

    def eff_row_value(self, row, m):
        return sum(a for a, w in zip(m, row) if w)


def _expose(P, unit_cov, rng, tries):
    """Points of P exposed by random integer directions, with exact separating covectors y
    (y.p < 0 <= y.q for every other q), using the unit covector (unit = 1 on every point)."""
    d = len(P[0])
    found = {}
    for _ in range(tries):
        w = [rng.randint(-1000, 1000) for _ in range(d)]
        vals = [sum(a * b for a, b in zip(w, p)) for p in P]
        m = max(vals)
        arg = [i for i, v in enumerate(vals) if v == m]
        if len(arg) == 1 and arg[0] not in found:
            i = arg[0]
            c = max(v for j, v in enumerate(vals) if j != i) if len(P) > 1 else m - 1
            y = [c * uc - wc for uc, wc in zip(unit_cov, w)]
            found[i] = y
    return found


def classify(inst, cert=False, seed=0):
    I = inst
    out = {'X': len(I.f), 'L': I.L, 'D': I.D, 'n_kry': len(I.kry)}
    gphi = [I.phi(g) for g in I.kry]
    QB = Basis(I.D)
    for v in gphi:
        QB.add(v)
    d = QB.rank()
    out['dimQ'] = d
    out['rank_mod'] = [rank_mod(gphi, p) for p in PRIMES]
    if d == I.D:
        # Q is the whole readout space: every label column lies in it and they span it
        inQ = list(range(I.L))
        out['monomial'] = True
        out['direct'] = I.L == d
    else:
        inQ = [l for l in range(I.L) if QB.contains(I.label_col(l))]
        labB = Basis(I.D)
        for l in inQ:
            labB.add(I.label_col(l))
        out['monomial'] = labB.rank() == d
        out['direct'] = labB.rank() == len(inQ)
    inQs = set(inQ)
    support = set()
    stack = [l for m in I.prep_masses for l, a in enumerate(m) if a]
    while stack:
        l = stack.pop()
        if l not in support:
            support.add(l)
            stack.append(I.sigma[l])
    out['G1cond'] = support <= inQs
    sigs = set()
    for m in I.prep_masses:
        tot = sum(m)
        sigs.add(tuple(Fr(a, tot) for a in I.phi(m)))
    out['n_prep_signatures'] = len(sigs)
    out['uninformative'] = d <= 1 or len(sigs) <= 1
    out['A_invertible'] = None
    if not out['uninformative'] and not out['monomial']:
        img = [I.phi(I.sig_push(g)) for g in I.kry]
        out['A_invertible'] = rank_q(img, I.D) == d
    cols = QB.piv
    out['psi'] = [list(I.Phi[c][1]) for c in cols]
    out['kry_src'] = [list(x) for x in I.kry_src]
    if out['uninformative']:
        lab = 'uninformative'
    elif out['monomial']:
        lab = 'monomial'
    elif not out['A_invertible']:
        lab = 'stochastic'
    else:
        lab = None
    out['label'] = lab
    if lab is not None:
        return out
    # coordinates of Q: the pivot columns; points normalized by total mass
    I.orbits(cols)
    out['n_gens'] = len(I.gens)
    # dim M: the label-space dimension of V (Krylov on the labels)
    MB = Basis(I.L)
    for m in I.prep_masses:
        v = list(m)
        while MB.add(v):
            v = I.sig_push(v)
    out['dimM'] = MB.rank()
    gphi = [I.phi(g) for g in I.gens]
    pts, src = {}, {}
    for k, (g, v) in enumerate(zip(I.gens, gphi)):
        tot = sum(g)
        key = tuple(Fr(v[c], tot) for c in cols)
        if key not in pts:
            pts[key] = g
            src[key] = I.gen_src[k]
    P = list(pts)
    # basis of Q among the points, the unit covector, A and the effect covectors
    bidx = []
    BB = []
    for i, p in enumerate(P):
        if FG.rank(BB + [list(p)]) > len(BB):
            BB.append(list(p))
            bidx.append(i)
        if len(BB) == d:
            break
    Bm = [list(P[i]) for i in bidx]                 # rows: basis points

    def covector(values):
        return FG.solve(Bm, values)
    unit = covector([Fr(1)] * d)
    # A: A p_i = coordinates of sigma_# of the generator of p_i (normalized by the same mass)
    Aimg = []
    for i in bidx:
        g = pts[P[i]]
        tot = sum(g)
        v = I.phi(I.sig_push(g))
        Aimg.append([Fr(v[c], tot) for c in cols])
    # A^T = Bm^{-1} Aimg  (rows of Bm are points p_i, rows of Aimg are A p_i)
    Binv = FG.inverse(Bm)
    At = FG.matmul(Binv, Aimg)
    A = FG.transpose(At)
    # extreme points
    rng = random.Random(seed)
    found = _expose(P, unit, rng, 40 * d)
    status = {}
    for i in found:
        status[i] = ('infeasible', found[i])
    E = sorted(found)
    for i in range(len(P)):
        if i in status:
            continue
        cand = [j for j in E if j != i]
        if cand:
            Amat = [[P[j][c] for j in cand] for c in range(d)]
            st, w = lp_feasible(Amat, list(P[i]))
            if st == 'feasible':
                lam = {j: x for j, x in zip(cand, w) if x != 0}
                status[i] = ('feasible', lam)
                continue
        others = [j for j in range(len(P)) if j != i]
        Amat = [[P[j][c] for j in others] for c in range(d)]
        st, w = lp_feasible(Amat, list(P[i]))
        if st == 'feasible':
            status[i] = ('feasible', {j: x for j, x in zip(others, w) if x != 0})
        else:
            status[i] = ('infeasible', w)
            E.append(i)
    ext = sorted(i for i in range(len(P)) if status[i][0] == 'infeasible')
    out['n_points'] = len(P)
    out['n_rays'] = len(ext)
    if len(ext) == d:
        lab = 'classical-noisy'
    elif len(ext) > d:
        lab = 'mixing'
    else:
        lab = 'K-exhaust failure'
    out['label'] = lab
    rays = [list(P[i]) for i in ext]
    out['rays'] = rays
    out['ray_src'] = [list(src[P[i]]) for i in ext]
    # effect covectors on Q: every distinct readout (t, y) of the label system, and the unit
    effs = []
    t0 = []
    for row, (t, y) in I.effects:
        vals = []
        for i in bidx:
            g = pts[P[i]]
            vals.append(Fr(I.eff_row_value(row, g), sum(g)))
        e = covector(vals)
        effs.append(((t, y), e))
    t0 = [e for (t, y), e in effs if t == 0]
    fr = FG.make_fragment(rays, A, unit, [t0])
    # consistency: the closure e o A^t of the time-0 effects equals the direct readouts on Q
    if fr['effects'] is None:
        out['effects_consistent'] = None
    else:
        direct = {tuple(e) for _, e in effs if any(e)} | {tuple(unit)}
        out['effects_consistent'] = direct <= {tuple(e) for e in fr['effects']}
    out['A'] = A
    out['unit'] = unit
    if cert:
        out['points'] = [{'src': list(src[p]), 'status': status[i][0],
                          'cert': ([str(x) for x in status[i][1]] if status[i][0] == 'infeasible'
                                   else {str(j): str(x) for j, x in status[i][1].items()})}
                         for i, p in enumerate(P)]
    out['effects'] = fr['effects']
    # embeddability
    if fr['effects'] is None:
        out['embed'] = 'undecided'
        out['embed_by'] = 'effect cap'
    elif out['dimM'] == d:
        out['embed'] = 'simplex-embeddable'
        out['embed_by'] = 'G5'
    else:
        st, data = embed_lp(rays, fr['effects'], d)
        out['embed'] = st
        out['embed_by'] = 'LP'
        out['embed_cert'] = data
    if lab == 'mixing':
        out['fragment'] = fr
    return out


# ---------------------------------------------------------------- simplex-embeddability LP

def _primitive(v):
    """A rational vector as the primitive integer vector on the same ray (zero stays zero)."""
    den = 1
    for x in v:
        den = den * Fr(x).denominator // gcd(den, Fr(x).denominator)
    iv = [int(Fr(x) * den) for x in v]
    g = 0
    for x in iv:
        g = gcd(g, abs(x))
    return tuple(x // g for x in iv) if g else tuple(iv)


def cone_generators(cons, d):
    """Extreme rays of {x in Q^d : c.x >= 0 for every c in cons} (pointed), as primitive integer
    vectors: exact double description in integer arithmetic, with the combinatorial adjacency test
    (two rays are adjacent iff no third ray is tight on every processed constraint tight at both)."""
    C, seen = [], set()
    for c in cons:
        ic = _primitive(c)
        if any(ic) and ic not in seen:
            seen.add(ic)
            C.append(ic)
    sel = []
    for i, c in enumerate(C):
        if FG.rank([list(C[j]) for j in sel] + [list(c)]) > len(sel):
            sel.append(i)
        if len(sel) == d:
            break
    if len(sel) < d:
        return None
    Minv = FG.inverse([list(C[j]) for j in sel])
    rays, tight = [], []
    for j in range(d):
        rays.append(_primitive([Minv[i][j] for i in range(d)]))
        tight.append(sum(1 << sel[k] for k in range(d) if k != j))
    done = set(sel)
    for ci, c in enumerate(C):
        if ci in done:
            continue
        vals = [sum(a * b for a, b in zip(c, r)) for r in rays]
        bit = 1 << ci
        if all(v >= 0 for v in vals):
            tight = [t | bit if v == 0 else t for t, v in zip(tight, vals)]
            continue
        P = [i for i, v in enumerate(vals) if v > 0]
        Z = [i for i, v in enumerate(vals) if v == 0]
        N = [i for i, v in enumerate(vals) if v < 0]
        newr, newt = [], []
        for p in P:
            for n in N:
                com = tight[p] & tight[n]
                if bin(com).count('1') < d - 2:
                    continue
                if any(k != p and k != n and tight[k] & com == com for k in range(len(rays))):
                    continue
                vp, vn = vals[p], vals[n]
                newr.append(_primitive([vp * a - vn * b for a, b in zip(rays[n], rays[p])]))
                newt.append(com | bit)
        rays = [rays[i] for i in P] + [rays[i] for i in Z] + newr
        tight = [tight[i] for i in P] + [tight[i] | bit for i in Z] + newt
        done.add(ci)
    return [list(r) for r in sorted(set(rays))]


def _lp_float_hint(X, W, d):
    """Optional floating-point hint (scipy HiGHS) for the column-generation start; never a decision."""
    try:
        import numpy as np
        from scipy.optimize import linprog
    except Exception:
        return None
    Xa = np.array(X, dtype=float)
    Wa = np.array(W, dtype=float)
    Xa /= np.abs(Xa).max(axis=1, keepdims=True)
    Wa /= np.abs(Wa).max(axis=1, keepdims=True)
    cols = np.einsum('ai,bj->abij', Xa, Wa).reshape(len(X) * len(W), d * d).T
    b = np.eye(d).reshape(d * d)
    try:
        res = linprog(np.zeros(cols.shape[1]), A_eq=cols, b_eq=b, bounds=(0, None), method='highs')
    except Exception:
        return None
    if res.status == 0:
        return ('feasible', [j for j in np.argsort(-res.x)[:4 * d * d] if res.x[j] > 1e-11])
    if res.status == 2:
        try:
            r2 = linprog(b, A_ub=-cols.T, b_ub=np.zeros(cols.shape[1]), bounds=(-1, 1), method='highs')
        except Exception:
            return None
        if r2.status == 0:
            s = cols.T @ r2.x
            return ('infeasible', [j for j in np.argsort(s)[:4 * d * d]])
    return None


def embed_lp(rays, effects, d):
    """Cone-separability of the identity (Schmid et al. 2021; Selby et al. 2024):
    Id = sum_ab s_ab x_a w_b^T with s_ab >= 0, x_a generating {v : e.v >= 0 for every effect e},
    w_b generating {w : w.rho >= 0 for every ray rho}. Decided exactly by column generation over
    the exact phase-I simplex: a column subset is solved exactly; a feasible subset decides
    feasibility, and an exact Farkas vector of a subset decides infeasibility once it is checked
    against every column exactly; otherwise the violated columns are added. A floating-point
    solution only chooses the starting subset."""
    W = cone_generators([list(r) for r in rays], d)
    Xg = cone_generators([list(e) for e in effects], d)
    if W is None or Xg is None:
        return 'undecided', {'reason': 'cone not full-dimensional'}
    nW = len(W)
    ncol = len(Xg) * nW

    def col(j):
        x, w = Xg[j // nW], W[j % nW]
        return [x[i] * w[k] for i in range(d) for k in range(d)]

    b = [Fr(int(i == j)) for i in range(d) for j in range(d)]
    hint = _lp_float_hint(Xg, W, d)
    J = list(hint[1]) if hint else []
    if len(J) < d * d:
        extra = [j for j in range(ncol) if j not in set(J)]
        J += extra[:d * d - len(J)]
    J = sorted(set(int(j) for j in J))
    while True:
        A = [[Fr(c[k]) for c in [col(j) for j in J]] for k in range(d * d)]
        st, v = lp_feasible(A, b)
        if st == 'feasible':
            vec = [Fr(0)] * ncol
            for j, t in zip(J, v):
                vec[j] = t
            break
        # Farkas vector of the subset: check every column exactly, via Y w then x.(Y w)
        Y = [[v[i * d + k] for k in range(d)] for i in range(d)]
        Yw = [[sum(Y[i][k] * w[k] for k in range(d)) for i in range(d)] for w in W]
        viol = []
        for a, x in enumerate(Xg):
            for bb in range(nW):
                if sum(x[i] * Yw[bb][i] for i in range(d)) < 0:
                    viol.append(a * nW + bb)
        if not viol:
            vec = v
            break
        Jset = set(J)
        J = sorted(Jset | set(viol[:max(d * d, 1)]))
    data = {'X': [[str(t) for t in x] for x in Xg], 'W': [[str(t) for t in w] for w in W],
            'status': st, 'vec': [str(t) for t in vec]}
    return ('simplex-embeddable' if st == 'feasible' else 'nonclassical'), data
