"""BORN-NAT (#1059), resumed run: independent checker of the exact outputs and certificates.

Imports nothing from natalg.py, natcore.py or frag.py. From the model (f, r) and the preparation
laws it recomputes the record histories (its own partition refinement), the readout functionals at
every time, and the readout signatures of every orbit law, and re-verifies:
  dim Q (a nonzero d x d minor in the recorded coordinates, and every signature in the span of d of
  them), the monomial flag and G1's condition, invertibility of A, the uninformative flag, every
  extreme-point and non-extreme-point certificate, the rays, the map A, the unit and the effect
  covectors of a mixing fragment, every exponent-analysis certificate (L-ind, L-d3, L-eff; the A2.3
  routine: its 'yes' certificate is verified, its 'no' is recomputed), the LP preconditions of
  AMEND-2 B3 (check_preconditions) and the LP certificate (_check_lp: a feasible decomposition by
  cone membership; a Farkas matrix against both generator lists, re-enumerated here).
AMEND-2: check() covers the label stage only; the LP and exponent stages are checked by their own
functions, so that each stage is certified when it completes (B5, B13 item 2). G5 assigns no label
(B2). check_decomposition verifies the stated decompositions of the L4 and L6 controls (B4).
"""

from fractions import Fraction as Fr
from itertools import combinations
from math import gcd


def _rank(rows):
    M = [[Fr(x) for x in r] for r in rows]
    rk = 0
    ncol = len(M[0]) if M else 0
    for col in range(ncol):
        p = next((i for i in range(rk, len(M)) if M[i][col] != 0), None)
        if p is None:
            continue
        M[rk], M[p] = M[p], M[rk]
        for i in range(rk + 1, len(M)):
            if M[i][col] != 0:
                q = M[i][col] / M[rk][col]
                M[i] = [a - q * b for a, b in zip(M[i], M[rk])]
        rk += 1
    return rk


def _det(M):
    M = [[Fr(x) for x in r] for r in M]
    n = len(M)
    s = Fr(1)
    for c in range(n):
        p = next((i for i in range(c, n) if M[i][c] != 0), None)
        if p is None:
            return Fr(0)
        if p != c:
            M[c], M[p] = M[p], M[c]
            s = -s
        s *= M[c][c]
        for i in range(c + 1, n):
            q = M[i][c] / M[c][c]
            if q:
                M[i] = [a - q * b for a, b in zip(M[i], M[c])]
    return s


def _solve_square(M, b):
    """x with M x = b for an invertible square M (Cramer-free elimination)."""
    n = len(M)
    A = [[Fr(x) for x in r] + [Fr(bi)] for r, bi in zip(M, b)]
    for c in range(n):
        p = next(i for i in range(c, n) if A[i][c] != 0)
        A[c], A[p] = A[p], A[c]
        piv = A[c][c]
        A[c] = [x / piv for x in A[c]]
        for i in range(n):
            if i != c and A[i][c] != 0:
                q = A[i][c]
                A[i] = [x - q * y for x, y in zip(A[i], A[c])]
    return [A[i][n] for i in range(n)]


def _dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def _modadd(ech, row, p):
    """Insert a row into an echelon dict modulo p; True if the rank grew."""
    v = [a % p for a in row]
    while True:
        k = next((i for i, a in enumerate(v) if a), None)
        if k is None:
            return False
        if k not in ech:
            inv = pow(v[k], p - 2, p)
            ech[k] = [a * inv % p for a in v]
            return True
        b = ech[k]
        c = v[k]
        v = [(x - c * y) % p for x, y in zip(v, b)]


def _ech_add(ech, row):
    """Insert an integer row into an echelon dict {pivot: row}; True if the rank grew."""
    v = list(row)
    while True:
        p = next((i for i, a in enumerate(v) if a), None)
        if p is None:
            return False
        if p not in ech:
            ech[p] = v
            return True
        b = ech[p]
        v = [b[p] * x - v[p] * y for x, y in zip(v, b)]
        g = 0
        for a in v:
            g = gcd(g, a)
        if g > 1:
            v = [a // g for a in v]


class Model:
    def __init__(self, f, r):
        n = len(f)
        key = list(r)
        while True:
            ids = {}
            new = [ids.setdefault((key[x], key[f[x]]), len(ids)) for x in range(n)]
            if len(ids) == len(set(key)):
                break
            key = new
        ids = {}
        self.h = [ids.setdefault(k, len(ids)) for k in key]
        L = len(ids)
        self.L = L
        self.sig = [0] * L
        self.out0 = [None] * L
        for x in range(n):
            self.sig[self.h[x]] = self.h[f[x]]
            self.out0[self.h[x]] = r[x]
        ys = sorted(set(r), key=repr)
        self.ys = ys
        # readout rows at times 0..T, until one full time step adds no rank (then the span is
        # invariant under the shift and contains the readouts at every later time)
        ech = {}
        self.maps = []
        rows = {}
        cur = list(range(L))
        t = 0
        while True:
            self.maps.append(cur)
            grew = False
            for y in ys:
                row = tuple(1 if self.out0[cur[l]] == y else 0 for l in range(L))
                if any(row):
                    rows.setdefault(row, (t, y))
                    if _ech_add(ech, row):
                        grew = True
            if not grew and t > 0:
                break
            cur = [self.sig[c] for c in cur]
            t += 1
        self.rows = list(rows)
        self.D = len(ech)
        self.f, self.r = f, r

    def mass(self, v):
        m = [0] * self.L
        for x, a in (v.items() if isinstance(v, dict) else enumerate(v)):
            if a:
                m[self.h[x]] += a
        return m

    def push(self, m):
        o = [0] * self.L
        for l, a in enumerate(m):
            if a:
                o[self.sig[l]] += a
        return o

    def full(self, m):
        nz = [(l, a) for l, a in enumerate(m) if a]
        return [sum(a for l, a in nz if row[l]) for row in self.rows]

    def coord(self, m, psi):
        out = []
        for t, y in psi:
            while t >= len(self.maps):
                self.maps.append([self.sig[c] for c in self.maps[-1]])
            mp = self.maps[t]
            out.append(sum(a for l, a in enumerate(m) if a and self.out0[mp[l]] == y))
        return out


def check(f, r, preps, res):
    """Raise AssertionError on any discrepancy; return a short summary."""
    M = Model(f, r)
    psi = [tuple(p) for p in res['psi']]
    d = res['dimQ']
    masses = [M.mass(p) for p in preps]

    def iterate(i, s):
        v = masses[i]
        for _ in range(s):
            v = M.push(v)
        return v
    # Q: the recorded Krylov vectors, recomputed; the readout signatures of every preparation
    # mass and of the shift of every Krylov vector must lie in their span (then the span is Q)
    gens = [iterate(i, s) for i, s in res['kry_src']]
    C = [M.coord(g, psi) for g in gens]
    # rank >= d: d coordinate vectors independent modulo a prime (integer vectors, so then
    # independent over Q); rank <= d: either d equals the rank of the readout functionals, or
    # every signature lies in the span of the d chosen ones (exact)
    P0 = 1000003
    basis, ech = [], {}
    for i, c in enumerate(C):
        if _modadd(ech, c, P0):
            basis.append(i)
        if len(basis) == d:
            break
    assert len(basis) == d and len(psi) == d and len(gens) == d, 'dimQ lower bound'
    full = d == M.D
    if not full:
        Bc = [C[i] for i in basis]
        Bt = [list(x) for x in zip(*Bc)]
        Bf = [M.full(gens[i]) for i in basis]

        def in_span(fullv, coordv):
            lam = _solve_square(Bt, coordv)
            comb = [sum(l * b[k] for l, b in zip(lam, Bf)) for k in range(len(fullv))]
            return comb == [Fr(x) for x in fullv]
        for g in masses + [M.push(g) for g in gens]:
            assert in_span(M.full(g), M.coord(g, psi)), 'dimQ upper bound'
    # monomial flag and G1's condition
    if full:
        inQ = list(range(M.L))
        mono = True
    else:
        inQ = []
        for l in range(M.L):
            e = [0] * M.L
            e[l] = 1
            if in_span(M.full(e), M.coord(e, psi)):
                inQ.append(l)
        mono = _rank([M.coord([int(k == l) for k in range(M.L)], psi) for l in inQ]) == d if inQ else d == 0
    assert mono == res['monomial'], 'monomial flag'
    support = set()
    for m in masses:
        for l, a in enumerate(m):
            while a and l not in support:
                support.add(l)
                l = M.sig[l]
    assert (support <= set(inQ)) == res['G1cond'], 'G1 condition'
    inv = None
    sigs = set()
    for m in masses:
        tot = sum(m)
        sigs.add(tuple(Fr(a, tot) for a in M.full(m)))
    assert len(sigs) == res['n_prep_signatures'], 'prep signatures'
    unin = d <= 1 or len(sigs) <= 1
    assert unin == res['uninformative'], 'uninformative'
    if not unin and not mono:
        inv = _rank([M.coord(M.push(g), psi) for g in gens]) == d
    assert inv == res['A_invertible'], 'A invertible'
    summary = {'dimQ': d, 'monomial': mono, 'G1cond': res['G1cond']}
    if res['label'] in ('uninformative', 'monomial', 'stochastic'):
        exp = 'uninformative' if unin else ('monomial' if mono else ('stochastic' if not inv else None))
        assert exp == res['label'], 'label'
        return summary
    assert not unin and not mono and inv, 'label preconditions'
    # points and extremality certificates: every orbit vector, each orbit followed until its
    # point of Q repeats a listed point (the coordinates psi are injective on Q, verified above)
    gens, src = [], []
    seenp = set()
    for i, m in enumerate(masses):
        v, s = m, 0
        while True:
            tot = sum(v)
            key = tuple(Fr(x, tot) for x in M.coord(v, psi))
            if key in seenp:
                break
            seenp.add(key)
            gens.append(v)
            src.append((i, s))
            v = M.push(v)
            s += 1
    gi = {s: k for k, s in enumerate(src)}

    def point(s):
        g = gens[gi[tuple(s)]]
        tot = sum(g)
        return [Fr(x, tot) for x in M.coord(g, psi)]
    pts = [point(p['src']) for p in res['points']]
    keys = {tuple(p) for p in pts}
    assert len(keys) == len(pts), 'points distinct'
    for g in gens:
        tot = sum(g)
        assert tuple(Fr(x, tot) for x in M.coord(g, psi)) in keys, 'every orbit point listed'
    n_ext = 0
    for i, p in enumerate(res['points']):
        if p['status'] == 'infeasible':
            n_ext += 1
            y = [Fr(x) for x in p['cert']]
            assert _dot(y, pts[i]) < 0, 'farkas'
            for j, q in enumerate(pts):
                if j != i:
                    assert _dot(y, q) >= 0, 'farkas'
        else:
            lam = {int(j): Fr(x) for j, x in p['cert'].items()}
            assert all(x >= 0 for x in lam.values()) and i not in lam, 'conv'
            comb = [sum(x * pts[j][k] for j, x in lam.items()) for k in range(d)]
            assert comb == pts[i], 'conv'
    assert n_ext == res['n_rays'], 'ray count'
    lab = 'classical-noisy' if n_ext == d else ('mixing' if n_ext > d else 'K-exhaust failure')
    assert lab == res['label'], 'label'
    rays = [point(s) for s in res['ray_src']]
    assert rays == [[Fr(x) for x in r] for r in res['rays']], 'rays'
    # A, unit, effects
    A = [[Fr(x) for x in row] for row in res['A']]
    unit = [Fr(x) for x in res['unit']]
    for g in gens:
        tot = sum(g)
        p = [Fr(x, tot) for x in M.coord(g, psi)]
        assert _dot(unit, p) == 1, 'unit'
        q = [Fr(x, tot) for x in M.coord(M.push(g), psi)]
        assert [_dot(row, p) for row in A] == q, 'A'
    if res['label'] != 'mixing' or res['effects'] is None:
        # effects are formed for 'mixing' only (AMEND-2 B3); None: the effect cap (B8)
        return summary
    # effects: the unit and every time-0 readout composed with A^t, recomputed here
    basis = []
    for i, g in enumerate(gens):
        if _rank([M.coord(gens[j], psi) for j in basis] + [M.coord(g, psi)]) > len(basis):
            basis.append(i)
        if len(basis) == d:
            break
    bpts = [point(src[i]) for i in basis]
    bmass = [sum(gens[i]) for i in basis]
    Bpt = [list(x) for x in zip(*bpts)]
    effs = [[Fr(x) for x in e] for e in res['effects']]
    want = set()
    want.add(tuple(_solve_square([list(r) for r in bpts], [Fr(1)] * d)))
    for y in M.ys:
        vals = [Fr(sum(a for l, a in enumerate(gens[i]) if a and M.out0[l] == y), m)
                for i, m in zip(basis, bmass)]
        e = _solve_square([list(r) for r in bpts], vals)
        while any(e) and tuple(e) not in want:
            want.add(tuple(e))
            e = [sum(e[i] * A[i][j] for i in range(d)) for j in range(d)]
    assert {tuple(e) for e in effs} == want and len(effs) == len(want), 'effects'
    summary['n_rays'] = n_ext
    summary['ctx'] = (rays, A, unit, effs, d)
    return summary


def check_preconditions(pcert, rays, effs, unit, d):
    """AMEND-2 B3: the effects span Q*, u - e = sum lambda_j e_j with lambda >= 0 for every
    effect e (certificate verified), and the rays span Q."""
    assert _rank(effs) == d, 'non-spanning'
    comp = [[Fr(x) for x in lam] for lam in pcert['comp']]
    assert len(comp) == len(effs), 'complement certificate count'
    for e, lam in zip(effs, comp):
        assert all(x >= 0 for x in lam) and len(lam) == len(effs), 'complement certificate sign'
        assert [sum(l_ * f[c] for l_, f in zip(lam, effs)) for c in range(d)] == \
            [Fr(unit[c]) - Fr(e[c]) for c in range(d)], 'not complement-closed'
    assert _rank(rays) == d, 'rays not spanning'
    return True


def check_precondition_failure(name, info, rays, effs, unit, d):
    """Independent confirmation of a failed B3 precondition: a rank below d for 'non-spanning' and
    'rays not spanning'; a verified Farkas vector for 'not complement-closed'."""
    if name == 'non-spanning':
        return _rank(effs) < d
    if name == 'rays not spanning':
        return _rank(effs) == d and _rank(rays) < d
    assert name == 'not complement-closed'
    if _rank(effs) != d:
        return False
    e = effs[info['effect']]
    y = [Fr(t) for t in info['farkas']]
    return (all(_dot(y, f) >= 0 for f in effs)
            and _dot(y, [Fr(unit[c]) - Fr(e[c]) for c in range(d)]) < 0)


def check_decomposition(pairs, rays, effs, d):
    """AMEND-2 B4 (L4, L6): Id = sum s x w^T with s >= 0, every x in the effect-dual cone
    (e.x >= 0 for every effect) and every w in the state-dual cone (w.rho >= 0 for every ray)."""
    tot = [[Fr(0)] * d for _ in range(d)]
    for s, x, w in pairs:
        s = Fr(s)
        x = [Fr(t) for t in x]
        w = [Fr(t) for t in w]
        assert s >= 0, 'coefficient'
        assert all(_dot(e, x) >= 0 for e in effs), 'effect-dual membership'
        assert all(_dot(w, r) >= 0 for r in rays), 'state-dual membership'
        for i in range(d):
            for j in range(d):
                tot[i][j] += s * x[i] * w[j]
    assert tot == [[Fr(int(i == j)) for j in range(d)] for i in range(d)], 'identity'
    return True


def check_farkas_matrix(Y, rays, effs, d):
    """A given Farkas matrix (B3's preregistered square certificate): both generator lists
    re-enumerated here, x^T Y w >= 0 on every generator pair and tr Y < 0."""
    Y = [[Fr(t) for t in row] for row in Y]
    X = _gens_by_enumeration(effs, d)
    W = _gens_by_enumeration(rays, d)
    for x in X:
        for w in W:
            assert sum(x[i] * Y[i][k] * w[k] for i in range(d) for k in range(d)) >= 0, 'Farkas pair'
    assert sum(Y[i][i] for i in range(d)) < 0, 'Farkas trace'
    return True


def _gens_by_enumeration(cons, d):
    out = set()
    for S in combinations(range(len(cons)), d - 1):
        sub = [cons[i] for i in S]
        if _rank(sub) < d - 1:
            continue
        # one-dimensional kernel
        x = _kernel_vector(sub, d)
        for s in (1, -1):
            v = [s * a for a in x]
            if all(_dot(c, v) >= 0 for c in cons):
                k = next(a for a in v if a != 0)
                out.add(tuple(a / abs(k) for a in v))
    return out


def _kernel_vector(rows, d):
    M = [[Fr(x) for x in r] for r in rows]
    piv = []
    rk = 0
    for c in range(d):
        p = next((i for i in range(rk, len(M)) if M[i][c] != 0), None)
        if p is None:
            continue
        M[rk], M[p] = M[p], M[rk]
        pv = M[rk][c]
        M[rk] = [x / pv for x in M[rk]]
        for i in range(len(M)):
            if i != rk and M[i][c] != 0:
                q = M[i][c]
                M[i] = [a - q * b for a, b in zip(M[i], M[rk])]
        piv.append(c)
        rk += 1
    free = [c for c in range(d) if c not in piv][0]
    x = [Fr(0)] * d
    x[free] = Fr(1)
    for row, c in zip(M, piv):
        x[c] = -row[free]
    return x


def _check_lp(label, cert, rays, effs, d):
    X = [[Fr(t) for t in x] for x in cert['X']]
    W = [[Fr(t) for t in w] for w in cert['W']]
    # every listed generator lies in its cone (enough for a feasible decomposition)
    assert all(_dot(e, x) >= 0 for x in X for e in effs) and all(any(x) for x in X), 'effect-dual membership'
    assert all(_dot(w, r) >= 0 for w in W for r in rays) and all(any(w) for w in W), 'state-dual membership'
    cols = [[x[i] * w[j] for i in range(d) for j in range(d)] for x in X for w in W]
    b = [Fr(int(i == j)) for i in range(d) for j in range(d)]
    v = [Fr(t) for t in cert['vec']]
    if label == 'simplex-embeddable':
        assert all(t >= 0 for t in v) and len(v) == len(cols)
        assert [sum(t * c[k] for t, c in zip(v, cols) if t) for k in range(d * d)] == b, 'LP feasible'
    else:
        assert label == 'nonclassical'
        # a Farkas vector needs the complete generator lists: re-enumerate them independently
        norm = lambda v_: tuple(a / abs(next(t for t in v_ if t != 0)) for a in v_)
        assert {norm(x) for x in X} == _gens_by_enumeration(effs, d), 'effect-dual generators'
        assert {norm(w) for w in W} == _gens_by_enumeration(rays, d), 'state-dual generators'
        assert all(_dot(v, c) >= 0 for c in cols) and _dot(v, b) < 0, 'LP Farkas'


def _check_exponent(key, dec, rays, A, effs, d):
    st, why = dec
    n = len(rays)
    F, p = key[0], int(key[1:])
    if st == 'undecided':
        return
    if st == 'no':
        rule = why['rule']
        if rule == 'L-ind':
            S = why['rays']
            size = (p + 1) if F == 'R' else (p // 2 + 1)
            assert len(set(S)) == size and max(S) < n
            assert _rank([rays[i] for i in S]) < size, 'L-ind'
        elif rule == 'L-d3':
            assert d == 3 and n >= 4 and ((F == 'R' and p >= 3) or (F == 'C' and p == 4))
        elif rule == 'L-eff':
            assert d == 3 and n >= 4 and p == 2
            e = effs[why['effect']]
            Z = why['rays']
            assert len(set(Z)) == 2 and all(_dot(e, rays[i]) == 0 for i in Z)
            assert any(_dot(e, r) != 0 for r in rays)
        elif rule == 'routine':
            assert p == 2
            got = routine_check(rays, A, effs, d)
            assert got == ('no', why['step']), ('routine no', got, why['step'])
        else:
            raise AssertionError(rule)
        return
    assert st == 'yes' and p == 2 and 'routine' in why
    c = why['routine']
    q = [[Fr(x) for x in r] for r in c['q']]
    lam = Fr(c['lam'])
    fs = [[Fr(x) for x in v] for v in c['f']]
    verify_routine_yes(q, lam, fs, rays, A, effs)


def verify_routine_yes(q, lam, fs, rays, A, effs):
    d = 3
    assert all(q[i][j] == q[j][i] for i in range(d) for j in range(d))
    assert _det(q) > 0 and len(rays) >= 5
    B = lambda a, b: _dot(a, [_dot(row, b) for row in q])
    assert all(B(r, r) == 0 for r in rays), 'null rays'
    assert all(B(rays[0], r) > 0 for r in rays[1:]), 'nappe'
    AtqA = [[sum(A[k][i] * q[k][l] * A[l][j] for k in range(d) for l in range(d)) for j in range(d)]
            for i in range(d)]
    assert lam > 0 and all(AtqA[i][j] == lam * q[i][j] for i in range(d) for j in range(d)), 'similitude'
    t = [a + b for a, b in zip(rays[0], rays[1])]
    assert len(fs) == len(effs)
    for e, f in zip(effs, fs):
        assert [_dot(row, f) for row in q] == list(e), 'f_e'
        assert B(f, f) >= 0 and B(f, t) >= 0, 'forward cone'
    return True


def routine_check(rays, A, effs, d):
    """Independent recomputation of the A2.3 routine's outcome (step of a 'no')."""
    if d != 3 or len(rays) < 5:
        return ('out',)
    idx = [(i, j) for i in range(3) for j in range(i, 3)]
    rows = [[(r[i] * r[j]) * (1 if i == j else 2) for (i, j) in idx] for r in rays]
    if _rank(rows) != 5:
        return ('no', '2')
    sol = _kernel_vector(rows, 6)
    q = [[Fr(0)] * 3 for _ in range(3)]
    for (i, j), x in zip(idx, sol):
        q[i][j] = q[j][i] = x
    dq = _det(q)
    if dq == 0:
        return ('no', '2')
    if dq < 0:
        q = [[-x for x in r] for r in q]
    B = lambda a, b: _dot(a, [_dot(row, b) for row in q])
    if not all(B(rays[0], r) > 0 for r in rays[1:]):
        return ('no', 'b')
    AtqA = [[sum(A[k][i] * q[k][l] * A[l][j] for k in range(3) for l in range(3)) for j in range(3)]
            for i in range(3)]
    i0, j0 = next((i, j) for i in range(3) for j in range(3) if q[i][j] != 0)
    lam = AtqA[i0][j0] / q[i0][j0]
    if lam <= 0 or any(AtqA[i][j] != lam * q[i][j] for i in range(3) for j in range(3)):
        return ('no', 'c')
    t = [a + b for a, b in zip(rays[0], rays[1])]
    for e in effs:
        f = _solve_square(q, e)
        if B(f, f) < 0 or B(f, t) < 0:
            return ('no', 'd')
    return ('yes',)


def check_closed_form(rays, A, effs, p, cert):
    """Independent check of a closed-form certificate at exponent p (amplitudes in R^2): every ray
    maps under phi to a positive multiple of the symmetrized a^(x)p, phi A phi^-1 is induced by B,
    and every effect is sum beta_j <b_j, .>^p o phi with beta_j >= 0 (odd p: nonnegative
    coordinates of every a_i and b_j). Returns True or raises AssertionError."""
    from math import comb
    d = p + 1
    phi = [[Fr(x) for x in r] for r in cert['phi']]
    assert len(rays) == len(cert['amps']) and len(effs) == len(cert['eff']) and len(A) == d
    assert _det(phi) != 0
    if p % 2:
        assert all(x >= 0 for a in cert['amps'] for x in a)
        assert all(x >= 0 for pairs in cert['eff'] for _, b in pairs for x in b)
    mono = lambda a: [Fr(a[0]) ** (p - k) * Fr(a[1]) ** k for k in range(d)]
    for ray, a in zip(rays, cert['amps']):
        img = [_dot(row, ray) for row in phi]
        s = mono(a)
        c = None
        for x, y in zip(img, s):
            if y != 0:
                c = x / y
                break
        assert c is not None and c > 0 and all(x == c * y for x, y in zip(img, s))
    B = [[Fr(x) for x in r] for r in cert['B']]
    # phi A = S_p(B) phi on the basis s(1, j), j = 0..p, which spans Sym^p
    for j in range(d):
        a = [Fr(1), Fr(j)]
        Ba = [B[0][0] + B[0][1] * j, B[1][0] + B[1][1] * j]
        x = _solve_square(phi, mono(a))                       # x = phi^-1 s(a)
        Ax = [_dot(row, x) for row in A]
        assert [_dot(row, Ax) for row in phi] == mono(Ba)
    for e, pairs in zip(effs, cert['eff']):
        tot = [Fr(0)] * d
        for beta, b in pairs:
            beta = Fr(beta)
            assert beta >= 0
            for k in range(d):
                tot[k] += beta * comb(p, k) * Fr(b[0]) ** (p - k) * Fr(b[1]) ** k
        assert [sum(tot[i] * phi[i][j] for i in range(d)) for j in range(d)] == [Fr(x) for x in e]
    return True


def check_s3(cert, rays, effs, unit, d):
    """AMEND-3 S3 certificate, checked directly against the hypotheses of the kernel theorem
    `BornNatStruct.s3_lp_infeasible`: the rays (the instance's certified extreme points) are
    distinct and more than d; the unit is positive on every ray; for each ray a covector negative on
    it and non-negative on every other ray; the generator list of the effect-dual cone equals an
    independent re-enumeration; each generator is a non-negative combination of the rays."""
    rays = [[Fr(t) for t in r] for r in rays]
    assert len({tuple(r) for r in rays}) == len(rays), 'S3: rays distinct'
    assert len(rays) > d, 'S3: more rays than the dimension'
    assert all(_dot([Fr(t) for t in unit], r) > 0 for r in rays), 'S3: positive covector'
    sep = [[Fr(t) for t in y] for y in cert['sep']]
    assert len(sep) == len(rays), 'S3: separating covectors'
    for i, y in enumerate(sep):
        assert _dot(y, rays[i]) < 0, 'S3: separation'
        assert all(_dot(y, r) >= 0 for j, r in enumerate(rays) if j != i), 'S3: separation'
    X = [[Fr(t) for t in x] for x in cert['X']]
    norm = lambda v_: tuple(a / abs(next(t for t in v_ if t != 0)) for a in v_)
    assert {norm(x) for x in X} == _gens_by_enumeration(effs, d), 'S3: effect-dual generators'
    assert len(cert['dec']) == len(X), 'S3: decompositions'
    for x, lam in zip(X, cert['dec']):
        lam = [Fr(t) for t in lam]
        assert len(lam) == len(rays) and all(t >= 0 for t in lam), 'S3: decomposition sign'
        assert [sum(l_ * r[c] for l_, r in zip(lam, rays)) for c in range(d)] == x, 'S3: decomposition'
    return True
