#!/usr/bin/env python3
"""ENERGY-INV (#873), stage S4 part 2: E1 at the PLAN §4.2 bounds, and E2 where a T2 density is found.

Standard library only. Exact integer, rational (fractions.Fraction) or mod-P arithmetic;
no floating point. Deterministic: every random choice uses a recorded seed.
Run: python3 -I e1_bounds.py    (exit status 0 iff every E1/E2 result agrees with D1/D3)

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
    print(f"[{'AGREE' if ok else 'DIFFER'}] {name}: {detail}", flush=True)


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
    rT = rank_exact(T)
    rK = rank_exact(K)
    target = n - rK   # rank_P(rows) cannot exceed this, since K lies in the null space (D1, CHECKPOINT-S4-PART1)
    basis = ModPBasis(n)
    stopped = None
    seen = set()
    nstates = 0
    modes = []
    bad_gen = 0
    for L in Ls:
        torus = Torus(d, L)
        rule = make_rule(torus)
        if stopped is not None:
            modes.append(f"L={L}:skipped(saturated)")
            continue
        mode, cnt, it = state_iter(torus, k, max(4 * n, 200), seed + L)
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
            if basis.rank == target:
                stopped = f"L={L} after {nstates} states"
                break
    rP = basis.rank
    return {
        "label": label, "n": n, "rank_rows_modP": rP, "rank_T": rT, "rank_K": rK,
        "unique_rows": len(seen), "states": nstates, "modes": ";".join(modes),
        "known_violations": bad_gen,
        # certificate: nullity over Q <= n - rP, and K lies in the null space
        "certified": (bad_gen == 0 and rP + rK == n),
        "nontrivial": rK - rT,
        "saturated_at": stopped,
    }


def fmt(res):
    keys = ["n", "rank_rows_modP", "rank_T", "rank_K", "unique_rows", "states", "known_violations",
            "certified", "nontrivial", "saturated_at", "modes"]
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
# E1 at the PLAN §4.2 bounds
# ----------------------------------------------------------------------------------------

def d1_prediction(q, alpha, w):
    """D1 (CHECKPOINT-S4-PART1 §3) for d = 1, prime q, alpha^2 = 1: per mover, q^(w-1) - q^(w-2)
    classes, grouped into orbits of size ord(alpha)."""
    if w < 2:
        return 0
    classes = q ** (w - 1) - q ** (w - 2)
    order = 1 if alpha % q == 1 else 2
    return 2 * classes // order


def alphas_for(d, q):
    s = {1, (q - 1) % q}
    if d % q:
        s.add(pow(d, -1, q))
    return sorted(x for x in s if x % q)


def e1_cases():
    cases = []
    for q in (2, 3, 5):
        for w in (1, 2, 3):
            if q == 5 and w > 2:
                continue
            for alpha in alphas_for(1, q):
                cases.append((1, q, alpha, (w,), list(range(w + 3, w + 7))))
    for q in (2, 3):
        dims_list = [(1, 1), (2, 1), (2, 2)] if q == 2 else [(1, 1), (2, 1)]
        for dims in dims_list:
            for alpha in alphas_for(2, q):
                cases.append((2, q, alpha, dims, [5, 6]))
    for q in (2, 3, 5):
        dims_list = [(1, 1, 1)] + ([(2, 1, 1), (2, 2, 1)] if q == 2 else [])
        for dims in dims_list:
            for alpha in alphas_for(3, q):
                cases.append((3, q, alpha, dims, [5]))
    return cases


def run_e1():
    found = []
    allok = True
    for idx, (d, q, alpha, dims, Ls) in enumerate(e1_cases()):
        k = q * q
        known = mover_densities(q, alpha, dims[0]) if d == 1 else []
        seed = SEED0 + 3000 + 100 * idx
        res = e1_run(lambda t, q=q, alpha=alpha: SecondOrder(t, q, alpha), dims, k, Ls, d, seed, known=known)
        if d == 1:
            pred = d1_prediction(q, alpha, dims[0])
            outcome = "COUNT-CERTIFIED" if res["certified"] else "NOT-CERTIFIED"
            agree = res["certified"] and res["nontrivial"] == pred
            note = f"D1 prediction {pred}; E1 {outcome} nontrivial={res['nontrivial'] if res['certified'] else '?'}"
            if res["certified"] and res["nontrivial"] > 0:
                found.append((q, alpha, dims[0]))
        else:
            outcome = "NONE-AT-RANGE" if res["certified"] else "CANDIDATE (surplus <= %d)" % (
                res["n"] - res["rank_rows_modP"] - res["rank_T"])
            agree = res["certified"] and res["nontrivial"] == 0
            note = f"D3 prediction 0; E1 {outcome}"
        allok &= agree
        report(f"E1 d={d} q={q} alpha={alpha} W={dims}", agree,
               f"{note}; seed base {seed}; " + fmt(res))
    return found, allok


# ----------------------------------------------------------------------------------------
# E2 for the T2 densities found (d = 1 only): explicit mover currents, and one exact solve
# ----------------------------------------------------------------------------------------

def mover_orbits(q, alpha, m):
    orbits = {}
    for c in itertools.product(range(q), repeat=m):
        orb = [c]
        x = c
        while True:
            x = tuple((alpha * y) % q for y in x)
            if x == c:
                break
            orb.append(x)
        orbits[min(orb)] = frozenset(orb)
    return list(orbits.values())


def e2_explicit(found):
    """For every alpha-invariant indicator G of an a-window or b-window of length m = w - 1:
    rho_z = G(a_z..a_(z+m-1)) has current J_z = -G(a_(z+1)..a_(z+m)); rho_z = G(b_z..) has J_z = G(b_z..).
    Checked exactly on random states."""
    ok = True
    total = 0
    for i, (q, alpha, w) in enumerate(found):
        m = w - 1
        rng = random.Random(SEED0 + 5000 + i)
        for L in range(w + 3, w + 7):
            t = Torus(1, L)
            r = SecondOrder(t, q, alpha)
            for _ in range(20):
                u = [rng.randrange(q) for _ in range(L)]
                v = [rng.randrange(q) for _ in range(L)]
                u2, v2 = r.step_uv(u, v)
                A0 = [(u[z] - alpha * v[(z + 1) % L]) % q for z in range(L)]
                B0 = [(u[(z + 1) % L] - alpha * v[z]) % q for z in range(L)]
                A1 = [(u2[z] - alpha * v2[(z + 1) % L]) % q for z in range(L)]
                B1 = [(u2[(z + 1) % L] - alpha * v2[z]) % q for z in range(L)]

                def win(x, z):
                    return tuple(x[(z + j) % L] for j in range(m))
                for orb in mover_orbits(q, alpha, m):
                    G = lambda c: 1 if c in orb else 0
                    for z in range(L):
                        da = G(win(A1, z)) - G(win(A0, z))
                        Ja = -G(win(A0, z + 1))
                        Jam = -G(win(A0, z))
                        db = G(win(B1, z)) - G(win(B0, z))
                        Jb = G(win(B0, z))
                        Jbm = G(win(B0, z - 1))
                        if da != -(Ja - Jam) or db != -(Jb - Jbm):
                            ok = False
                        total += 1
    report("E2 explicit mover currents (d = 1)", ok,
           f"{len(found)} (q, alpha, w) cases with T2 densities; {total} site checks; seeds {SEED0 + 5000}+i")
    return ok


def e2_solve():
    """Exact linear solve over Q for d = 1, q = 2, alpha = 1, w = 2: rho = [a_0 = 1] (N_L density) and
    rho = [b_0 = 1] (N_R density), with J on 3 sites (range r + 1)."""
    q, alpha, k = 2, 1, 4
    ok = True
    details = []
    for name, sel in (("N_L", 0), ("N_R", 1)):
        def rho(sym, z, L):
            u = [s // q for s in sym]
            v = [s % q for s in sym]
            if sel == 0:
                return (u[z] - alpha * v[(z + 1) % L]) % q
            return (u[(z + 1) % L] - alpha * v[z]) % q
        rows = {}
        for L in range(4, 8):
            t = Torus(1, L)
            r = SecondOrder(t, q, alpha)
            for s in all_states(t, k):
                s = list(s)
                s2 = r.step(s)
                for z in range(L):
                    jz = (s[z] * k + s[(z + 1) % L]) * k + s[(z + 2) % L]
                    jm = (s[(z - 1) % L] * k + s[z]) * k + s[(z + 1) % L]
                    row = {}
                    row[jz] = row.get(jz, 0) + 1
                    row[jm] = row.get(jm, 0) - 1
                    rhs = -(rho(s2, z, L) - rho(s, z, L))
                    key = (tuple(sorted((a, b) for a, b in row.items() if b)), rhs)
                    rows[key] = True
        uniq = list(rows)
        # choose an independent subset (mod P on augmented rows), solve it exactly, verify on all rows
        nvar = k ** 3
        basis = ModPBasis(nvar + 1)
        chosen = []
        for key, rhs in uniq:
            vec = [0] * (nvar + 1)
            for a, b in key:
                vec[a] = b
            vec[nvar] = rhs
            if basis.add(vec):
                chosen.append((key, rhs))
        sys_rows = []
        for key, rhs in chosen:
            vec = [Fraction(0)] * nvar
            for a, b in key:
                vec[a] = Fraction(b)
            sys_rows.append((vec, Fraction(rhs)))
        sol, nulldim = solve_exact(sys_rows, nvar)
        good = sol is not None and all(sum(b * sol[a] for a, b in key) == rhs for key, rhs in uniq)
        ok &= good
        details.append(f"{name}: unique equations={len(uniq)}, independent={len(chosen)}, solution found and "
                       f"verified on all={good}, null space of the chosen system={nulldim}")
    report("E2 exact solve (d = 1, q = 2, alpha = 1, w = 2)", ok, "; ".join(details))
    return ok


def solve_exact(rows, n):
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


def main():
    print(f"ENERGY-INV S4 part 2: E1 at the PLAN §4.2 bounds. P = 2^61-1 = {P}; base seed {SEED0}; "
          f"exhaustive bound {EXHAUSTIVE_MAX}; sampled tori use max(4n, 200) states")
    found, _ = run_e1()
    if found:
        e2_explicit(found)
        e2_solve()
    nfail = sum(1 for _, ok in RESULTS if not ok)
    print(f"SUMMARY: {len(RESULTS) - nfail} agree, {nfail} differ; d = 1 cases with T2 densities: {len(found)}")
    sys.exit(1 if nfail else 0)


if __name__ == "__main__":
    main()
