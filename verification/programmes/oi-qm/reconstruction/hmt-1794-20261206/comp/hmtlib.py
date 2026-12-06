"""Exact GF(q) linear algebra, the selected rule on the ring, and translation-invariant
submodules for unit HMT (#1794).

Configuration vector: length 2L, index 2i is the previous value p_i and 2i+1 the current
value c_i of site i in Z/L. One step of the selected rule (posit (xiii), F the
nearest-neighbour sum): (p, c) -> (c, c_{i-1} + c_{i+1} - p_i) mod q.
"""
import itertools


# ---------- GF(q) linear algebra (q prime) ----------

def rref(rows, q, order=None):
    """Reduced row echelon form of the span of rows; returns (basis rows, pivot columns).
    `order` lists columns in the order in which pivots are sought."""
    rows = [[x % q for x in r] for r in rows]
    if not rows:
        return [], []
    n = len(rows[0])
    cols = list(range(n)) if order is None else order
    piv = []
    r = 0
    for c in cols:
        p = None
        for i in range(r, len(rows)):
            if rows[i][c]:
                p = i
                break
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        inv = pow(rows[r][c], q - 2, q)
        rows[r] = [x * inv % q for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c]:
                f = rows[i][c]
                rows[i] = [(a - f * b) % q for a, b in zip(rows[i], rows[r])]
        piv.append(c)
        r += 1
        if r == len(rows):
            break
    return rows[:r], piv


def rank(rows, q):
    return len(rref(rows, q)[0])


def canon(rows, q):
    return tuple(tuple(r) for r in rref(rows, q)[0])


def nullspace(rows, n, q):
    """Basis of {x in F_q^n : r.x = 0 for every row r}."""
    B, piv = rref(rows, q)
    free = [c for c in range(n) if c not in piv]
    out = []
    for f in free:
        v = [0] * n
        v[f] = 1
        for r, pc in zip(B, piv):
            v[pc] = (-r[f]) % q
        out.append(v)
    return out


def intersect(U, V, n, q):
    """Basis of span(U) ∩ span(V)."""
    if not U or not V:
        return []
    return nullspace(nullspace(U, n, q) + nullspace(V, n, q), n, q)


# ---------- the selected rule ----------

def step(v, L, q):
    p, c = v[0::2], v[1::2]
    out = [0] * (2 * L)
    for i in range(L):
        out[2 * i] = c[i] % q
        out[2 * i + 1] = (c[(i - 1) % L] + c[(i + 1) % L] - p[i]) % q
    return out


def evolve(v, s, L, q):
    for _ in range(s):
        v = step(v, L, q)
    return v


def shift(v, a, L):
    """Translation: (tau_a v)(i) = v(i + a)."""
    out = [0] * (2 * L)
    for i in range(L):
        j = (i + a) % L
        out[2 * i], out[2 * i + 1] = v[2 * j], v[2 * j + 1]
    return out


def unit(L, i, slot):
    v = [0] * (2 * L)
    v[2 * i + slot] = 1
    return v


def coords(S, slots=(0, 1)):
    return [2 * i + s for i in sorted(S) for s in slots]


def proj(v, cols):
    return [v[c] for c in cols]


def projrank(B, cols, q):
    return rank([proj(v, cols) for v in B], q) if B else 0


def tspan(gens, L, q):
    """Translation span of a list of configurations (an invariant subgroup)."""
    return rref([shift(g, a, L) for g in gens for a in range(L)], q)[0]


# ---------- factorization of y^L - 1 and invariant submodules ----------

def pmod(a, b, q):
    a = [x % q for x in a]
    while len(a) >= len(b) and any(a):
        if a[-1] == 0:
            a.pop()
            continue
        f = a[-1] * pow(b[-1], q - 2, q) % q
        d = len(a) - len(b)
        for i, bi in enumerate(b):
            a[d + i] = (a[d + i] - f * bi) % q
        a.pop()
    while a and a[-1] == 0:
        a.pop()
    return a


def pdiv(a, b, q):
    a = [x % q for x in a]
    out = [0] * max(1, len(a) - len(b) + 1)
    inv = pow(b[-1], q - 2, q)
    while len(a) >= len(b):
        f = a[-1] * inv % q
        d = len(a) - len(b)
        out[d] = f
        for i, bi in enumerate(b):
            a[d + i] = (a[d + i] - f * bi) % q
        a.pop()
    while len(a) and a[-1] == 0:
        a.pop()
    return out, a


def pmul(a, b, q):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] = (out[i + j] + x * y) % q
    return out


def factor_ylm1(L, q):
    """Monic irreducible factors f with multiplicity e of y^L - 1 over F_q (coefficient lists,
    lowest degree first)."""
    g = [(-1) % q] + [0] * (L - 1) + [1]
    facs = []
    d = 1
    while len(g) > 1:
        found = False
        for tail in itertools.product(range(q), repeat=d):
            f = list(tail) + [1]
            if d > 1 and any(not pmod(f, h, q) for h, _ in facs if len(h) - 1 < d and len(h) > 1):
                continue
            e = 0
            while True:
                qq, r = pdiv(g, f, q)
                if r:
                    break
                g, e = qq, e + 1
            if e:
                facs.append((f, e))
                found = True
        d += 1
        if d > L:
            break
    return facs


def poly_to_vec(a, L, q):
    """Reduce a polynomial mod y^L - 1 to its coefficient vector of length L."""
    v = [0] * L
    for i, x in enumerate(a):
        v[i % L] = (v[i % L] + x) % q
    return v


def component_elements(L, q, f, e):
    """Elements (as configurations) of the component g * A^2, g = (y^L - 1)/f^e."""
    fe = [1]
    for _ in range(e):
        fe = pmul(fe, f, q)
    full = [(-1) % q] + [0] * (L - 1) + [1]
    g, r = pdiv(full, fe, q)
    assert not r
    d = len(fe) - 1
    els = []
    for h1 in itertools.product(range(q), repeat=d):
        a = poly_to_vec(pmul(g, list(h1), q), L, q)
        for h2 in itertools.product(range(q), repeat=d):
            b = poly_to_vec(pmul(g, list(h2), q), L, q)
            v = [0] * (2 * L)
            for i in range(L):
                v[2 * i], v[2 * i + 1] = a[i], b[i]
            els.append(v)
    return els, d


def component_submodules(L, q, f, e):
    """All A-submodules of one CRT component of A^2 (each generated by at most two elements,
    the component ring being a local principal ideal ring)."""
    els, d = component_elements(L, q, f, e)
    cyc = {}
    for v in els:
        c = canon(tspan([v], L, q), q)
        cyc[c] = True
    cyc = list(cyc)
    subs = set(cyc)
    for a, b in itertools.combinations(cyc, 2):
        subs.add(canon(list(a) + list(b), q))
    return [list(map(list, s)) for s in sorted(subs, key=lambda s: (len(s), s))], d


def invariant_submodules_factors(L, q):
    return [(f, e, component_submodules(L, q, f, e)[0]) for f, e in factor_ylm1(L, q)]


def iter_invariant_submodules(L, q):
    facs = invariant_submodules_factors(L, q)
    for combo in itertools.product(*[s for _, _, s in facs]):
        B = [v for part in combo for v in part]
        yield combo, B


# ---------- information quantities for HMT coset laws (units of log q) ----------

def K_T_parts(K0, T, L, q):
    """K' = (K0 + X_T) ∩ X_{Λ∖T} and K_T = K' ⊕ X_T."""
    XT = [unit(L, i, s) for i in sorted(T) for s in (0, 1)]
    order = coords(T) + [c for c in range(2 * L) if c not in coords(T)]
    B, piv = rref(K0 + XT, q, order)
    Tc = set(coords(T))
    Kp = [r for r, pc in zip(B, piv) if pc not in Tc]
    return Kp, Kp + XT


def red_quantities(K0, T, R, s, L, q):
    Kp, KT = K_T_parts(K0, T, L, q)
    W = [evolve(v, s, L, q) for v in KT]
    Wp = [evolve(v, s, L, q) for v in Kp]
    cR = coords(R)
    cRc = [c for c in range(2 * L) if c not in cR]
    IR = projrank(W, cR, q) - projrank(Wp, cR, q)
    IRc = projrank(W, cRc, q) - projrank(Wp, cRc, q)
    red = IR + IRc - 2 * len(T)
    return IR, IRc, red


def ball(R, s, L):
    return {(i + k) % L for i in R for k in range(-s, s + 1)}


def d_cone(K0, T, R, s, L, q):
    C = sorted(ball(R, s, L) - set(T))
    return 2 * len(C) - projrank(K0, coords(C), q)


def d_region(K, R, s, L, q):
    W = [evolve(v, s, L, q) for v in K]
    return 2 * len(R) - projrank(W, coords(R), q)


def delta_loc(K0, m, L, q):
    best = 0
    for J in itertools.combinations(range(2 * L), m):
        if J[0] > 1:
            break  # translation invariance: some coordinate may be placed at site 0
        best = max(best, m - projrank(K0, list(J), q))
    return best


def cur_prepared(K, R, t, L, q):
    W = [evolve(v, t, L, q) for v in K]
    return projrank(W, coords(R, (1,)), q) == 0


def pair_prepared(K, R, t, L, q):
    W = [evolve(v, t, L, q) for v in K]
    return projrank(W, coords(R), q) == 0


def linear_copy(K0, T, R, s, L, q):
    """True when some nonzero linear functional f of T's initial pairs is, on K_T, a function
    of R's state at s and also of the rest's state at s (Q-CON's recording criterion, twice)."""
    _, KT = K_T_parts(K0, T, L, q)
    W = [evolve(v, s, L, q) for v in KT]
    cR = coords(R)
    cRc = [c for c in range(2 * L) if c not in cR]
    cT = coords(T)

    def tproj_of_kernel(cols):
        rows = [proj(w, cols) + proj(k, cT) for w, k in zip(W, KT)]
        B, piv = rref(rows, q)
        return [r[len(cols):] for r, pc in zip(B, piv) if pc >= len(cols)]

    U = tproj_of_kernel(cR) + tproj_of_kernel(cRc)
    return rank(U, q) < 2 * len(T)
