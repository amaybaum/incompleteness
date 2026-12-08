"""BORN-GRAPH first cheap check and scan-level controls (exact, over Z/q).

Graph update (p, c) -> (c, A c - p).  The time-t slice of the configuration
supported at v with rest values (a, b) is b u_{t+1} e_v - a u_t e_v, with
u_0 = 0, u_1 = I, u_{n+2} = A u_{n+1} - u_n.  Im_v^(t) = span{u_{t+1} e_v, u_t e_v},
ell_t = intersection over v.  The period P of the update is the least P > 0
with u_P = 0 and u_{P+1} = I; ell_t is P-periodic, so t runs over [0, P).
Written independently of earlier records' scripts.  Deterministic; no arguments.
"""
import itertools
import numpy as np

PERIOD_CAP = 100000


def rref(M, q):
    """Row-reduced echelon form of M over Z/q (q prime); returns (R, pivots)."""
    M = M.copy() % q
    rows, cols = M.shape
    piv = []
    r = 0
    for c in range(cols):
        if r == rows:
            break
        nz = np.nonzero(M[r:, c])[0]
        if len(nz) == 0:
            continue
        k = r + nz[0]
        if k != r:
            M[[r, k]] = M[[k, r]]
        M[r] = (M[r] * pow(int(M[r, c]), q - 2, q)) % q
        for i in range(rows):
            if i != r and M[i, c]:
                M[i] = (M[i] - M[i, c] * M[r]) % q
        piv.append(c)
        r += 1
    return M[:r], piv


def nullspace(M, q):
    """Basis (rows) of {x : M x = 0} over Z/q."""
    R, piv = rref(M, q)
    n = M.shape[1]
    free = [c for c in range(n) if c not in piv]
    basis = []
    for f in free:
        x = np.zeros(n, dtype=np.int64)
        x[f] = 1
        for i, p in enumerate(piv):
            x[p] = (-R[i, f]) % q
        basis.append(x)
    return np.array(basis, dtype=np.int64).reshape(len(basis), n)


def intersect(W, G, q):
    """Row-space intersection of W and G over Z/q, as an rref basis."""
    if W.shape[0] == 0 or G.shape[0] == 0:
        return np.zeros((0, W.shape[1]), dtype=np.int64)
    N = nullspace(np.vstack([W, G]).T, q)
    if N.shape[0] == 0:
        return np.zeros((0, W.shape[1]), dtype=np.int64)
    V = (N[:, :W.shape[0]] @ W) % q
    return rref(V, q)[0]


def span_rows(vs, q):
    return rref(np.array(vs, dtype=np.int64), q)[0]


def common(Unext, Ucur, sites, q):
    """Intersection over v in sites of span{Unext e_v, Ucur e_v}."""
    W = None
    for v in sites:
        G = span_rows([Unext[:, v], Ucur[:, v]], q)
        W = G if W is None else intersect(W, G, q)
        if W.shape[0] == 0:
            break
    return W


def period_and_slices(A, q):
    """Yield (t, u_t, u_{t+1}) for t in [0, P); return P via the last item, or None."""
    n = A.shape[0]
    I = np.eye(n, dtype=np.int64)
    u, un = np.zeros((n, n), dtype=np.int64), I.copy()
    out = []
    t = 0
    while True:
        out.append((t, u, un))
        u, un = un, (A @ un - u) % q
        t += 1
        if not u.any() and np.array_equal(un, I):
            return t, out
        if t > PERIOD_CAP:
            return None, None


# ---------------------------------------------------------------- graphs
def adj_from_edges(n, edges):
    A = np.zeros((n, n), dtype=np.int64)
    for a, b in edges:
        A[a, b] = A[b, a] = 1
    return A


def cycle(L):
    return adj_from_edges(L, [(i, (i + 1) % L) for i in range(L)])


def torus(sides):
    pts = list(itertools.product(*[range(s) for s in sides]))
    idx = {p: i for i, p in enumerate(pts)}
    edges = set()
    for p in pts:
        for k, s in enumerate(sides):
            r = list(p)
            r[k] = (r[k] + 1) % s
            a, b = idx[p], idx[tuple(r)]
            if a != b:
                edges.add((min(a, b), max(a, b)))
    return adj_from_edges(len(pts), sorted(edges))


def cube():
    return adj_from_edges(8, [(a, a ^ (1 << k)) for a in range(8) for k in range(3) if a < a ^ (1 << k)])


def kmn(m, n):
    return adj_from_edges(m + n, [(i, m + j) for i in range(m) for j in range(n)])


def petersen():
    e = [(i, (i + 1) % 5) for i in range(5)] + [(i, i + 5) for i in range(5)]
    e += [(5 + i, 5 + (i + 2) % 5) for i in range(5)]
    return adj_from_edges(10, e)


def chorded7():
    return adj_from_edges(7, [(i, (i + 1) % 7) for i in range(7)] + [(0, 3)])


def two_colouring(A):
    n = A.shape[0]
    col = [-1] * n
    for s in range(n):
        if col[s] >= 0:
            continue
        col[s] = 0
        stack = [s]
        while stack:
            a = stack.pop()
            for b in np.nonzero(A[a])[0]:
                if col[b] < 0:
                    col[b] = 1 - col[a]
                    stack.append(b)
                elif col[b] == col[a]:
                    return None
    return col


def diameter(A):
    n = A.shape[0]
    best = 0
    for s in range(n):
        d = {s: 0}
        fr = [s]
        while fr:
            nx = []
            for a in fr:
                for b in np.nonzero(A[a])[0]:
                    if b not in d:
                        d[b] = d[a] + 1
                        nx.append(b)
            fr = nx
        best = max(best, max(d.values()))
    return best


def scan(name, A, q):
    P, sl = period_and_slices(A, q)
    n = A.shape[0]
    col = two_colouring(A)
    classes = None if col is None else (col.count(0), col.count(1))
    if P is None:
        return f"{name:12s} q={q} n={n:3d} bip={classes} period>{PERIOD_CAP}: dropped"
    nz = []
    for t, u, un in sl:
        W = common(un, u, range(n), q)
        if W.shape[0]:
            nz.append((t, W.shape[0]))
    first = nz[0][0] if nz else None
    dims = sorted({d for _, d in nz})
    return (f"{name:12s} q={q} n={n:3d} bip={classes} diam={diameter(A)} P={P} "
            f"#t(ell!=0)={len(nz)} first={first} dims={dims}")


def main():
    graphs = [("torus4x4", torus((4, 4))), ("torus4x6", torus((4, 6))), ("torus6x6", torus((6, 6))),
              ("torus4x4x4", torus((4, 4, 4))), ("torus3x3", torus((3, 3))), ("torus3x4", torus((3, 4))),
              ("torus5x5", torus((5, 5))), ("cube", cube()), ("K3,3", kmn(3, 3)),
              ("Petersen", petersen()), ("C7+chord03", chorded7())]
    print("# first cheap check: dim ell_t over one period")
    for name, A in graphs:
        for q in (3, 5, 7):
            print(scan(name, A, q))

    print("# K-odd: ell_h != 0 on odd cycles L = 2h+1 (all-ones vector in ell_h)")
    ok_odd = True
    for L in (3, 5, 7, 9, 11):
        for q in (3, 5, 7):
            h = (L - 1) // 2
            P, sl = period_and_slices(cycle(L), q)
            t, u, un = sl[h % P]
            W = common(un, u, range(L), q)
            ones = np.ones((1, L), dtype=np.int64)
            has_ones = W.shape[0] > 0 and intersect(W, ones, q).shape[0] == 1
            ok_odd &= has_ones
            print(f"C{L} q={q} h={h} dim ell_h={W.shape[0]} ones_in_ell_h={has_ones}")
    print(f"K-odd {'GREEN' if ok_odd else 'RED'}")

    print("# K-ring (scan level): ell_t = 0 for all t iff L even, cycles L=3..10")
    ok_ring = True
    for L in range(3, 11):
        for q in (3, 5, 7):
            P, sl = period_and_slices(cycle(L), q)
            allzero = all(common(un, u, range(L), q).shape[0] == 0 for _, u, un in sl)
            ok_ring &= (allzero == (L % 2 == 0))
            print(f"C{L} q={q} P={P} ell_t=0_all_t={allzero}")
    print(f"K-ring(scan) {'GREEN' if ok_ring else 'RED'}")

    print("# K-pair: sites 0 and 2 of an even cycle share a nonzero image at some t")
    ok_pair = True
    for L in (4, 6, 8, 10):
        for q in (3, 5, 7):
            P, sl = period_and_slices(cycle(L), q)
            ts = [t for t, u, un in sl if common(un, u, [0, 2], q).shape[0] > 0]
            adj = [t for t, u, un in sl if common(un, u, [0, 1], q).shape[0] > 0]
            ok_pair &= len(ts) > 0 and len(adj) == 0
            print(f"C{L} q={q} P={P} #t(0,2 share)={len(ts)} first={ts[0] if ts else None} "
                  f"#t(0,1 share)={len(adj)}")
    print(f"K-pair {'GREEN' if ok_pair else 'RED'}")

    print("# K-star: ell_1 != 0 on K_{1,m}, m <= 5, with e_centre in ell_1")
    ok_star = True
    for m in range(1, 6):
        for q in (3, 5, 7):
            A = kmn(1, m)
            P, sl = period_and_slices(A, q)
            t, u, un = sl[1 % P]
            W = common(un, u, range(m + 1), q)
            ec = np.zeros((1, m + 1), dtype=np.int64)
            ec[0, 0] = 1
            has = W.shape[0] > 0 and intersect(W, ec, q).shape[0] == 1
            ok_star &= has
            print(f"K1,{m} q={q} dim ell_1={W.shape[0]} e_centre_in_ell_1={has}")
    print(f"K-star {'GREEN' if ok_star else 'RED'}")

    print("# Pressure test (A.31): every bipartite graph on 2..5 sites, q = 3, 5:")
    print("# ell_t = 0 for all t  vs  no site adjacent to all others (exact characterization)")
    agree = disagree = 0
    for n in range(2, 6):
        pairs = list(itertools.combinations(range(n), 2))
        for mask in range(1 << len(pairs)):
            edges = [pairs[k] for k in range(len(pairs)) if mask >> k & 1]
            A = adj_from_edges(n, edges)
            if two_colouring(A) is None:
                continue
            universal = any(all(A[y, v] for v in range(n) if v != y) for y in range(n))
            isolated = any(not A[v].any() for v in range(n))
            for q in (3, 5):
                P, sl = period_and_slices(A, q)
                trivial = all(common(un, u, range(n), q).shape[0] == 0 for _, u, un in sl)
                if trivial == (not universal):
                    agree += 1
                else:
                    disagree += 1
                    print(f"  mismatch n={n} edges={edges} q={q} isolated={isolated}")
    print(f"bipartite graphs x q checked: agree={agree} disagree={disagree}")

    print("# Window condition (every k, l has a site off N[l] and k) and the enlarged")
    print("# common image ell'_t = cap_i span{u_{t+1}e_i, u_t e_i, u_t e_k : k ~ i} (data, not")
    print("# preregistered): the route of T3 (d) from readouts at times 0 and 1 needs ell'_t = 0")
    for name, A in [("C4", cycle(4)), ("C6", cycle(6)), ("cube", cube()), ("K3,3", kmn(3, 3)),
                    ("torus4x4", torus((4, 4))), ("torus4x6", torus((4, 6))),
                    ("torus6x6", torus((6, 6))), ("torus4x4x4", torus((4, 4, 4)))]:
        n = A.shape[0]
        cond = all(any(i != k and i != l and not A[l, i] for i in range(n))
                   for k in range(n) for l in range(n))
        for q in (3, 5, 7):
            P, sl = period_and_slices(A, q)
            nz = []
            for t, u, un in sl:
                W = None
                for i in range(n):
                    vs = [un[:, i], u[:, i]] + [u[:, k] for k in np.nonzero(A[i])[0]]
                    G = span_rows(vs, q)
                    W = G if W is None else intersect(W, G, q)
                    if W.shape[0] == 0:
                        break
                if W.shape[0]:
                    nz.append(t)
            print(f"{name:11s} q={q} window_cond={cond} P={P} #t(ell'!=0)={len(nz)} t={nz[:8]}")


if __name__ == "__main__":
    main()
