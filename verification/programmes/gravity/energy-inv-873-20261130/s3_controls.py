#!/usr/bin/env python3
"""ENERGY-INV (#873), stage S3: Lemma P sanity check and the controls of PLAN §5.

Standard library only. Exact integer, rational (fractions.Fraction) or mod-P arithmetic;
no floating point. Deterministic: every random choice uses a recorded seed.
Run: python3 -I s3_controls.py    (exit status 0 iff every control passes)

Conventions (PLAN §2.1, SM:296): phase-space state (u, v) = (x(t-1), x(t)) over Z/qZ,
F(u, v) = (v, A v - u), A = alpha * sum_j (T_j + T_j^-1) on the torus (Z/L)^d. The torus
dynamics is the rule restricted to L-periodic configurations, so for L <= 2 a neighbour is
counted with multiplicity. A density on a box window W is a function of the window's site
symbols; for the second-order rule the site symbol is u*q + v.
"""
import itertools
import random
import sys
from fractions import Fraction

P = (1 << 61) - 1          # prime modulus for rank lower bounds
SEED0 = 20261130           # base seed; each use adds a fixed offset, printed with the result
EXHAUSTIVE_MAX = 4_000_000 # exhaustive when the number of torus states is at most this

RESULTS = []


def report(name, ok, detail):
    RESULTS.append((name, ok))
    print(f"[{'PASS' if ok else 'FAIL'}] {name}: {detail}", flush=True)


# ----------------------------------------------------------------------------------------
# Tori, rules and windows
# ----------------------------------------------------------------------------------------

class Torus:
    def __init__(self, d, L):
        self.d, self.L = d, L
        self.sites = list(itertools.product(range(L), repeat=d))
        self.index = {s: i for i, s in enumerate(self.sites)}
        self.N = len(self.sites)
        # nbrs[i] lists the 2d neighbours of site i, with multiplicity
        self.nbrs = []
        for s in self.sites:
            row = []
            for j in range(d):
                for e in (1, -1):
                    t = list(s)
                    t[j] = (t[j] + e) % L
                    row.append(self.index[tuple(t)])
            self.nbrs.append(row)

    def shift(self, i, off):
        s = self.sites[i]
        return self.index[tuple((s[j] + off[j]) % self.L for j in range(self.d))]


class SecondOrder:
    """F(u, v) = (v, A v - u) mod q with A = alpha * nearest-neighbour sum, or a custom A."""

    def __init__(self, torus, q, alpha, custom_A=None):
        self.t, self.q, self.alpha = torus, q, alpha
        self.k = q * q
        self.custom_A = custom_A

    def Av(self, v):
        if self.custom_A is not None:
            return self.custom_A(self.t, v)
        return [self.alpha * sum(v[j] for j in self.t.nbrs[i]) for i in range(self.t.N)]

    def step_uv(self, u, v):
        q = self.q
        av = self.Av(v)
        return list(v), [(av[i] - u[i]) % q for i in range(self.t.N)]

    def symbols(self, u, v):
        q = self.q
        return [u[i] * q + v[i] for i in range(self.t.N)]

    def decode(self, sym):
        q = self.q
        return [s // q for s in sym], [s % q for s in sym]

    def step(self, sym):
        u, v = self.decode(sym)
        u2, v2 = self.step_uv(u, v)
        return self.symbols(u2, v2)


class FirstOrder:
    def __init__(self, torus, k, local):
        self.t, self.k, self.local = torus, k, local

    def step(self, sym):
        t = self.t
        return [self.local(sym[t.shift(i, (-1,))], sym[i], sym[t.shift(i, (1,))]) for i in range(t.N)]


def rule184(l, c, r):
    if c == 1:
        return 1 if r == 1 else 0
    return 1 if l == 1 else 0


class PermutationRule:
    """A seeded bijection of the torus state set, with no locality."""

    def __init__(self, torus, k, seed):
        self.t, self.k = torus, k
        n = k ** torus.N
        perm = list(range(n))
        random.Random(seed).shuffle(perm)
        self.perm = perm

    def step(self, sym):
        idx = 0
        for s in sym:
            idx = idx * self.k + s
        j = self.perm[idx]
        out = []
        for _ in range(self.t.N):
            out.append(j % self.k)
            j //= self.k
        return out[::-1]


def box_offsets(dims):
    return list(itertools.product(*[range(w) for w in dims]))


def pattern_index(sym, torus, site, offsets, k):
    idx = 0
    for off in offsets:
        idx = idx * k + sym[torus.shift(site, off)]
    return idx


def pattern_counts(sym, torus, offsets, k):
    c = {}
    for i in range(torus.N):
        p = pattern_index(sym, torus, i, offsets, k)
        c[p] = c.get(p, 0) + 1
    return c


def all_states(torus, k):
    return itertools.product(range(k), repeat=torus.N)


def state_iter(torus, k, nsample, seed):
    """Exhaustive if k^N <= EXHAUSTIVE_MAX, else nsample seeded uniform states."""
    total = k ** torus.N
    if total <= EXHAUSTIVE_MAX:
        return ("exhaustive", total, (list(s) for s in all_states(torus, k)))
    rng = random.Random(seed)
    return ("sampled", nsample, ([rng.randrange(k) for _ in range(torus.N)] for _ in range(nsample)))


# ----------------------------------------------------------------------------------------
# Linear algebra: rank mod P (lower bound for rank over Q) and exact rank over Q (Fraction)
# ----------------------------------------------------------------------------------------

class ModPBasis:
    def __init__(self, n):
        self.n, self.rows, self.pivots = n, [], []

    def add(self, vec):
        v = [x % P for x in vec]
        for piv, row in zip(self.pivots, self.rows):
            c = v[piv]
            if c:
                for j in range(self.n):
                    if row[j]:
                        v[j] = (v[j] - c * row[j]) % P
        for j in range(self.n):
            if v[j]:
                inv = pow(v[j], P - 2, P)
                v = [(x * inv) % P for x in v]
                self.rows.append(v)
                self.pivots.append(j)
                return True
        return False

    @property
    def rank(self):
        return len(self.rows)


def rank_exact(vectors):
    """Exact rank over Q of integer vectors (Gaussian elimination in fractions.Fraction)."""
    rows = []   # list of (pivot, row) with row[pivot] == 1
    for v in vectors:
        w = [Fraction(x) for x in v]
        for piv, row in rows:
            c = w[piv]
            if c:
                w = [a - c * b for a, b in zip(w, row)]
        for j, x in enumerate(w):
            if x:
                rows.append((j, [a / x for a in w]))
                break
    return len(rows)


# ----------------------------------------------------------------------------------------
# E1: conserved densities on a box window
# ----------------------------------------------------------------------------------------

def trivial_generators(dims, k):
    """Constant plus coboundaries g o sigma_j - g, g on the box with dims[j] - 1 in direction j
    (PLAN §2.2). Returned as integer vectors over window patterns."""
    offs = box_offsets(dims)
    n = k ** len(offs)
    gens = [[1] * n]
    pats = list(itertools.product(range(k), repeat=len(offs)))
    for j in range(len(dims)):
        if dims[j] < 2:
            continue
        sub = list(dims)
        sub[j] -= 1
        soffs = box_offsets(sub)
        pos0 = [offs.index(o) for o in soffs]
        pos1 = [offs.index(tuple(o[i] + (1 if i == j else 0) for i in range(len(o)))) for o in soffs]
        m = k ** len(soffs)
        for g in range(m):
            vec = [0] * n
            for pi, pat in enumerate(pats):
                g1 = 0
                g0 = 0
                for a, b in zip(pos1, pos0):
                    g1 = g1 * k + pat[a]
                    g0 = g0 * k + pat[b]
                vec[pi] = (1 if g1 == g else 0) - (1 if g0 == g else 0)
            gens.append(vec)
    return gens


def e1_run(make_rule, dims, k, Ls, d, seed, known=None, label=""):
    """Return a dict with the exact certificate data. make_rule(torus) builds the rule.
    known: extra explicit integer densities expected to be conserved."""
    offs = box_offsets(dims)
    n = k ** len(offs)
    T = trivial_generators(dims, k)
    K = T + (known or [])
    basis = ModPBasis(n)
    seen = set()
    nstates = 0
    modes = []
    bad_gen = 0
    for L in Ls:
        torus = Torus(d, L)
        rule = make_rule(torus)
        mode, cnt, it = state_iter(torus, k, 4 * n, seed + L)
        modes.append(f"L={L}:{mode}:{cnt}")
        win = [[torus.shift(i, off) for off in offs] for i in range(torus.N)]

        def counts(sym):
            c = {}
            for ws in win:
                p = 0
                for x in ws:
                    p = p * k + sym[x]
                c[p] = c.get(p, 0) + 1
            return c
        for s in it:
            nstates += 1
            c0 = counts(s)
            c1 = counts(rule.step(s))
            row = {}
            for p, c in c1.items():
                row[p] = row.get(p, 0) + c
            for p, c in c0.items():
                row[p] = row.get(p, 0) - c
            key = tuple(sorted((p, c) for p, c in row.items() if c))
            if key in seen:
                continue
            seen.add(key)
            for g in K:
                if sum(g[p] * c for p, c in key) != 0:
                    bad_gen += 1
            vec = [0] * n
            for p, c in key:
                vec[p] = c
            basis.add(vec)
    rT = rank_exact(T)
    rK = rank_exact(K)
    rP = basis.rank
    return {
        "label": label, "n": n, "rank_rows_modP": rP, "rank_T": rT, "rank_K": rK,
        "unique_rows": len(seen), "states": nstates, "modes": ";".join(modes),
        "known_violations": bad_gen,
        # certificate: nullity over Q <= n - rP, and K lies in the null space
        "certified": (bad_gen == 0 and rP + rK == n),
        "nontrivial": rK - rT,
    }


def fmt(res):
    keys = ["n", "rank_rows_modP", "rank_T", "rank_K", "unique_rows", "states", "known_violations",
            "certified", "nontrivial", "modes"]
    return " ".join(f"{k}={res[k]}" for k in keys)


# ----------------------------------------------------------------------------------------
# Movers (d = 1): a_z = u_z - alpha v_{z+1}, b_z = u_{z+1} - alpha v_z (SM:296 convention)
# ----------------------------------------------------------------------------------------

def mover_densities(q, alpha, w):
    """Integer densities on a window of w sites (site symbol u*q+v) that are functions of the
    a-pattern alone or the b-pattern alone, invariant under c -> alpha*c. Window positions 0..w-1."""
    k = q * q
    pats = list(itertools.product(range(k), repeat=w))
    m = w - 1
    if m <= 0:
        return []
    # orbits of vectors c in (Z/q)^m under scalar multiplication by alpha
    orbits = {}
    for c in itertools.product(range(q), repeat=m):
        orb = [c]
        x = c
        while True:
            x = tuple((alpha * y) % q for y in x)
            if x == c:
                break
            orb.append(x)
        key = min(orb)
        orbits[key] = set(orb)
    out = []
    for kind in ("a", "b"):
        for orb in orbits.values():
            vec = []
            for pat in pats:
                u = [s // q for s in pat]
                v = [s % q for s in pat]
                if kind == "a":
                    c = tuple((u[z] - alpha * v[z + 1]) % q for z in range(m))
                else:
                    c = tuple((u[z + 1] - alpha * v[z]) % q for z in range(m))
                vec.append(1 if c in orb else 0)
            out.append(vec)
    return out


# ----------------------------------------------------------------------------------------
# Lemma P sanity check (the proof is in CHECKPOINT-S3 §1; this is an exact spot check)
# ----------------------------------------------------------------------------------------

def check_lemma_p():
    ok = True
    rng = random.Random(SEED0 + 1)
    trials = 0
    for d, L, kk, q, alpha in [(1, 3, 2, 3, 1), (1, 4, 3, 2, 1), (2, 2, 2, 3, 1), (2, 3, 2, 5, 2), (3, 2, 2, 3, 1)]:
        tL = Torus(d, L)
        tK = Torus(d, L * kk)
        rL = SecondOrder(tL, q, alpha)
        rK = SecondOrder(tK, q, alpha)
        k = q * q
        dims = tuple([2] + [1] * (d - 1))
        offs = box_offsets(dims)
        n = k ** len(offs)
        for _ in range(20):
            trials += 1
            dens = [rng.randrange(-5, 6) for _ in range(n)]
            s = [rng.randrange(k) for _ in range(tL.N)]
            lift = [s[tL.index[tuple(x % L for x in site)]] for site in tK.sites]
            totL = sum(dens[p] * c for p, c in pattern_counts(s, tL, offs, k).items())
            totK = sum(dens[p] * c for p, c in pattern_counts(lift, tK, offs, k).items())
            if totK != (kk ** d) * totL:
                ok = False
            sL = rL.step(s)
            sK = rK.step(lift)
            liftF = [sL[tL.index[tuple(x % L for x in site)]] for site in tK.sites]
            if sK != liftF:
                ok = False
    report("LEMMA-P (spot check)", ok,
           f"{trials} trials (seed {SEED0 + 1}): total on kL-torus = k^d * total on L-torus, and F commutes with lifting")


# ----------------------------------------------------------------------------------------
# Controls
# ----------------------------------------------------------------------------------------

def c_n():
    # d = 1: the trivial dimension is k^(w-1) for w >= 2 and 1 for w = 1 (CHECKPOINT-S3 §2)
    ok = True
    details = []
    for q, w in [(2, 1), (2, 2), (2, 3), (3, 2)]:
        k = q * q
        rT = rank_exact(trivial_generators((w,), k))
        exp = 1 if w == 1 else k ** (w - 1)
        details.append(f"d=1 q={q} w={w}: rank_T={rT} formula={exp}")
        ok &= (rT == exp)
    # independent count (character form of the trivial-space lemma, CHECKPOINT-S2 §3.4): the space of
    # densities with constant total has dimension n minus the number of nonzero translation classes of
    # character patterns on W, i.e. patterns whose support meets the face x_j = 0 for every j
    for d, q, dims in [(1, 2, (1,)), (1, 2, (2,)), (1, 2, (3,)), (1, 3, (2,)), (2, 2, (2, 1)), (2, 2, (2, 2)),
                       (3, 2, (2, 1, 1)), (2, 3, (2, 1))]:
        k = q * q
        offs = box_offsets(dims)
        n = k ** len(offs)
        rT = rank_exact(trivial_generators(dims, k))
        classes = 0
        for pat in itertools.product(range(k), repeat=len(offs)):
            if all(any(pat[i] and offs[i][j] == 0 for i in range(len(offs))) for j in range(d)):
                classes += 1
        details.append(f"d={d} q={q} W={dims}: rank_T={rT} n-classes={n - classes}")
        ok &= (rT == n - classes)
    # every trivial generator is conserved on sampled tori (checked inside E1 as known_violations)
    res = e1_run(lambda t: SecondOrder(t, 2, 1), (2, 2), 4, [5], 2, SEED0 + 10, label="C-N d=2")
    details.append(f"d=2 q=2 W=(2,2) L=5: trivial violations={res['known_violations']} rank_T={res['rank_T']}")
    ok &= res["known_violations"] == 0
    report("C-N", ok, "; ".join(details))


def c_pos_1():
    ok = True
    # mover relation a'_z = alpha a_{z+1}, b'_z = alpha b_{z-1}, on random states
    rng = random.Random(SEED0 + 20)
    rel_ok = True
    for q, alpha in [(2, 1), (3, 1), (3, 2), (5, 4), (7, 6), (5, 1)]:
        for L in range(3, 9):
            t = Torus(1, L)
            r = SecondOrder(t, q, alpha)
            for _ in range(30):
                u = [rng.randrange(q) for _ in range(L)]
                v = [rng.randrange(q) for _ in range(L)]
                u2, v2 = r.step_uv(u, v)
                for z in range(L):
                    a = lambda uu, vv, zz: (uu[zz % L] - alpha * vv[(zz + 1) % L]) % q
                    b = lambda uu, vv, zz: (uu[(zz + 1) % L] - alpha * vv[zz % L]) % q
                    if a(u2, v2, z) != (alpha * a(u, v, z + 1)) % q:
                        rel_ok = False
                    if b(u2, v2, z) != (alpha * b(u, v, z - 1)) % q:
                        rel_ok = False
    report("C-POS-1 (relation)", rel_ok,
           f"a'_z = alpha a_(z+1), b'_z = alpha b_(z-1) on 30 random states per (q, alpha, L), L=3..8, (q,alpha) in "
           f"(2,1),(3,1),(3,2),(5,4),(7,6),(5,1) [alpha^2=1 except (5,1) has alpha=1]; seed {SEED0 + 20}")
    ok &= rel_ok
    cases = [(2, 1, 1, 0), (2, 1, 2, 2), (2, 1, 3, 4), (3, 1, 2, 4), (3, 2, 2, 2)]
    for q, alpha, w, expected in cases:
        k = q * q
        Ls = list(range(w + 3, w + 7))
        res = e1_run(lambda t, q=q, alpha=alpha: SecondOrder(t, q, alpha), (w,), k, Ls, 1,
                     SEED0 + 100 + 10 * q + alpha, known=mover_densities(q, alpha, w))
        good = res["certified"] and res["nontrivial"] == expected
        report(f"C-POS-1 q={q} alpha={alpha} w={w}", good, f"expected nontrivial={expected}; " + fmt(res))
        ok &= good
    return ok


def c_pos_2():
    k = 2
    w = 2
    xdens = [0, 0, 1, 1]  # rho = x at the first window site (patterns (x0,x1) in base 2)
    res = e1_run(lambda t: FirstOrder(t, 2, rule184), (w,), k, list(range(4, 9)), 1, SEED0 + 200,
                 known=[xdens])
    good = res["certified"] and res["rank_K"] == 3 and res["nontrivial"] == 1
    report("C-POS-2 (E1, rule 184)", good, "expected conserved dim 3, nontrivial 1; " + fmt(res))
    # E2: solve rho_z(Fs) - rho_z(s) + J(win_z) - J(win_(z-1)) = 0 with J on 3 sites, exactly over Q
    rows = []
    for L in range(4, 9):
        t = Torus(1, L)
        r = FirstOrder(t, 2, rule184)
        for s in all_states(t, 2):
            s = list(s)
            s2 = r.step(s)
            for z in range(L):
                row = [Fraction(0)] * 8
                jz = s[z] * 4 + s[(z + 1) % L] * 2 + s[(z + 2) % L]
                jm = s[(z - 1) % L] * 4 + s[z] * 2 + s[(z + 1) % L]
                row[jz] += 1
                row[jm] -= 1
                rhs = -(s2[z] - s[z])
                rows.append((row, Fraction(rhs)))
    sol, nulldim = solve_exact(rows, 8)
    ok2 = sol is not None
    if ok2:
        for row, rhs in rows:
            if sum(a * b for a, b in zip(row, sol)) != rhs:
                ok2 = False
                break
    expected_J = [Fraction(((p >> 2) & 1) * (1 - ((p >> 1) & 1))) for p in range(8)]
    # the known flux J_z = x_z (1 - x_(z+1)) must also solve the system
    ok3 = all(sum(a * b for a, b in zip(row, expected_J)) == rhs for row, rhs in rows)
    report("C-POS-2 (E2, rule 184)", ok2 and ok3,
           f"exact solve over Q: solution found={sol is not None}, nullspace dim={nulldim} (range-2 current, "
           f"non-uniqueness: constants and any other null directions), known flux x_z(1-x_(z+1)) satisfies all "
           f"{len(rows)} equations={ok3}; solution={[str(x) for x in sol] if sol else None}")
    return good and ok2 and ok3


def solve_exact(rows, n):
    """Gauss-Jordan over Q. Returns (one solution or None, nullspace dimension)."""
    M = [r[:] + [b] for r, b in rows]
    piv_cols = []
    r = 0
    for c in range(n):
        piv = None
        for i in range(r, len(M)):
            if M[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        pv = M[r][c]
        M[r] = [x / pv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv_cols.append(c)
        r += 1
    for i in range(r, len(M)):
        if M[i][n] != 0:
            return None, n - r
    sol = [Fraction(0)] * n
    for i, c in enumerate(piv_cols):
        sol[c] = M[i][n]
    return sol, n - r


def c_pos_3():
    class Shift:
        def __init__(self, t):
            self.t = t

        def step(self, sym):
            return [sym[self.t.shift(i, (1,))] for i in range(self.t.N)]
    res = e1_run(lambda t: Shift(t), (2,), 4, [5, 6], 1, SEED0 + 300)
    good = res["rank_rows_modP"] == 0 and res["unique_rows"] == 1
    report("C-POS-3", good, "translation: every density conserved (all rows zero); " + fmt(res))
    return good


def c_neg_1():
    res = e1_run(lambda t: SecondOrder(t, 2, 1), (1,), 4, list(range(4, 8)), 1, SEED0 + 400)
    good = res["certified"] and res["nontrivial"] == 0
    # hand-derivation facts, checked exactly at L = 7
    t = Torus(1, 7)
    r = SecondOrder(t, 2, 1)
    e0 = [1 if i == 0 else 0 for i in range(7)]
    z = [0] * 7

    def counts(u, v):
        return (sum(u), sum(v), sum(1 for i in range(7) if u[i] and v[i]))
    f1 = counts(*r.step_uv(z, e0))   # from (0, e0): N_u 0->1, N_v 1->2
    f2 = counts(*r.step_uv(e0, z))   # from (e0, 0): N_u 1->0, N_v 0->1
    u1, v1 = r.step_uv(e0, e0)
    u2, v2 = r.step_uv(u1, v1)
    f3 = (counts(e0, e0)[2], counts(u2, v2)[2])
    hand = (f1 == (1, 2, 0) and f2 == (0, 1, 0) and f3 == (1, 3))
    report("C-NEG-1 (E1 part)", good and hand,
           f"E1: {fmt(res)}; hand facts: (0,e0)->(N_u,N_v,N_uv)={f1} (expect (1,2,0)); (e0,0)->{f2} "
           f"(expect (0,1,0)); (e0,e0): N_uv {f3[0]} -> {f3[1]} in two steps (expect 1 -> 3). D1 part at S4")
    return good and hand


def c_neg_2():
    ok = True
    for w in (1, 2):
        res = e1_run(lambda t: PermutationRule(t, 4, SEED0 + 500), (w,), 4, [6], 1, SEED0 + 510)
        good = res["certified"] and res["nontrivial"] == 0
        report(f"C-NEG-2 w={w}", good, f"seeded bijection (seed {SEED0 + 500}) of the 4^6 states of the L=6 "
                                        f"ring; " + fmt(res))
        ok &= good
    return ok


def c_mod():
    rng = random.Random(SEED0 + 600)
    ok = True
    count = 0

    def dot(x, y):
        return sum(a * b for a, b in zip(x, y))

    for d, Ls in [(1, [3, 4, 5, 6]), (2, [3, 4]), (3, [3])]:
        for q in (2, 3, 5, 7):
            alphas = {1}
            if d % q != 0:
                alphas.add(pow(d, -1, q))
            for alpha in sorted(alphas):
                for L in Ls:
                    t = Torus(d, L)
                    r = SecondOrder(t, q, alpha)

                    def B(x):  # sum_j (T_j + T_j^-1)
                        return [sum(x[j] for j in t.nbrs[i]) for i in range(t.N)]

                    def C(x):  # sum_j (T_j - T_j^-1)
                        out = []
                        for i in range(t.N):
                            s = 0
                            for jj, j in enumerate(t.nbrs[i]):
                                s += x[j] if jj % 2 == 0 else -x[j]
                            out.append(s)
                        return out

                    def inv(u, v):
                        av = r.Av(v)
                        E = (dot(u, u) + dot(v, v) - dot(u, av)) % q
                        QB = (dot(u, B(u)) + dot(v, B(v)) - dot(u, B(av))) % q
                        PC = (dot(u, C(v)) - dot(v, C(u))) % q
                        return E, QB, PC
                    for _ in range(25):
                        u = [rng.randrange(q) for _ in range(t.N)]
                        v = [rng.randrange(q) for _ in range(t.N)]
                        count += 1
                        if inv(u, v) != inv(*r.step_uv(u, v)):
                            ok = False
    # countercontrol: (A v)_i = v_(i+1) at d = 1, q = 2, L = 3 must violate E mod q
    t = Torus(1, 3)
    asym = SecondOrder(t, 2, 1, custom_A=lambda tt, v: [v[(i + 1) % 3] for i in range(3)])
    viol = 0
    for s in all_states(t, 4):
        u, v = asym.decode(list(s))
        av = asym.Av(v)
        E0 = (dot(u, u) + dot(v, v) - dot(u, av)) % 2
        u2, v2 = asym.step_uv(u, v)
        av2 = asym.Av(v2)
        E1 = (dot(u2, u2) + dot(v2, v2) - dot(u2, av2)) % 2
        viol += (E0 != E1)
    good = ok and viol > 0
    report("C-MOD", good, f"E, Q_B, P_C conserved mod q on {count} random states (seed {SEED0 + 600}; d=1..3, "
                          f"q in 2,3,5,7, alpha in {{1, 1/d}}); asymmetric countercontrol violations={viol} of 64")
    return good


def e_int(u, v, Av):
    return sum(a * a for a in u) + sum(b * b for b in v) - sum(a * b for a, b in zip(u, Av))


def c_lift():
    t = Torus(1, 5)
    r = SecondOrder(t, 3, 1)
    u = [0] * 5
    v = [0, 0, 2, 0, 2]
    E0 = e_int(u, v, r.Av(v))
    u2, v2 = r.step_uv(u, v)
    E1 = e_int(u2, v2, r.Av(v2))
    ok1 = (E0, E1) == (8, 5)
    # alternative convention (Av reduced mod q first) recorded for the nit
    E1alt = e_int(u2, v2, [x % 3 for x in r.Av(v2)])
    ok2 = True
    cons = True
    for L in range(3, 9):
        t = Torus(1, L)
        r = SecondOrder(t, 2, 1)
        for s in all_states(t, 4):
            uu, vv = r.decode(list(s))
            E = e_int(uu, vv, r.Av(vv))
            NL = sum((uu[i] - vv[(i + 1) % L]) % 2 for i in range(L))
            NR = sum((uu[(i + 1) % L] - vv[i]) % 2 for i in range(L))
            if 2 * E != NL + NR:
                ok2 = False
            u3, v3 = r.step_uv(uu, vv)
            if e_int(u3, v3, r.Av(v3)) != E:
                cons = False
    report("C-LIFT", ok1 and ok2 and cons,
           f"q=3 witness: E {E0} -> {E1} (expect 8 -> 5; with Av reduced mod q first E' = {E1alt}); "
           f"q=2 alpha=1: 2E = N_L + N_R on every state L=3..8: {ok2}; integer E conserved there: {cons}")
    return ok1 and ok2 and cons


def headline(t2_exists, t3, t4):
    """PLAN §7 ladder, rungs 4-5 (rungs 1-3 and 6-8 do not arise for these calibrations)."""
    if t2_exists:
        if t3 == "CURRENT-CONSTRUCTED" and all(t4[c] == "MET" for c in ("T4a", "T4b", "T4c", "T4d")):
            return "EXISTS-PHYSICAL-CANDIDATE"
        return "EXISTS-MATHEMATICAL-ONLY"
    return "NOT-APPLICABLE"


def independent_mod_trivial(states_totals):
    """Given triples (1, Q1, Q2) of totals on one torus, True iff some three are linearly
    independent, i.e. Q2 is not an affine function of Q1 there (exact)."""
    for a, b, c in itertools.combinations(states_totals, 3):
        det = (a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0])
               + a[2] * (b[0] * c[1] - b[1] * c[0]))
        if det != 0:
            return True
    return False


def c_t4_1():
    # T2: integer E conserved (C-LIFT); further independent T2 densities: N_L and N_R at w = 2
    t = Torus(1, 6)
    r = SecondOrder(t, 2, 1)
    rng = random.Random(SEED0 + 700)
    tots = []
    for _ in range(40):
        u = [rng.randrange(2) for _ in range(6)]
        v = [rng.randrange(2) for _ in range(6)]
        NL = sum((u[i] - v[(i + 1) % 6]) % 2 for i in range(6))
        NR = sum((u[(i + 1) % 6] - v[i]) % 2 for i in range(6))
        tots.append((1, NL, NR))
    indep = independent_mod_trivial(tots)
    t4 = {"T4a": "MET", "T4b": "NOT-MET" if indep else "NOT-EVALUATED", "T4c": "MET",
          "T4d": "NOT-EVALUATED"}
    h = headline(True, "NOT-EVALUATED", t4)
    good = indep and t4["T4b"] == "NOT-MET" and h == "EXISTS-MATHEMATICAL-ONLY"
    report("C-T4-1", good, f"N_L, N_R independent modulo trivial on the L=6 ring (seed {SEED0 + 700}): {indep}; "
                           f"T4={t4}; headline={h}")
    return good


def sym_lift(x, q):
    x %= q
    return x - q if x > q // 2 else x


def c_t4_2():
    ok = True
    details = []
    for q in (5, 7):
        rng = random.Random(SEED0 + 800 + q)
        conserved = True
        conserved2 = True
        current_ok = True
        for L in range(3, 9):
            t = Torus(1, L)
            r = SecondOrder(t, q, 1)

            def movers(u, v):
                a = [(u[z] - v[(z + 1) % L]) % q for z in range(L)]
                b = [(u[(z + 1) % L] - v[z]) % q for z in range(L)]
                return a, b

            def two_rho(u, v):  # 2 * rho summed, integer
                a, b = movers(u, v)
                return sum(sym_lift(x, q) ** 2 for x in a) + sum(sym_lift(x, q) ** 2 for x in b)

            def second(u, v):  # l(a_z) l(a_(z+1)), window 3
                a, _ = movers(u, v)
                return sum(sym_lift(a[z], q) * sym_lift(a[(z + 1) % L], q) for z in range(L))
            for _ in range(60):
                u = [rng.randrange(q) for _ in range(L)]
                v = [rng.randrange(q) for _ in range(L)]
                u2, v2 = r.step_uv(u, v)
                if two_rho(u, v) != two_rho(u2, v2):
                    conserved = False
                if second(u, v) != second(u2, v2):
                    conserved2 = False
                # T3: explicit current, J_z = -g(a_(z+1)) + g(b_z) with g = l^2/2 (times 2, integer)
                a, b = movers(u, v)
                a2, b2 = movers(u2, v2)

                def g2(x):
                    return sym_lift(x, q) ** 2
                for z in range(L):
                    lhs = (g2(a2[z]) + g2(b2[z])) - (g2(a[z]) + g2(b[z]))
                    Jz = -g2(a[(z + 1) % L]) + g2(b[z])
                    Jm = -g2(a[z]) + g2(b[(z - 1) % L])
                    if lhs != -(Jz - Jm):
                        current_ok = False
        # independence of the second density modulo trivial and rho, on the L = 6 ring
        L = 6
        tots = []
        for _ in range(40):
            u = [rng.randrange(q) for _ in range(L)]
            v = [rng.randrange(q) for _ in range(L)]
            a = [(u[z] - v[(z + 1) % L]) % q for z in range(L)]
            b = [(u[(z + 1) % L] - v[z]) % q for z in range(L)]
            Q1 = sum(sym_lift(x, q) ** 2 for x in a) + sum(sym_lift(x, q) ** 2 for x in b)
            Q2 = sum(sym_lift(a[z], q) * sym_lift(a[(z + 1) % L], q) for z in range(L))
            tots.append((1, Q1, Q2))
        indep = independent_mod_trivial(tots)
        # T4d: on small-amplitude states (symmetric lifts, no wrap of the differences), the total of rho
        # equals the real wave energy E = u.u + v.v - u.Av at alpha = 1, exactly (mu = 1, lambda = 0)
        t4d = True
        bound = (q - 1) // 4
        for L in range(3, 9):
            for _ in range(60):
                ut = [rng.randint(-bound, bound) for _ in range(L)]
                vt = [rng.randint(-bound, bound) for _ in range(L)]
                av = [vt[(i - 1) % L] + vt[(i + 1) % L] for i in range(L)]
                Ereal = e_int(ut, vt, av)
                u = [x % q for x in ut]
                v = [x % q for x in vt]
                a = [(u[z] - v[(z + 1) % L]) % q for z in range(L)]
                b = [(u[(z + 1) % L] - v[z]) % q for z in range(L)]
                tr = sum(sym_lift(x, q) ** 2 for x in a) + sum(sym_lift(x, q) ** 2 for x in b)
                if Fraction(tr, 2) != Ereal:
                    t4d = False
        t4 = {"T4a": "MET", "T4b": "NOT-MET" if indep else "NOT-EVALUATED", "T4c": "MET",
              "T4d": "MET" if t4d else "NOT-MET"}
        h = headline(conserved, "CURRENT-CONSTRUCTED" if current_ok else "UNDECIDED", t4)
        good = (conserved and conserved2 and current_ok and indep and t4d and t4["T4b"] == "NOT-MET"
                and h == "EXISTS-MATHEMATICAL-ONLY")
        details.append(f"q={q} (seed {SEED0 + 800 + q}): rho conserved={conserved}, l(a_z)l(a_(z+1)) conserved="
                       f"{conserved2}, explicit current verified={current_ok}, independent mod trivial={indep}, "
                       f"T4d identity sum(rho)=E_real on |u|,|v|<={bound}: {t4d}; T4={t4}; headline={h}")
        ok &= good
    report("C-T4-2", ok, " | ".join(details))
    return ok


# Laurent polynomials over F_q as dicts {exponent tuple: coefficient}

def lp_mul(a, b, q):
    out = {}
    for ea, ca in a.items():
        for eb, cb in b.items():
            e = tuple(x + y for x, y in zip(ea, eb))
            out[e] = (out.get(e, 0) + ca * cb) % q
    return {e: c for e, c in out.items() if c}


def lp_add(a, b, q, sb=1):
    out = dict(a)
    for e, c in b.items():
        out[e] = (out.get(e, 0) + sb * c) % q
    return {e: c for e, c in out.items() if c}


def c_d2():
    ok = True
    details = []
    # d = 1, alpha^2 = 1: t^2 - A t + 1 = (t - alpha x)(t - alpha x^-1) as polynomials in t over F_q[x^+-1]
    for q, alpha in [(2, 1), (3, 1), (3, 2), (5, 4), (7, 6)]:
        A = lp_add({(1,): alpha % q}, {(-1,): alpha % q}, q)
        prod_const = lp_mul({(1,): alpha % q}, {(-1,): alpha % q}, q)   # (alpha x)(alpha x^-1)
        sum_roots = lp_add({(1,): alpha % q}, {(-1,): alpha % q}, q)
        good = (prod_const == {(0,): 1}) and (sum_roots == A)
        details.append(f"d=1 q={q} alpha={alpha}: roots alpha*x^(+-1): {good}")
        ok &= good
    # d >= 2: D_n(A) contains x_j^(+-n) with coefficient alpha^n, so >= 2d monomials (n = 1..12)
    for d in (2, 3):
        for q in (2, 3, 5, 7):
            for alpha in sorted({1, (pow(d, -1, q) if d % q else 1)}):
                zero = tuple([0] * d)
                A = {}
                for j in range(d):
                    for e in (1, -1):
                        ex = [0] * d
                        ex[j] = e
                        A = lp_add(A, {tuple(ex): alpha % q}, q)
                Dm1, D0 = {zero: 2 % q} if 2 % q else {}, A
                good = True
                for n in range(1, 13):
                    Dn = D0
                    for j in range(d):
                        for e in (1, -1):
                            ex = [0] * d
                            ex[j] = e * n
                            if Dn.get(tuple(ex), 0) != pow(alpha, n, q):
                                good = False
                    if len(Dn) < 2 * d:
                        good = False
                    Dm1, D0 = D0, lp_add(lp_mul(A, D0, q), Dm1, q, sb=-1)
                details.append(f"d={d} q={q} alpha={alpha}: n=1..12 corners alpha^n and >=2d monomials: {good}")
                ok &= good
    report("C-D2", ok, "; ".join(details))
    return ok


def main():
    print(f"ENERGY-INV S3 controls. P = 2^61-1 = {P}; base seed {SEED0}; exhaustive bound {EXHAUSTIVE_MAX}")
    check_lemma_p()
    c_n()
    c_pos_1()
    c_pos_2()
    c_pos_3()
    c_neg_1()
    c_neg_2()
    c_mod()
    c_lift()
    c_t4_1()
    c_t4_2()
    c_d2()
    nfail = sum(1 for _, ok in RESULTS if not ok)
    print(f"SUMMARY: {len(RESULTS) - nfail} pass, {nfail} fail")
    sys.exit(1 if nfail else 0)


if __name__ == "__main__":
    main()
