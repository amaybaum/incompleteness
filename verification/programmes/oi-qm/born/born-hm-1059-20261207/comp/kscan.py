# BORN-HM (#1059): first cheap check and the scans K-twin, K-prior (common images) and Q-class.
#
# K_i = N_i^{01} cap bigcap_{j != i} (D_i + N_j^{01}) (one round of the refinement), and
# ell^K_t = bigcap_i C_t K_i. Exact over Z/q, q in {3, 5, 7}; the Z/9 section enumerates sets.
import itertools
import numpy as np
from hmalg import (rank, inter, ssum, contained, same, adj, cycle, path, complete, kbip, star,
                   cube, torus, chebyshev, slice_mat, period, Dbasis, img, pinned, refine,
                   common_image, twin_pred)

SEC2 = [('C4', cycle(4)), ('C5', cycle(5)), ('C6', cycle(6)), ('C8', cycle(8)),
        ('K3,3', kbip(3, 3)), ('cube', cube()), ('K5,5-M', kbip(5, 5, True)),
        ('T4x4', torus((4, 4))), ('star3', star(3)), ('K2', adj(2, [(0, 1)])), ('P3', path(3))]
EXTRA = [('K3', complete(3)), ('K4', complete(4)), ('K5', complete(5)), ('star2', star(2)),
         ('star4', star(4)), ('P4', path(4)), ('P5', path(5)),
         ('K2+iso', adj(3, [(0, 1)])), ('K1,2+iso', adj(4, [(0, 1), (0, 2)]))]


def kdata(A, q, tmax):
    n = len(A)
    U = chebyshev(A, q, tmax + 2)
    N = [pinned(U, (0, 1), i, q, n) for i in range(n)]
    K = refine(N, q, n)
    D = [Dbasis(i, n) for i in range(n)]
    return n, U, N, K, D


def k_twin():
    print('# K-twin: K_i = D_i (one round, T = {0,1}) against the twin predicate')
    total, bad = 0, 0
    for name, A in SEC2 + EXTRA:
        for q in (3, 5, 7):
            n, U, N, K, D = kdata(A, q, 2)
            dims, preds, oks = [], [], []
            for i in range(n):
                assert contained(D[i], K[i], q, 2 * n)            # D_i <= K_i
                eq = same(K[i], D[i], q, 2 * n)
                p = twin_pred(A, i)
                dims.append(rank(K[i], q))
                preds.append(p)
                oks.append(eq == p)
            total += n
            bad += oks.count(False)
            print('%-9s q=%d dimK=%s predicate=%s agree=%s'
                  % (name, q, dims, ''.join('T' if p else 'F' for p in preds), all(oks)))
    print('K-twin: %d site checks, %d disagreements' % (total, bad))
    print()


def q_class():
    print('# Q-class data: over one period, number of t with ell^{01}_t, ell^K_t, ell_t nonzero;')
    print('# whether dim ell^K_t = dim ell_t at every t; rounds of the refinement to its fixed point')
    for name, A in SEC2:
        for q in (3, 5, 7):
            P = period(A, q)
            n, U, N, K, D = kdata(A, q, P)
            Kf, r = K, 1
            while True:
                nxt = refine(Kf, q, n)
                if all(same(a, b, q, 2 * n) for a, b in zip(nxt, Kf)):
                    break
                Kf, r = nxt, r + 1
            e01, eK, e0, eKf, eq = [], [], [], [], True
            for t in range(P):
                d01 = rank(common_image(N, U, t, q, n), q)
                dK = rank(common_image(K, U, t, q, n), q)
                d0 = rank(common_image(D, U, t, q, n), q)
                dKf = rank(common_image(Kf, U, t, q, n), q)
                if d01:
                    e01.append(t)
                if dK:
                    eK.append(t)
                if d0:
                    e0.append(t)
                if dKf:
                    eKf.append(t)
                eq = eq and dK == d0
            print('%-7s q=%d P=%d dimK=%s fixed point after %d round(s) dimK*=%s | '
                  '#ell01!=0=%d #ellK!=0=%d #ell!=0=%d ellK=ell:%s ellK*=ellK:%s'
                  % (name, q, P, sorted(set(rank(k, q) for k in K)), r,
                     sorted(set(rank(k, q) for k in Kf)), len(e01), len(eK), len(e0), eq,
                     eKf == eK))
    print()


def k_prior():
    print('# K-prior (common images): C4, q=3, t=2')
    A, q, t = cycle(4), 3, 2
    n, U, N, K, D = kdata(A, q, t)
    print('  dim ell^{01}_2 = %d, dim ell^K_2 = %d, dim ell_2 = %d'
          % (rank(common_image(N, U, t, q, n), q), rank(common_image(K, U, t, q, n), q),
             rank(common_image(D, U, t, q, n), q)))
    print()


def z9(name, A, m=9):
    n = len(A)
    U = chebyshev(A, m, 2)
    cs = np.array(list(itertools.product(range(m), repeat=n)), dtype=np.int64)
    wt = m ** np.arange(n, dtype=np.int64)

    def code(X):
        return (np.asarray(X, dtype=np.int64) % m) @ wt

    def members(t, i):
        return np.unique(code([b * U[t + 1][:, i] - a * U[t][:, i]
                               for a in range(m) for b in range(m)]))

    Ns = []
    for i in range(n):
        im0, im1 = members(0, i), members(1, i)
        rows = []
        for c in cs[np.isin(code(cs), im0)]:                 # C_0 d = c in Im_i^(0)
            ok = np.isin(code((A @ c)[None, :] - cs), im1)    # C_1 d = A c - p in Im_i^(1)
            for p in cs[ok]:
                rows.append(np.concatenate([p, c]))
        Ns.append(np.array(rows, dtype=np.int64) % m)
    w2 = m ** np.arange(2 * n, dtype=np.int64)
    res = []
    for i in range(n):
        off = [k for k in range(n) if k != i] + [n + k for k in range(n) if k != i]
        keep = np.ones(len(Ns[i]), dtype=bool)
        for j in range(n):
            if j == i:
                continue
            pj = np.unique((Ns[j][:, off] % m) @ w2[:len(off)])
            keep &= np.isin((Ns[i][:, off] % m) @ w2[:len(off)], pj)
        Ki = Ns[i][keep]
        isD = bool(np.all(Ki[:, off] % m == 0))
        res.append((len(Ns[i]), len(Ki), isD, isD == twin_pred(A, i)))
    print('%-9s Z/9: |N01|=%s |K|=%s K=D_i per site=%s agrees with predicate: %s'
          % (name, sorted({r[0] for r in res}), [r[1] for r in res],
             ''.join('T' if r[2] else 'F' for r in res), all(r[3] for r in res)))
    return all(r[3] for r in res)


def ns_coverage():
    print('# NS coverage: over one period, t with ell^K_t != 0, and t with C_t (bigcap_i N_i^{01}) != 0')
    print('# (where NS constructs a full-HM model with Q_t not diagonal on S)')
    for name, A in SEC2 + EXTRA:
        for q in (3, 5, 7):
            P = period(A, q)
            n, U, N, K, D = kdata(A, q, P)
            capN = inter(N, q, 2 * n)
            eK, eN = [], []
            for t in range(P):
                if rank(common_image(K, U, t, q, n), q):
                    eK.append(t)
                if len(capN) and ((capN @ slice_mat(U, t, q).T) % q).any():
                    eN.append(t)
            if eK:
                print('%-9s q=%d P=%d ellK!=0 at %s; C_t capN != 0 at %s; equal: %s'
                      % (name, q, P, eK, eN, eK == eN))
    print()


def main():
    print('# BORN-HM: scans of the one-round refined module K (exact).')
    print()
    k_twin()
    k_prior()
    print('# Z/9 enumeration (sets): K_i = D_i against the twin predicate')
    allok = True
    for name, A in [('K2', adj(2, [(0, 1)])), ('P3', path(3)), ('C4', cycle(4)), ('star3', star(3)),
                    ('P4', path(4)), ('K4', complete(4)), ('C5', cycle(5)), ('K2+iso', adj(3, [(0, 1)]))]:
        allok = z9(name, A) and allok
    print('Z/9: all agree: %s' % allok)
    print()
    q_class()
    ns_coverage()


if __name__ == '__main__':
    main()
