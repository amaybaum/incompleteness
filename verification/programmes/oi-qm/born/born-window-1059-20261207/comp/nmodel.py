# BORN-WINDOW: the necessity construction N, exact instances and countercontrols (#1059).
#
# Model on H = C^V, V = (Z/q)^{2n} the configurations x = (p, c), basis |z>.
# Readouts at s in T are classical: Q_s(y) projects on span{|z> : C_s z = y}.
# Readout at t: Fourier blocks along a direction w with delta = C_t w != 0. The lines
# L = {z + m w : m in Z/q} partition V; the point z = z0 + j w of L carries the vector
# v_z(m) = omega^{j m} on z0 + m w, labelled C_t z; Q_t(y) = sum over z with C_t z = y of
# |v_z><v_z| / q.
# Supports. For site i and a fibre F free at i:
#   classical:  Supp_i(F) = span{|z> : z in F};
#   rotated:    Supp_i(F) = span{v_z : z in F}.
# Rule: classical where delta in Im_i^(t), rotated where w in N_i^T \ D_i and delta not in
# Im_i^(t); a site meeting neither condition gets classical supports (and the rule's
# sufficient condition SC fails there).
# S = C^V; the T-diagonal decomposition is S_x = C|x>.
#
# Every check below is exact: integer arithmetic mod q for the dynamics, integer counts for the
# laws, and the Fourier character table verified once in Z[x]/(Phi_q).
import itertools
import numpy as np
from window import (adj, cycle, cube, kbip, torus, period, chebyshev, slice_mat, img,
                    pinned, nullspace, rank, annihilator)


# ---------- exact character table in Z[x]/(Phi_q) ----------

def cyc_reduce(c, q):
    """Reduce an integer polynomial (list, degree < q) modulo Phi_q = 1 + x + ... + x^{q-1}."""
    c = list(c) + [0] * (q - len(c))
    top = c[q - 1]
    return tuple(c[k] - top for k in range(q - 1))


def omega_pow(k, q):
    c = [0] * q
    c[k % q] = 1
    return cyc_reduce(c, q)


def character_table_ok(q):
    """sum_m omega^{(j'-j) m} = q [j = j'], and every omega^k is nonzero, exactly."""
    zero = tuple([0] * (q - 1))
    for d in range(q):
        acc = [0] * q
        for m in range(q):
            acc[(d * m) % q] += 1
        s = cyc_reduce(acc, q)
        want = cyc_reduce([q], q) if d == 0 else zero
        if s != want:
            return False
    return all(omega_pow(k, q) != zero for k in range(q))


# ---------- configuration space ----------

class Space:
    def __init__(self, A, q, T, t):
        self.A, self.q, self.T, self.t = A, q, tuple(T), t
        self.n = n = len(A)
        self.U = chebyshev(A, q, max(max(T), t) + 2)
        self.Z = np.array(list(itertools.product(range(q), repeat=2 * n)), dtype=np.int64)
        self.N = len(self.Z)
        self.wz = q ** np.arange(2 * n - 1, -1, -1, dtype=np.int64)   # index of a point
        self.wl = q ** np.arange(n, dtype=np.int64)                    # code of a slice
        self.lab = {s: self.code(self.Z @ slice_mat(self.U, s).T) for s in set(T) | {t}}

    def code(self, Y):
        return (np.asarray(Y) % self.q) @ self.wl

    def index(self, Zs):
        return (np.asarray(Zs) % self.q) @ self.wz

    def fid(self, i):
        """Fibre (free at i) of each point: the index of the point with site i zeroed."""
        Z0 = self.Z.copy()
        Z0[:, i] = 0
        Z0[:, self.n + i] = 0
        return self.index(Z0)

    def shift(self, w, m):
        """Index of z + m w, for every z."""
        return self.index(self.Z + m * np.asarray(w))


def vec(d, n):
    return np.array(d, dtype=np.int64).reshape(2 * n)


def in_rowspace(v, B, q):
    B = np.array(B, dtype=np.int64).reshape(-1, len(v))
    return rank(np.vstack([B, v[None, :]]), q) == rank(B, q)


def site_kinds(sp, w):
    """Per site: 'classical' if delta in Im_i^(t); 'rotated' if w in N_i^T, w not in D_i and
    delta not in Im_i^(t); 'none' otherwise."""
    q, n, U, T, t = sp.q, sp.n, sp.U, sp.T, sp.t
    delta = (slice_mat(U, t) @ w) % q
    kinds = []
    for i in range(n):
        if in_rowspace(delta, img(U, t, i), q):
            kinds.append('classical')
        else:
            N = pinned(U, T, i, q, n)
            D = np.zeros((2, 2 * n), dtype=np.int64)
            D[0, i] = 1
            D[1, n + i] = 1
            if in_rowspace(w, N, q) and not in_rowspace(w, D, q):
                kinds.append('rotated')
            else:
                kinds.append('none')
    return delta, kinds


def check_model(sp, w, kinds):
    """Exact checks of the T3.Model fields and of DQ (i) with states. Returns a dict."""
    q, n, T, t = sp.q, sp.n, sp.T, sp.t
    out = {}
    shifts = [sp.shift(w, m) for m in range(q)]
    # lines: z -> z + w is a permutation of order q without fixed points, so (q prime) its
    # orbits have exactly q points; labels on a line are distinct (C_t(m w) != 0, 0 < m < q)
    ident = np.arange(sp.N)
    out['lines'] = bool(np.array_equal(np.sort(shifts[1]), ident)
                        and np.array_equal(sp.shift(w, q), ident)
                        and np.all(shifts[1] != ident))
    out['labels_distinct'] = bool(all(np.all(sp.lab[t][shifts[m]] != sp.lab[t])
                                      for m in range(1, q)))
    out['characters'] = character_table_ok(q)
    # det at every time of T u {t}, every site, every fibre, every basis vector of the support:
    # the outcomes Q_s(y) does not annihilate lie in C_s(F).
    det = {}
    law = {}
    for s in sorted(set(T) | {t}):
        ok_det, ok_law = True, True
        for i in range(n):
            f = sp.fid(i)
            M = sp.lab[s].max() + 1
            allowed = np.unique(f * M + sp.lab[s])            # pairs (fibre, label in C_s F)
            classical_s = s != t
            if kinds[i] == 'rotated':
                # basis v_z, z in F: classical readout sees every point of the line of z;
                # the Fourier readout sees only the label C_t z.
                if classical_s:
                    seen = np.concatenate([f * M + sp.lab[s][sh] for sh in shifts])
                else:
                    seen = f * M + sp.lab[s]
            else:
                # basis |z>, z in F: classical readout sees C_s z; the Fourier readout sees
                # every label of the line of z (each <v_z'|z> is a root of unity, nonzero).
                if classical_s:
                    seen = f * M + sp.lab[s]
                else:
                    seen = np.concatenate([f * M + sp.lab[s][sh] for sh in shifts])
            ok_det = ok_det and bool(np.all(np.isin(seen, allowed)))
            # DQ (i) with the states rho_{i,F} = Pi_{Supp_i(F)} / q^2: Born law versus the
            # counting law on F, as integer counts (Born counts carry a factor q).
            cnt_law = np.unique(f * M + sp.lab[s], return_counts=True)
            smeared = (kinds[i] == 'rotated') == classical_s
            if smeared:
                born = np.unique(np.concatenate([f * M + sp.lab[s][sh] for sh in shifts]),
                                 return_counts=True)
                ok = (np.array_equal(born[0], cnt_law[0])
                      and np.array_equal(born[1], q * cnt_law[1]))
            else:
                ok = True
            ok_law = ok_law and ok
        det[s] = ok_det
        law[s] = ok_law
    out['det'] = det
    out['born_law'] = law
    # non-diagonality at the configuration 0 (index 0): <0|Q_t(C_t 0)|0> sums |v_z(0)|^2 / q
    # over the points z of the line through 0 labelled C_t 0 (v_z vanishes off its own line,
    # and |v_z(0)| = 1 on it); counted here, so the entry is (count)/q.
    count = sum(int(sp.lab[t][shifts[m][0]] == sp.lab[t][0]) for m in range(q))
    out['diag_entry'] = '%d/%d' % (count, q)
    return out


def pair_hm(sp, w, kinds):
    """Full HM for preparations free at two sites: the average of the single-site states whose
    fibres partition a two-site fibre must not depend on the site. Compared on the diagonal
    (populations, integer counts). Returns (pairs checked, pairs failing)."""
    q, n = sp.q, sp.n
    shifts = [sp.shift(w, m) for m in range(q)]
    fails = []
    for i, j in itertools.combinations(range(n), 2):
        Z0 = sp.Z.copy()
        for k in (i, j):
            Z0[:, k] = 0
            Z0[:, n + k] = 0
        g = sp.index(Z0)                                     # two-site fibre of each point

        def pops(k):
            # population of point p in sum_{F' in fibre} q^2 rho_{k,F'} times q:
            # classical: q per point of the fibre; rotated: 1 per (z in fibre, m) at z + m w.
            if kinds[k] == 'rotated':
                key = np.concatenate([g * sp.N + sh for sh in shifts])
                return np.unique(key, return_counts=True)
            key = g * sp.N + np.arange(sp.N)
            u, c = np.unique(key, return_counts=True)
            return u, q * c

        a, b = pops(i), pops(j)
        if not (np.array_equal(a[0], b[0]) and np.array_equal(a[1], b[1])):
            fails.append((i, j))
    return n * (n - 1) // 2, fails


def find_w(sp, all_w=True):
    """Directions w with delta = C_t w != 0 meeting SC (every site classical or rotated)."""
    q, n = sp.q, sp.n
    good = []
    if all_w:
        for w in sp.Z[1:]:
            d, k = site_kinds(sp, w)
            if d.any() and 'none' not in k:
                good.append(w.copy())
    return good


def sc_holds(A, q, T, t):
    """SC by depth-first search over the per-site choice N_i^T or C_t^{-1} Im_i^(t), pruning
    when C_t vanishes on the current intersection."""
    n = len(A)
    U = chebyshev(A, q, max(max(T), t) + 2)
    Ct = slice_mat(U, t)
    choices = []
    for i in range(n):
        Nb = pinned(U, T, i, q, n)
        Kb = nullspace((annihilator(img(U, t, i), q, n) @ Ct) % q, q, 2 * n)
        choices.append((annihilator(Nb, q, 2 * n), annihilator(Kb, q, 2 * n)))

    def dfs(i, ann):
        basis = nullspace(ann, q, 2 * n) if len(ann) else np.eye(2 * n, dtype=np.int64)
        if len(basis) == 0 or not ((basis @ Ct.T) % q).any():
            return False
        if i == n:
            return True
        for a in choices[i]:
            if dfs(i + 1, np.vstack([ann, a]) if len(ann) else a):
                return True
        return False

    return dfs(0, np.zeros((0, 2 * n), dtype=np.int64))


def ellT_dim(A, q, T, t):
    n = len(A)
    U = chebyshev(A, q, max(max(T), t) + 2)
    anns = [annihilator((pinned(U, T, i, q, n) @ slice_mat(U, t).T) % q, q, n) for i in range(n)]
    return n - rank(np.vstack(anns), q)


def membership(sp, delta):
    """(delta in ell^T_t, delta in ell_t), exactly: delta is annihilated by the annihilator of
    C_t N_i^T (resp. of Im_i^(t)) at every site i."""
    q, n, U, t = sp.q, sp.n, sp.U, sp.t
    d = np.asarray(delta, dtype=np.int64) % q
    inT = all(not ((annihilator((pinned(U, sp.T, i, q, n) @ slice_mat(U, t).T) % q, q, n) @ d)
                   % q).any() for i in range(n))
    in0 = all(not ((annihilator(img(U, t, i), q, n) @ d) % q).any() for i in range(n))
    return inT, in0


def report(name, A, q, T, t, w):
    sp = Space(A, q, T, t)
    n = sp.n
    delta, kinds = site_kinds(sp, w)
    print('%s q=%d T=%s t=%d |V|=%d w=(p %s | c %s) delta=C_t w=%s'
          % (name, q, list(T), t, sp.N, [int(v) for v in w[:n]], [int(v) for v in w[n:]], [int(v) for v in delta]))
    print('  site kinds:', kinds)
    print('  delta in ell^T_t: %s; delta in ell_t: %s' % membership(sp, delta))
    res = check_model(sp, w, kinds)
    print('  PVM structure: lines partition V: %s; labels distinct on lines: %s; '
          'character table exact: %s' % (res['lines'], res['labels_distinct'], res['characters']))
    print('  det (DQ (i) on supports) per time:', res['det'])
    print('  Born law = counting law with states Pi_Supp/q^2, per time:', res['born_law'])
    print('  T-diagonality: S_x = C|x>, Q_s classical for s in T: by construction; '
          '<0|Q_t(C_t 0)|0> =', res['diag_entry'], '(not diagonal)')
    m, fails = pair_hm(sp, w, kinds)
    print('  full HM, two-site preparations: %d pairs, %d fail on populations %s'
          % (m, len(fails), fails[:6]))
    return res


def main():
    print('# BORN-WINDOW: necessity construction N (exact).')
    print()
    print('# SC (some w with C_t w != 0 has, at every site, w in N_i^T or C_t w in Im_i^(t))')
    print('# against ell^T_t != 0, T = {0,1}, over one period')
    for name, A in (('C4', cycle(4)), ('C6', cycle(6)), ('K3,3', kbip(3, 3)), ('cube', cube()),
                    ('K2', adj(2, [(0, 1)])), ('star3', kbip(1, 3)), ('C8', cycle(8))):
        for q in (3, 5, 7):
            P = period(A, q)
            nz, sc, both = [], [], []
            for t in range(P):
                e = ellT_dim(A, q, (0, 1), t) > 0
                s = sc_holds(A, q, (0, 1), t)
                if e:
                    nz.append(t)
                if s:
                    sc.append(t)
            print('%-6s q=%d P=%d ell01!=0 at %s(#%d); SC at %s(#%d); SC <=> ell01!=0: %s'
                  % (name, q, P, nz[:8], len(nz), sc[:8], len(sc), nz == sc))
    print()

    print('# Exhaustive search of w on C4, q=3, T={0,1}, t=2')
    sp = Space(cycle(4), 3, (0, 1), 2)
    good = find_w(sp)
    print('  directions meeting SC: %d of %d nonzero' % (len(good), sp.N - 1))
    print()

    print('# Instance 1')
    w = vec([1, 0, 1, 0, 0, 0, 0, 0], 4)        # (A e_1, 0) on C4
    r1 = report('C4', cycle(4), 3, (0, 1), 2, w)
    print()
    print('# Instance 2')
    w6 = None
    sp6 = Space(cycle(6), 3, (0, 1), 3)
    for cand in ([1, 0, 1, 0, 0, 0], [0, 1, 0, 1, 0, 0], [1, 0, 0, 0, 1, 0],
                 [1, 0, 1, 0, 1, 0], [0, 1, 0, 0, 0, 1]):
        wv = vec(cand + [0] * 6, 6)
        d, k = site_kinds(sp6, wv)
        if d.any() and 'none' not in k:
            w6 = wv
            break
    if w6 is None:
        # fall back to a search over directions with c = 0
        for p in itertools.product(range(3), repeat=6):
            wv = vec(list(p) + [0] * 6, 6)
            if not wv.any():
                continue
            d, k = site_kinds(sp6, wv)
            if d.any() and 'none' not in k:
                w6 = wv
                break
    if w6 is None:
        print('C6 q=3 T=[0, 1] t=3: no direction with c = 0 meets SC')
    else:
        report('C6', cycle(6), 3, (0, 1), 3, w6)
    print()

    print('# Countercontrol K-diag (C4, q=3, T={0,1}, t=2): each must fail det at t')
    sp = Space(cycle(4), 3, (0, 1), 2)
    n = sp.n
    U = sp.U
    # (a) delta not in ell^{01}_2: w = (0, e_0) has delta = C_2 (0, e_0) = U_3 e_0
    wa = vec([0, 0, 0, 0, 1, 0, 0, 0], 4)
    da, ka = site_kinds(sp, wa)
    ra = check_model(sp, wa, ka)
    print('  (a) w=(0 | e_0), delta=%s, (in ell^T_t, in ell_t)=%s, kinds=%s, det=%s'
          % ([int(v) for v in da], membership(sp, da), ka, ra['det']))
    # (b) delta in ell^{01}_2 \ ell_2 (ell_2 = 0), supports not rotated
    wb = vec([1, 0, 1, 0, 0, 0, 0, 0], 4)
    db, kb = site_kinds(sp, wb)
    rb = check_model(sp, wb, ['classical'] * n)
    print('  (b) w=(A e_1 | 0), delta=%s, (in ell^T_t, in ell_t)=%s, kinds forced classical, det=%s'
          % ([int(v) for v in db], membership(sp, db), rb['det']))


if __name__ == '__main__':
    main()
