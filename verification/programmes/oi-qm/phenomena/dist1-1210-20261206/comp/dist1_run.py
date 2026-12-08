"""DIST-1 computations: controls, D0 exhaustive check, D1 (ring: both arms at L <= 6, arm A at
L = 8; torus: five positions, arm B sampled).  Writes dist1_main.json.

Run from this directory:  python3 dist1_run.py > dist1_out.txt
"""
import itertools
import math
from fractions import Fraction as Fr

import numpy as np
import sympy as sp

import json

from dist1_lib import gfq, reach, lower_env, np_points, cut_of, pareto
from dist1_d1 import armA, armB_all, ring_rows, setup_torus

RESULTS = {}


def say(*a):
    print(*a, flush=True)


def gate(name, ok, detail=""):
    RESULTS[name] = bool(ok)
    say("CONTROL %-10s %s %s" % (name, "green" if ok else "RED", detail))


# ---------------------------------------------------------------- K-HEL
def k_hel():
    s = sp.Rational(1, 3)
    psi = sp.Matrix([1, 0])
    phi = sp.Matrix([1 / sp.sqrt(3), sp.sqrt(sp.Rational(2, 3))])
    ov = sp.simplify((psi.T * phi)[0] ** 2)
    D = psi * psi.T - phi * phi.T
    ev = [sp.nsimplify(sp.simplify(e)) for e in D.eigenvals()]
    tn = sum(abs(e) for e in ev)
    succ = sp.simplify(sp.Rational(1, 2) * (1 + tn / 2))
    target = sp.Rational(1, 2) * (1 + sp.sqrt(6) / 3)
    ok1 = sp.simplify(succ - target) == 0 and ov == s
    # boundary sqrt(a(1-b)) + sqrt(b(1-a)) = sqrt(s): symmetric point vs the chord
    x = (1 - sp.sqrt(1 - s)) / 2
    on_curve = sp.simplify(2 * sp.sqrt(x * (1 - x)) - sp.sqrt(s)) == 0
    chord_x = s / 2
    below = bool(sp.simplify(chord_x - x) > 0)
    # strict convexity of the lower boundary branch (the one through (0, s) and (s, 0))
    a = sp.symbols('a', positive=True)
    b = sp.symbols('b', positive=True)
    sols = sp.solve(sp.Eq(sp.sqrt(a * (1 - b)) + sp.sqrt(b * (1 - a)), sp.sqrt(s)), b)
    lower = min(sols, key=lambda e: sp.N(e.subs(a, sp.Rational(1, 30)), 50))
    ends = sp.simplify(lower.subs(a, 0) - s) == 0 and sp.simplify(lower.subs(a, s)) == 0
    d2 = sp.diff(lower, a, 2)
    convex = ends and all(sp.N(d2.subs(a, sp.Rational(k, 300)), 50) > 0 for k in range(1, 100))
    say("  overlap %s; Helstrom success %s = (1 + sqrt(6)/3)/2: %s" % (ov, succ, ok1))
    say("  lower boundary beta = %s runs from (0, 1/3) to (1/3, 0): %s; its second derivative is "
        "positive at alpha = k/300, k = 1..99 (50-digit evaluation of an exact expression): %s"
        % (lower, ends, convex))
    say("  symmetric boundary point alpha = beta = %s lies on the curve: %s and strictly below the "
        "chord's %s: %s" % (sp.simplify(x), on_curve, chord_x, below))
    gate("K-HEL", ok1 and on_curve and below and convex)
    return sp.simplify(x)


# ---------------------------------------------------------------- K-SPEK (toy pair)
def k_spek():
    mu = {0: Fr(1, 3), 1: Fr(1, 3), 2: Fr(1, 3)}
    nu = {2: Fr(1, 3), 3: Fr(1, 3), 4: Fr(1, 3)}
    pts = []
    for test in itertools.product((0, 1), repeat=5):
        a = sum(mu.get(k, 0) for k in range(5) if test[k] == 1)
        b = sum(nu.get(k, 0) for k in range(5) if test[k] == 0)
        pts.append((a, b))
    env = lower_env(pts)
    single, a, b = cut_of(env)
    succ = 1 - min((x + y) / 2 for x, y in pts)
    say("  toy pair (q = 3, one common point in three): lower boundary %s; single cut %s with "
        "a* = %s, b* = %s; equal-prior success %s" % (pareto(env), single, a, b, succ))
    gate("K-SPEK", single and a == Fr(1, 3) and b == Fr(1, 3) and succ == Fr(5, 6))


# ---------------------------------------------------------------- K-CONT
def k_cont():
    mu = {0: Fr(1, 2), 1: Fr(1, 3), 2: Fr(1, 6)}
    nu = {0: Fr(1, 6), 1: Fr(1, 3), 2: Fr(1, 2)}
    env = lower_env(np_points(mu, nu))
    single, _, _ = cut_of(env)
    # Gaussian pair N(0,1), N(1,1): three boundary points (numerical, 1e-12 scale margin)
    Phi = lambda z: 0.5 * (1 + math.erf(z / math.sqrt(2)))
    pts = [(1 - Phi(c), Phi(c - 1)) for c in (0.0, 0.5, 1.0)]
    (x1, y1), (x2, y2), (x3, y3) = pts
    area = (x2 - x1) * (y3 - y1) - (y2 - y1) * (x3 - x1)
    say("  exact non-uniform pair (1/2, 1/3, 1/6) vs (1/6, 1/3, 1/2): lower boundary %s; "
        "single cut %s" % (env, single))
    say("  Gaussian pair, three boundary points %s; orientation %.6f (nonzero: curved; numerical)"
        % ([(round(a, 6), round(b, 6)) for a, b in pts], area))
    gate("K-CONT", (not single) and abs(area) > 1e-3)


# ---------------------------------------------------------------- K-NONLIN
def nonlin_search(rule):
    L = 5

    def step(p, c):
        if rule == "product":
            F = tuple((c[(i - 1) % L] * c[(i + 1) % L]) % 2 for i in range(L))
        else:
            F = tuple((c[(i - 1) % L] + c[(i + 1) % L]) % 2 for i in range(L))
        return c, tuple((F[i] - p[i]) % 2 for i in range(L))
    vecs = list(itertools.product(range(2), repeat=4))

    def span(gs):
        S = {(0, 0, 0, 0)}
        for g in gs:
            S |= {tuple((a + b) % 2 for a, b in zip(s, g)) for s in S}
        return frozenset(S)
    subs = {span([g1, g2]) for g1, g2 in itertools.combinations(vecs[1:], 2)}
    subs = {S for S in subs if len(S) == 4}
    cosets = sorted({frozenset(tuple((a + b) % 2 for a, b in zip(x, s)) for s in S)
                     for S in subs for x in vecs}, key=lambda s: sorted(s))
    cfg = (0, 0, 0, 0, 1, 0)        # fixed rest: p2, p3, p4, c2, c3, c4
    traj = {}
    for v in vecs:
        p0, c0, p1, c1 = v
        s = ((p0, p1, cfg[0], cfg[1], cfg[2]), (c0, c1, cfg[3], cfg[4], cfg[5]))
        tr = []
        for _ in range(12):
            s = step(*s)
            tr.append(s)
        traj[v] = tr
    prots = [(t, H) for t in range(12) for r in range(1, 4) for H in itertools.combinations((2, 3, 4), r)]
    count = 0
    first = None
    for A in cosets:
        for B in cosets:
            if A == B:
                continue
            allp = []
            for t, H in prots:
                mu, nu = {}, {}
                for v in A:
                    k = tuple((traj[v][t][0][h], traj[v][t][1][h]) for h in H)
                    mu[k] = mu.get(k, 0) + Fr(1, 4)
                for v in B:
                    k = tuple((traj[v][t][0][h], traj[v][t][1][h]) for h in H)
                    nu[k] = nu.get(k, 0) + Fr(1, 4)
                allp += np_points(mu, nu)
            env = lower_env(allp)
            if not cut_of(env)[0]:
                count += 1
                if first is None:
                    first = (sorted(A), sorted(B), env)
    return count, len(cosets), first


def k_nonlin():
    c_prod, nc, first = nonlin_search("product")
    c_add, _, _ = nonlin_search("additive")
    say("  F_i = c_(i-1) c_(i+1) over Z/2, ring L = 5, R = {0}, E = {1}, rest fixed at "
        "(p2, p3, p4, c2, c3, c4) = (0, 0, 0, 0, 1, 0), holders: nonempty subsets of {2, 3, 4}, t = 1..12")
    say("  ordered pairs of distinct two-dimensional cosets of (p0, c0, p1, c1): %d; native region "
        "(hull over all those protocols) not a single cut for %d pairs" % (nc * (nc - 1), c_prod))
    if first:
        say("  first: law 1 on %s, law 2 on %s; lower boundary %s" % first)
    say("  same class with the additive rule F_i = c_(i-1) + c_(i+1): %d pairs not a single cut" % c_add)
    gate("K-NONLIN", c_prod > 0 and c_add == 0)


# ---------------------------------------------------------------- K-BB
def k_bb():
    psi = sp.Matrix([1, 0])
    phi = sp.Matrix([1 / sp.sqrt(3), sp.sqrt(sp.Rational(2, 3))])
    D = psi * psi.T - phi * phi.T
    P = D.eigenvects()
    Pi0 = None
    for val, mult, vs in P:
        if sp.N(val) > 0:
            v = vs[0] / sp.sqrt((vs[0].T * vs[0])[0])
            Pi0 = sp.simplify(v * v.T)
    Pi1 = sp.eye(2) - Pi0
    # BB model: ontic state = the pure state; supplied response kernel xi(lambda) = <lambda|Pi|lambda>
    succ = sp.simplify(sp.Rational(1, 2) * ((psi.T * Pi0 * psi)[0] + (phi.T * Pi1 * phi)[0]))
    target = sp.Rational(1, 2) * (1 + sp.sqrt(6) / 3)
    ok = sp.simplify(succ - target) == 0
    say("  Beltrametti-Bugajski model with the supplied Born response kernel: success %s; equals "
        "Helstrom's value: %s (a value match with a supplied kernel; not credited)" % (succ, ok))
    gate("K-BB", ok)


# ---------------------------------------------------------------- K-SITE
def k_site():
    q, L, d = 3, 5, 2
    A, sites = gfq.torus_adj(L, d)
    n = len(sites)
    T3 = gfq.matpow(gfq.step_matrix(A, q), 3, q)
    R = [0]
    H = [s for s in range(n) if s not in R]
    J = np.array([gfq.coord(n, s, sl) for s in H for sl in (0, 1)])
    F = np.array([gfq.coord(n, 0, sl) for sl in (0, 1)])
    D3 = reach(n, T3, H, J, F, q)
    say("  torus q=3 d=2 L=5, R = {(0, 0)}, E empty, rest fixed, holder = the rest, t = 3: "
        "reach dimension %d of 2" % D3.shape[0])
    gate("K-SITE", D3.shape[0] == 2)


# ---------------------------------------------------------------- D0 exhaustive check
def d0_check(q, L):
    n = L
    T = gfq.step_matrix(gfq.ring_adj(L), q)
    N = gfq.order(T, q, 10000)
    pows = [gfq.matpow(T, t, q) for t in range(N)]
    # cosets of site 0's pair
    pts = list(itertools.product(range(q), repeat=2))
    cos = set()
    for ab in gfq.lines(q):
        for x in pts:
            cos.add(frozenset(((x[0] + k * ab[0]) % q, (x[1] + k * ab[1]) % q) for k in range(q)))
    for x in pts:
        cos.add(frozenset([x]))
    cos.add(frozenset(pts))
    cos = sorted(cos, key=lambda s: (len(s), sorted(s)))
    rest = [s for s in range(2, n)]
    holders = [H for r in range(1, len(rest) + 1) for H in itertools.combinations(rest, r)]
    Eslots = list(itertools.product(range(q), repeat=2))
    powers = {Fr(0)} | {Fr(1, q ** k) for k in range(0, 8)}
    n_pairs = n_prot = bad_prot = bad_hull = 0
    for A in cos:
        for B in cos:
            if A == B:
                continue
            n_pairs += 1
            SA = np.array([[x[0], y[0], x[1], y[1]] for x in A for y in Eslots], dtype=np.int64)
            SB = np.array([[x[0], y[0], x[1], y[1]] for x in B for y in Eslots], dtype=np.int64)
            allp = []
            mins = [Fr(1), Fr(1)]
            for t in range(N):
                for H in holders:
                    cols = [0, 1, n, n + 1]           # p0, p1, c0, c1
                    M = gfq.matmul(gfq.part_rows(n, H), pows[t], q)[:, cols]
                    ra = [tuple(r) for r in gfq.matmul(SA, M.T, q)]
                    rb = [tuple(r) for r in gfq.matmul(SB, M.T, q)]
                    mu, nu = {}, {}
                    for k in ra:
                        mu[k] = mu.get(k, 0) + Fr(1, len(ra))
                    for k in rb:
                        nu[k] = nu.get(k, 0) + Fr(1, len(rb))
                    pts_ = np_points(mu, nu)
                    env = lower_env(pts_)
                    single, a, b = cut_of(env)
                    n_prot += 1
                    if not (single and a in powers and b in powers):
                        bad_prot += 1
                    mins = [min(mins[0], a), min(mins[1], b)]
                    allp += pts_
            env = lower_env(allp)
            single, a, b = cut_of(env)
            if not (single and a == mins[0] and b == mins[1]):
                bad_hull += 1
    return n_pairs, n_prot, bad_prot, bad_hull


# ---------------------------------------------------------------- D1 (ring, L <= 6 both arms; L = 8 arm A)
def fmtB(b):
    return "; ".join("%s dimA=%s best=%s transparent=%s: %d laws" % (tuple(k.split("|")) + (v,))
                     for k, v in sorted(b["stats"].items()))


def fmtA(c):
    return "%s (dimA=%d, best=%d, transparent=%s, holder slots %d)" % (
        c["label"], c["dimA"], c["best"], c["transparent"], c["holder_slots"])


def torus_sampled():
    q, L, d = 3, 5, 2
    sites, N, pows = setup_torus(q, L, d)
    n = len(sites)
    idx = {s: k for k, s in enumerate(sites)}
    cases = [[(0, 1)], [(2, 2)], [(0, 1), (1, 0)], [(0, 1), (0, 4)], [(2, 2), (3, 1)]]
    rows = []
    seed = 12345
    for Es in cases:
        E = [idx[s] for s in Es]
        cA = armA(q, n, pows, N, E)
        nH = n - 1 - len(E)
        laws = [[k] * nH for k in range(q + 1)]
        for _ in range(8):
            asg = []
            for _ in range(nH):
                seed = (1103515245 * seed + 12345) % (2 ** 31)
                asg.append((seed >> 16) % (q + 1))
            laws.append(asg)
        b = armB_all(q, n, pows, N, E, cA["label"] == "sufficient", laws=laws)
        rows.append(dict(geometry="torus", q=q, L=L, d=d, E=[list(s) for s in Es], armA=cA, armB=b,
                         armB_exhaustive=False))
    return rows


def main():
    say("DIST-1 computations (exact unless marked numerical)")
    say("== controls")
    k_hel()
    k_spek()
    k_cont()
    k_nonlin()
    k_bb()
    k_site()
    say("== D0 exhaustive check: ring, q = 3, R = {0} prepared on every ordered pair of distinct cosets "
        "of its pair, E = {1} free, rest fixed, every holder set in the rest, every time in the period")
    d0 = []
    for L in (4, 5, 6):
        npairs, nprot, bp, bh = d0_check(3, L)
        say("  L=%d: %d preparation pairs, %d protocols; protocols whose region is not a single cut "
            "with a, b in {0} u {3^-k}: %d; pairs whose native region is not the single cut "
            "(min a, min b): %d" % (L, npairs, nprot, bp, bh))
        d0.append(dict(L=L, pairs=npairs, protocols=nprot, bad_protocols=bp, bad_hulls=bh))
    say("== D1 ring (R = {0}; E of size 1 and 2 in every position; holder = complement of R u E)")
    rows = []
    for q, L in ((3, 4), (3, 6), (5, 4), (5, 6), (3, 8), (5, 8)):
        rr = ring_rows(q, L, with_B=(L <= 6))
        for r in rr:
            say("  ring q=%d L=%d E=%s | arm A: %s | arm B: %s" % (
                q, L, r["E"], fmtA(r["armA"]),
                fmtB(r["armB"]) if "armB" in r else "not in this script"))
        rows += rr
    say("== D1 torus q=3 d=2 L=5, five hidden-region positions; arm B on the 4 uniform-line laws and "
        "8 fixed pseudo-random laws (not exhaustive)")
    tr = torus_sampled()
    for r in tr:
        say("  torus E=%s | arm A: %s | arm B (%d laws): %s" % (r["E"], fmtA(r["armA"]), r["armB"]["laws"],
                                                               fmtB(r["armB"])))
    rows += tr
    out = dict(controls=RESULTS, d0=d0, d1=rows)
    with open("dist1_main.json", "w") as fh:
        json.dump(out, fh, indent=1, sort_keys=True)
        fh.write("\n")
    say("wrote dist1_main.json")


if __name__ == "__main__":
    main()
