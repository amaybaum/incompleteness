"""OI-POSTQM-1060 T2-H/2: the stage-1 search of `t2h.py` with the corrections X1-X3 of the unit plan
(section 4). Copy of the stage-1 file `t2h.py` (record `postqm-1060-20261207`, left unchanged);
the search space and method are those of stage 1.

Search space (as in stage 1): site groups Z_4 and Z_5; every additive translation-invariant rule
F_i = alpha c_(i-1) + beta c_(i+1) of ledger form (xiii) on NPREP's rings (L, D, k); herald record
the pre-setting pair of any site P other than the wings 0 and D; every arranged set W; every
herald set H; every kick pair. The herald-conditioned law is
nu_H = |H|^-1 sum_(v in H) unif(J(v) + G0); NS-obs holds iff the class counts of each wing modulo
N_A = proj_A G0 (N_B) are invariant under the remote shift p (q). The normalized NS-obs laws form a
polytope whose vertices are computed exactly (double description, integer arithmetic).

Corrections:
  X1  a herald vertex with |S| > 2 and coset support is undecided (`undecided_coset_above2`), and
      NOT REALIZED requires every undecided count to be 0; C6 is amended (plan section 4).
  X2  per-vertex order: (1) `stab_cert` holds: bounded by `stab_local_chsh` (CHSH still evaluated
      where `chsh_box` can, for C3); (2) otherwise CHSH is evaluated, and a vertex it cannot
      evaluate is `undecided_eval`; (3) a value <= 2 is bounded; a value > 2 is
      `undecided_nonherald` if not a herald law, `undecided_coset_above2` if a herald law with coset
      support, and a realization otherwise. The coset test is consulted only in step 3. C3 and C4
      report the number of vertices they checked; 0 fails.
  X3  C8 runs before the search on a fixed seeded sample of 3000 laws (plan section 4); the
      search starts only if C8 and the fixtures X1-X3 (`t2h2_fixtures.py`) are green.
Decision rule (plan section 5): REALIZED if some herald law has NS-obs, non-coset support and
|S| > 2 with every control green; NOT REALIZED if the search completes with every undecided count 0
and every control green; UNDECIDED otherwise, including the time limit (checked between types
once 840 s have passed since the start of the program, as in stage 1). A verdict over a failed
control is void.
"""
import collections
import itertools
import math
import os
import random
import sys
import time
from fractions import Fraction

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
STAGE1 = os.path.join(HERE, '..', '..', 'postqm-1060-20261207', 'comp')
sys.path.insert(0, STAGE1)
sys.path.insert(0, HERE)
import plib  # noqa: E402
from plib import check  # noqa: E402

RINGS = [(6, 3, 3), (6, 2, 2), (6, 2, 3), (6, 1, 1), (4, 2, 2), (4, 1, 1)]
T0 = time.time()


def add(x, y, q):
    return tuple((a + b) % q for a, b in zip(x, y))


def step_mat(L, q, al, be):
    n = 2 * L
    M = np.zeros((n, n), dtype=np.int64)
    for i in range(L):
        M[2 * i, 2 * i + 1] = 1
        M[2 * i + 1, 2 * ((i - 1) % L) + 1] += al
        M[2 * i + 1, 2 * ((i + 1) % L) + 1] += be
        M[2 * i + 1, 2 * i] -= 1
    return M % q


def span(gens, q, d):
    S = {tuple([0] * d)}
    fr = list(S)
    while fr:
        x = fr.pop()
        for g in gens:
            y = add(x, g, q)
            if y not in S:
                S.add(y)
                fr.append(y)
    return frozenset(S)


def coset_labels(G0, q):
    lab = {}
    for x in itertools.product(range(q), repeat=4):
        if x not in lab:
            c = [add(x, g, q) for g in G0]
            m = min(c)
            for z in c:
                lab[z] = m
    return lab


# ---------- exact extreme rays of {w >= 0 : M w = 0} (double description) ----------
def extreme_rays_dd(n, eqs):
    rays = [tuple(1 if j == i else 0 for j in range(n)) for i in range(n)]
    for m in eqs:
        val = [sum(a * b for a, b in zip(m, r)) for r in rays]
        Z = [r for r, v in zip(rays, val) if v == 0]
        Pp = [(r, v) for r, v in zip(rays, val) if v > 0]
        Nn = [(r, v) for r, v in zip(rays, val) if v < 0]
        zero = [sum(1 << j for j in range(n) if r[j] == 0) for r in rays]
        zof = dict(zip(rays, zero))
        new = list(Z)
        for r, vr in Pp:
            zr = zof[r]
            for s, vs in Nn:
                zs = zof[s]
                common = zr & zs
                # combinatorial adjacency: no third ray's zero set contains the common zero set
                if sum(1 for z in zero if common & ~z == 0) > 2:
                    continue
                t = tuple(vr * b - vs * a for a, b in zip(r, s))
                g = math.gcd(*t)
                new.append(tuple(x // g for x in t))
        rays = sorted(set(new))
    return rays


def extreme_rays(n, eqs):
    """Extreme rays of {w >= 0 : M w = 0} as sorted primitive integer vectors, by exact reductions
    before double description: a one-signed row forces its variables to 0; a row w_u - w_v (up to a
    factor) merges u and v, a cone isomorphism w = E x with E a 0/1 expansion; the reduced system
    splits into blocks with disjoint variables, and a product cone's rays are its factors' rays."""
    groups = [[j] for j in range(n)]
    E = [list(e) for e in eqs if any(e)]
    changed = True
    while changed:
        changed = False
        E = [e for e in E if any(e)]
        for e in E:
            nz = [j for j, c in enumerate(e) if c]
            if all(e[j] > 0 for j in nz) or all(e[j] < 0 for j in nz):
                keep = [j for j in range(len(groups)) if j not in nz]
                groups = [groups[j] for j in keep]
                E = [[f[j] for j in keep] for f in E]
                changed = True
                break
            if len(nz) == 2 and e[nz[0]] == -e[nz[1]]:
                u, v = nz
                groups[u] = groups[u] + groups[v]
                keep = [j for j in range(len(groups)) if j != v]
                E = [[(f[j] + f[v]) if j == u else f[j] for j in keep] for f in E]
                groups = [groups[j] for j in keep]
                changed = True
                break
    m = len(groups)
    par = list(range(m))

    def find(x):
        while par[x] != x:
            par[x] = par[par[x]]
            x = par[x]
        return x
    for e in E:
        nz = [j for j, c in enumerate(e) if c]
        for j in nz[1:]:
            par[find(j)] = find(nz[0])
    blocks = collections.defaultdict(list)
    for j in range(m):
        blocks[find(j)].append(j)
    out = []
    for blk in blocks.values():
        sub = [[e[j] for j in blk] for e in E if any(e[j] for j in blk)]
        for r in extreme_rays_dd(len(blk), sub):
            w = [0] * n
            for j, x in zip(blk, r):
                for i in groups[j]:
                    w[i] = x
            out.append(tuple(w))
    return sorted(set(out))


def rank_q(rows):
    M = [list(map(Fraction, r)) for r in rows]
    rk, col = 0, 0
    ncol = len(M[0]) if M else 0
    while rk < len(M) and col < ncol:
        piv = next((i for i in range(rk, len(M)) if M[i][col] != 0), None)
        if piv is None:
            col += 1
            continue
        M[rk], M[piv] = M[piv], M[rk]
        for i in range(len(M)):
            if i != rk and M[i][col] != 0:
                f = M[i][col] / M[rk][col]
                M[i] = [a - f * b for a, b in zip(M[i], M[rk])]
        rk += 1
        col += 1
    return rk


def dd_controls():
    # Birkhoff polytopes: n x n nonnegative matrices with all row and column sums equal
    ok = True
    for n, nv in ((3, 6), (4, 24)):
        eqs = []
        for i in range(n - 1):
            eqs.append([(1 if a == i else -1 if a == i + 1 else 0) for a in range(n) for b in range(n)])
            eqs.append([(1 if b == i else -1 if b == i + 1 else 0) for a in range(n) for b in range(n)])
        R = extreme_rays(n * n, eqs)
        perm = all(sorted(r) == [0] * (n * n - n) + [1] * n for r in R)
        ext = all(rank_q(eqs + [[1 if j == i else 0 for j in range(n * n)] for i in range(n * n) if r[i] == 0])
                  == n * n - 1 for r in R)
        ok &= len(R) == nv and perm and ext
    check("C1 double description: the Birkhoff cones of order 3 and 4 give 6 and 24 extreme rays, each a "
          "permutation matrix of rank n^2 - 1 in its active constraints", ok)


# ---------- the box of a law with remote shifts p, q ----------
def law_rows(nu, p, q, qq):
    rows = {}
    for a in (0, 1):
        for b in (0, 1):
            rows[(a, b)] = [(w, add(y[:2], p, qq) if b else y[:2], add(y[2:], q, qq) if a else y[2:])
                            for y, w in nu.items()]
    return rows


def fixed_chsh_max(rows):
    VA = sorted({r[1] for ab in rows for r in rows[ab]})
    VB = sorted({r[2] for ab in rows for r in rows[ab]})
    if len(VA) > 10 or len(VB) > 10:
        return None
    best = 0
    for fa in itertools.product((1, -1), repeat=len(VA)):
        da = dict(zip(VA, fa))
        for fb in itertools.product((1, -1), repeat=len(VB)):
            db = dict(zip(VB, fb))
            E = {ab: sum(w * da[ya] * db[yb] for w, ya, yb in rows[ab]) for ab in rows}
            best = max(best, abs(E[(0, 0)] + E[(0, 1)] + E[(1, 0)] - E[(1, 1)]))
    return best


def is_coset(supp, qq):
    """True iff the difference set D = supp - supp[0] is closed under addition. D contains 0 and is
    finite, so this holds iff D equals the subgroup it generates, built here from generators."""
    s0 = supp[0]
    D = {tuple((a - b) % qq for a, b in zip(y, s0)) for y in supp}
    gens, S = [], {tuple([0] * len(s0))}
    for x in sorted(D):
        if x not in S:
            gens.append(x)
            S = span(gens, qq, len(s0))
            if len(S) > len(D):
                return False
    return S == D


def is_coset_ref(supp, qq):
    """Reference form of is_coset (pairwise closure), used by control C8."""
    s0 = supp[0]
    D = {tuple((a - b) % qq for a, b in zip(y, s0)) for y in supp}
    return all(add(x, y, qq) in D for x in D for y in D)


def stab_cert_ref(nu, p, q, qq):
    """Reference form of stab_cert (pointwise check on the support), used by control C8."""
    supp = list(nu)
    y0 = supp[0]
    st = []
    for y in supp:
        t = tuple((a - b) % qq for a, b in zip(y, y0))
        if all(nu.get(add(z, t, qq), 0) == w for z, w in nu.items()):
            st.append(t)
    return any(t[:2] == p for t in st) and any(t[2:] == q for t in st)


def stab_cert(nu, p, q, qq):
    """Translations t = y - y0 (y in the support) with nu(z + t) = nu(z) at every support point z;
    as t maps the support injectively into it, this is invariance of the dense array under +t."""
    supp = list(nu)
    y0 = supp[0]
    A = np.zeros((qq,) * 4, dtype=np.int64)
    for y, w in nu.items():
        A[y] = w
    st = []
    for y in supp:
        t = tuple((a - b) % qq for a, b in zip(y, y0))
        if np.array_equal(np.roll(A, shift=tuple(-c for c in t), axis=(0, 1, 2, 3)), A):
            st.append(t)
    return any(t[:2] == p for t in st) and any(t[2:] == q for t in st)


def build_types():
    types, ncombo = {}, collections.Counter()
    lin_ok = True
    import controls
    for qq in (4, 5):
        for (L, D, k) in RINGS:
            for al in range(qq):
                for be in range(qq):
                    Sm = step_mat(L, qq, al, be)
                    R = np.eye(2 * L, dtype=np.int64)
                    for _ in range(k):
                        R = (Sm @ R) % qq
                    # linearity control: R x equals k steps of the update, on 3 states per rule
                    for s in range(3):
                        x = tuple(((s * 7 + 3 * i) % qq, (s * s + 5 * i + al) % qq) for i in range(L))
                        z = controls.ring_evolve(x, k, L, qq, al, be)
                        v = (R @ np.array([c for pr in x for c in pr])) % qq
                        lin_ok &= tuple(int(c) for c in v) == tuple(c for pr in z for c in pr)
                    rows = R[[0, 1, 2 * D, 2 * D + 1]]

                    def col(j, rows=rows):
                        return tuple(int(c) for c in rows[:, j])
                    pgrp = span([col(2 * D)[:2], col(2 * D + 1)[:2]], qq, 2)
                    qgrp = span([col(0)[2:], col(1)[2:]], qq, 2)
                    for P in [s for s in range(L) if s not in (0, D)]:
                        others = [s for s in range(L) if s != P]
                        for r in range(len(others) + 1):
                            for W in itertools.combinations(others, r):
                                ncombo[qq] += 1
                                free = [s for s in others if s not in W]
                                G0 = span([col(2 * s) for s in free] + [col(2 * s + 1) for s in free], qq, 4)
                                lab = coset_labels(G0, qq)
                                cls = collections.defaultdict(list)
                                for v in itertools.product(range(qq), repeat=2):
                                    J = tuple((col(2 * P)[i] * v[0] + col(2 * P + 1)[i] * v[1]) % qq for i in range(4))
                                    cls[lab[J]].append(v)
                                classes = tuple(sorted((g, len(vs)) for g, vs in cls.items()))
                                key = (qq, classes, tuple(sorted(G0)), tuple(sorted(pgrp)), tuple(sorted(qgrp)))
                                comb = (L, D, k, al, be, P, W)
                                if key not in types:
                                    types[key] = [comb, 0, dict(cls)]
                                types[key][1] += 1
                                if len(W) > len(types[key][0][6]):
                                    types[key][0] = comb
                                    types[key][2] = dict(cls)
    return types, ncombo, lin_ok


def law_of(counts, classes, G0, qq):
    nu = collections.Counter()
    for (g, _), c in zip(classes, counts):
        if c:
            for n in G0:
                nu[add(g, n, qq)] += c
    return dict(nu)


def ns_eqs(classes, keyfun, shift, Ncl, qq):
    """Equations: counts per class (mod Ncl) of one wing equal along +shift orbits."""
    def canon(x):
        return min(add(x, n, qq) for n in Ncl)
    xs = sorted({canon(keyfun(g)) for g, _ in classes} | {canon(add(keyfun(g), shift, qq)) for g, _ in classes})
    seen, eqs = set(), []
    for x in xs:
        if x in seen:
            continue
        orb, y = [x], canon(add(x, shift, qq))
        while y != x:
            orb.append(y)
            y = canon(add(y, shift, qq))
        seen.update(orb)
        for u, v in zip(orb, orb[1:]):
            eqs.append([(1 if canon(keyfun(g)) == u else 0) - (1 if canon(keyfun(g)) == v else 0) for g, _ in classes])
    return [e for e in eqs if any(e)]



# ---------- X1, X2: per-vertex classification and the verdict function ----------
UNDECIDED_KINDS = ('undecided_eval', 'undecided_nonherald', 'undecided_coset_above2')


def classify_vertex(sc, val, herald, coset_fn):
    """Corrected order (X2). sc: the stabilizer certificate; val: CHSH value or None (not
    evaluated); herald: the count vector is a herald law; coset_fn: the coset test, called only in
    step 3."""
    if sc:
        return 'stab_certified'
    if val is None:
        return 'undecided_eval'
    if val <= 2:
        return 'bounded'
    if not herald:
        return 'undecided_nonherald'
    if coset_fn():
        return 'undecided_coset_above2'
    return 'realization'


def verdict(n_real, und, failed, complete=True):
    """Plan section 5. und: counts per undecided kind (every kind of UNDECIDED_KINDS present)."""
    if failed:
        return 'VOID'
    if n_real:
        return 'REALIZED'
    if complete and all(k in und for k in UNDECIDED_KINDS) and all(v == 0 for v in und.values()):
        return 'NOT REALIZED'
    return 'UNDECIDED'


def eval_vertex(r, classes, G0, pe, qe, qq, classify=classify_vertex):
    """Evaluate one vertex: returns (val, sc, kind, coset_uniform), where coset_uniform (used by C4
    only) is computed for evaluated vertices."""
    nu = law_of(r, classes, G0, qq)
    sc = stab_cert(nu, pe, qe, qq)
    s = plib.chsh_box(law_rows(nu, pe, qe, qq))
    val = None if s is None else Fraction(s, sum(nu.values()))
    herald = all(c <= m for c, (_, m) in zip(r, classes))
    kind = classify(sc, val, herald, lambda: is_coset(sorted(nu), qq))
    cu = val is not None and len(set(nu.values())) == 1 and is_coset(sorted(nu), qq)
    return val, sc, kind, cu


def c6_instance(classes, G0, p, q, qq, evals):
    """Amended C6 at one brute-forced instance. evals: list of (r, val, kind) at the instance's
    vertices. b = max |S| over herald laws with NS-obs and non-coset support. Fails if b > 2 while
    the instance has no realization and no undecided vertex, or if it has a realization of value
    v > b; the stage-1 conditions (every NS-obs herald law at most max(vertex maximum, 2)) are kept."""
    bmax, b = Fraction(0), Fraction(0)
    for cnt in itertools.product(*[range(m + 1) for _, m in classes]):
        if not any(cnt):
            continue
        nu = law_of(cnt, classes, G0, qq)
        rows = law_rows(nu, p, q, qq)
        if plib.signalling(rows) != 0:
            continue
        s = plib.chsh_box(rows)
        if s is None:
            continue
        v = Fraction(s, sum(nu.values()))
        bmax = max(bmax, v)
        if not is_coset(sorted(nu), qq):
            b = max(b, v)
    vmax = max([v for _, v, _ in evals if v is not None] + [Fraction(0)])
    real = [v for _, v, k in evals if k == 'realization']
    und = any(k in UNDECIDED_KINDS for _, _, k in evals)
    ok = bmax <= max(vmax, 2)
    if b > 2 and not real and not und:
        ok = False
    if real and max(real) > b:
        ok = False
    return ok, b


# ---------- X3: control C8 on a fixed seeded sample, before the search ----------
def c8_sample(seed=20261207):
    """3000 laws: 1000 uniform on a coset, 1000 invariant under a nonzero translation group
    generated by (p, s) and (s', q), 1000 random; Z_4 and Z_5 alternating."""
    rng = random.Random(seed)
    out = []
    for i in range(3000):
        qq = 4 if (i // 3) % 2 == 0 else 5
        kind = i % 3

        def rv(n):
            return tuple(rng.randrange(qq) for _ in range(n))
        p, q = rv(2), rv(2)
        if kind == 0:
            while True:
                S = span([rv(4) for _ in range(rng.randint(1, 3))], qq, 4)
                if len(S) <= 125:
                    break
            off = rv(4)
            nu = {add(off, s, qq): 1 for s in S}
        elif kind == 1:
            if p == (0, 0) and q == (0, 0):
                p = (1, 0)
            Gt = span([p + rv(2), rv(2) + q], qq, 4)
            nu = collections.Counter()
            for _ in range(rng.randint(1, 4)):
                y, w = rv(4), rng.randint(1, 3)
                for g in Gt:
                    nu[add(y, g, qq)] += w
            nu = dict(nu)
        else:
            nu = collections.Counter()
            for _ in range(rng.randint(1, 30)):
                nu[rv(4)] += rng.randint(1, 3)
            nu = dict(nu)
        out.append((kind, qq, nu, p, q))
    return out


def c8_run(is_coset_fn, stab_cert_fn, sample=None, label="C8"):
    """Compares the fast tests with their reference forms on the sample; reports the True and False
    counts of each fast test (each count > 0, or C8 fails) and the sample composition."""
    sample = sample if sample is not None else c8_sample()
    agree = True
    cnt = collections.Counter()
    for kind, qq, nu, p, q in sample:
        supp = sorted(nu)
        c_fast, c_ref = is_coset_fn(supp, qq), is_coset_ref(supp, qq)
        s_fast, s_ref = stab_cert_fn(nu, p, q, qq), stab_cert_ref(nu, p, q, qq)
        agree &= (c_fast == c_ref) and (s_fast == s_ref)
        cnt['coset', bool(c_fast)] += 1
        cnt['stab', bool(s_fast)] += 1
        if kind == 0 and c_ref and len(set(nu.values())) == 1:
            cnt['uniform_coset'] += 1
        if kind == 1 and s_ref:
            cnt['invariant'] += 1
    ok = (agree and all(cnt[t, v] > 0 for t in ('coset', 'stab') for v in (True, False))
          and cnt['uniform_coset'] >= 1000 and cnt['invariant'] >= 1000)
    msg = (f"{label} fast stabilizer and coset tests agree with their reference forms on {len(sample)} seeded "
           f"laws ({cnt['uniform_coset']} uniform on a coset, {cnt['invariant']} invariant under a translation "
           f"carrying the remote shifts); is_coset True/False {cnt['coset', True]}/{cnt['coset', False]}, "
           f"stab_cert True/False {cnt['stab', True]}/{cnt['stab', False]}")
    return ok, msg


def main():
    import controls
    controls.run()
    dd_controls()
    import t2h2_fixtures
    t2h2_fixtures.run()
    ok8, msg8 = c8_run(is_coset, stab_cert)
    check(msg8, ok8)
    if plib.FAIL:
        print("ABORT: controls failed before the search; no search is run:", plib.FAIL)
        print("T2-H/2 VERDICT VOID")
        return 1
    print(f"pre-search controls green; {time.time() - T0:.0f} s")
    types, ncombo, lin_ok = build_types()
    check(f"C2 linearity: R x equals k steps of the update at 3 states for each of the {sum(1 for _ in RINGS) * 41} "
          f"(ring, rule) pairs", lin_ok)
    if plib.FAIL:
        print("ABORT: C2 failed; no search is run:", plib.FAIL)
        print("T2-H/2 VERDICT VOID")
        return 1
    print(f"combos: Z_4 {ncombo[4]}, Z_5 {ncombo[5]}; distinct types {len(types)}; {time.time() - T0:.0f} s")
    st = collections.Counter()
    best = {4: Fraction(0), 5: Fraction(0)}
    witnesses = []
    stab_ok, coset_ok, reparam_ok, brute_ok = True, True, True, True
    vcache, ecache = {}, {}
    complete = True
    for ti, (key, (comb, nc, clsmap)) in enumerate(types.items()):
        qq, classes, G0, pg, qg = key
        NA = frozenset(g[:2] for g in G0)
        NB = frozenset(g[2:] for g in G0)
        for p in pg:
            for q in qg:
                st['instances', qq] += nc
                inA, inB = p in NA, q in NB
                if inA and inB:
                    st['R1', qq] += nc
                    continue
                pe = (0, 0) if inA else p   # reparametrization: nu is invariant under some (p, s) in G0
                qe = (0, 0) if inB else q
                subA = frozenset(span([pe], qq, 2) | NA)
                subB = frozenset(span([qe], qq, 2) | NB)
                ck = (classes, G0, subA, subB)
                if ck not in vcache:
                    eqs = ns_eqs(classes, lambda g: g[:2], pe, NA, qq) + ns_eqs(classes, lambda g: g[2:], qe, NB, qq)
                    vcache[ck] = extreme_rays(len(classes), eqs)
                rays = vcache[ck]
                st['vertices', qq] += len(rays) * nc
                top = None
                evals = []
                for r in rays:
                    # the evaluation depends only on (classes, G0, r, pe, qe): memoized, not changed
                    ek = (classes, G0, r, pe, qe)
                    if ek not in ecache:
                        ecache[ek] = eval_vertex(r, classes, G0, pe, qe, qq)
                        val_, sc_, _, cu_ = ecache[ek]
                        if sc_ and val_ is not None:
                            st['C3_checked'] += 1
                            stab_ok &= val_ <= 2
                        if cu_:
                            st['C4_checked'] += 1
                            coset_ok &= val_ <= 2
                    val, sc, kind, _ = ecache[ek]
                    evals.append((r, val, kind))
                    st[kind, qq] += nc
                    if kind == 'realization' and (top is None or val > top[0]):
                        top = (val, r, law_of(r, classes, G0, qq))
                if top is not None:
                    st['realized_instances', qq] += nc
                    val, r, nu = top
                    if val > best[qq]:
                        best[qq] = val
                    if len(witnesses) < 40:
                        witnesses.append((qq, val, comb, p, q, pe, qe, r, classes, clsmap, G0, nu))
                # countercontrol: the reparametrization identity S(nu, p, q) = S(nu, pe, qe)
                if (inA or inB) and st['reparam_checked', qq] < 300 and rays:
                    nu = law_of(rays[0], classes, G0, qq)
                    a1, a2 = plib.chsh_box(law_rows(nu, p, q, qq)), plib.chsh_box(law_rows(nu, pe, qe, qq))
                    if a1 is not None and a2 is not None:
                        reparam_ok &= a1 == a2
                        st['reparam_checked', qq] += 1
                # countercontrol C6 (amended): brute force over every herald set where the count space is small
                space = math.prod(m + 1 for _, m in classes)
                if space <= 300 and st['brute', qq] < 150:
                    st['brute', qq] += 1
                    ok6, _ = c6_instance(classes, G0, p, q, qq, evals)
                    brute_ok &= ok6
        if time.time() - T0 > 840:
            complete = False
            print(f"ABORT: time limit; {ti + 1} of {len(types)} types done, instances Z_4 {st['instances', 4]}, "
                  f"Z_5 {st['instances', 5]}, distinct vertex evaluations {len(ecache)}")
            break
    und = {k_: st[k_, 4] + st[k_, 5] for k_ in UNDECIDED_KINDS}
    real = st['realized_instances', 4] + st['realized_instances', 5]
    part = "" if complete else " (over the types completed before the time limit)"
    # C3-C6 accumulate during the search
    check(f"C3 stab_local_chsh instances: every evaluated vertex law whose stabilizer meets the remote shifts "
          f"has |S| <= 2 ({st['C3_checked']} distinct vertices checked){part}", stab_ok and st['C3_checked'] > 0)
    check(f"C4 pad_chsh_le_two consistency: every evaluated vertex law uniform on a coset has |S| <= 2 "
          f"({st['C4_checked']} distinct vertices checked){part}", coset_ok and st['C4_checked'] > 0)
    check(f"C5 reparametrization identity S(nu, p, q) = S(nu, 0, q) for p in N_A (and symmetrically) at "
          f"{st['reparam_checked', 4] + st['reparam_checked', 5]} laws{part}", reparam_ok)
    check(f"C6 (amended) brute force over every herald set at "
          f"{st['brute', 4] + st['brute', 5]} small instances{part}", brute_ok)
    # direct re-simulation of witnesses by the update itself (independent of R)
    import controls
    sim_ok, shown = True, []
    for qq in (5, 4):
        cands = sorted([w for w in witnesses if w[0] == qq], key=lambda w: (-w[1], len(w[2][6]) * -1))
        for w in cands[:2]:
            qq_, val, comb, p, q, pe, qe, r, classes, clsmap, G0, nu = w
            L, D, k, al, be, P, W = comb
            H = []
            for (g, _), c in zip(classes, r):
                H += clsmap[g][:c]
            free = [s for s in range(L) if s != P and s not in W]
            if len(free) > 3:
                continue
            states = []
            for fv in itertools.product(itertools.product(range(qq), repeat=2), repeat=len(free)):
                for h in H:
                    x = [(0, 0)] * L
                    for s, pr in zip(free, fv):
                        x[s] = pr
                    x[P] = h
                    states.append(tuple(x))
            kicks = list(itertools.product(range(qq), repeat=2))

            def shiftA(kB):
                y = [(0, 0)] * L
                y[D] = kB
                return controls.ring_evolve(tuple(y), k, L, qq, al, be)[0]
            kB = next(kb for kb in kicks if shiftA(kb) == p)
            kA = next(ka for ka in kicks if controls.ring_evolve(tuple([ka] + [(0, 0)] * (L - 1)), k, L, qq, al, be)[D] == q)
            rows = controls.ring_rows(states, L, qq, al, be, D, k, kA, kB)
            ns = plib.signalling(rows) == 0
            s = plib.chsh_box(rows)
            sv = Fraction(s, len(states)) if s is not None else None
            fx = fixed_chsh_max(rows)
            supp = sorted({(r_[1] + r_[2]) for r_ in rows[(0, 0)]})
            nonc = not is_coset([tuple(a) for a in supp], qq)
            sim_ok &= ns and sv == val and nonc
            shown.append(f"Z_{qq}: ring L = {L}, wings 0 and {D}, k = {k}, rule F_i = {al} c_(i-1) + {be} c_(i+1); "
                         f"herald site {P}, arranged sites {list(W)}, herald set {sorted(H)} ({len(H)} values); "
                         f"kicks A {kA}, B {kB}: NS-obs {ns}, support not a coset {nonc}, CHSH {sv} "
                         f"(setting-independent functions: {Fraction(fx, len(states)) if fx is not None else 'n/a'})")
    if witnesses:
        check(f"C7 re-simulation of {len(shown)} witnesses by the update itself reproduces NS-obs, non-coset "
              f"support and the CHSH value", sim_ok and len(shown) > 0)
    print("\n".join("W " + s for s in shown))
    for qq in (4, 5):
        print(f"Z_{qq}: instances {st['instances', qq]}, R1 (kernel-certified) {st['R1', qq]}, vertices "
              f"{st['vertices', qq]}, stab-certified {st['stab_certified', qq]}, bounded {st['bounded', qq]}, "
              f"realizations {st['realization', qq]} (instances {st['realized_instances', qq]}), undecided: "
              f"evaluation {st['undecided_eval', qq]}, non-herald above 2 {st['undecided_nonherald', qq]}, "
              f"coset support above 2 {st['undecided_coset_above2', qq]}; maximum CHSH realized {best[qq]}")
    v = verdict(real, und, bool(plib.FAIL), complete)
    if v == 'VOID':
        print("T2-H/2 VERDICT VOID: failed controls:", plib.FAIL)
        return 1
    if v == 'REALIZED':
        print(f"T2-H/2 VERDICT: REALIZED. A several-value herald under A5 with NS-obs alone gives a non-coset "
              f"law with CHSH up to {max(best.values())} > 2 (Z_4: {best[4]}, Z_5: {best[5]}).")
    elif v == 'NOT REALIZED':
        print("T2-H/2 VERDICT: NOT REALIZED in the preregistered space (every herald-conditioned law with NS-obs "
              "has |S| <= 2); the negative covers this space only.")
    elif not complete:
        print(f"T2-H/2 VERDICT: UNDECIDED (the search exceeds the 15-minute limit; undecided so far "
              f"{sum(und.values())}, no realization found)")
    else:
        print(f"T2-H/2 VERDICT: UNDECIDED at {sum(und.values())} vertex evaluations "
              f"(weighted by combinations); no realization found.")
    print(f"time {time.time() - T0:.0f} s")
    return 0


if __name__ == "__main__":
    sys.exit(main())
