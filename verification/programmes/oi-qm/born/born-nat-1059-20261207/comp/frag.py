"""BORN-NAT (#1059), amendment 1: exponent analysis of a fragment, its decision routine, the
closed-form certificate test, and the K-generic draws.

A fragment is a dict with
  'd'     : dim Q,
  'rays'  : the extreme rays (lists of Fractions, coordinates of Q),
  'A'     : the induced map on Q (d x d, rows),
  'unit'  : the unit covector,
  'meas'  : the time-0 measurements, each a list of outcome covectors,
  'effects': every distinct nonzero effect covector (the unit, and e o A^t for each outcome e of a
             time-0 measurement and every t), built by close_effects.
A covector e acts on a vector v as sum(e_i v_i).

Exclusion rules (RESULT.md section 2): L-ind, L-d3, L-eff. Decision routine: AMEND-1 A2.3
(p = 2, dim Q = 3, at least five rays, over R and C). Anything else reads 'undecided' unless a
closed-form certificate (AMEND-1 A2.2, A2.4 (iv)) is supplied and verifies.
"""

from fractions import Fraction as Fr
from itertools import combinations
import random

FP = (('R', 2), ('R', 3), ('R', 4), ('C', 2), ('C', 4))


# ---------------------------------------------------------------- exact linear algebra

def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def matvec(M, v):
    return [dot(row, v) for row in M]


def matmul(A, B):
    Bt = list(zip(*B))
    return [[dot(r, c) for c in Bt] for r in A]


def transpose(A):
    return [list(r) for r in zip(*A)]


def ident(d):
    return [[Fr(int(i == j)) for j in range(d)] for i in range(d)]


def rref(M):
    M = [[Fr(x) for x in r] for r in M]
    rows = len(M)
    cols = len(M[0]) if rows else 0
    piv = []
    r = 0
    for c in range(cols):
        p = next((i for i in range(r, rows) if M[i][c] != 0), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        inv = 1 / M[r][c]
        M[r] = [x * inv for x in M[r]]
        for i in range(rows):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [x - f * y for x, y in zip(M[i], M[r])]
        piv.append(c)
        r += 1
        if r == rows:
            break
    return M[:r], piv


def rank(vecs):
    if not vecs:
        return 0
    return len(rref(vecs)[1])


def nullspace(M, n):
    """A fixed rational basis of {x in Q^n : M x = 0} (RREF, free variables in increasing order)."""
    if not M:
        return [[Fr(int(i == j)) for i in range(n)] for j in range(n)]
    R, piv = rref(M)
    free = [c for c in range(n) if c not in piv]
    basis = []
    for fcol in free:
        x = [Fr(0)] * n
        x[fcol] = Fr(1)
        for row, pc in zip(R, piv):
            x[pc] = -row[fcol]
        basis.append(x)
    return basis


def solve(M, b):
    """Some x with M x = b, or None."""
    n = len(M[0])
    aug = [list(r) + [bi] for r, bi in zip(M, b)]
    R, piv = rref(aug)
    if n in piv:
        return None
    x = [Fr(0)] * n
    for row, pc in zip(R, piv):
        x[pc] = row[n]
    return x


def inverse(M):
    d = len(M)
    aug = [list(r) + [Fr(int(i == j)) for j in range(d)] for i, r in enumerate(M)]
    R, piv = rref(aug)
    if piv[:d] != list(range(d)) or len(R) < d:
        return None
    return [r[d:] for r in R]


def det(M):
    M = [[Fr(x) for x in r] for r in M]
    d = len(M)
    s = Fr(1)
    for c in range(d):
        p = next((i for i in range(c, d) if M[i][c] != 0), None)
        if p is None:
            return Fr(0)
        if p != c:
            M[c], M[p] = M[p], M[c]
            s = -s
        s *= M[c][c]
        for i in range(c + 1, d):
            if M[i][c] != 0:
                f = M[i][c] / M[c][c]
                M[i] = [x - f * y for x, y in zip(M[i], M[c])]
    return s


def matpow(A, t):
    R = ident(len(A))
    for _ in range(t):
        R = matmul(R, A)
    return R


def least_norm(C, b):
    """The least-Euclidean-norm solution of C x = b (rational), or None if inconsistent."""
    n = len(C[0])
    R, piv = rref([list(r) + [bi] for r, bi in zip(C, b)])
    if n in piv:
        return None
    rows = [r[:n] for r in R]
    rhs = [r[n] for r in R]
    if not rows:
        return [Fr(0)] * n
    G = matmul(rows, transpose(rows))
    y = solve(G, rhs)
    return matvec(transpose(rows), y)


# ---------------------------------------------------------------- fragments

def covec_compose(e, A):
    """e o A as a covector."""
    return [sum(e[i] * A[i][j] for i in range(len(e))) for j in range(len(A))]


EFFECT_CAP = 20000


def close_effects(unit, meas, A, tmax=10 ** 9):
    """The unit and every e o A^t (e a time-0 outcome), distinct and nonzero, in a fixed order;
    None if more than EFFECT_CAP distinct effects arise (then nothing is decided from them)."""
    out = []
    seen = set()

    def add(e):
        k = tuple(e)
        if any(e) and k not in seen:
            seen.add(k)
            out.append(list(e))
    add(unit)
    for m in meas:
        for e in m:
            cur = list(e)
            for _ in range(tmax):
                if tuple(cur) in seen and any(cur):
                    break
                if not any(cur):
                    break
                add(cur)
                if len(out) > EFFECT_CAP:
                    return None
                cur = covec_compose(cur, A)
    return out


def ray_perm(rays, A, unit):
    """The permutation of the rays induced by A (rays normalized by the unit)."""
    key = {tuple(normalize(r, unit)): i for i, r in enumerate(rays)}
    perm = []
    for r in rays:
        img = tuple(normalize(matvec(A, r), unit))
        if img not in key:
            return None
        perm.append(key[img])
    return perm


def normalize(v, unit):
    s = dot(unit, v)
    return [x / s for x in v]


def cycle_type(perm):
    seen, ct = set(), []
    for i in range(len(perm)):
        if i in seen:
            continue
        j, ln = i, 0
        while j not in seen:
            seen.add(j)
            j = perm[j]
            ln += 1
        ct.append(ln)
    return sorted(ct)


def orbits(perm):
    seen, out = set(), []
    for i in range(len(perm)):
        if i in seen:
            continue
        orb, j = [], i
        while j not in seen:
            seen.add(j)
            orb.append(j)
            j = perm[j]
        out.append(orb)
    return out


# ---------------------------------------------------------------- exclusion rules

def _dependent_subset(rays, size, d, cap=20000):
    if size > d:
        return list(range(size))
    for k, S in enumerate(combinations(range(len(rays)), size)):
        if k >= cap:
            return None
        if rank([rays[i] for i in S]) < size:
            return list(S)
    return None


def exclusion(frag, F, p):
    rays, d = frag['rays'], frag['d']
    n = len(rays)
    size = (p + 1) if F == 'R' else (p // 2 + 1)
    if size <= n:
        S = _dependent_subset(rays, size, d)
        if S is not None:
            return {'rule': 'L-ind', 'rays': S}
    if d == 3 and n >= 4:
        if (F == 'R' and p >= 3) or (F == 'C' and p == 4):
            return {'rule': 'L-d3'}
        if p == 2:
            for j, e in enumerate(frag['effects']):
                vals = [dot(e, r) for r in rays]
                zeros = [i for i, v in enumerate(vals) if v == 0]
                if len(zeros) >= 2 and any(v != 0 for v in vals):
                    return {'rule': 'L-eff', 'effect': j, 'rays': zeros[:2]}
    return None


# ---------------------------------------------------------------- the A2.3 routine

def sym_index(d):
    return [(i, j) for i in range(d) for j in range(i, d)]


def qmat(vec, d):
    Q = [[Fr(0)] * d for _ in range(d)]
    for (i, j), x in zip(sym_index(d), vec):
        Q[i][j] = Q[j][i] = x
    return Q


def bil(Q, a, b):
    return dot(a, matvec(Q, b))


def routine(frag):
    """AMEND-1 A2.3. Returns None outside the domain, else ('yes', cert) or ('no', step, data)."""
    rays, A, d = frag['rays'], frag['A'], frag['d']
    if d != 3 or len(rays) < 5:
        return None
    idx = sym_index(3)
    rows = [[(r[i] * r[j] if i == j else 2 * r[i] * r[j]) for (i, j) in idx] for r in rays]
    ns = nullspace(rows, 6)
    if len(ns) != 1:
        return ('no', '2', {'nullity': len(ns)})
    q = qmat(ns[0], 3)
    dq = det(q)
    if dq == 0:
        return ('no', '2', {'degenerate': True})
    if dq < 0:
        q = [[-x for x in r] for r in q]
    r1 = rays[0]
    for i in range(1, len(rays)):
        if bil(q, r1, rays[i]) <= 0:
            return ('no', 'b', {'ray': i})
    M = matmul(matmul(transpose(A), q), A)
    i0, j0 = next((i, j) for i in range(3) for j in range(3) if q[i][j] != 0)
    lam = M[i0][j0] / q[i0][j0]
    if lam <= 0 or any(M[i][j] != lam * q[i][j] for i in range(3) for j in range(3)):
        return ('no', 'c', {})
    qi = inverse(q)
    fs = []
    t = [x + y for x, y in zip(rays[0], rays[1])]
    for j, e in enumerate(frag['effects']):
        f = matvec(qi, e)
        if bil(q, f, f) < 0 or bil(q, f, t) < 0:
            return ('no', 'd', {'effect': j})
        fs.append(f)
    return ('yes', {'q': q, 'lam': lam, 'f': fs})


# ---------------------------------------------------------------- closed-form certificates

def binom(n, k):
    from math import comb
    return comb(n, k)


def sym_coords(a, p):
    """Coordinates of the symmetrized a^{(x)p} in the monomial basis s_k = a1^(p-k) a2^k."""
    return [a[0] ** (p - k) * a[1] ** k for k in range(p + 1)]


def power_functional(b, p):
    """s -> <b^{(x)p}, s> in the monomial coordinates: <b,a>^p = sum C(p,k) b1^(p-k) b2^k s_k."""
    return [binom(p, k) * b[0] ** (p - k) * b[1] ** k for k in range(p + 1)]


def check_closed_form(frag, p, cert):
    """Verify a closed-form certificate at exponent p (real amplitudes in R^2):
    cert = {'amps': [a_i], 'B': 2x2, 'phi': d x d (fragment coords -> monomial coords),
            'eff': [[(beta, b), ...] per effect in frag['effects']]}.
    Returns (ok, reason)."""
    d = frag['d']
    if d != p + 1:
        return False, 'dimension'
    phi = cert['phi']
    if det(phi) == 0:
        return False, 'phi singular'
    if p % 2 == 1:
        if any(x < 0 for a in cert['amps'] for x in a):
            return False, 'odd p: negative amplitude coordinate'
        if any(x < 0 for effs in cert['eff'] for (_, b) in effs for x in b):
            return False, 'odd p: negative effect coordinate'
    for r, a in zip(frag['rays'], cert['amps']):
        img = matvec(phi, r)
        s = sym_coords(a, p)
        k = next(i for i, x in enumerate(s) if x != 0)
        c = img[k] / s[k]
        if c <= 0 or any(img[i] != c * s[i] for i in range(d)):
            return False, 'ray'
    if len(cert['amps']) != len(frag['rays']):
        return False, 'ray count'
    phinv = inverse(phi)
    PA = matmul(matmul(phi, frag['A']), phinv)
    B = cert['B']
    for j in range(p + 1):
        a = [Fr(1), Fr(j)]
        Ba = [B[0][0] * a[0] + B[0][1] * a[1], B[1][0] * a[0] + B[1][1] * a[1]]
        if matvec(PA, sym_coords(a, p)) != sym_coords(Ba, p):
            return False, 'map'
    for e, effs in zip(frag['effects'], cert['eff']):
        tot = [Fr(0)] * d
        for beta, b in effs:
            if beta < 0:
                return False, 'beta'
            tot = [x + beta * y for x, y in zip(tot, power_functional(b, p))]
        if covec_compose(tot, phi) != list(e):
            return False, 'effect'
    if len(cert['eff']) != len(frag['effects']):
        return False, 'effect count'
    return True, ''


# ---------------------------------------------------------------- decision per (F, p)

def decide(frag, closed=None):
    """Per (F, p): ('yes', cert) / ('no', why) / ('undecided', None).
    closed: optional {(F, p): closed-form certificate} (controls only)."""
    if frag['effects'] is None:
        return {k: ('undecided', None) for k in FP}
    res = {}
    rt = None
    for F, p in FP:
        ex = exclusion(frag, F, p)
        if ex is not None:
            res[(F, p)] = ('no', ex)
            continue
        if closed and (F, p) in closed:
            ok, why = check_closed_form(frag, p, closed[(F, p)])
            if ok:
                res[(F, p)] = ('yes', {'closed-form': True})
                continue
        if p == 2:
            if rt is None:
                rt = routine(frag) or ('out',)
            if rt[0] == 'yes':
                res[(F, p)] = ('yes', {'routine': rt[1]})
                continue
            if rt[0] == 'no':
                res[(F, p)] = ('no', {'rule': 'routine', 'step': rt[1], 'data': rt[2]})
                continue
        res[(F, p)] = ('undecided', None)
    return res


def exp_sets(res):
    return {F: sorted(p for (G, p), v in res.items() if G == F and v[0] == 'yes') for F in 'RC'}


def head(res, generic):
    """Plan section 6 head, with AMEND-1 A2.5: generic maps (F, p) -> 'generic' / 'non-generic' /
    'undecided' for each (F, p) that reads 'yes'."""
    if any(v[0] == 'undecided' for v in res.values()):
        return 'undecided'
    yes = [k for k, v in res.items() if v[0] == 'yes']
    if any(generic.get(k) == 'undecided' for k in yes):
        return 'undecided'
    ps = {p for (_, p) in yes}
    if not ps:
        return 'non-Born rule'
    if any(generic.get(k) == 'generic' for k in yes) or len(ps) > 1:
        return 'represents'
    return 'Born-type candidate' if ps == {2} else 'exponent-other'


# ---------------------------------------------------------------- extremality (exact)

def extreme_flags(points, lp_feasible):
    """For each point: True if it is not in the cone of the others (exact LP)."""
    out = []
    for i, p in enumerate(points):
        others = [q for j, q in enumerate(points) if j != i]
        if not others:
            out.append(True)
            continue
        A = [[q[c] for q in others] for c in range(len(p))]
        st, _ = lp_feasible(A, list(p))
        out.append(st == 'infeasible')
    return out


# ---------------------------------------------------------------- K-generic draws (A2.5)

def make_fragment(rays, A, unit, meas):
    d = len(A)
    frag = {'d': d, 'rays': [list(map(Fr, r)) for r in rays],
            'A': [list(map(Fr, r)) for r in A], 'unit': list(map(Fr, unit)),
            'meas': [[list(map(Fr, e)) for e in m] for m in meas]}
    frag['effects'] = close_effects(frag['unit'], frag['meas'], frag['A'])
    return frag


def zero_pattern(frag):
    return [tuple(i for i, r in enumerate(frag['rays']) if dot(e, r) == 0) for e in frag['effects']]


def _effect_index(frag):
    """For each effect of the fragment, the generating word: ('u',) or (m, j, t)."""
    words = {}
    words[tuple(frag['unit'])] = ('u',)
    for mi, m in enumerate(frag['meas']):
        for j, e in enumerate(m):
            cur, t = list(e), 0
            while any(cur):
                k = tuple(cur)
                if k in words and t > 0:
                    break
                words.setdefault(k, (mi, j, t))
                cur = covec_compose(cur, frag['A'])
                t += 1
                if t > 10000:
                    break
    return [words[tuple(e)] for e in frag['effects']]


def draw(frag, rng, lp_feasible, max_attempts=2000):
    """One K-generic draw. Returns (fragment or None, rejections)."""
    d, A = frag['d'], frag['A']
    perm = ray_perm(frag['rays'], A, frag['unit'])
    orbs = orbits(perm)
    ct = cycle_type(perm)
    zp = zero_pattern(frag)
    words = _effect_index(frag)
    zmap = {w: z for w, z in zip(words, zp)}
    AmI = [[A[i][j] - (1 if i == j else 0) for j in range(d)] for i in range(d)]
    ubasis = nullspace(transpose(AmI), d)
    kb = {}
    for orb in orbs:
        ln = len(orb)
        if ln not in kb:
            Al = matpow(A, ln)
            kb[ln] = nullspace([[Al[i][j] - (1 if i == j else 0) for j in range(d)] for i in range(d)], d)
    # the time-0 zero incidences, per measurement outcome
    t0zero = [[tuple(i for i, r in enumerate(frag['rays']) if dot(e, r) == 0) for e in m]
              for m in frag['meas']]
    rej = 0
    for _ in range(max_attempts):
        cu = [rng.randint(-10, 10) for _ in ubasis]
        u = [sum(c * b[i] for c, b in zip(cu, ubasis)) for i in range(d)]
        if not any(u):
            rej += 1
            continue
        rays = [None] * len(frag['rays'])
        bad = False
        for orb in orbs:
            B = kb[len(orb)]
            cv = [rng.randint(-10, 10) for _ in B]
            v = [sum(c * b[i] for c, b in zip(cv, B)) for i in range(d)]
            s = dot(u, v)
            if s == 0:
                bad = True
                break
            if s < 0:
                v = [-x for x in v]
                s = -s
            cur = v
            for idx in orb:
                rays[idx] = [x / s for x in cur]
                cur = matvec(A, cur)
        if bad:
            rej += 1
            continue
        # effects of each time-0 measurement on the affine space L
        meas = []
        for mi, m in enumerate(frag['meas']):
            k = len(m)
            rowsC, rhs = [], []
            for j in range(k):
                for i in t0zero[mi][j]:
                    row = [Fr(0)] * (k * d)
                    row[j * d:(j + 1) * d] = rays[i]
                    rowsC.append(row)
                    rhs.append(Fr(0))
            for c in range(d):
                row = [Fr(0)] * (k * d)
                for j in range(k):
                    row[j * d + c] = Fr(1)
                rowsC.append(row)
                rhs.append(u[c])
            x0 = least_norm(rowsC, rhs)
            if x0 is None:
                bad = True
                break
            H = nullspace(rowsC, k * d)
            D = rng.randint(1, 10)
            ts = [rng.randint(-10, 10) for _ in H]
            x = [x0[i] + sum(t * h[i] for t, h in zip(ts, H)) / D for i in range(k * d)]
            meas.append([x[j * d:(j + 1) * d] for j in range(k)])
        if bad:
            rej += 1
            continue
        g = make_fragment(rays, A, u, meas)
        ok = True
        # rays distinct, extreme, cycle type
        keys = {tuple(r) for r in g['rays']}
        if len(keys) != len(g['rays']) or rank(g['rays']) != d:
            ok = False
        if ok:
            p2 = ray_perm(g['rays'], A, g['unit'])
            if p2 is None or cycle_type(p2) != ct:
                ok = False
        if ok and not all(extreme_flags(g['rays'], lp_feasible)):
            ok = False
        if ok and len(g['effects']) != len(frag['effects']):
            ok = False
        if ok:
            gw = _effect_index(g)
            for e, w in zip(g['effects'], gw):
                if w not in zmap:
                    ok = False
                    break
                Z = set(zmap[w])
                for i, r in enumerate(g['rays']):
                    v = dot(e, r)
                    if (i in Z and v != 0) or (i not in Z and v <= 0):
                        ok = False
                        break
                if not ok:
                    break
        if ok:
            return g, rej
        rej += 1
    return None, rej


def k_generic(frag, seed, label, lp_feasible, keys, n_draws=20):
    """Run the 20 draws; for each (F, p) in keys return the K-generic reading and the details."""
    rng = random.Random('%s:%s' % (seed, label))
    per = {k: [] for k in keys}
    rejections = []
    yes_certs = {k: [] for k in keys}
    for _ in range(n_draws):
        g, rej = draw(frag, rng, lp_feasible)
        rejections.append(rej)
        if g is None:
            for k in keys:
                per[k].append('undecided')
            continue
        res = decide(g)
        for k in keys:
            per[k].append(res[k][0])
            if res[k][0] == 'yes':
                yes_certs[k].append((g, res[k][1]))
    out = {}
    for k in keys:
        if any(v == 'yes' for v in per[k]):
            out[k] = 'generic'
        elif all(v == 'no' for v in per[k]):
            out[k] = 'non-generic'
        else:
            out[k] = 'undecided'
    return out, per, rejections, yes_certs
