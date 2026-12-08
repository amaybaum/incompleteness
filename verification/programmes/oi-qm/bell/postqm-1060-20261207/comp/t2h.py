"""OI-POSTQM-1060 stage 1, T2-H: several-value heralds under A5 with NS-obs alone (plan section 3).

Search space, as fixed in the plan: site groups Z_4 and Z_5; every additive translation-invariant
rule F_i = alpha c_(i-1) + beta c_(i+1) of ledger form (xiii) on NPREP's rings (L, D, k); herald
record the pre-setting pair of any site P other than the wings 0 and D; every arranged set W (sites
other than P fixed to zero, the others uniform); every herald set H (nonempty set of values of
P's pair); every kick pair (A kicks site 0's pair, B site D's, readouts the complete pairs of sites
0 and D, k steps later).

Rule (preregistered): realized iff some herald-conditioned law in this space has NS-obs, support
that is not a coset, and |S| > 2, in exact arithmetic. S is the CHSH maximum over outcome
functions into {+1, -1} that may depend on the local setting.

Method (exact). The readouts are linear, Z(x) = R x. The herald-conditioned law of the four
readout coordinates is nu_H = |H|^-1 sum_(v in H) unif(J(v) + G0), J(v) = R_P v and G0 the image of
the free sites, so it depends on H only through the count vector c (c_g <= m_g, the number of v
in H with J(v) + G0 = g). B's kick shifts A's readout by p, A's kick B's by q. NS-obs holds iff the
counts per class of A's readout modulo N_A = proj_A G0 are invariant under +p, and likewise for
B. Cases:
  R1   p in N_A and q in N_B: G0 contains (p, s) and (t, q), so nu_H(y + b(p, s) + a(t, q)) =
       nu_H(y) and stab_local_chsh gives |S| <= 2 for every herald set (kernel certificate).
  else the normalized NS-obs laws form a polytope; S is convex in the law, so its maximum over
       herald laws is at most its maximum over the polytope's vertices, with equality when the
       maximizing vertex is itself a herald law. The vertices are computed exactly (double
       description, integer arithmetic); each is evaluated exactly. A vertex with |S| > 2 that is
       not a herald law, or whose S cannot be evaluated, is counted undecided.
Controls run first; the probe aborts unless they and its own controls are green.
"""
import collections
import itertools
import math
import os
import sys
import time
from fractions import Fraction

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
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


def main():
    import controls
    controls.run()
    dd_controls()
    if plib.FAIL:
        print("ABORT: controls failed:", plib.FAIL)
        return 1
    types, ncombo, lin_ok = build_types()
    check(f"C2 linearity: R x equals k steps of the update at 3 states for each of the {sum(1 for _ in RINGS) * 41} "
          f"(ring, rule) pairs", lin_ok)
    print(f"combos: Z_4 {ncombo[4]}, Z_5 {ncombo[5]}; distinct types {len(types)}; {time.time() - T0:.0f} s")
    st = collections.Counter()
    best = {4: Fraction(0), 5: Fraction(0)}
    witnesses = []
    stab_ok, coset_ok, reparam_ok, brute_ok, fast_ok = True, True, True, True, True
    vcache, ecache = {}, {}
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
                for r in rays:
                    # the evaluation depends only on (classes, G0, r, pe, qe): memoized, not changed
                    ek = (classes, G0, r, pe, qe)
                    if ek not in ecache:
                        nu = law_of(r, classes, G0, qq)
                        s = plib.chsh_box(law_rows(nu, pe, qe, qq))
                        if s is None:
                            ecache[ek] = (None, None, None, None)
                        else:
                            ecache[ek] = (Fraction(s, sum(nu.values())), stab_cert(nu, pe, qe, qq),
                                          is_coset(sorted(nu), qq), len(set(nu.values())) == 1)
                            if st['fastref'] < 3000:  # countercontrol C8 for the fast forms
                                st['fastref'] += 1
                                fast_ok &= (ecache[ek][1] == stab_cert_ref(nu, pe, qe, qq)
                                            and ecache[ek][2] == is_coset_ref(sorted(nu), qq))
                    val, sc, coset, uniform = ecache[ek]
                    if val is None:
                        st['undecided_eval', qq] += nc
                        continue
                    if sc:
                        st['stab_certified_vertices', qq] += nc
                        stab_ok &= val <= 2
                    if coset and uniform:
                        coset_ok &= val <= 2
                    if val > 2:
                        herald = all(c <= m for c, (_, m) in zip(r, classes))
                        if not herald:
                            st['undecided_nonherald', qq] += nc
                            continue
                        if coset:
                            st['coset_support_above2', qq] += nc
                            continue
                        if top is None or val > top[0]:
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
                # countercontrol: brute force over every herald set where the count space is small
                space = math.prod(m + 1 for _, m in classes)
                if space <= 300 and st['brute', qq] < 150:
                    st['brute', qq] += 1
                    bmax = Fraction(0)
                    for cnt in itertools.product(*[range(m + 1) for _, m in classes]):
                        if not any(cnt):
                            continue
                        nu = law_of(cnt, classes, G0, qq)
                        rows = law_rows(nu, p, q, qq)
                        if plib.signalling(rows) != 0:
                            continue
                        s = plib.chsh_box(rows)
                        if s is not None:
                            bmax = max(bmax, Fraction(s, sum(nu.values())))
                    vals = [plib.chsh_box(law_rows(law_of(r, classes, G0, qq), pe, qe, qq)) for r in rays]
                    vmax = max([Fraction(v, sum(law_of(r, classes, G0, qq).values()))
                                for v, r in zip(vals, rays) if v is not None] + [Fraction(0)])
                    brute_ok &= bmax <= max(vmax, 2) and (top is None or bmax >= top[0])
        if time.time() - T0 > 840:
            print(f"ABORT: time limit; {ti + 1} of {len(types)} types done, instances Z_4 {st['instances', 4]}, "
                  f"Z_5 {st['instances', 5]}, distinct vertex evaluations {len(ecache)}, realized so far "
                  f"{st['realized_instances', 4] + st['realized_instances', 5]}, undecided so far "
                  f"{sum(st[k_, q_] for k_ in ('undecided_nonherald', 'undecided_eval') for q_ in (4, 5))}")
            print("T2-H VERDICT: UNDECIDED (the exhaustive search exceeds the 15-minute limit)")
            return 1
    check(f"C8 the fast stabilizer and coset tests agree with their pairwise reference forms at "
          f"{st['fastref']} vertex laws", fast_ok and st['fastref'] > 0)
    check("C3 stab_local_chsh instances: every vertex law whose stabilizer meets the remote shifts has |S| <= 2", stab_ok)
    check("C4 pad_chsh_le_two consistency: every vertex law uniform on a coset has |S| <= 2", coset_ok)
    check(f"C5 reparametrization identity S(nu, p, q) = S(nu, 0, q) for p in N_A (and symmetrically) at "
          f"{st['reparam_checked', 4] + st['reparam_checked', 5]} laws", reparam_ok)
    check(f"C6 brute force over every herald set agrees with the vertex maximum at "
          f"{st['brute', 4] + st['brute', 5]} small instances", brute_ok)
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
            # find kick vectors producing remote shifts p (B on A) and q (A on B)
            kicks = list(itertools.product(range(qq), repeat=2))

            def shiftA(kB):
                z0 = controls.ring_evolve(tuple([(0, 0)] * L), k, L, qq, al, be)
                y = [(0, 0)] * L
                y[D] = kB
                return controls.ring_evolve(tuple(y), k, L, qq, al, be)[0], z0
            kB = next(kb for kb in kicks if shiftA(kb)[0] == p)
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
        print(f"Z_{qq}: instances {st['instances', qq]}, R1 (kernel-certified) {st['R1', qq]}, vertices evaluated "
              f"{st['vertices', qq]}, stab-certified vertices {st['stab_certified_vertices', qq]}, realized instances "
              f"{st['realized_instances', qq]}, coset-support vertices above 2 {st['coset_support_above2', qq]}, "
              f"undecided (non-herald vertex above 2) {st['undecided_nonherald', qq]}, undecided (evaluation) "
              f"{st['undecided_eval', qq]}, maximum CHSH realized {best[qq]}")
    if plib.FAIL:
        print("T2-H VERDICT VOID: failed controls:", plib.FAIL)
        return 1
    real = st['realized_instances', 4] + st['realized_instances', 5]
    und = sum(st[k_, qq] for k_ in ('undecided_nonherald', 'undecided_eval') for qq in (4, 5))
    if real:
        print(f"T2-H VERDICT: REALIZED. In the preregistered space a several-value herald under A5 with NS-obs "
              f"alone gives a non-coset law with CHSH up to {max(best.values())} > 2 (Z_4: {best[4]}, Z_5: {best[5]}).")
    elif und == 0:
        print("T2-H VERDICT: NOT REALIZED in the preregistered space (every herald-conditioned law with NS-obs has "
              "|S| <= 2); the negative covers this space only.")
    else:
        print(f"T2-H VERDICT: UNDECIDED at {und} instances; no realization found.")
    print(f"time {time.time() - T0:.0f} s")
    return 0


if __name__ == "__main__":
    sys.exit(main())
