"""OI-POSTQM-1060 stage 2: shared exact helpers for the cubic representative (plan section 2).

No output on import. Integer arithmetic throughout; laws are integer weights over response tuples.

Geometry: simple-cubic lattice, wing A at the origin, wing B at graph (l1) distance r. Readouts at
time T = 1 + d depend only on the t = 0 states within distance T of a wing, so the dynamics is
evaluated on the backward cone: at time t, the sites within distance T - t of a wing. This equals
the evolution on the periodic torus of side L = 2(1 + d) + r + 1, on which the two radius-T balls do
not wrap; the background (every non-free site starts at (0, 0)) is evolved by the update itself.

Update, ledger form (xiii): (p_i, c_i) -> (c_i, h(sum_{j ~ i} c_j) - p_i) in Q = Z_q, h : Q -> Q.
Kicks: setting 1 adds k_A (k_B) to the c-component of A (B) at t = 1. Readout: the complete pair of
each wing at t = T, coded as p * q + c.
"""
import itertools

import numpy as np

DIRS = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
BPOS = {1: [(1, 0, 0)], 2: [(2, 0, 0), (1, 1, 0)], 3: [(3, 0, 0), (2, 1, 0), (1, 1, 1)]}
A0 = (0, 0, 0)


def l1(x, y):
    return sum(abs(a - b) for a, b in zip(x, y))


def ball(c, rad):
    out = []
    for dx in range(-rad, rad + 1):
        for dy in range(-rad, rad + 1):
            for dz in range(-rad, rad + 1):
                if abs(dx) + abs(dy) + abs(dz) <= rad:
                    out.append((c[0] + dx, c[1] + dy, c[2] + dz))
    return out


def point_group():
    """The 48 signed permutations of the three coordinates."""
    G = []
    for perm in itertools.permutations(range(3)):
        for sg in itertools.product((1, -1), repeat=3):
            G.append((perm, sg))
    return G


def apply_g(g, x):
    perm, sg = g
    return tuple(sg[i] * x[perm[i]] for i in range(3))


def pair_symmetries(B):
    """Lattice symmetries mapping the unordered pair {A, B} to itself: point-group elements fixing B,
    and x -> B - g(x) for the same g (exchanging the wings)."""
    fix = [g for g in point_group() if apply_g(g, B) == B]
    maps = [lambda x, g=g: apply_g(g, x) for g in fix]
    maps += [lambda x, g=g: tuple(b - c for b, c in zip(B, apply_g(g, x))) for g in fix]
    return maps


class Geometry:
    """Backward-cone index structure for wings A = 0 and B, readout time T = 1 + d."""

    def __init__(self, B, d):
        self.B, self.d, self.T = B, d, 1 + d
        T = self.T
        self.levels = []
        for t in range(T + 1):
            rad = T - t
            s = sorted(set(ball(A0, rad)) | set(ball(B, rad)))
            self.levels.append(s)
        self.index = [{x: i for i, x in enumerate(s)} for s in self.levels]
        self.nbr, self.own = [], []
        for t in range(1, T + 1):
            prev = self.index[t - 1]
            self.nbr.append(np.array([[prev[(x[0] + e[0], x[1] + e[1], x[2] + e[2])] for e in DIRS]
                                      for x in self.levels[t]], dtype=np.int64))
            self.own.append(np.array([prev[x] for x in self.levels[t]], dtype=np.int64))
        self.iA = [self.index[t][A0] for t in range(T + 1)]
        self.iB = [self.index[t][B] for t in range(T + 1)]
        # sites a free site may occupy: within distance d of a wing
        self.cand = sorted(x for x in self.levels[0] if min(l1(x, A0), l1(x, B)) <= d)


def step(p, c, nbr, own, h, q):
    """One update on the next level: returns (p', c') on the sites of that level."""
    s = c[:, nbr].sum(axis=2) % q
    return c[:, own], (h[s] - p[:, own]) % q


def states(free, q):
    """All joint pairs of the free sites: array (N, len(free), 2), N = q^(2 |free|)."""
    n = len(free)
    if n == 0:
        return np.zeros((1, 0, 2), dtype=np.int64)
    g = np.array(list(itertools.product(range(q), repeat=2 * n)), dtype=np.int64)
    return g.reshape(-1, n, 2)


def simulate(geo, free, h, q):
    """Readouts for every kick value pair: returns YA, YB of shape (q, q, N) indexed
    [kick at A, kick at B, state], each a code p * q + c of the wing's complete pair at t = T."""
    X = states(free, q)
    N = X.shape[0]
    n0 = len(geo.levels[0])
    p = np.zeros((N, n0), dtype=np.int64)
    c = np.zeros((N, n0), dtype=np.int64)
    for j, x in enumerate(free):
        p[:, geo.index[0][x]] = X[:, j, 0]
        c[:, geo.index[0][x]] = X[:, j, 1]
    h = np.asarray(h, dtype=np.int64)
    p1, c1 = step(p, c, geo.nbr[0], geo.own[0], h, q)
    YA = np.zeros((q, q, N), dtype=np.int64)
    YB = np.zeros((q, q, N), dtype=np.int64)
    for ka in range(q):
        for kb in range(q):
            pp, cc = p1.copy(), c1.copy()
            cc[:, geo.iA[1]] = (cc[:, geo.iA[1]] + ka) % q
            cc[:, geo.iB[1]] = (cc[:, geo.iB[1]] + kb) % q
            for t in range(2, geo.T + 1):
                pp, cc = step(pp, cc, geo.nbr[t - 1], geo.own[t - 1], h, q)
            YA[ka, kb] = pp[:, geo.iA[geo.T]] * q + cc[:, geo.iA[geo.T]]
            YB[ka, kb] = pp[:, geo.iB[geo.T]] * q + cc[:, geo.iB[geo.T]]
    return X, YA, YB


def simulate_ref(B, d, free_vals, h, q, ka, kb):
    """Reference evolution on the full periodic torus of side L = 2(1 + d) + r + 1 (control G9):
    returns the readout codes of A and B at T = 1 + d for one initial state and one kick pair."""
    r = l1(A0, B)
    L = 2 * (1 + d) + r + 1
    p = np.zeros((L, L, L), dtype=np.int64)
    c = np.zeros((L, L, L), dtype=np.int64)
    for x, (pv, cv) in free_vals.items():
        p[x[0] % L, x[1] % L, x[2] % L] = pv
        c[x[0] % L, x[1] % L, x[2] % L] = cv
    h = np.asarray(h, dtype=np.int64)
    for t in range(1, 2 + d):
        s = sum(np.roll(c, sh, axis=ax) for ax in range(3) for sh in (1, -1)) % q
        p, c = c, (h[s] - p) % q
        if t == 1:
            c[0, 0, 0] = (c[0, 0, 0] + ka) % q
            c[B[0] % L, B[1] % L, B[2] % L] = (c[B[0] % L, B[1] % L, B[2] % L] + kb) % q
    a = int(p[0, 0, 0]) * q + int(c[0, 0, 0])
    b = int(p[B[0] % L, B[1] % L, B[2] % L]) * q + int(c[B[0] % L, B[1] % L, B[2] % L])
    return a, b


def canonical_sets(geo, nmax):
    """Arranged sets of at most nmax free sites among geo.cand, one per orbit of the symmetries of
    the wing pair; returns a list of sorted tuples, in a deterministic order."""
    maps = pair_symmetries(geo.B)
    seen, out = set(), []
    for n in range(nmax + 1):
        for S in itertools.combinations(geo.cand, n):
            key = tuple(sorted(S))
            if key in seen:
                continue
            orb = {tuple(sorted(m(x) for x in S)) for m in maps}
            seen |= orb
            out.append(min(orb))
    return out


def boxes(X, YA, YB, free, geo, kA, kB, q):
    """For the kick pair (kA, kB) and every herald choice: yields (P, classes) with P a free
    non-wing site (or None: no free herald, a single class) and classes a list of
    (multiplicity m_g, sorted unique response codes, their counts, the herald values v in the
    class). A response code packs the eight
    readouts (yA(a, b), yB(a, b)) in base q^2, in the order a, b = 00, 01, 10, 11, A then B."""
    q2 = q * q
    cfg = [(0, 0), (0, kB), (kA, 0), (kA, kB)]
    code = np.zeros(X.shape[0], dtype=np.int64)
    mul = 1
    for (ka, kb) in cfg:
        code += YA[ka, kb] * mul
        mul *= q2
    for (ka, kb) in cfg:
        code += YB[ka, kb] * mul
        mul *= q2
    herald_sites = [j for j, x in enumerate(free) if x != A0 and x != geo.B]
    out = []
    if not herald_sites:
        u, cnt = np.unique(code, return_counts=True)
        out.append((None, [(1, u, cnt, [None])]))
    for j in herald_sites:
        v = X[:, j, 0] * q + X[:, j, 1]
        key = v * (q2 ** 8) + code
        u, cnt = np.unique(key, return_counts=True)
        vv, cc = u // (q2 ** 8), u % (q2 ** 8)
        groups = {}
        for val in range(q2):
            sel = vv == val
            sig = (cc[sel].tobytes(), cnt[sel].tobytes())
            if sig not in groups:
                groups[sig] = [0, cc[sel], cnt[sel], []]
            groups[sig][0] += 1
            groups[sig][3].append(val)
        out.append((free[j], [tuple(g) for g in groups.values()]))
    return out


def decode(code, q):
    q2 = q * q
    ys = []
    for _ in range(8):
        ys.append(int(code % q2))
        code //= q2
    return ys  # yA00, yA01, yA10, yA11, yB00, yB01, yB10, yB11


def ns_equations(classes, q):
    """Linear NS-obs equations in the class weights: for each wing, local setting and readout
    value, the marginal at remote setting 0 minus that at remote setting 1."""
    q2 = q * q
    rows = {}
    for gi, (_, u, cnt, _v) in enumerate(classes):
        Y = np.array([decode(int(c), q) for c in u], dtype=np.int64).reshape(-1, 8)
        for a in (0, 1):
            for y in range(q2):
                k = ('A', a, y)
                val = int(cnt[Y[:, 2 * a] == y].sum()) - int(cnt[Y[:, 2 * a + 1] == y].sum())
                rows.setdefault(k, [0] * len(classes))[gi] = val
        for b in (0, 1):
            for y in range(q2):
                k = ('B', b, y)
                val = int(cnt[Y[:, 4 + b] == y].sum()) - int(cnt[Y[:, 6 + b] == y].sum())
                rows.setdefault(k, [0] * len(classes))[gi] = val
    eqs = [e for e in rows.values() if any(e)]
    uniq = []
    for e in eqs:
        if e not in uniq:
            uniq.append(e)
    return uniq


def law_of_ray(ray, classes):
    """Integer weights over response codes: sum_g ray_g * (class g's code counts)."""
    law = {}
    for r, (_, u, cnt, _v) in zip(ray, classes):
        if r:
            for c, n in zip(u.tolist(), cnt.tolist()):
                law[c] = law.get(c, 0) + r * n
    return law


def rows_of_law(law, q):
    rows = {(a, b): [] for a in (0, 1) for b in (0, 1)}
    for c, w in law.items():
        y = decode(c, q)
        for i, (a, b) in enumerate(((0, 0), (0, 1), (1, 0), (1, 1))):
            rows[(a, b)].append((w, y[i], y[4 + i]))
    return rows


def pair_of(code, q):
    return (code // q, code % q)


def stab_certificate(law, q):
    """The certificate of stab_local_chsh, instantiated with YA = (Q x Q)^2 (A's readouts at its two
    settings) and YB likewise: the remote shifts must be constant on the support (B's kick moves
    A's readout at both local settings by one p, A's kick moves B's by one q), and the law of
    (yA(0,0), yA(1,0), yB(0,0), yB(0,1)) must be invariant under some translation with A-part
    (p, p) and under some translation with B-part (q, q). Returns True iff it applies."""
    def sub(u, v):
        a, b = pair_of(u, q), pair_of(v, q)
        return ((a[0] - b[0]) % q, (a[1] - b[1]) % q)
    supp = list(law)
    Ys = [decode(c, q) for c in supp]
    pA = {sub(y[1], y[0]) for y in Ys} | {sub(y[3], y[2]) for y in Ys}
    pB = {sub(y[6], y[4]) for y in Ys} | {sub(y[7], y[5]) for y in Ys}
    if len(pA) != 1 or len(pB) != 1:
        return False
    p, qq = pA.pop(), pB.pop()

    def vec(y):
        out = []
        for k in (y[0], y[2], y[4], y[5]):
            out.extend(pair_of(k, q))
        return tuple(out)
    nu = {}
    for y, c in zip(Ys, supp):
        v = vec(y)
        nu[v] = nu.get(v, 0) + law[c]
    base = next(iter(nu))
    stabA, stabB = False, False
    for y in nu:
        t = tuple((a - b) % q for a, b in zip(y, base))
        if all(nu.get(tuple((a + b) % q for a, b in zip(z, t)), 0) == w for z, w in nu.items()):
            if t[:4] == p + p:
                stabA = True
            if t[4:] == qq + qq:
                stabB = True
    return stabA and stabB


def coset_support(law, q):
    """Support of the (0, 0) readout pair, as points of Z_q^4, is a coset."""
    pts = sorted({tuple(pair_of(decode(c, q)[0], q) + pair_of(decode(c, q)[4], q)) for c in law})
    s0 = pts[0]
    D = {tuple((a - b) % q for a, b in zip(y, s0)) for y in pts}
    return all(tuple((a + b) % q for a, b in zip(x, y)) in D for x in D for y in D)


def chsh_opt(rows, maxm=12):
    """Exact maximum over outcome functions into {+1, -1} that may depend on the local setting of
    |E00 + E01 + E10 - E11| * N, with one maximizing pair and its four correlators (times N);
    None if both wings' alphabets exceed maxm values. Same enumeration as stage 1's chsh_box."""
    VA = sorted({r[1] for ab in rows for r in rows[ab]})
    VB = sorted({r[2] for ab in rows for r in rows[ab]})
    swap = len(VB) > len(VA)
    if swap:
        rows = {(a, b): [(w, yb, ya) for (w, ya, yb) in rows[(b, a)]] for a in (0, 1) for b in (0, 1)}
        VA, VB = VB, VA
    if len(VB) > maxm:
        return None
    ia = {y: i for i, y in enumerate(VA)}
    ib = {y: i for i, y in enumerate(VB)}
    C = {}
    for ab, L in rows.items():
        M = np.zeros((len(VA), len(VB)), dtype=np.int64)
        for w, ya, yb in L:
            M[ia[ya], ib[yb]] += w
        C[ab] = M
    SB = np.array(list(itertools.product((1, -1), repeat=len(VB))), dtype=np.int64)
    T = {ab: C[ab] @ SB.T for ab in C}
    n = SB.shape[0]
    X = np.zeros((n, n), dtype=np.int64)
    for i in range(len(VA)):
        X += np.abs(T[(0, 0)][i][:, None] + T[(0, 1)][i][None, :])
        X += np.abs(T[(1, 0)][i][:, None] - T[(1, 1)][i][None, :])
    k = int(X.argmax())
    j0, j1 = divmod(k, n)
    fB = [dict(zip(VB, SB[j0].tolist())), dict(zip(VB, SB[j1].tolist()))]
    fA = [dict(), dict()]
    for i, y in enumerate(VA):
        fA[0][y] = 1 if T[(0, 0)][i][j0] + T[(0, 1)][i][j1] >= 0 else -1
        fA[1][y] = 1 if T[(1, 0)][i][j0] - T[(1, 1)][i][j1] >= 0 else -1
    E = {}
    for (a, b), L in rows.items():
        E[(a, b)] = sum(w * fA[a][ya] * fB[b][yb] for w, ya, yb in L)
    if swap:
        E = {(a, b): E[(b, a)] for a in (0, 1) for b in (0, 1)}
        fA, fB = fB, fA
    S = E[(0, 0)] + E[(0, 1)] + E[(1, 0)] - E[(1, 1)]
    assert abs(S) == int(X.max())
    return int(X.max()), (fA, fB), E
