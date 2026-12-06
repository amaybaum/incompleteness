"""COPY-1 computations: controls, C2, C3, C4.  Deterministic; exact over Z/q.

Run from this directory:  python3 copy1_run.py > copy1_out.txt
"""
import itertools
import sys
from fractions import Fraction

import numpy as np

import gfq
import hiso

RESULTS = {}


def say(*a):
    print(*a, flush=True)


def gate(name, ok, detail=""):
    RESULTS[name] = bool(ok)
    say("CONTROL %-12s %s %s" % (name, "green" if ok else "RED", detail))


# ---------------------------------------------------------------- K-SYMP
def k_symp():
    ok = True
    rows = []
    for q in (3, 5):
        for L in range(4, 9):
            T = gfq.step_matrix(gfq.ring_adj(L), q)
            O = gfq.omega(L)
            s = np.array_equal(gfq.matmul(gfq.matmul(T.T, O, q), T, q), gfq.red(O, q))
            ok &= s
            rows.append("ring q=%d L=%d symplectic=%s order=%s" % (q, L, s, gfq.order(T, q, 10000)))
    A, _ = gfq.torus_adj(5, 2)
    T = gfq.step_matrix(A, 3)
    O = gfq.omega(25)
    s = np.array_equal(gfq.matmul(gfq.matmul(T.T, O, 3), T, 3), gfq.red(O, 3))
    ok &= s
    rows.append("torus q=3 d=2 L=5 symplectic=%s order=%s" % (s, gfq.order(T, 3, 1000)))
    for r in rows:
        say("  " + r)
    gate("K-SYMP", ok)


# ---------------------------------------------------------------- K-DEC and C1 check
def coset_states(J, n, q):
    """All x with J x = 0 (the coset through 0; determination is translation invariant)."""
    N = gfq.nullspace(J, q) if np.asarray(J).size else np.eye(2 * n, dtype=np.int64)
    k = N.shape[0]
    C = np.array(list(itertools.product(range(q), repeat=k)), dtype=np.int64)
    return (C @ N) % q


def brute_determined(f, Tt, P, X, n, q):
    """Direct decoder search: f determined by P iff equal P-configurations give equal f."""
    Y = gfq.matmul(X, Tt.T, q)
    cols = [s + sl * n for s in sorted(P) for sl in (0, 1)]
    keys = {}
    fv = gfq.matmul(X, f, q)
    for row, val in zip(Y[:, cols] if cols else np.zeros((len(X), 0), dtype=np.int64), fv):
        kk = tuple(row)
        if keys.setdefault(kk, val) != val:
            return False
    return True


def k_dec_and_c1():
    q, L = 3, 4
    n = L
    T = gfq.step_matrix(gfq.ring_adj(L), q)
    N = gfq.order(T, q, 1000)
    pows = [gfq.matpow(T, t, q) for t in range(N)]
    LN = gfq.lines(q)
    funcs = [gfq.site_vec(n, 0, *ab) for ab in LN]
    agree = mism = 0
    c1_viol = 0
    c1_pairs = 0
    parts = [P for r in range(0, L + 1) for P in itertools.combinations(range(L), r)]
    for asg in itertools.product(range(q + 1), repeat=L - 1):
        J = np.array([gfq.site_vec(n, i + 1, *LN[a]) for i, a in enumerate(asg)])
        X = coset_states(J, n, q)
        for t in range(N):
            det = {}
            for P in parts:
                for li, f in enumerate(funcs):
                    a = gfq.determined(f, pows[t], P, J, n, q)
                    b = brute_determined(f, pows[t], P, X, n, q)
                    agree += a == b
                    mism += a != b
                    det[(P, li)] = a
            for P1 in parts:
                for P2 in parts:
                    if set(P1) & set(P2):
                        continue
                    for l1 in range(len(funcs)):
                        for l2 in range(len(funcs)):
                            if l1 == l2:
                                continue
                            if det[(P1, l1)] and det[(P2, l2)]:
                                c1_viol += 1
                            c1_pairs += 1
    say("  K-DEC: ring q=3 L=4, all %d H-ISO-loc laws, all %d times, all %d parts, %d lines:"
        % ((q + 1) ** (L - 1), N, len(parts), len(funcs)))
    say("  span criterion agrees with direct decoder search in %d cases, disagrees in %d" % (agree, mism))
    gate("K-DEC", mism == 0 and agree > 0)
    say("  C1 exhaustive check (same scope): %d (disjoint parts, distinct lines) cases, "
        "%d with both determined" % (c1_pairs, c1_viol))
    RESULTS["C1-exhaustive"] = c1_viol == 0


# ---------------------------------------------------------------- K-CLASS
def k_class():
    p = {0: Fraction(1, 2), 1: Fraction(1, 2)}
    copy = {(x, x): p[x] for x in p}
    m1 = {x: sum(v for (a, b), v in copy.items() if a == x) for x in p}
    m2 = {x: sum(v for (a, b), v in copy.items() if b == x) for x in p}
    broadcast = m1 == p and m2 == p
    pp = {(a, b): p[a] * p[b] for a in p for b in p}
    clone_fails = any(copy.get(k, 0) != v for k, v in pp.items())
    say("  copy x->(x,x) on p=(1/2,1/2): joint %s, marginals %s %s" % (
        sorted(copy.items()), sorted(m1.items()), sorted(m2.items())))
    say("  p (x) p = %s; the linear copy of the mixture differs: %s" % (sorted(pp.items()), clone_fails))
    gate("K-CLASS", broadcast and clone_fails)


# ---------------------------------------------------------------- K-SPEK
def sp4_group(q):
    def site_embed(M2, which):
        M = np.eye(4, dtype=np.int64)
        idx = [0, 1] if which == 0 else [2, 3]
        for a in range(2):
            for b in range(2):
                M[idx[a], idx[b]] = M2[a][b]
        return M % q
    gens = []
    for w in (0, 1):
        gens.append(site_embed([[1, 1], [0, 1]], w))
        gens.append(site_embed([[0, q - 1], [1, 0]], w))
    cx = np.eye(4, dtype=np.int64)
    cx[0, 3] = 1          # p1 <- p1 + c2
    cx[2, 1] = 1          # p2 <- p2 + c1
    gens.append(cx)
    O = np.zeros((4, 4), dtype=np.int64)
    O[0, 1], O[1, 0], O[2, 3], O[3, 2] = 1, -1, 1, -1
    for g in gens:
        assert np.array_equal((g.T @ O @ g) % q, O % q)
    seen = {gfq.red(np.eye(4), q).tobytes(): gfq.red(np.eye(4), q)}
    frontier = list(seen.values())
    while frontier:
        nxt = []
        for M in frontier:
            for g in gens:
                P = (g @ M) % q
                k = P.tobytes()
                if k not in seen:
                    seen[k] = P
                    nxt.append(P)
        frontier = nxt
    G = np.array(list(seen.values()))
    ok = all(np.array_equal((M.T @ O @ M) % q, O % q) for M in G)
    return G, ok


def distinct_count(keys):
    s = np.sort(keys, axis=1)
    return 1 + (np.diff(s, axis=1) != 0).sum(axis=1)


def k_spek():
    q = 3
    G, ok_symp = sp4_group(q)
    say("  Sp(4, F_3) by closure from generators: %d elements, all symplectic: %s" % (len(G), ok_symp))
    # coordinates (p1, c1, p2, c2); system site 1, ancilla site 2
    lines = gfq.lines(q)
    sys_funcs = np.array([[a, b, 0, 0] for (a, b) in lines], dtype=np.int64)
    families_seen = set()
    count_two = 0
    per_line = {gfq.line_name(l): 0 for l in lines}
    for (a, b) in lines:                     # ancilla ready line a p2 + b c2 = k
        for k in range(q):
            X = []
            for x in itertools.product(range(q), repeat=4):
                if (a * x[2] + b * x[3]) % q == k:
                    X.append(x)
            X = np.array(X, dtype=np.int64).T            # 4 x 27
            Y = np.einsum('gij,jk->gik', G, X) % q       # G x 4 x 27
            key1 = Y[:, 0, :] * q + Y[:, 1, :]
            key2 = Y[:, 2, :] * q + Y[:, 3, :]
            gv = (sys_funcs @ X) % q                     # 4 x 27
            dets = []
            for key in (key1, key2):
                d0 = distinct_count(key)
                cols = []
                for li in range(len(lines)):
                    comb = key * q + gv[li][None, :]
                    cols.append(distinct_count(comb) == d0)
                dets.append(np.array(cols).T)            # G x 4
            both = dets[0] & dets[1]
            for row in both:
                fam = tuple(gfq.line_name(lines[i]) for i in np.nonzero(row)[0])
                families_seen.add(fam)
                if len(fam) >= 2:
                    count_two += 1
                for nm in fam:
                    per_line[nm] += 1
    say("  maximal broadcast sets of system lines over all maps and all 12 ready laws: %s"
        % sorted(families_seen))
    say("  maps broadcasting two or more lines: %d; per line, (map, law) pairs: %s" % (count_two, per_line))
    # translations: determination depends only on the fibres, which a translation preserves;
    # check directly on the first 50 elements with all 81 translations, ancilla on c2 = 0
    X = np.array([x for x in itertools.product(range(q), repeat=4) if x[3] % q == 0], dtype=np.int64).T
    same = True
    for M in G[:50]:
        base = None
        for bvec in itertools.product(range(q), repeat=4):
            Y = (M @ X + np.array(bvec)[:, None]) % q
            res = []
            for li in range(len(lines)):
                for part in ((0, 1), (2, 3)):
                    key = Y[part[0]] * q + Y[part[1]]
                    gvl = (sys_funcs[li] @ X) % q
                    res.append(distinct_count(key[None])[0] == distinct_count((key * q + gvl)[None])[0])
            if base is None:
                base = res
            same &= res == base
    say("  translations change no determination (50 maps x 81 translations): %s" % same)
    iso_fams = {()} | {(gfq.line_name(l),) for l in lines}
    ok = ok_symp and len(G) == 51840 and families_seen == iso_fams and count_two == 0 and same
    gate("K-SPEK", ok, "(broadcast families = isotropic families: %s)" % (families_seen == iso_fams))


# ---------------------------------------------------------------- K-NONSYMP
def k_nonsymp():
    q, n = 3, 2
    LN = gfq.lines(q)
    B = np.diag([1, 2])

    def search(Bm):
        hits = []
        for a00, a01, a11 in itertools.product(range(q), repeat=3):
            A = np.array([[a00, a01], [a01, a11]], dtype=np.int64)
            T = gfq.step_matrix(A, q, Bm)
            N = gfq.order(T, q, 5000)
            for jl in [None] + list(range(len(LN))):
                J = (np.zeros((0, 4), dtype=np.int64) if jl is None
                     else gfq.site_vec(n, 1, *LN[jl]).reshape(1, 4))
                for t in range(N):
                    Tt = gfq.matpow(T, t, q)
                    for i1, i2 in itertools.permutations(range(len(LN)), 2):
                        f = gfq.site_vec(n, 0, *LN[i1])
                        g = gfq.site_vec(n, 0, *LN[i2])
                        if gfq.bracket(f, g, n, q) == 0:
                            continue
                        if gfq.determined(f, Tt, [0], J, n, q) and gfq.determined(g, Tt, [1], J, n, q):
                            hits.append(((a00, a01, a11), jl, t, gfq.line_name(LN[i1]), gfq.line_name(LN[i2])))
        return hits
    hb = search(B)
    hi = search(np.eye(2, dtype=np.int64))
    say("  B = diag(1, 2): %d (A, J, t, f, g) cases with f by site 0 and g by site 1, "
        "{f, g} != 0, J isotropic; first: %s" % (len(hb), hb[0] if hb else None))
    say("  B = identity (the selected form): %d such cases" % len(hi))
    gate("K-NONSYMP", len(hb) > 0 and len(hi) == 0)


# ---------------------------------------------------------------- C2
def restrict_span(n, Tt, P, R, q):
    W = gfq.matmul(gfq.part_rows(n, P), Tt, q)
    cols = [s + sl * n for s in R for sl in (0, 1)]
    return W[:, cols]


def c2():
    out = {}
    for q in (3, 5):
        for L in range(4, 9):
            n = L
            T = gfq.step_matrix(gfq.ring_adj(L), q)
            N = gfq.order(T, q, 10000)
            pows = [gfq.matpow(T, t, q) for t in range(N)]
            res = []
            for R in [[0]] + [[0, k] for k in range(1, L // 2 + 1)]:
                found = None
                for t in range(N):
                    for r in range(1, L):
                        for P1 in itertools.combinations(range(L), r):
                            if 0 not in P1:
                                continue
                            P2 = [s for s in range(L) if s not in P1]
                            if (gfq.rank(restrict_span(n, pows[t], P1, R, q), q) == 2 * len(R) and
                                    gfq.rank(restrict_span(n, pows[t], P2, R, q), q) == 2 * len(R)):
                                found = (t, P1)
                                break
                        if found:
                            break
                    if found:
                        break
                res.append((tuple(R), found))
            out[(q, L)] = res
            say("  ring q=%d L=%d (rest fixed): full pairs broadcast: %s" % (
                q, L, "; ".join("R=%s at t=%s by %s and its complement" % (R, f[0], f[1]) if f
                                 else "R=%s none" % (R,) for R, f in res)))
    # torus reading of torus_copy_three: i, j free, rest fixed, t = 3
    q, L, d = 3, 5, 2
    A, sites = gfq.torus_adj(L, d)
    n = len(sites)
    T3 = gfq.matpow(gfq.step_matrix(A, q), 3, q)
    i, j = 0, 1
    J = np.array([gfq.coord(n, s, sl) for s in range(n) if s not in (i, j) for sl in (0, 1)])
    P1 = [i]
    P2 = [s for s in range(n) if s != i]
    pair = [gfq.coord(n, j, 0), gfq.coord(n, j, 1)]
    tor = all(gfq.determined(f, T3, P1, J, n, q) and gfq.determined(f, T3, P2, J, n, q) for f in pair)
    say("  torus q=3 d=2 L=5, sites %s (holder) and %s free, rest fixed, t=3: {i} and the rest "
        "each determine j's full pair: %s" % (sites[i], sites[j], tor))
    site_all = all(res[0][1] is not None for res in out.values())
    region_all = all(all(f is not None for R, f in res[1:]) for res in out.values())
    RESULTS["C2-site"] = site_all and tor
    RESULTS["C2-region"] = region_all
    return out


# ---------------------------------------------------------------- C3
def certificate(f, Tt, P, J, n, q):
    """Return explicit coefficients (a, b) with f = a.(coords of P) T^t + b.J, or None."""
    W = gfq.matmul(gfq.part_rows(n, P), Tt, q) if P else np.zeros((0, 2 * n), dtype=np.int64)
    M = np.vstack([W, J]) if np.asarray(J).size else W
    x = gfq.solve_affine(M.T, f, q)
    if x is None:
        return None
    assert np.array_equal(gfq.matmul(x, M, q), gfq.red(f, q))
    return x


def is_hiso_loc(J, n, R, q):
    """Every fixed functional's component at each site lies on one line; none on R."""
    for s in range(n):
        comp = J[:, [s, s + n]] % q
        r = gfq.rank(comp, q) if comp.size else 0
        if s in R and comp.any():
            return False
        if r > 1:
            return False
    return True


def c3_ring(q, L):
    n = L
    T = gfq.step_matrix(gfq.ring_adj(L), q)
    N = gfq.order(T, q, 10000)
    Tinv = gfq.matpow(T, N - 1, q)
    invp = [gfq.matpow(Tinv, t, q) for t in range(N)]
    pows = [gfq.matpow(T, t, q) for t in range(N)]
    C = np.array(list(itertools.product(range(q), repeat=L - 1)), dtype=np.int64)
    LN = gfq.lines(q)
    full = (1 << L) - 1
    idx = np.arange(1 << L)
    out = {}
    for ab in LN:
        f = gfq.site_vec(n, 0, *ab)
        wit = None
        for asg in itertools.product(range(q + 1), repeat=L - 1):
            Jb = np.array([gfq.site_vec(n, i + 1, *LN[a]) for i, a in enumerate(asg)])
            for t in range(N):
                Jt = gfq.matmul(Jb, invp[t], q)
                lt = gfq.matmul(f, invp[t], q)
                Dv = (C @ Jt - lt) % q
                nz = (Dv[:, :n] != 0) | (Dv[:, n:] != 0)
                masks = np.unique((nz * (1 << np.arange(n))).sum(1))
                ex = np.zeros(1 << L, dtype=bool)
                ex[masks] = True
                for b in range(L):
                    sel = (idx >> b) & 1 == 1
                    ex[idx[sel]] |= ex[idx[sel] ^ (1 << b)]
                ok = ex[full ^ masks]
                if ok.any():
                    m = int(masks[ok][0])
                    P1 = [s for s in range(n) if (m >> s) & 1]
                    P2 = [s for s in range(n) if not (m >> s) & 1]
                    wit = (asg, t, P1, P2, Jb)
                    break
            if wit:
                break
        if wit is None:
            out[gfq.line_name(ab)] = None
            continue
        asg, t, P1, P2, Jb = wit
        c1 = certificate(f, pows[t], P1, Jb, n, q)
        c2_ = certificate(f, pows[t], P2, Jb, n, q)
        loc = is_hiso_loc(Jb, n, [0], q)
        # C1 consistency on the witness: neither part determines a line not commuting with f
        cons = True
        for ab2 in LN:
            g = gfq.site_vec(n, 0, *ab2)
            if gfq.bracket(f, g, n, q) != 0:
                cons &= not gfq.determined(g, pows[t], P1, Jb, n, q)
                cons &= not gfq.determined(g, pows[t], P2, Jb, n, q)
        fixed = ", ".join("%d:%s" % (i + 1, gfq.line_name(LN[a])) for i, a in enumerate(asg))
        out[gfq.line_name(ab)] = dict(t=t, P1=P1, P2=P2, fixed=fixed,
                                       cert=c1 is not None and c2_ is not None, loc=loc, cons=cons)
    return out


def c3_torus():
    q, L, d = 3, 5, 2
    A, sites = gfq.torus_adj(L, d)
    n = len(sites)
    T = gfq.step_matrix(A, q)
    N = gfq.order(T, q, 1000)
    Tinv = gfq.matpow(T, N - 1, q)
    LN = gfq.lines(q)
    R = [0]
    out = {}
    for ab in LN:
        f = gfq.site_vec(n, 0, *ab)
        wit = None
        for t in range(N):
            Ti = gfq.matpow(Tinv, t, q)
            for i in range(n):
                P1 = [i]
                P2 = [s for s in range(n) if s != i]
                r = hiso.loc_pair(f, Ti, P1, P2, n, R, q, cap=4)
                if r[0] == 'yes':
                    wit = (t, P1, P2, r[1], r[2])
                    break
            if wit:
                break
        if wit is None:
            out[gfq.line_name(ab)] = None
            continue
        t, P1, P2, u, v = wit
        lines_ = hiso.lines_from_pair(u, v, q)
        off = [s for s in range(n) if s not in R]
        Jrows = [gfq.site_vec(n, s, *ln) for s, ln in zip(off, lines_) if ln is not None]
        J = np.array(Jrows, dtype=np.int64).reshape(len(Jrows), 2 * n)
        Tt = gfq.matpow(T, t, q)
        cert = (certificate(f, Tt, P1, J, n, q) is not None and
                certificate(f, Tt, P2, J, n, q) is not None)
        loc = is_hiso_loc(J, n, R, q)
        cons = True
        for ab2 in LN:
            g = gfq.site_vec(n, 0, *ab2)
            if gfq.bracket(f, g, n, q) != 0:
                cons &= not gfq.determined(g, Tt, P1, J, n, q)
                cons &= not gfq.determined(g, Tt, P2, J, n, q)
        out[gfq.line_name(ab)] = dict(t=t, P1=[sites[s] for s in P1], P2="all other sites",
                                       fixed="%d sites fixed on one line each, %d free" % (
                                           len(Jrows), len(off) - len(Jrows)),
                                       cert=cert, loc=loc, cons=cons)
    return out


def c3_glob(q, L):
    """H-ISO-glob, single lines: the arm-A full-readiness criterion, and the explicit
    two-vector isotropic law of line_isotropic_reduction, verified."""
    n = L
    T = gfq.step_matrix(gfq.ring_adj(L), q)
    N = gfq.order(T, q, 10000)
    pows = [gfq.matpow(T, t, q) for t in range(N)]
    LN = gfq.lines(q)
    Joff = np.array([gfq.coord(n, s, sl) for s in range(1, n) for sl in (0, 1)])
    out = {}
    for ab in LN:
        f = gfq.site_vec(n, 0, *ab)
        res = None
        for t in range(N):
            for r in range(1, L):
                for P1 in itertools.combinations(range(L), r):
                    if 0 not in P1:
                        continue
                    P2 = [s for s in range(L) if s not in P1]
                    x1 = certificate(f, pows[t], list(P1), Joff, n, q)
                    x2 = certificate(f, pows[t], P2, Joff, n, q)
                    if x1 is None or x2 is None:
                        continue
                    j1 = gfq.matmul(x1[2 * len(P1):], Joff, q)
                    j2 = gfq.matmul(x2[2 * len(P2):], Joff, q)
                    J = np.array([j1, j2])
                    iso = all(gfq.bracket(a, b, n, q) == 0 for a in J for b in J)
                    ok = (gfq.determined(f, pows[t], P1, J, n, q) and
                          gfq.determined(f, pows[t], P2, J, n, q) and iso)
                    res = (t, P1, ok)
                    break
                if res:
                    break
            if res:
                break
        out[gfq.line_name(ab)] = res
    return out


# ---------------------------------------------------------------- C4
def overlap_ratio(f, Tt, P, J, n, q):
    """Overlap ratio of part P's images of the laws {f = 0} and {f = 1} (system site 0 on that
    line, rest per J): 1 if the image cosets coincide, 0 if disjoint."""
    Kfull = np.vstack([J, f.reshape(1, -1)]) if np.asarray(J).size else f.reshape(1, -1)
    U = gfq.nullspace(Kfull, q)                    # the common direction space
    delta = gfq.solve_affine(Kfull, np.r_[np.zeros(Kfull.shape[0] - 1, dtype=np.int64), 1], q)
    M = gfq.matmul(gfq.part_rows(n, P), Tt, q) if P else np.zeros((0, 2 * n), dtype=np.int64)
    if M.shape[0] == 0:
        return 1
    img = gfq.matmul(U, M.T, q) if U.size else np.zeros((0, M.shape[0]), dtype=np.int64)
    d = gfq.matmul(M, delta, q)
    return 1 if gfq.in_span(d, img, q) else 0


def c4(q, L):
    n = L
    T = gfq.step_matrix(gfq.ring_adj(L), q)
    N = gfq.order(T, q, 10000)
    pows = [gfq.matpow(T, t, q) for t in range(N)]
    LN = gfq.lines(q)
    f = gfq.site_vec(n, 0, 0, 1)    # c
    g = gfq.site_vec(n, 0, 1, 0)    # p
    parts = [P for r in range(0, L + 1) for P in itertools.combinations(range(L), r)]
    pairs_iso = set()
    agree = True
    for asg in itertools.product(range(q + 2), repeat=L - 1):    # free or one of q+1 lines
        rows = [gfq.site_vec(n, i + 1, *LN[a - 1]) for i, a in enumerate(asg) if a > 0]
        J = np.array(rows, dtype=np.int64).reshape(len(rows), 2 * n)
        for t in range(N):
            af = {P: overlap_ratio(f, pows[t], P, J, n, q) for P in parts}
            ag = {P: overlap_ratio(g, pows[t], P, J, n, q) for P in parts}
            for P in parts[::7]:
                agree &= (af[P] == 0) == gfq.determined(f, pows[t], P, J, n, q)
            for P1 in parts:
                for P2 in parts:
                    if set(P1) & set(P2):
                        continue
                    pairs_iso.add((af[P1], ag[P2]))
    Jfull = np.array([gfq.coord(n, s, sl) for s in range(1, n) for sl in (0, 1)])
    pairs_A = set()
    for t in range(N):
        for P1 in parts:
            for P2 in parts:
                if set(P1) & set(P2):
                    continue
                pairs_A.add((overlap_ratio(f, pows[t], P1, Jfull, n, q),
                             overlap_ratio(g, pows[t], P2, Jfull, n, q)))
    return sorted(pairs_iso), sorted(pairs_A), agree


def cloner_comparator():
    """Universal symmetric 1->2 cloner (supplied quantum object): each copy is
    (2/3) psi + (1/6) I; equal-prior Helstrom error for psi in {0, 1} and in {+, -}."""
    import sympy as sp
    half = sp.Rational(1, 2)
    I2 = sp.eye(2)
    k0, k1 = sp.Matrix([1, 0]), sp.Matrix([0, 1])
    kp, km = (k0 + k1) / sp.sqrt(2), (k0 - k1) / sp.sqrt(2)
    out = []
    for a, b in ((k0, k1), (kp, km)):
        r0 = sp.Rational(2, 3) * a * a.T + sp.Rational(1, 6) * I2
        r1 = sp.Rational(2, 3) * b * b.T + sp.Rational(1, 6) * I2
        ev = (r0 - r1).eigenvals()
        tn = sum(abs(sp.nsimplify(e)) * m for e, m in ev.items())
        err = sp.simplify(half * (1 - half * tn))
        out.append(err)
    return out


def two_time():
    """C1 is a one-time statement.  Under one H-ISO-loc law, disjoint parts read at two
    different times can determine conjugate lines."""
    q, L = 3, 4
    n = L
    T = gfq.step_matrix(gfq.ring_adj(L), q)
    LN = gfq.lines(q)
    J = np.array([gfq.site_vec(n, s, 0, 1) for s in range(1, n)])   # every other c fixed
    fp = gfq.site_vec(n, 0, 1, 0)
    fc = gfq.site_vec(n, 0, 0, 1)
    a = gfq.determined(fp, gfq.matpow(T, 2, q), [0], J, n, q)
    b = gfq.determined(fc, gfq.matpow(T, 3, q), [1, 3], J, n, q)
    same_t = gfq.determined(fc, gfq.matpow(T, 2, q), [1, 3], J, n, q)
    return a, b, same_t


def main():
    say("COPY-1 computations (exact over Z/q)")
    say("== controls")
    k_symp()
    k_dec_and_c1()
    k_class()
    k_spek()
    k_nonsymp()
    controls_green = all(RESULTS[k] for k in ("K-SYMP", "K-DEC", "K-CLASS", "K-SPEK", "K-NONSYMP"))
    say("controls all green: %s" % controls_green)
    say("== C1 (exhaustive cross-check of the kernel lemma)")
    say("  no pair of distinct site lines determined by disjoint parts under H-ISO-loc: %s"
        % RESULTS["C1-exhaustive"])
    say("== C2 (arm A: the fixed rest supplies full pairs)")
    c2()
    say("== C3 (H-ISO-loc), ring, per Lagrangian line of site 0")
    c3_all = True
    for q, L in ((3, 4), (3, 6), (3, 8), (5, 4), (5, 6), (5, 8)):
        res = c3_ring(q, L)
        for nm, w in res.items():
            if w is None:
                c3_all = False
                say("  ring q=%d L=%d line %-5s not broadcast under any H-ISO-loc law" % (q, L, nm))
            else:
                ok = w['cert'] and w['loc'] and w['cons']
                c3_all &= ok
                say("  ring q=%d L=%d line %-5s broadcast at t=%d by %s and %s; fixed %s; "
                    "certificate %s, H-ISO-loc %s, no non-commuting line determined %s"
                    % (q, L, nm, w['t'], w['P1'], w['P2'], w['fixed'], w['cert'], w['loc'], w['cons']))
    say("== C3 (H-ISO-loc), torus q=3 d=2 L=5, holders searched: single sites, t < order")
    tres = c3_torus()
    for nm, w in tres.items():
        if w is None:
            c3_all = False
            say("  torus line %-5s no witness found in the searched class" % nm)
        else:
            ok = w['cert'] and w['loc'] and w['cons']
            c3_all &= ok
            say("  torus line %-5s broadcast at t=%d by %s and %s; %s; certificate %s, "
                "H-ISO-loc %s, no non-commuting line determined %s"
                % (nm, w['t'], w['P1'], w['P2'], w['fixed'], w['cert'], w['loc'], w['cons']))
    RESULTS["C3-loc-all-lines"] = c3_all
    say("== C3 (H-ISO-glob), ring, single lines via the two-vector isotropic law")
    glob_all = True
    for q, L in ((3, 4), (3, 6), (5, 4), (5, 6)):
        res = c3_glob(q, L)
        say("  ring q=%d L=%d: %s" % (q, L, "; ".join(
            "%s t=%s by %s: %s" % (nm, r[0], list(r[1]), r[2]) if r else "%s none" % nm
            for nm, r in res.items())))
        glob_all &= all(r is not None and r[2] for r in res.values())
    RESULTS["C3-glob-all-lines"] = glob_all
    a, b, same_t = two_time()
    say("== one-time scope of C1 (ring q=3 L=4, every other current value fixed)")
    say("  p_0 determined by {0} at t=2: %s; c_0 determined by {1, 3} at t=3: %s; "
        "c_0 determined by {1, 3} at t=2: %s" % (a, b, same_t))
    say("== C4 copy-disturbance region, f = c_0 on copy 1, g = p_0 on copy 2")
    for q, L in ((3, 4), (5, 4)):
        piso, pA, agree = c4(q, L)
        say("  ring q=%d L=%d: achievable (a_f, a_g) under H-ISO-loc laws (free sites allowed): %s; "
            "under the fixed rest: %s; a=0 iff determined (sampled parts): %s" % (q, L, piso, pA, agree))
        RESULTS["C4-%d" % q] = (piso == [(0, 1), (1, 0), (1, 1)] and (0, 0) in pA and agree)
    errs = cloner_comparator()
    say("  comparator (supplied quantum object): universal symmetric cloner, equal-prior Helstrom "
        "error per copy for {0,1} and {+,-}: %s" % errs)
    say("  native equal-prior errors e = a/2 under H-ISO: corners (0, 1/2), (1/2, 0), (1/2, 1/2); "
        "the cloner pair (%s, %s) has e_f + e_g = %s < 1/2: %s"
        % (errs[0], errs[1], errs[0] + errs[1], bool(errs[0] + errs[1] < Fraction(1, 2))))
    say("== verdict inputs")
    for k in sorted(RESULTS):
        say("  %s: %s" % (k, RESULTS[k]))
    if not controls_green:
        say("VERDICT withheld: a control is not green")
        return
    say("C1: %s" % ("proved (kernel); exhaustive cross-check consistent" if RESULTS["C1-exhaustive"]
                    else "exhaustive cross-check contradicts the kernel statement"))
    c2v = "arm-A-broadcasts" if RESULTS["C2-site"] and RESULTS["C2-region"] else "arm-A-obstructed"
    say("C2: %s" % c2v)
    if RESULTS["C3-loc-all-lines"]:
        c3v = ("bound-attained, conditional on H-ISO; the structure K-SPEK exhibits, labelled "
               "epistemic restriction")
    else:
        c3v = "bound-partial or open (see lines above)"
    say("C3: %s" % c3v)
    if RESULTS["C4-3"] and RESULTS["C4-5"]:
        say("C4: under H-ISO-loc the native (a_f, a_g) pairs at ring L=4, q in {3, 5} are "
            "(0, 1), (1, 0), (1, 1); no pair with both ratios below 1")


if __name__ == "__main__":
    main()
