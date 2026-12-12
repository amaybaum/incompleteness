# BORN-HM (#1059): K-star (the star model in exact cyclotomic arithmetic), its countercontrols,
# and K-prior's hm2 check of BORN-WINDOW's C4 model.
#
# H = C^V, V = (Z/q)^{2n}, basis |z>. A direction w gives lines L = {z + m w}. The point
# z = z0 + j w (z0 the least index on L) carries v_z = sum_m zeta^{j m} |z0 + m w>, zeta = e^{2 pi i/q};
# W|z> = v_z / sqrt(q). Readouts at s in T are classical; Q_t(y) = (1/q) sum_{C_t u = y} v_u v_u^dagger.
# A site's single-site supports are classical (span |z>, z in F) or rotated (span v_z, z in F);
# the model state of a fibre F is Pi_{Supp}/|F|. A preparation free at a set R of two or more
# sites gets rho_F = (q |F|)^{-1} sum_{z in F} v_z v_z^dagger.
#
# Arithmetic: elements of Z[zeta] as integer tuples modulo Phi_q; slices and labels in Z/q.
import itertools
import numpy as np
from hmalg import (rank, inter, ssum, contained, chebyshev, slice_mat, period, Dbasis, img, pinned,
                   refine, common_image, cycle, star)


# ---------- Z[zeta_q] ----------

class Cyc:
    def __init__(self, q):
        self.q = q
        self.zero = (0,) * (q - 1)
        self.one = self.red([1])

    def red(self, c):
        q = self.q
        c = list(c) + [0] * (q - len(c))
        top = c[q - 1]
        return tuple(c[k] - top for k in range(q - 1))

    def zpow(self, k):
        c = [0] * self.q
        c[k % self.q] = 1
        return self.red(c)

    def add(self, a, b):
        return tuple(x + y for x, y in zip(a, b))

    def sub(self, a, b):
        return tuple(x - y for x, y in zip(a, b))

    def scal(self, k, a):
        return tuple(k * x for x in a)

    def mul(self, a, b):
        q = self.q
        c = [0] * q
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b):
                    c[(i + j) % q] += x * y
        return self.red(c)

    def conj(self, a):
        q = self.q
        c = [0] * q
        for i, x in enumerate(a):
            c[(-i) % q] += x
        return self.red(c)

    def as_int(self, a):
        """The rational integer a, or None if a is not one."""
        return a[0] if all(x == 0 for x in a[1:]) else None


# ---------- the model ----------

class Model:
    def __init__(self, A, q, t, w, kinds, T=(0, 1)):
        self.A, self.q, self.t, self.T = A, q, t, tuple(T)
        self.n = n = len(A)
        self.cy = Cyc(q)
        self.U = chebyshev(A, q, max(max(T), t) + 2)
        self.Z = np.array(list(itertools.product(range(q), repeat=2 * n)), dtype=np.int64)
        self.N = len(self.Z)
        self.wz = q ** np.arange(2 * n - 1, -1, -1, dtype=np.int64)
        self.wl = q ** np.arange(n, dtype=np.int64)
        self.lab = {s: ((self.Z @ slice_mat(self.U, s, q).T) % q) @ self.wl
                    for s in set(T) | {t}}
        self.w = np.asarray(w, dtype=np.int64)
        self.kinds = list(kinds)
        sh = np.vstack([self.index(self.Z + m * self.w) for m in range(q)])
        self.sh = sh                                   # sh[m, z] = index of z + m w
        self.base = sh.min(axis=0)
        self.pos = np.full(self.N, -1)
        for m in range(q):
            self.pos[sh[(-m) % q] == self.base] = m        # z = base + pos w
        # v_z as {point: element of Z[zeta]}
        cy = self.cy
        self.v = [{int(sh[m, self.base[z]]): cy.zpow(int(self.pos[z]) * m) for m in range(q)}
                  for z in range(self.N)]

    def index(self, Zs):
        return (np.asarray(Zs) % self.q) @ self.wz

    def fibres(self, R):
        """Fibre id of each configuration for the preparation free at the sites in R."""
        Z0 = self.Z.copy()
        for k in R:
            Z0[:, k] = 0
            Z0[:, self.n + k] = 0
        return self.index(Z0)

    def ip(self, a, b):
        cy = self.cy
        s = cy.zero
        for u, x in b.items():
            y = a.get(u)
            if y is not None:
                s = cy.add(s, cy.mul(cy.conj(y), x))
        return s


def groups(ids):
    order = np.argsort(ids, kind='stable')
    cuts = np.nonzero(np.diff(ids[order]))[0] + 1
    return np.split(order, cuts)


# ---------- K-star checks ----------

def structure(M):
    """Lines partition V into q-point orbits; labels at t distinct on lines; W unitary and
    line-block-diagonal (Gram q I on each line, sum_a v_a v_a^dagger = q I on each line)."""
    q, cy = M.q, M.cy
    ident = np.arange(M.N)
    lines = bool(np.array_equal(np.sort(M.sh[1]), ident) and np.all(M.sh[1] != ident)
                 and np.all(M.pos >= 0))
    distinct = bool(all(np.all(M.lab[M.t][M.sh[m]] != M.lab[M.t]) for m in range(1, q)))
    blockdiag = all(set(M.v[z]) == {int(M.sh[m, z]) for m in range(q)} for z in range(M.N))
    gram, ww = True, True
    for b in np.unique(M.base):
        pts = [int(M.sh[m, b]) for m in range(q)]
        for a in pts:
            for c in pts:
                g = M.ip(M.v[a], M.v[c])
                if g != (cy.scal(q, cy.one) if a == c else cy.zero):
                    gram = False
        for u in pts:
            for u2 in pts:
                s = cy.zero
                for a in pts:
                    s = cy.add(s, cy.mul(M.v[a][u], cy.conj(M.v[a][u2])))
                if s != (cy.scal(q, cy.one) if u == u2 else cy.zero):
                    ww = False
    return lines, distinct, blockdiag, gram, ww


def union_of_lines(M, F):
    Fs = set(F.tolist())
    return all(int(M.sh[m, z]) in Fs for z in F for m in range(M.q))


def rotated_sum(M, F):
    """sum_{z in F} v_z v_z^dagger as {(u, u'): element}."""
    cy = M.cy
    out = {}
    for z in F:
        vz = M.v[z]
        for u, a in vz.items():
            for u2, b in vz.items():
                out[(u, u2)] = cy.add(out.get((u, u2), cy.zero), cy.mul(a, cy.conj(b)))
    return {k: x for k, x in out.items() if x != cy.zero}


def model_state(M, F, kind):
    """q |F| rho for the single-site state Pi_Supp / |F|. Classical: q Pi_F; rotated: the Gram of
    the spanning set is q I (checked in structure), so Pi = (1/q) sum v_z v_z^dagger."""
    cy = M.cy
    if kind == 'classical':
        return {(int(z), int(z)): cy.scal(M.q, cy.one) for z in F}
    return rotated_sum(M, F)


def identity_single_site(M):
    """Per site: number of fibres on which q |F| rho_model = sum_{z in F} v_z v_z^dagger fails."""
    fails = []
    for i in range(M.n):
        bad = 0
        for F in groups(M.fibres([i])):
            if model_state(M, F, M.kinds[i]) != rotated_sum(M, F):
                bad += 1
        fails.append(bad)
    return fails


def dq1(M, R, s):
    """DQ (i) at time s for every preparation free at R, with rho_F given by the rotated formula
    (equal to the model's single-site states where the identity holds). Returns
    (preparations, Born = counting failures, det failures)."""
    q, cy = M.q, M.cy
    lab = M.lab[s]
    fourier = (s == M.t)
    nprep, born_bad, det_bad = 0, 0, 0
    for F in groups(M.fibres(R)):
        nprep += 1
        B = set(lab[F].tolist())
        count = {}
        for z in F:
            count[int(lab[z])] = count.get(int(lab[z]), 0) + 1
        born = {}
        ok_det = True
        for z in F:
            vz = M.v[z]
            if not fourier:
                for u, a in vz.items():
                    m2 = cy.as_int(cy.mul(a, cy.conj(a)))
                    born[int(lab[u])] = born.get(int(lab[u]), 0) + m2 * q
                    if a != cy.zero and int(lab[u]) not in B:
                        ok_det = False
            else:
                acc = {u: cy.zero for u in vz}
                for u in vz:                      # v_u for u on the line of z
                    g = M.ip(M.v[u], vz)
                    m2 = cy.as_int(cy.mul(g, cy.conj(g)))
                    born[int(lab[u])] = born.get(int(lab[u]), 0) + m2
                    if int(lab[u]) in B:
                        for u2, x in M.v[u].items():
                            acc[u2] = cy.add(acc[u2], cy.mul(x, g))
                if any(acc[u2] != cy.scal(q, vz[u2]) for u2 in vz):
                    ok_det = False
        want = {y: c * q * q for y, c in count.items()}
        born = {y: c for y, c in born.items() if c}
        if born != want:
            born_bad += 1
        if not ok_det:
            det_bad += 1
    return nprep, born_bad, det_bad


def diag_entry(M):
    """<0| Q_t(C_t 0) |0> = (1/q) sum_{u: C_t u = C_t 0} |v_u(0)|^2, as a fraction."""
    cy = M.cy
    num = 0
    for u in range(M.N):
        if M.lab[M.t][u] == M.lab[M.t][0] and 0 in M.v[u]:
            num += cy.as_int(cy.mul(M.v[u][0], cy.conj(M.v[u][0])))
    return num, M.q


def pair_hm_ops(M, i, j):
    """Full HM at the preparations free at {i, j}: the average of the site-i states and of the
    site-j states over the fibres partitioning a two-site fibre G, compared as operators
    (q |G| rho). Returns the number of two-site fibres on which they differ."""
    bad = 0
    gid = M.fibres([i, j])
    fi, fj = M.fibres([i]), M.fibres([j])
    for G in groups(gid):
        sums = []
        for k, fk in ((i, fi), (j, fj)):
            tot = {}
            for F in groups(fk[G]):
                for key, x in model_state(M, G[F], M.kinds[k]).items():
                    tot[key] = M.cy.add(tot.get(key, M.cy.zero), x)
            sums.append({a: b for a, b in tot.items() if b != M.cy.zero})
        if sums[0] != sums[1]:
            bad += 1
    return bad


def hm2_check(M):
    """hm2 for every ordered pair (i, j), i != j, and every fibre F free at i:
    Supp_i(F) <= span of the site-j supports over the two-site fibre G = F + D_j.
    Classical target: support containment. Rotated target: b = (1/q) sum_{u in G} v_u <v_u, b>
    (orthogonal projection; Gram q I). Returns {(i, j): failing fibres}."""
    q, cy = M.q, M.cy
    out = {}
    for i in range(M.n):
        for j in range(M.n):
            if i == j:
                continue
            gid = M.fibres([i, j])
            bad = 0
            for F in groups(M.fibres([i])):
                G = set(np.nonzero(gid == gid[F[0]])[0].tolist())
                ok = True
                for z in F:
                    b = {int(z): cy.one} if M.kinds[i] == 'classical' else M.v[z]
                    if M.kinds[j] == 'classical':
                        if any(u not in G for u, x in b.items() if x != cy.zero):
                            ok = False
                    else:
                        res = {u: cy.scal(q, x) for u, x in b.items()}
                        cand = {int(M.sh[m, u]) for u in b for m in range(q)} & G
                        for u in cand:
                            g = M.ip(M.v[u], b)
                            for u2, x in M.v[u].items():
                                res[u2] = cy.sub(res.get(u2, cy.zero), cy.mul(x, g))
                        if any(x != cy.zero for x in res.values()):
                            ok = False
                    if not ok:
                        break
                bad += (not ok)
            out[(i, j)] = bad
    return out


# ---------- exact subspace data ----------

def member(v, B, q, m):
    return contained(np.asarray(v, dtype=np.int64)[None, :], B, q, m)


def kdata(A, q, t):
    n = len(A)
    U = chebyshev(A, q, t + 2)
    N = [pinned(U, (0, 1), i, q, n) for i in range(n)]
    K = refine(N, q, n)
    D = [Dbasis(i, n) for i in range(n)]
    return n, U, N, K, D


def star_section():
    q, t = 3, 5
    A = star(3)
    n, U, N, K, D = kdata(A, q, t)
    P = period(A, q)
    print('# K-star: the star K_{1,3} (site 0 the centre), q=%d, T={0,1}, t=%d' % (q, t))
    Up = chebyshev(A, q, P + 2)
    Np = [pinned(Up, (0, 1), i, q, n) for i in range(n)]
    Kp = refine(Np, q, n)
    Dp = [Dbasis(i, n) for i in range(n)]
    ts = [s for s in range(P) if rank(common_image(Dp, Up, s, q, n), q) == 0
          and rank(common_image(Kp, Up, s, q, n), q) > 0]
    print('  times in one period (P=%d) with ell_t = 0 and ell^K_t != 0: %s' % (P, ts))
    w = np.zeros(2 * n, dtype=np.int64)
    w[0] = 1                                               # w = (e_centre, 0)
    Ct = slice_mat(U, t, q)
    print('  dim ell_%d = %d, dim ell^{01}_%d = %d, dim ell^K_%d = %d'
          % (t, rank(common_image(D, U, t, q, n), q), t, rank(common_image(N, U, t, q, n), q),
             t, rank(common_image(K, U, t, q, n), q)))
    print('  w = (e_centre, 0): in K_i at every site: %s; in D_i: %s; C_t w = %s; '
          'C_t w in ell^K_t: %s'
          % ([member(w, K[i], q, 2 * n) for i in range(n)], [member(w, D[i], q, 2 * n) for i in range(n)],
             ((Ct @ w) % q).tolist(), member((Ct @ w) % q, common_image(K, U, t, q, n), q, n)))
    M = Model(A, q, t, w, ['classical', 'rotated', 'rotated', 'rotated'])
    lines, distinct, blockdiag, gram, ww = structure(M)
    print('  lines partition V into q-point orbits: %s; labels at t distinct on lines: %s' % (lines, distinct))
    print('  W line-block-diagonal: %s; Gram q I on every line: %s; sum v v^dagger = q I on every line: %s'
          % (blockdiag, gram, ww))
    cf = groups(M.fibres([0]))
    print('  every centre fibre a union of lines: %s (%d fibres)'
          % (all(union_of_lines(M, F) for F in cf), len(cf)))
    print('  identity q|F| rho_model = sum_{z in F} v_z v_z^dagger fails on (fibres per site): %s'
          % identity_single_site(M))
    free = np.arange(M.N)
    print('  free preparation: union of lines: %s; formula = I/|V|: %s'
          % (union_of_lines(M, free), rotated_sum(M, free) == model_state(M, free, 'classical')))
    tot_p, tot_b, tot_d = 0, 0, 0
    per = {}
    for s in (0, 1, t):
        ps, bs, ds = 0, 0, 0
        for r in range(1, n + 1):
            for R in itertools.combinations(range(n), r):
                p, b, d = dq1(M, R, s)
                ps, bs, ds = ps + p, bs + b, ds + d
        per[s] = (ps, bs, ds)
    print('  DQ (i), every preparation free at a nonempty site set (preparations, Born != counting,'
          ' det fails) per time: %s' % per)
    codes = M.lab[0] * (q ** n) + M.lab[1]
    print('  decomposition S_x = C|x>: labels (C_0 x, C_1 x) injective: %s; Q_0, Q_1 classical'
          % (len(np.unique(codes)) == M.N))
    num, den = diag_entry(M)
    print('  <0|Q_%d(C_%d 0)|0> = %d/%d' % (t, t, num, den))
    print('  full HM at two-site preparations (fibres where the two averages differ): %s'
          % {(i, j): pair_hm_ops(M, i, j) for i, j in itertools.combinations(range(n), 2)})
    print()
    print('# K-star countercontrols')
    M1 = Model(A, q, t, w, ['classical', 'classical', 'rotated', 'rotated'])
    print('  (a) leaf 1 classical: identity fails on (fibres per site): %s; two-site full HM'
          ' failures: %s' % (identity_single_site(M1),
                             {(i, j): pair_hm_ops(M1, i, j) for i, j in itertools.combinations(range(n), 2)}))
    w2 = np.zeros(2 * n, dtype=np.int64)
    w2[n] = 1                                              # w = (0, e_centre)
    print('  (b) w = (0, e_centre): in K_i at the leaves: %s'
          % [member(w2, K[i], q, 2 * n) for i in range(1, n)])
    M2 = Model(A, q, t, w2, ['classical', 'rotated', 'rotated', 'rotated'])
    per2 = {}
    for s in (0, 1):
        ps, bs, ds = 0, 0, 0
        for i in range(1, n):
            p, b, d = dq1(M2, (i,), s)
            ps, bs, ds = ps + p, bs + b, ds + d
        per2[s] = (ps, bs, ds)
    print('      DQ (i) on the leaf fibres (preparations, Born != counting, det fails) per time: %s'
          % per2)
    print()


def c4_section():
    q, t = 3, 2
    A = cycle(4)
    w = np.array([1, 0, 1, 0, 0, 0, 0, 0], dtype=np.int64)        # (A e_1, 0)
    kinds = ['classical', 'rotated', 'classical', 'rotated']
    print('# K-prior: BORN-WINDOW C4 model (q=3, T={0,1}, t=2, w=(A e_1, 0), kinds %s)' % kinds)
    M = Model(A, q, t, w, kinds)
    lines, distinct, blockdiag, gram, ww = structure(M)
    print('  structure: lines %s, distinct labels %s, block-diagonal %s, Gram q I %s'
          % (lines, distinct, blockdiag, gram))
    h = hm2_check(M)
    print('  hm2 (ordered pair: failing fibres of 729): %s' % h)
    print('  hm2 holds: %s' % (all(v == 0 for v in h.values())))
    print()


def main():
    print('# BORN-HM: K-star and K-prior models (exact, Z[zeta_q] and Z/q).')
    print()
    star_section()
    c4_section()


if __name__ == '__main__':
    main()
