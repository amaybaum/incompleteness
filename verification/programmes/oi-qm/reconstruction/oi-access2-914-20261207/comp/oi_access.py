"""OI-ACCESS battery B and class C tables, exact arithmetic.

Exact rationals (fractions.Fraction) for every probability, rank and linear program; exact
integer arithmetic mod q for the native ring. Standard library only. Prints controls first;
labels are printed only if every control is green.
"""
from fractions import Fraction as Fr
from itertools import combinations, product, permutations
import sys

# ---------------------------------------------------------------- exact linear algebra over Q

def rank_q(rows):
    m = [list(r) for r in rows]
    if not m:
        return 0
    r, ncol = 0, len(m[0])
    for c in range(ncol):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        pv = m[r][c]
        m[r] = [x / pv for x in m[r]]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
        if r == len(m):
            break
    return r


def indep_rows(rows):
    """Indices of a maximal independent subset of rows (greedy, in order)."""
    basis, idx = [], []
    for i, row in enumerate(rows):
        if rank_q(basis + [row]) > len(basis):
            basis.append(row)
            idx.append(i)
    return idx


def nullvec(rows, n):
    """One nonzero vector orthogonal to all rows (rows of rank n-1), exact."""
    m = [list(r) for r in rows]
    piv_cols, r = [], 0
    for c in range(n):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        pv = m[r][c]
        m[r] = [x / pv for x in m[r]]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        piv_cols.append(c)
        r += 1
    free = [c for c in range(n) if c not in piv_cols][0]
    v = [Fr(0)] * n
    v[free] = Fr(1)
    for i, c in enumerate(piv_cols):
        v[c] = -m[i][free]
    return v

# ---------------------------------------------------------------- exact simplex (Bland)

def lp_max(A, b, c):
    """max c.x s.t. A x = b, x >= 0. Returns (status, value); status 'opt'|'infeasible'|'unbounded'."""
    m, n = len(A), len(c)
    A = [list(map(Fr, r)) for r in A]
    b = list(map(Fr, b))
    for i in range(m):
        if b[i] < 0:
            A[i] = [-x for x in A[i]]
            b[i] = -b[i]
    # tableau with artificials n..n+m-1
    T = [A[i] + [Fr(1) if j == i else Fr(0) for j in range(m)] + [b[i]] for i in range(m)]
    basis = [n + i for i in range(m)]
    N = n + m

    def pivot(r, col):
        pv = T[r][col]
        T[r] = [x / pv for x in T[r]]
        for i in range(m):
            if i != r and T[i][col] != 0:
                f = T[i][col]
                T[i] = [a - f * bb for a, bb in zip(T[i], T[r])]
        basis[r] = col

    def run(cost, allowed):
        while True:
            # reduced costs: cost_j - sum cost_B * T_ij
            cb = [cost[j] for j in basis]
            enter = None
            for j in range(N):
                if not allowed[j] or j in basis:
                    continue
                rc = cost[j] - sum(cb[i] * T[i][j] for i in range(m))
                if rc > 0:
                    enter = j
                    break
            if enter is None:
                return 'opt'
            best, row = None, None
            for i in range(m):
                if T[i][enter] > 0:
                    ratio = T[i][N] / T[i][enter]
                    if best is None or ratio < best or (ratio == best and basis[i] < basis[row]):
                        best, row = ratio, i
            if row is None:
                return 'unbounded'
            pivot(row, enter)

    cost1 = [Fr(0)] * n + [Fr(-1)] * m
    run(cost1, [True] * N)
    if sum(T[i][N] for i in range(m) if basis[i] >= n) != 0:
        return 'infeasible', None
    # drive artificials out
    for i in range(m):
        if basis[i] >= n:
            col = next((j for j in range(n) if T[i][j] != 0), None)
            if col is not None:
                pivot(i, col)
    cost2 = list(map(Fr, c)) + [Fr(0)] * m
    st = run(cost2, [True] * n + [False] * m)
    if st == 'unbounded':
        return 'unbounded', None
    x = [Fr(0)] * N
    for i in range(m):
        x[basis[i]] = T[i][N]
    return 'opt', sum(cost2[j] * x[j] for j in range(N))

# ---------------------------------------------------------------- operational theories

class Theory:
    """Preparations x effects probability table. Readouts are lists of effect indices
    (outcomes). Optionally an ontic model: dist[i] over Lambda, resp[k] over Lambda."""

    def __init__(self, name, T, readouts, dist=None, resp=None):
        self.name, self.T, self.readouts = name, T, readouts
        self.dist, self.resp = dist, resp
        self.rowidx = indep_rows(T)
        self.r = len(self.rowidx)

    def col(self, k):
        return [self.T[i][k] for i in self.rowidx]

    def unit(self):
        return [Fr(1)] * self.r


def theory_from_ontic(name, dist, readouts_resp):
    resp, readouts = [], []
    for ro in readouts_resp:
        idx = []
        for e in ro:
            idx.append(len(resp))
            resp.append(e)
        readouts.append(idx)
    T = [[sum(d[l] * e[l] for l in range(len(d))) for e in resp] for d in dist]
    return Theory(name, T, readouts, dist, resp)


def b2(th, force_lp=False):
    """Simplex embeddability. Certificate: the given ontic model, after replacing each
    preparation (effect) operationally equivalent to the uniform one (constant one) by it, is
    linear on both sides (rank D = rank E = rank T). Otherwise the facet linear program
    (Selby et al. 2024) when the GPT dimension is at most 6."""
    T = th.T
    rT = rank_q(T)
    if th.dist is not None and not force_lp:
        nl = len(th.dist[0])
        unif = [Fr(1, nl)] * nl
        rowU = [sum(unif[l] * e[l] for l in range(nl)) for e in th.resp]
        D = [unif if T[i] == rowU else th.dist[i] for i in range(len(T))]
        E = []
        for k, e in enumerate(th.resp):
            colk = [T[i][k] for i in range(len(T))]
            if len(set(colk)) == 1:
                E.append([colk[0]] * nl)
            else:
                E.append(e)
        if rank_q(D) == rT and rank_q(E) == rT:
            return 'holds', 'ontic-certificate'
    if rT > 6:
        return 'undecided', 'dimension %d' % rT
    # GPT coordinates
    I = indep_rows(T)
    cols = indep_rows([list(c) for c in zip(*T)])
    states = [[T[i][j] for j in cols] for i in range(len(T))]
    M = [[T[i][j] for j in cols] for i in I]  # r x r invertible
    # effect vectors f_k with states . f_k = T[:,k]: solve M f = T[I,k]
    def solve(Mm, rhs):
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
    # states are rows of T restricted to cols; effects: need f with s.f = T: s_i = rows of M-basis
    # change basis: state coordinates s_i (r-dim); effect f_k solves M f_k = T[I, k]
    effects = [solve(M, [T[i][k] for i in I]) for k in range(len(T[0]))]
    unitv = solve(M, [Fr(1)] * len(I))
    effects.append(unitv)

    def facets(gens):
        r = len(gens[0])
        fs = []
        for sub in combinations(range(len(gens)), r - 1):
            rows = [gens[i] for i in sub]
            if rank_q(rows) != r - 1:
                continue
            h = nullvec(rows, r)
            vals = [sum(a * b for a, b in zip(h, g)) for g in gens]
            if all(v >= 0 for v in vals):
                pass
            elif all(v <= 0 for v in vals):
                h = [-x for x in h]
            else:
                continue
            nz = next(x for x in h if x != 0)
            h = [x / abs(nz) for x in h]
            if h not in fs:
                fs.append(h)
        return fs
    HS, HE = facets(states), facets(effects)
    r = len(cols)
    # identity_ab = sum_{k,l} sigma_kl HE_k[a] HS_l[b]
    nv = len(HE) * len(HS)
    A, bb = [], []
    for a_ in range(r):
        for b_ in range(r):
            A.append([HE[k][a_] * HS[l][b_] for k in range(len(HE)) for l in range(len(HS))])
            bb.append(Fr(1) if a_ == b_ else Fr(0))
    st, _ = lp_max(A, bb, [0] * nv)
    return ('holds' if st == 'opt' else 'fails'), 'facet-LP'


def joint_lp(th, targets, eta=False):
    """Joint simulability of the target binary or multi-outcome effects by the theory's own
    measurements: a mixture (weights p_r) of available readouts r followed by classical
    post-processing lam[r, o, cell] >= 0 with sum_cell lam[r, o, cell] = p_r. targets is a list
    of readouts given as lists of columns. With eta, the targets are replaced by
    eta * target + (1 - eta) * unit / (number of outcomes) and eta is maximised."""
    r = th.r
    u = th.unit()
    ros = [[th.col(k) for k in ro] for ro in th.readouts]
    cells = list(product(*[range(len(t)) for t in targets]))
    var = {}
    for ri, ro in enumerate(ros):
        for o in range(len(ro)):
            for ci in range(len(cells)):
                var[(ri, o, ci)] = len(var)
    pidx = {ri: len(var) + ri for ri in range(len(ros))}
    nv = len(var) + len(ros)
    if eta:
        ei = nv
        nv += 2
    rows, rhs = [], []
    for ri, ro in enumerate(ros):
        for o in range(len(ro)):
            row = [Fr(0)] * nv
            for ci in range(len(cells)):
                row[var[(ri, o, ci)]] = Fr(1)
            row[pidx[ri]] = Fr(-1)
            rows.append(row)
            rhs.append(Fr(0))
    row = [Fr(0)] * nv
    for ri in pidx:
        row[pidx[ri]] = Fr(1)
    rows.append(row)
    rhs.append(Fr(1))
    for s, t in enumerate(targets):
        nout = len(t)
        for val in range(nout):
            for i in range(r):
                row = [Fr(0)] * nv
                for ri, ro in enumerate(ros):
                    for o in range(len(ro)):
                        for ci, cell in enumerate(cells):
                            if cell[s] == val:
                                row[var[(ri, o, ci)]] += ro[o][i]
                if eta:
                    row[ei] = -(t[val][i] - u[i] / nout)
                    rows.append(row)
                    rhs.append(u[i] / nout)
                else:
                    rows.append(row)
                    rhs.append(t[val][i])
    if eta:
        row = [Fr(0)] * nv
        row[ei] = Fr(1)
        row[ei + 1] = Fr(1)
        rows.append(row)
        rhs.append(Fr(1))
        c = [Fr(0)] * nv
        c[ei] = Fr(1)
        st, val = lp_max(rows, rhs, c)
        return val if st == 'opt' else None
    st, _ = lp_max(rows, rhs, [0] * nv)
    return st == 'opt'


def cols_of(th, ro):
    return [th.col(k) for k in ro]


def refined_by_readout(th, idxs):
    """Exact certificate of joint measurability: one available readout each of whose outcome
    effects is, as a column, equal to its restriction to the support of one outcome of every
    target (so every target is a coarse-graining of it)."""
    for cand in th.readouts:
        if all(any(all(x == 0 or x == y for x, y in zip(th.col(k), th.col(j))) and
                   all(x <= y for x, y in zip(th.col(k), th.col(j)))
                   for j in th.readouts[i])
               for k in cand for i in idxs):
            return True
    return False


def compatible(th, idxs):
    if refined_by_readout(th, idxs):
        return True
    return joint_lp(th, [cols_of(th, th.readouts[i]) for i in idxs])


def binaries(th, ro):
    """Every binary coarse-graining of readout ro (each nonempty proper outcome subset up to
    complement), as two-column lists."""
    out, seen = [], []
    n = len(ro)
    u = th.unit()
    for size in range(1, n // 2 + 1):
        for sub in combinations(range(n), size):
            col = [sum(th.col(ro[o])[i] for o in sub) for i in range(th.r)]
            comp = [x - y for x, y in zip(u, col)]
            if col in seen or comp in seen:
                continue
            seen.append(col)
            out.append([col, comp])
    return out


def specker_violations(tg, comp, triple_ok):
    """Triples of pairwise compatible readouts that are not jointly compatible."""
    viol = []
    for i, j, k in combinations(tg, 3):
        if comp[(i, j)] and comp[(i, k)] and comp[(j, k)] and not triple_ok((i, j, k)):
            viol.append((i, j, k))
    return viol


def battery(th, targets=None, eta=True):
    """B1 (pairs, then triples where all pairs are compatible), B2, B3 (eta* over binary
    coarse-grainings of incompatible target pairs) on the target readouts."""
    res = {'B2': b2(th)}
    tg = list(range(len(th.readouts))) if targets is None else targets
    comp = {}
    for i, j in combinations(tg, 2):
        comp[(i, j)] = compatible(th, [i, j])
    res['pairs'] = comp
    res['specker_viol'] = specker_violations(tg, comp, lambda t: compatible(th, list(t)))
    etas = []
    if eta:
        for (i, j), c in comp.items():
            if c:
                etas.append(Fr(1))
                continue
            for A0 in binaries(th, th.readouts[i]):
                for B0 in binaries(th, th.readouts[j]):
                    etas.append(joint_lp(th, [A0, B0], eta=True))
    res['eta'] = min(etas) if etas else None
    return res


def label(res):
    b2s = res['B2'][0]
    allc = all(res['pairs'].values())
    if b2s == 'undecided':
        lab = 'undecided'
    elif b2s == 'fails':
        lab = 'contextual'
    elif allc:
        lab = 'classical'
    else:
        lab = 'noncontextual-incompatible'
    if res['specker_viol']:
        lab += ' non-specker'
    return lab


def fmt(res):
    npair = len(res['pairs'])
    ninc = sum(1 for v in res['pairs'].values() if not v)
    return 'B2=%s(%s) pairs=%d incompatible=%d specker_violations=%d eta*=%s' % (
        res['B2'][0], res['B2'][1], npair, ninc, len(res['specker_viol']), res['eta'])

# ---------------------------------------------------------------- control theories

def spekkens_bit():
    pts = range(4)
    pairs = [(0, 1), (2, 3), (0, 2), (1, 3), (0, 3), (1, 2)]
    dist = [[Fr(1, 2) if l in p else Fr(0) for l in pts] for p in pairs]
    ind = lambda p: [Fr(1) if l in p else Fr(0) for l in pts]
    ros = [[ind(pairs[0]), ind(pairs[1])], [ind(pairs[2]), ind(pairs[3])],
           [ind(pairs[4]), ind(pairs[5])]]
    return theory_from_ontic('spekkens-bit', dist, ros)


def square_bit():
    states = [(1, 1), (1, -1), (-1, 1), (-1, -1)]
    effs = []
    for ax in (0, 1):
        for sgn in (1, -1):
            effs.append((ax, sgn))
    T = [[Fr(1 + sgn * s[ax], 2) for (ax, sgn) in effs] for s in states]
    return Theory('square-bit', T, [[0, 1], [2, 3]])


def simplex_trit():
    dist = [[Fr(1) if l == i else Fr(0) for l in range(3)] for i in range(3)]
    ind = lambda s: [Fr(1) if l in s else Fr(0) for l in range(3)]
    ros = [[ind({0}), ind({1}), ind({2})], [ind({0}), ind({1, 2})], [ind({1}), ind({0, 2})]]
    return theory_from_ontic('simplex-trit', dist, ros)

# ---------------------------------------------------------------- class U

def set_partitions(items):
    if not items:
        yield []
        return
    first, rest = items[0], items[1:]
    for p in set_partitions(rest):
        for i in range(len(p)):
            yield p[:i] + [[first] + p[i]] + p[i + 1:]
        yield [[first]] + p


def class_U(nO, xbits, quants):
    """Register Fin nO with one ready value (sharp readiness), system X = {0,1}^xbits, every
    bijection of O x X available. Effective theory of the system: every point of X is prepared
    (bijections move any point to any point), and a readout is the register value after one
    bijection, i.e. any function X -> O (by the Lean lemma A1_joint_iff, a function f is
    recordable iff its fibres fit, which for one ready value always holds); as experiments these
    are the partitions of X into at most nO blocks. The named quantities are the targets."""
    X = list(product((0, 1), repeat=xbits))
    N = len(X)
    dist = [[Fr(1) if l == i else Fr(0) for l in range(N)] for i in range(N)]
    parts = [p for p in set_partitions(list(range(N))) if len(p) <= nO]
    ros, keys = [], []
    for p in parts:
        ros.append([[Fr(1) if l in blk else Fr(0) for l in range(N)] for blk in p])
        keys.append(frozenset(frozenset(b) for b in p))
    targets = []
    for q in quants:
        vals = sorted(set(q(x) for x in X))
        key = frozenset(frozenset(l for l in range(N) if q(X[l]) == v) for v in vals)
        targets.append(keys.index(key) if key in keys else None)
    th = theory_from_ontic('U(|O|=%d,|X|=%d)' % (nO, N), dist, ros)
    return th, targets

# ---------------------------------------------------------------- class S (native ring)

def ring_step(L, q):
    """Matrix of leap(waveRule 1 L q 1) on (prev_i, cur_i), coordinates 2i, 2i+1."""
    n = 2 * L
    A = [[0] * n for _ in range(n)]
    for i in range(L):
        A[2 * i][2 * i + 1] = 1                      # prev' = cur
        A[2 * i + 1][2 * ((i - 1) % L) + 1] += 1     # cur' = cur_{i-1} + cur_{i+1} - prev
        A[2 * i + 1][2 * ((i + 1) % L) + 1] += 1
        A[2 * i + 1][2 * i] -= 1
    return [[x % q for x in r] for r in A]


def matmul(A, B, q):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) % q for j in range(len(B[0]))]
            for i in range(len(A))]


def matvec(A, v, q):
    return [sum(a * b for a, b in zip(r, v)) % q for r in A]


def omega(x, y, q):
    return sum(x[2 * i] * y[2 * i + 1] - x[2 * i + 1] * y[2 * i] for i in range(len(x) // 2)) % q


def span_mod(vecs, q):
    """Row-reduced basis of the span over Z_q (q prime)."""
    m = [list(v) for v in vecs if any(v)]
    basis, r = [], 0
    if not m:
        return []
    n = len(m[0])
    for c in range(n):
        piv = next((i for i in range(r, len(m)) if m[i][c] % q), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        inv = pow(m[r][c], q - 2, q)
        m[r] = [(x * inv) % q for x in m[r]]
        for i in range(len(m)):
            if i != r and m[i][c] % q:
                f = m[i][c]
                m[i] = [(a - f * b) % q for a, b in zip(m[i], m[r])]
        r += 1
    return [tuple(x) for x in m[:r]]


def in_span(v, basis, q):
    return len(span_mod(list(basis) + [v], q)) == len(span_mod(basis, q))


def class_S(L, q, arm, tmax):
    n = 2 * L
    A = ring_step(L, q)
    # symplecticity of the native step (control)
    E = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    sym_ok = all(omega(matvec(A, E[i], q), matvec(A, E[j], q), q) == omega(E[i], E[j], q)
                 for i in range(n) for j in range(n))
    # powers of A up to period or tmax
    pw = [E]
    while len(pw) < tmax:
        nxt = matmul(A, pw[-1], q)
        if nxt == E:
            break
        pw.append(nxt)
    period = len(pw) if matmul(A, pw[-1], q) == E else None
    # free directions of the ready law
    if arm == 'H-ISO':
        free = [tuple(1 if k == 2 * i else 0 for k in range(n)) for i in range(L)]  # prev_i free
        rest_free = [f for f in free if f[0] == 0]
        known_target = [(0, 1)]  # cur_0 fixed
    else:
        free, rest_free, known_target = [], [], [(1, 0), (0, 1)]
    # preparations: target marginals of A^t (ready coset), offsets over target fixed values
    lam = [(a, b) for a in range(q) for b in range(q)]
    preps = set()
    for P in pw:
        W = span_mod([tuple(matvec(P, f, q)[:2]) for f in free], q)
        for vals in product(range(q), repeat=len(known_target)):
            x0 = [0] * n
            for (kt, v) in zip(known_target, vals):
                x0[0] += kt[0] * v
                x0[1] += kt[1] * v
            off = tuple(matvec(P, x0, q)[:2])
            pts = frozenset(tuple((off[0] + sum(c * w[0] for c, w in zip(cs, W))) % q
                                  for _ in [0]) + tuple((off[1] + sum(c * w[1] for c, w in
                                  zip(cs, W))) % q for _ in [0])
                            for cs in product(range(q), repeat=len(W)))
            preps.add(pts)
    dist = []
    for pts in sorted(preps, key=lambda s: (len(s), sorted(s))):
        dist.append([Fr(1, len(pts)) if l in pts else Fr(0) for l in lam])
    # readouts: target y placed in a fresh ready ring, gates on cur_0 at times s1 (< s2)
    # into register cells (H-ISO: u = 0, p free; arm A: u = p = 0); kick prev_0 += p
    maps = []

    def readout_K(times):
        k = len(times)
        # columns of the linear map (y, z, p) -> u
        cols_T, cols_N = [], []
        basis_in = [('y', 0), ('y', 1)] + [('z', f) for f in rest_free] + \
            ([('p', j) for j in range(k)] if arm == 'H-ISO' else [])
        for kind, idx in basis_in:
            x = [0] * n
            if kind == 'y':
                x[idx] = 1
            elif kind == 'z':
                x = list(idx)
            us, t_prev = [], 0
            for j, s in enumerate(times):
                x = matvec(pw[(s - t_prev) % len(pw)], x, q)
                t_prev = s
                us.append(x[1])
                if kind == 'p' and idx == j:
                    x[0] = (x[0] + 1) % q
            (cols_T if kind == 'y' else cols_N).append(tuple(us))
        maps.append((tuple(times), tuple(cols_T), tuple(cols_N)))
        Nb = span_mod(cols_N, q)
        Kv = [y for y in lam if in_span(tuple((y[0] * a + y[1] * b) % q
                                               for a, b in zip(cols_T[0], cols_T[1])), Nb, q)]
        return frozenset(Kv)
    Ks = set()
    P_ = len(pw)
    for s in range(P_):
        Ks.add(readout_K([s]))
    for s1 in range(P_):
        for s2 in range(s1 + 1, min(P_, s1 + P_)):
            Ks.add(readout_K([s1, s2]))
    Ks.discard(frozenset(lam))
    ros = []
    for K in sorted(Ks, key=lambda s: (len(s), sorted(s))):
        classes = []
        seen = set()
        for y in lam:
            if y in seen:
                continue
            cls = frozenset(((y[0] + k[0]) % q, (y[1] + k[1]) % q) for k in K)
            seen |= cls
            classes.append([Fr(1) if l in cls else Fr(0) for l in lam])
        ros.append(classes)
    th = theory_from_ontic('S(L=%d,q=%d,%s)' % (L, q, arm), dist, ros)
    th.meta = dict(sym_ok=sym_ok, period=period, nP=len(dist), nK=len(Ks),
                   Ksizes=sorted(len(K) for K in Ks),
                   Wdirs=sorted(set(len(p) for p in preps)), maps=maps, A=A, q=q, n=n,
                   rest_free=rest_free, arm=arm)
    return th

# ---------------------------------------------------------------- class C (conserved count)

def class_C_tables(N, graph, k):
    """Cells 0..k-1 are the register (ready empty), k..N-1 the system. The family is generated
    by the count-preserving permutations of each edge's two cells (the swap), checked by exact
    closure to be all cell permutations; a cell permutation records f in the register iff f is
    a function of the system cells moved in, and leaves g in the rest iff g is a function of
    the system cells not moved in."""
    edges = [(i, (i + 1) % N) for i in range(N)] if graph == 'ring' else [(0, i) for i in range(1, N)]
    gens = []
    for a, b in edges:
        p = list(range(N))
        p[a], p[b] = p[b], p[a]
        gens.append(tuple(p))
    seen = {tuple(range(N))}
    frontier = [tuple(range(N))]
    while frontier:
        nf = []
        for g in frontier:
            for h in gens:
                c = tuple(g[h[i]] for i in range(N))
                if c not in seen:
                    seen.add(c)
                    nf.append(c)
        frontier = nf
    full = len(seen) == len(list(permutations(range(N)))) if N <= 8 else None
    sysc = list(range(k, N))
    M = len(sysc)
    X = list(product((0, 1), repeat=M))
    quants = {}
    for j in range(M):
        quants['n%d' % j] = (lambda j: lambda x: x[j])(j)
    quants['count'] = lambda x: sum(x)
    quants['parity'] = lambda x: sum(x) % 2
    if M >= 2:
        quants['n0+n1'] = lambda x: x[0] + x[1]

    def depends_only(f, cellset):
        return all(f(x) == f(y) for x in X for y in X
                   if all(x[c] == y[c] for c in cellset))
    # moved-in sets T: images of register cells' preimages; under S_N any T subset of the
    # system with |T| <= k is reachable (verified: full group)
    Ts = [set(T) for s in range(k + 1) for T in combinations(range(M), s)]
    names = list(quants)
    excl, joint = {}, {}
    for fn in names:
        for gn in names:
            f, g = quants[fn], quants[gn]
            rec = [T for T in Ts if depends_only(f, T)]
            excl[(fn, gn)] = bool(rec) and all(not depends_only(g, set(range(M)) - T) for T in rec)
            joint[(fn, gn)] = any(depends_only(f, T) and depends_only(g, T) for T in Ts)
    # support rule, checked against the exhaustive tables: supp(f) is the set of system cells f
    # depends on; exclusion iff |supp f| <= k and supp f meets supp g; joint access iff
    # |supp f u supp g| <= k
    supp = {fn: {c for c in range(M) if not depends_only(quants[fn], set(range(M)) - {c})}
            for fn in names}
    rule = all(excl[(fn, gn)] == (len(supp[fn]) <= k and bool(supp[fn] & supp[gn])) and
               joint[(fn, gn)] == (len(supp[fn] | supp[gn]) <= k)
               for fn in names for gn in names)
    return dict(full=full, order=len(seen), names=names, excl=excl, joint=joint, rule=rule)


def class_C_theory(M, k):
    """Effective theory of the system cells: every configuration prepared (points), readouts
    the register's view of at most k system cells moved in."""
    X = list(product((0, 1), repeat=M))
    dist = [[Fr(1) if l == i else Fr(0) for l in range(len(X))] for i in range(len(X))]
    ros = []
    for T in combinations(range(M), k):
        vals = list(product((0, 1), repeat=k))
        ros.append([[Fr(1) if tuple(X[l][c] for c in T) == v else Fr(0)
                     for l in range(len(X))] for v in vals])
    return theory_from_ontic('C(M=%d,k=%d)' % (M, k), dist, ros)

# ---------------------------------------------------------------- K-IMPORT semantic

def k_import_semantic():
    """Affine maps (M, t) on Z_3^4 (ring L = 2). Closure of the generated family; a planted
    menu of displacements (Pauli-type maps) with no generating coupling must be classified
    imported-menu, the generated family must pass."""
    q, L = 3, 2
    A = ring_step(L, q)
    I4 = [[1 if i == j else 0 for j in range(4)] for i in range(4)]
    def comp(f, g):  # f after g
        return (tuple(tuple(r) for r in matmul([list(r) for r in f[0]], [list(r) for r in g[0]], q)),
                tuple((a + b) % q for a, b in zip(matvec([list(r) for r in f[0]], list(g[1]), q), f[1])))
    gen = (tuple(tuple(r) for r in A), (0, 0, 0, 0))
    idm = (tuple(tuple(r) for r in I4), (0, 0, 0, 0))
    G = {idm}
    fr = [idm]
    while fr:
        nf = []
        for g in fr:
            c = comp(gen, g)
            if c not in G:
                G.add(c)
                nf.append(c)
        fr = nf
    menu = [(idm[0], tuple(1 if i == j else 0 for i in range(4))) for j in range(4)]
    # planted linear map: the on-site Fourier map (prev_0, cur_0) -> (cur_0, -prev_0)
    F0 = (((0, 1, 0, 0), (2, 0, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)), (0, 0, 0, 0))
    F0m = [list(r) for r in F0[0]]
    E4 = [[1 if i == j else 0 for j in range(4)] for i in range(4)]
    f0_symp = all(omega(matvec(F0m, E4[i], q), matvec(F0m, E4[j], q), q) == omega(E4[i], E4[j], q)
                  for i in range(4) for j in range(4))
    family = [gen, comp(gen, gen)]
    menu_out = sum(1 for m in menu if m not in G)
    fam_in = sum(1 for f in family if f in G)
    return dict(order=len(G), menu_out=menu_out, menu_n=len(menu), fam_in=fam_in,
                fam_n=len(family), f0_out=F0 not in G, f0_symp=f0_symp)


def word_check(th):
    """Every class S readout map, rebuilt as a word in the declared generators (the native step
    on the ring, identity on the register cells, and the gate u_j += cur_0 then
    prev_0 += p_j) on the (2L + 2k)-dimensional space, must give the same u-columns as the
    readout construction. Returns (maps checked, maps that agree)."""
    A, q, n, rest_free, arm = th.meta['A'], th.meta['q'], th.meta['n'], th.meta['rest_free'], \
        th.meta['arm']
    cache = {}

    def stepk(k, d):
        key = (k, d)
        if key not in cache:
            N = n + 2 * k
            B = [[(A[i][j] if i < n and j < n else (1 if i == j else 0)) for j in range(N)]
                 for i in range(N)]
            M = [[1 if i == j else 0 for j in range(N)] for i in range(N)]
            for _ in range(d):
                M = matmul(B, M, q)
            cache[key] = M
        return cache[key]
    ok = 0
    for times, cT, cN in th.meta['maps']:
        k = len(times)
        N = n + 2 * k
        W = [[1 if i == j else 0 for j in range(N)] for i in range(N)]
        t_prev = 0
        for j, s in enumerate(times):
            W = matmul(stepk(k, s - t_prev), W, q)
            t_prev = s
            G1 = [[1 if i == jj else 0 for jj in range(N)] for i in range(N)]
            G1[n + 2 * j][1] = 1                     # u_j += cur_0
            G2 = [[1 if i == jj else 0 for jj in range(N)] for i in range(N)]
            G2[0][n + 2 * j + 1] = 1                 # prev_0 += p_j
            W = matmul(G2, matmul(G1, W, q), q)
        inputs = [[1 if i == 0 else 0 for i in range(N)], [1 if i == 1 else 0 for i in range(N)]]
        noise = [list(f) + [0] * (2 * k) for f in rest_free]
        if arm == 'H-ISO':
            noise += [[1 if i == n + 2 * j + 1 else 0 for i in range(N)] for j in range(k)]
        uT = [tuple(matvec(W, v, q)[n + 2 * j] for j in range(k)) for v in inputs]
        uN = [tuple(matvec(W, v, q)[n + 2 * j] for j in range(k)) for v in noise]
        if uT == list(cT) and uN == list(cN):
            ok += 1
    return len(th.meta['maps']), ok

# ---------------------------------------------------------------- kernel output

ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}
DIRS = {
    'A0': ['A0_refines_of_access', 'A0_access_of_refines'],
    'A1': ['A1_joint_iff', 'A1_extend', 'A1_no_excl', 'A1_sharp_nonproduct', 'A1_sharp_capacity',
           'A1_sharp_all_ready'],
    'A2': ['baer_zmod', 'no_broadcast', 'A2_fwd', 'A2_family_mpr', 'A2_family_mp', 'A2_excl_mpr',
           'A2_excl_mp', 'A2_sharp_zero_divisor', 'A2_armA_broadcast', 'A2_swap_joint'],
    'A3': ['A3_mp', 'A3_mpr', 'cont_only_rest', 'read_variant'],
}


def kernel(path):
    """Per target: every named theorem has an axiom line within ALLOWED, and the output has
    no error line. The build exit status is read by the recipe, not here."""
    try:
        lines = open(path).read().splitlines()
    except OSError:
        return None, {}
    err = any(': error' in l for l in lines)
    ax = {}
    for l in lines:
        if l.startswith("'OIAccess.") and 'depends on axioms:' in l:
            name = l.split("'")[1].split('.', 1)[1]
            used = l.split('[', 1)[1].rstrip().rstrip(']')
            ax[name] = {a.strip() for a in used.split(',') if a.strip()}
    if any('does not depend on any axioms' in l for l in lines):
        for l in lines:
            if 'does not depend on any axioms' in l:
                ax[l.split("'")[1].split('.', 1)[1]] = set()
    ok = {t: (not err) and all(n in ax and ax[n] <= ALLOWED for n in names)
          for t, names in DIRS.items()}
    return err, ok


# ---------------------------------------------------------------- main

def main():
    out = []
    ctl = {}
    p = out.append
    # controls
    sb = spekkens_bit()
    r = battery(sb)
    ctl['K-SPEK'] = (r['B2'][0] == 'holds' and not any(r['pairs'].values()) and
                     not r['specker_viol'] and r['eta'] == Fr(1, 2))
    p('K-SPEK %s :: %s' % ('green' if ctl['K-SPEK'] else 'RED', fmt(r)))
    bx = square_bit()
    r = battery(bx)
    smp = battery(simplex_trit())
    # the facet linear program alone (no ontic certificate) on the positive cases
    lp_smp = b2(simplex_trit(), force_lp=True)
    lp_spek = b2(spekkens_bit(), force_lp=True)
    ctl['K-BOX'] = (r['eta'] == Fr(1, 2) and r['B2'] == ('fails', 'facet-LP') and
                    smp['eta'] == Fr(1) and smp['B2'][0] == 'holds' and
                    lp_smp == ('holds', 'facet-LP') and lp_spek == ('holds', 'facet-LP'))
    p('K-BOX %s :: square %s :: simplex %s :: facet LP alone: simplex %s, Spekkens bit %s' % (
        'green' if ctl['K-BOX'] else 'RED', fmt(r), fmt(smp), lp_smp[0], lp_spek[0]))
    # K-SPECKER: three classical bits, readouts the three cell pairs and the three single cells.
    # The single-cell readouts are pairwise compatible (each pair is read by a pair readout) and
    # the triple linear program must find them not triply compatible: flagged. Adding the
    # readout of all three cells must remove the flag.
    def specker_theory(full):
        X3 = list(product((0, 1), repeat=3))
        dist = [[Fr(1) if l == i else Fr(0) for l in range(8)] for i in range(8)]
        cellsets = [(0, 1), (0, 2), (1, 2), (0,), (1,), (2,)] + ([(0, 1, 2)] if full else [])
        ros = [[[Fr(1) if tuple(X3[l][c] for c in T) == v else Fr(0) for l in range(8)]
                for v in product((0, 1), repeat=len(T))] for T in cellsets]
        return theory_from_ontic('specker-%s' % full, dist, ros)
    sk = []
    for full in (False, True):
        ths = specker_theory(full)
        tg = [3, 4, 5]
        comp = {(i, j): compatible(ths, [i, j]) for i, j in combinations(tg, 2)}
        trip = joint_lp(ths, [cols_of(ths, ths.readouts[i]) for i in tg])
        sk.append((all(comp.values()), trip,
                   specker_violations(tg, comp, lambda t: joint_lp(
                       ths, [cols_of(ths, ths.readouts[i]) for i in t]))))
    ctl['K-SPECKER'] = (sk[0][0] and not sk[0][1] and sk[0][2] == [(3, 4, 5)] and
                        sk[1][0] and sk[1][1] and sk[1][2] == [])
    p('K-SPECKER %s :: three bits, pair readouts: singles pairwise compatible=%s, triple LP '
      'feasible=%s, flagged=%s ; with the full readout: triple LP feasible=%s, flagged=%s' % (
          'green' if ctl['K-SPECKER'] else 'RED', sk[0][0], sk[0][1], bool(sk[0][2]), sk[1][1],
          bool(sk[1][2])))
    # K-CLASS: class U with sharp readiness and enough register capacity (|O| = |X| = 4):
    # the quantities x1, x2, x1 xor x2 must come out classical
    quantsX = [lambda x: x[0], lambda x: x[1], lambda x: x[0] ^ x[1]]
    thU, tgU = class_U(4, 2, quantsX)
    rU = battery(thU, tgU)
    ctl['K-CLASS'] = label(rU) == 'classical'
    p('K-CLASS %s :: %s %s label=%s' % ('green' if ctl['K-CLASS'] else 'RED', thU.name, fmt(rU),
                                        label(rU)))
    # K-CAP: (x1, x2) incompatible on a one-bit register, compatible with |O| = 4
    th1, tg1 = class_U(2, 2, quantsX[:2])
    c1 = compatible(th1, tg1)
    th2, tg2 = class_U(4, 2, quantsX[:2])
    c2 = compatible(th2, tg2)
    ctl['K-CAP'] = (not c1) and c2
    p('K-CAP %s :: |O|=2 compatible=%s ; |O|=4 compatible=%s' % (
        'green' if ctl['K-CAP'] else 'RED', c1, c2))
    # K-IMPORT semantic
    ki = k_import_semantic()
    S_inst = {}
    nmaps = nok = 0
    for q in (3, 5):
        for L in (4, 6, 8):
            for arm in ('H-ISO', 'arm-A'):
                th = class_S(L, q, arm, tmax=400)
                S_inst[(q, L, arm)] = th
                a, b = word_check(th)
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
    # K-IMPORT static: read from the Lean output
    try:
        lo = open('../lean/OIAccess.out').read().splitlines()
        st = [l for l in lo if 'K-IMPORT-STATIC ' in l]
        cc = [l for l in lo if 'K-IMPORT-STATIC-COUNTERCONTROL' in l]
        ok = (len(st) == 19 and all(l.rstrip().endswith('hits=0') for l in st) and
              len(cc) == 1 and not cc[0].rstrip().endswith('hits=0'))
    except OSError:
        ok = False
    ctl['K-IMPORT-STATIC'] = ok
    p('K-IMPORT-STATIC %s :: 19 roots, walk through types and proof bodies, zero hits ; '
      'countercontrol nonzero' % ('green' if ok else 'RED'))
    green = all(ctl.values())
    p('CONTROLS %s (%d/%d green)' % ('GREEN' if green else 'RED', sum(ctl.values()), len(ctl)))
    if not green:
        p('VOID: a control failed; no label is printed.')
        print('\n'.join(out))
        return 1
    # class U
    p('')
    p('== class U ==')
    for nO in (2, 3, 4):
        th, tg = class_U(nO, 2, quantsX)
        res = battery(th, tg)
        p('U |O|=%d |X|=4 one ready value, targets x1, x2, x1^x2 :: %s label=%s' % (
            nO, fmt(res), label(res)))
    # class S
    p('')
    p('== class S (native ring, leap of waveRule 1 L q 1) ==')
    for q in (3, 5):
        for L in (4, 6, 8):
            for arm in ('H-ISO', 'arm-A'):
                th = S_inst[(q, L, arm)]
                m = th.meta
                if not m['sym_ok']:
                    p('S L=%d q=%d %s: native step not form-preserving; VOID' % (L, q, arm))
                    return 1
                res = battery(th)
                p('S L=%d q=%d %s: period=%s preps=%d readouts=%d (class sizes %s) :: %s label=%s' % (
                    L, q, arm, m['period'], m['nP'], m['nK'], m['Ksizes'], fmt(res), label(res)))
                sys.stdout.flush()
    # class C
    p('')
    p('== class C (conserved count, edge swaps) ==')
    crules = []
    for graph in ('ring', 'star'):
        for N in (4, 6, 8):
            for k in (1, 2):
                tb = class_C_tables(N, graph, k)
                crules.append(tb['rule'])
                ex = sorted('%s|%s' % fg for fg, v in tb['excl'].items() if v and fg[0] != fg[1])
                jt = sorted('%s|%s' % fg for fg, v in tb['joint'].items() if v and fg[0] < fg[1])
                p('C %s N=%d k=%d: generated group order %d (all permutations: %s) ; '
                  'support rule matches tables: %s' % (graph, N, k, tb['order'], tb['full'],
                                                      tb['rule']))
                p('  exclusion (f|g): %s' % ', '.join(ex))
                p('  joint access (f|g): %s' % ', '.join(jt))
    for (M, k) in ((2, 1), (3, 1), (3, 2)):
        th = class_C_theory(M, k)
        res = battery(th)
        p('C effective system M=%d register k=%d :: %s label=%s' % (M, k, fmt(res), label(res)))
    # B4: readiness cost. The ready law of class S fixes cur at each ready site (H-ISO) or both
    # coordinates (arm A); its departure from uniform on the ready region R is |R| log q resp.
    # 2|R| log q, which cone_budget (ReadinessBudget, RB-2a) makes a lower bound on the
    # departure of the substratum law on the light cone of R.
    p('')
    p('== B4 readiness cost (departure of the ready law on R from uniform, units log q) ==')
    for L in (4, 6, 8):
        p('S L=%d: H-ISO %d ; arm-A %d' % (L, L, 2 * L))
    # verdicts, generated from the kernel output and the computed tables over green controls
    err, kok = kernel('../lean/OIAccess.out')
    p('')
    p('== verdicts ==')
    p('KERNEL output error lines: %s ; axiom lines within {propext, Classical.choice, Quot.sound}: %s'
      % (err, ', '.join('%s=%s' % kv for kv in sorted(kok.items()))))
    if kok.get('A0'):
        p('A0: joint access of (f, g) holds iff some available map makes the register partition on '
          'the prepared set refine the joint partition of (f, g); both directions kernel-checked.')
    if kok.get('A1'):
        p('A1: With every bijection available and a product preparation, joint access is '
          'rec_char\'s counting condition (rec_char_necessary, rec_char_sufficient) and no necessary exclusion survives register extension '
          '(fresh cell with more states than ready states); both directions and the three '
          'sharpness countermodels kernel-checked.')
    if kok.get('A2'):
        p('A2: Over ZMod n (every n >= 1, so every Z/q^k), with a perfect alternating form, every '
          'form-preserving linear record of beta(a, -) by one register cell prepared with u = 0 '
          '(the H-ISO form) leaves beta(b, -) undetermined by the rest iff beta(a, b) != 0; a '
          'family is recordable by form-preserving linear maps in pairwise disjoint such cells, '
          'one per member, iff pairwise beta-orthogonal; the exclusion direction holds for any '
          'register with a perfect alternating form and isotropic readiness (A2_fwd). Sharpness '
          'at n = 4 and for sharp readiness kernel-checked.')
    if kok.get('A3'):
        p('A3: a bijective record leaves g determined by the rest iff g is constant on the '
          'classes of the equivalence generated by Link; both directions kernel-checked.')
    crule = all(r for r in crules)
    p('Schema: proved for Sigma trivial (A1) and Sigma = beta (A2); open for class C '
      '(the class C tables fit a support-overlap rule, not a Sigma-pairing confirmed by a kernel '
      'proof).' if crule else 'Schema: proved for Sigma trivial and Sigma = beta; open for class C.')
    p('Class C: in the conserved-count class (cell permutations generated by edge swaps), '
      'necessary exclusion holds for exactly the pairs listed; support rule matches all %d '
      'tables: %s.' % (len(crules), crule))
    print('\n'.join(out))
    return 0


if __name__ == '__main__':
    sys.exit(main())
