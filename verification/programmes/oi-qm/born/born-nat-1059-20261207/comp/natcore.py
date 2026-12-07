"""BORN-NAT (#1059), resumed run: exact record-level classification of one instance.

Uses the exact primitives of natalg.py (echelon bases over Q, ranks modulo two primes, the exact
phase-I simplex, the label system) and the label reduction of RESULT.md section 2. Differences
from natalg.classify, for speed only: readouts are applied sparsely; extreme points are found by
exposing directions (each certified by an exact separating functional) before the exact LP; the
extreme rays are computed only when the label depends on them (non-monomial, A invertible).

Outputs, per instance (classify): dim Q, ranks modulo two primes, dim M, the monomial flag (and
whether the sum is direct), G1's condition, invertibility of A, the label, the extreme rays, and for
'mixing' the fragment (rays, A, unit, time-0 measurement, effects).

AMEND-2: no label is assigned from G5 (B2). The 'mixing' sub-label is decided by the exact LP alone,
run only for 'mixing' (embed_stage), after the exact preconditions of B3 (lp_preconditions); no
floating-point computation enters, and the starting column set is the first d*d columns (B3).
classification_control gives the hypothesis of B13 item 5 (N = 0 in k^X and the readout span
restricting injectively to V); recmono_plus gives the RecMono+pt and RecMono+prep columns (B7, B13
item 4).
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


def _ext_lp(P, i, E, d):
    """AMEND-2 per-point test of P[i]: a convex decomposition by the known extreme points E,
    else by all other points; else an exact Farkas vector (y.P[i] < 0 <= y.q for every other q)."""
    cand = [j for j in E if j != i]
    if cand:
        Amat = [[P[j][c] for j in cand] for c in range(d)]
        st, w = lp_feasible(Amat, list(P[i]))
        if st == 'feasible':
            return ('feasible', {j: x for j, x in zip(cand, w) if x != 0})
    others = [j for j in range(len(P)) if j != i]
    Amat = [[P[j][c] for j in others] for c in range(d)]
    st, w = lp_feasible(Amat, list(P[i]))
    if st == 'feasible':
        return ('feasible', {j: x for j, x in zip(others, w) if x != 0})
    return ('infeasible', w)


def s1_cycles(P, A):
    """AMEND-3 S1: whether A maps the point list P onto itself (checked exactly), with the
    permutation and its cycles; None in place of the permutation when it does not."""
    idx = {tuple(p): i for i, p in enumerate(P)}
    img = []
    for p in P:
        q = tuple(sum(a * b for a, b in zip(row, p)) for row in A)
        j = idx.get(q)
        if j is None:
            return {'n_points': len(P), 'perm': None, 'n_cycles': None}
        img.append(j)
    if len(set(img)) != len(P):
        return {'n_points': len(P), 'perm': None, 'n_cycles': None}
    seen, cycles = set(), []
    for i in range(len(P)):
        if i not in seen:
            cyc, j = [], i
            while j not in seen:
                seen.add(j)
                cyc.append(j)
                j = img[j]
            cycles.append(cyc)
    return {'n_points': len(P), 'perm': img, 'cycles': cycles, 'n_cycles': len(cycles)}


def extreme_status(P, A, unit, d, rng, s1=False):
    """Extremality of every point of P with its exact certificate. Without S1: the AMEND-2 routine
    (random exposure, then the per-point exact test). With S1 (AMEND-3 C4): if A permutes P (checked
    exactly), the routine decides one representative per A-cycle and transports its certificate
    along the cycle (a Farkas vector y of p becomes y A^-k for A^k p; a decomposition of p is mapped
    by A^k); otherwise it falls back to the AMEND-2 routine. Every certificate is checked by the
    unchanged checker on every point."""
    info = {'used': False}
    found = _expose(P, unit, rng, 40 * d)
    status = {}
    if s1:
        cyc = s1_cycles(P, A)
        info['n_cycles'] = cyc['n_cycles']
        if cyc['perm'] is None:
            info['fallback'] = 'A(P) != P'
        else:
            info['used'] = True
            img = cyc['perm']
            Ainv = FG.inverse([list(r) for r in A])
            E = sorted(found)
            info['reps'] = []
            for c in cyc['cycles']:
                rep = next((j for j in c if j in found), c[0])
                info['reps'].append(rep)
                st = ('infeasible', found[rep]) if rep in found else _ext_lp(P, rep, E, d)
                if st[0] == 'infeasible':
                    E.append(rep)
                k = c.index(rep)
                order = c[k:] + c[:k]
                cur = st
                for j in order:
                    status[j] = cur
                    if cur[0] == 'infeasible':
                        y = cur[1]
                        cur = ('infeasible', [sum(y[r] * Ainv[r][col] for r in range(d))
                                              for col in range(d)])
                    else:
                        cur = ('feasible', {img[a]: x for a, x in cur[1].items()})
            return status, info
    for i in found:
        status[i] = ('infeasible', found[i])
    E = sorted(found)
    for i in range(len(P)):
        if i in status:
            continue
        st = _ext_lp(P, i, E, d)
        status[i] = st
        if st[0] == 'infeasible':
            E.append(i)
    return status, info


def classify(inst, cert=False, seed=0, s1=False, probe=False):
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
    # extreme points (AMEND-3 S1: one point per A-cycle when A permutes P)
    if probe:
        out['s1_probe'] = s1_cycles(P, A)
        return out
    rng = random.Random(seed)
    status, out['s1'] = extreme_status(P, A, unit, d, rng, s1)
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
    out['A'] = A
    out['unit'] = unit
    if cert:
        out['points'] = [{'src': list(src[p]), 'status': status[i][0],
                          'cert': ([str(x) for x in status[i][1]] if status[i][0] == 'infeasible'
                                   else {str(j): str(x) for j, x in status[i][1].items()})}
                         for i, p in enumerate(P)]
    if lab != 'mixing':
        out['effects'] = None
        return out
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
    out['effects'] = fr['effects']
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


def embed_lp(rays, effects, d):
    """Cone-separability of the identity (Schmid et al. 2021; Selby et al. 2024):
    Id = sum_ab s_ab x_a w_b^T with s_ab >= 0, x_a generating {v : e.v >= 0 for every effect e},
    w_b generating {w : w.rho >= 0 for every ray rho}. Decided exactly by column generation over
    the exact phase-I simplex: a column subset is solved exactly; a feasible subset decides
    feasibility, and an exact Farkas vector of a subset decides infeasibility once it is checked
    against every column exactly; otherwise the violated columns are added. The starting subset
    is the first d*d columns; no floating-point computation is used (AMEND-2 B3)."""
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
    # starting column set: a fixed function of the exact input (the first d*d columns)
    J = list(range(min(ncol, d * d)))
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


# ---------------------------------------------------------------- AMEND-2 B3: LP preconditions

def lp_preconditions(rays, effects, unit, d):
    """The exact preconditions of AMEND-2 B3, in this order: the effects span Q* ('non-spanning'),
    u - e lies in the effect cone for every effect e ('not complement-closed'), the rays span Q
    ('rays not spanning'). Returns (None, cert) when all hold, cert = {'comp': [lambda per effect]}
    with u - e = sum_j lambda_j effects[j], lambda >= 0; else (name of the first failure, info), info
    a Farkas vector y (y.e_j >= 0 for every effect, y.(u - e) < 0) for 'not complement-closed'."""
    if FG.rank([list(e) for e in effects]) != d:
        return 'non-spanning', None
    cols = [[Fr(e[c]) for e in effects] for c in range(d)]
    comp = []
    for e in effects:
        target = [Fr(unit[c]) - Fr(e[c]) for c in range(d)]
        if not any(target):
            comp.append([Fr(0)] * len(effects))
            continue
        st, lam = lp_feasible(cols, target)
        if st != 'feasible':
            return 'not complement-closed', {'effect': len(comp), 'farkas': [str(x) for x in lam]}
        comp.append(lam)
    if FG.rank([list(r) for r in rays]) != d:
        return 'rays not spanning', None
    return None, {'comp': [[str(x) for x in lam] for lam in comp]}


def embed_stage(rays, effects, unit, d):
    """AMEND-2 B3: the preconditions, then the exact LP. Returns (status, precondition cert, LP data);
    status 'precondition: <name>' on a failed precondition (no LP run; the cert slot then holds the
    failure's certificate, if any)."""
    pre, pcert = lp_preconditions(rays, effects, unit, d)
    if pre is not None:
        return 'precondition: ' + pre, pcert, None
    st, data = embed_lp(rays, effects, d)
    return st, pcert, data


# ---------------------------------------------------------------- AMEND-2 B13 item 5

def classification_control(I, res):
    """Hypothesis of B13 item 5, decided exactly in k^X: N = V cap NX = 0 (dim V in k^X equals
    dim Q) and the readout span R restricts injectively to V (dim Q equals dim R = D, since the
    restriction of R to V has the dimension of Phi(V) = Q). Returns (applies, dim V in k^X or None)."""
    d = res['dimQ']
    if d != I.D:
        return False, None
    n = len(I.f)
    B = Basis(n)
    for p in I.preps:
        v = [0] * n
        for x, a in (p.items() if isinstance(p, dict) else enumerate(p)):
            if a:
                v[x] += a
        while B.add(v):
            if B.rank() > d:
                return False, B.rank()
            w = [0] * n
            for x, a in enumerate(v):
                if a:
                    w[I.f[x]] += a
            v = w
    return B.rank() == d, B.rank()


# ---------------------------------------------------------------- AMEND-2 B7 / B13 item 4: RecMono+

def _sparse(p):
    return {x: Fr(a) for x, a in (p.items() if isinstance(p, dict) else enumerate(p)) if a}


def _kernel(rows, ncols):
    """Basis of {c : row . c = 0 for every row} (exact; rows are dicts or lists over ncols)."""
    M = []
    for r in rows:
        M.append([Fr(r.get(j, 0)) if isinstance(r, dict) else Fr(r[j]) for j in range(ncols)])
    R, piv = FG.rref(M) if M else ([], [])
    free = [j for j in range(ncols) if j not in piv]
    out = []
    for fcol in free:
        v = [Fr(0)] * ncols
        v[fcol] = Fr(1)
        for row, pc in zip(R, piv):
            v[pc] = -row[fcol]
        out.append(v)
    return out


MODP = 2147483647


def _rref_mod(A):
    """Reduced row echelon form modulo MODP of an int64 array (rows); returns (R, pivots)."""
    import numpy as np
    A = A % MODP
    m, n = A.shape
    piv = []
    row = 0
    for c in range(n):
        if row == m:
            break
        nz = np.nonzero(A[row:, c])[0]
        if not len(nz):
            continue
        i = row + int(nz[0])
        if i != row:
            A[[row, i]] = A[[i, row]]
        inv = pow(int(A[row, c]), MODP - 2, MODP)
        A[row] = (A[row] * inv) % MODP
        colv = A[:, c].copy()
        colv[row] = 0
        nzr = np.nonzero(colv)[0]
        if len(nzr):
            A[nzr] = (A[nzr] - (colv[nzr, None] * A[row][None, :]) % MODP) % MODP
        piv.append(c)
        row += 1
    return A[:row], piv


def _ratrec(a):
    """Rational reconstruction of a residue modulo MODP (|num|, den <= sqrt(MODP/2)); None if none."""
    a = int(a) % MODP
    bound = 32767
    r0, r1, s0, s1 = MODP, a, 0, 1
    while r1 > bound:
        q = r0 // r1
        r0, r1 = r1, r0 - q * r1
        s0, s1 = s1, s0 - q * s1
    if s1 == 0 or abs(s1) > bound:
        return None
    return Fr(r1, s1)


def _pt_witnesses_modular(I, gens, B, cand, E):
    """For each candidate atom: True/False with an exactly verified certificate, or None when the
    modular search does not yield one. gens: the integer Krylov vectors of V in k^X (rank len(gens)
    over Q, from the exact basis B). Over F_p a reduced basis of W_l = V cap k^{E_l} is computed and
    lifted; each lifted vector is verified to lie in V (exact membership in B). If rank_p(gens) =
    rank_Q(gens), then dim_p W_l >= dim_Q W_l, so verified independent lifts spanning dim_p W_l
    vectors span W_l over Q; the exact LP on that basis then decides, and its outcome is exact."""
    import numpy as np
    n = len(I.f)
    G = np.array(gens, dtype=np.int64)
    R, piv = _rref_mod(G)
    if len(piv) != len(gens):
        return {}
    pivset = {}
    for i, pc in enumerate(piv):
        pivset.setdefault(I.cls[pc], []).append(i)
    out = {}
    for l in cand:
        rows_l = pivset.get(l, [])
        if not rows_l:
            out[l] = False
            continue
        El = sorted(E[l])
        mask = np.ones(n, dtype=bool)
        mask[El] = False
        Rl = R[rows_l]
        outc = np.nonzero(Rl[:, mask].any(axis=0))[0]
        outcols = np.nonzero(mask)[0][outc]
        if len(outcols):
            Kt, kp = _rref_mod(Rl[:, outcols].T.copy())
            free = [j for j in range(len(rows_l)) if j not in kp]
            K = []
            for fcol in free:
                v = np.zeros(len(rows_l), dtype=np.int64)
                v[fcol] = 1
                for rr, pc in zip(Kt, kp):
                    v[pc] = (-int(rr[fcol])) % MODP
                K.append(v)
        else:
            K = [np.eye(len(rows_l), dtype=np.int64)[j] for j in range(len(rows_l))]
        if not K:
            out[l] = False
            continue
        Wm = np.array([(np.array(kv, dtype=object).dot(Rl.astype(object))) % MODP for kv in K],
                      dtype=np.int64)[:, El]
        Wr, wp = _rref_mod(Wm)
        basis = []
        for row in Wr:
            vec = [_ratrec(a) for a in row]
            if any(v is None for v in vec):
                return None
            den = 1
            for v in vec:
                den = den * v.denominator // gcd(den, v.denominator)
            full = [0] * n
            for x, v in zip(El, vec):
                full[x] = int(v * den)
            if not B.contains(full):
                return None
            basis.append([Fr(v) for v in vec])
        # exact LP on W_l: s = M z >= 0, sum s = 1, s in the column span of M (M = basis^T)
        M = [[basis[j][i] for j in range(len(basis))] for i in range(len(El))]
        Nl = _kernel([[M[i][j] for i in range(len(El))] for j in range(len(basis))], len(El))
        st, _ = lp_feasible([list(row) for row in Nl] + [[Fr(1)] * len(El)],
                            [Fr(0)] * len(Nl) + [Fr(1)])
        out[l] = st == 'feasible'
    return out


def recmono_plus(I, signed=None):
    """The two non-negative record classes of B13 item 4, pointwise first, then preparation mixtures.

    pt:   atom l is witnessed iff V (in k^X) contains a nonzero v >= 0 supported on the atom E_l; by
          (P2) such v are exactly the non-negative vectors of V cap Conc(l). Every such v has
          Phi(v) = mass(v) Phi(1_l) in Q, so only atoms with Phi(1_l) in Q are candidates, and a
          signed RecMono that fails makes RecMono+pt fail (P1, kernel-checked); `signed` is the
          certified signed reading when known. A candidate atom is witnessed when some orbit vector
          is supported on E_l; otherwise it is decided by an exact LP on V cap k^{E_l}, whose basis
          is found modulo a prime and verified exactly (_pt_witnesses_modular), or else computed
          from an exact reduced echelon basis of V in k^X.
    prep: atom l is witnessed iff some orbit vector f_#^t mu (mu a preparation) is supported on E_l;
          cone(P-orbit) cap Conc(l) is generated by those (non-negative generators, no cancellation).
          The atoms met by supp f_#^t mu are sigma^t of the atoms met by supp mu.
    Each column reads True iff the label columns Phi(1_l) of the witnessed atoms span Q. Yields
    ('pt', result) then ('prep', result) so that a limit reached during prep keeps pt."""
    QB = Basis(I.D)
    for v in (I.phi(g) for g in I.kry):
        QB.add(v)
    d = QB.rank()
    n = len(I.f)
    atom_of = I.cls
    E = {}
    for x in range(n):
        E.setdefault(atom_of[x], set()).add(x)

    def span_info(atoms):
        B_ = Basis(I.D)
        inQ = True
        for l in sorted(atoms):
            col = I.label_col(l)
            inQ = inQ and QB.contains(col)
            B_.add(col)
        return B_.rank() == d, B_.rank(), inQ

    # atoms met by the orbit supports: iterate sigma on the atom sets of the preparations
    # (once every atom of the set lies on a sigma-cycle, sigma is injective on it and the size is fixed)
    # the atoms on sigma-cycles are the image of sigma^m for any m >= L (repeated squaring)
    g, m = list(I.sigma), 1
    while m < I.L:
        g = [g[g[l]] for l in range(I.L)]
        m *= 2
    on_cycle = set(g)
    orbit_atoms = set()
    for p in I.preps:
        S = frozenset(atom_of[x] for x in _sparse(p))
        while len(S) > 1 and not S <= on_cycle:
            S = frozenset(I.sigma[l] for l in S)
        if len(S) == 1:
            l = next(iter(S))
            while l not in orbit_atoms:
                orbit_atoms.add(l)
                l = I.sigma[l]
    inQ_atoms = {l for l in range(I.L) if QB.contains(I.label_col(l))}
    info = {'dimQ': d, 'route': None}
    if signed is False:
        pt_atoms = orbit_atoms & inQ_atoms
        info['route'] = 'P1 (signed RecMono fails)'
        value = False
    else:
        ok0, _, _ = span_info(orbit_atoms)
        pt_atoms = set(orbit_atoms)
        if ok0:
            info['route'] = 'orbit witnesses span Q'
            value = True
        else:
            # exact Krylov basis of V in k^X (integer echelon)
            B = Basis(n)
            gens = []
            for p in I.preps:
                v = [0] * n
                for x, a in _sparse(p).items():
                    v[x] += int(a)
                while B.add(v):
                    gens.append(v)
                    w = [0] * n
                    for x, a in enumerate(v):
                        if a:
                            w[I.f[x]] += a
                    v = w
            info['dimVX'] = len(gens)
            cand = sorted(inQ_atoms - orbit_atoms)
            res = _pt_witnesses_modular(I, gens, B, cand, E)
            if res is None or len(res) != len(cand):
                info['route'] = 'exact echelon'
                res = _pt_exact(I, cand, E)
            else:
                info['route'] = 'modular search, exact verification'
            pt_atoms |= {l for l, w in res.items() if w}
            value = span_info(pt_atoms)[0]
    ok, rk, inQ = span_info(pt_atoms)
    if signed is not False:
        assert ok == value
    info.update({'value': value, 'rank': rk, 'n_atoms': len(pt_atoms), 'in_Q': inQ})
    yield 'pt', info
    ok2, rk2, inQ2 = span_info(orbit_atoms)
    yield 'prep', {'value': ok2, 'rank': rk2, 'dimQ': d, 'n_atoms': len(orbit_atoms), 'in_Q': inQ2,
                   'subset_of_pt': orbit_atoms <= pt_atoms}


def _pt_exact(I, cand, E):
    """Exact fallback: reduced echelon basis of V in k^X over the rationals; for each candidate atom
    an exact LP for a non-negative vector of V cap k^{E_l} of mass 1."""
    rows = {}

    def reduce(v):
        for c in [c for c in v if c in rows]:
            a = v.get(c)
            if a:
                for k2, b in rows[c].items():
                    w = v.get(k2, 0) - a * b
                    if w:
                        v[k2] = w
                    else:
                        v.pop(k2, None)
        return v

    def add(v):
        v = reduce(dict(v))
        if not v:
            return False
        p = min(v)
        a = v[p]
        v = {k2: b / a for k2, b in v.items()}
        for q, row in rows.items():
            c = row.get(p)
            if c:
                for k2, b in v.items():
                    w = row.get(k2, 0) - c * b
                    if w:
                        row[k2] = w
                    else:
                        row.pop(k2, None)
        rows[p] = v
        return True
    for p in I.preps:
        v = _sparse(p)
        while add(v):
            w = {}
            for x, a in v.items():
                w[I.f[x]] = w.get(I.f[x], 0) + a
            v = w
    piv_by_atom = {}
    for pc in rows:
        piv_by_atom.setdefault(I.cls[pc], []).append(pc)
    out = {}
    for l in cand:
        pcs = piv_by_atom.get(l, [])
        if not pcs:
            out[l] = False
            continue
        El = E[l]
        R_ = [rows[pc] for pc in sorted(pcs)]
        outside = sorted({x for r in R_ for x in r if x not in El})
        K = _kernel([[r.get(x, 0) for r in R_] for x in outside], len(R_))
        if not K:
            out[l] = False
            continue
        inside = sorted({x for r in R_ for x in r if x in El})
        M = [[sum(c * r.get(x, 0) for c, r in zip(kv, R_)) for kv in K] for x in inside]
        Nl = _kernel([[M[i][j] for i in range(len(inside))] for j in range(len(K))], len(inside))
        st, _ = lp_feasible([list(row) for row in Nl] + [[Fr(1)] * len(inside)],
                            [Fr(0)] * len(Nl) + [Fr(1)])
        out[l] = st == 'feasible'
    return out
