"""SPAN-K (#914): retention span of a fixed k-site holder, computed layer (X).

Plan: ../PLAN.md, sections 2, 4 and 5. Exact arithmetic over Z/q (q prime) and exhaustive
enumeration over Z/m; deterministic (fixed seeds); run as `python3 spank.py`, expected output
spank.out.

Setting. n sites, an integer coupling matrix F (n x n, reduced mod q), state (p_m, c_m) per site,
coordinate 2m = p_m and 2m+1 = c_m; one step sends (p_m, c_m) to (c_m, sum_j F[m][j] c_j - p_m)
(the update `leap F`). Every initial state is free. The holder is a set H of k sites and the
target is T = the complement of H (all slots). A span-w record from s is a nonconstant f of T
meeting M1 at s and M2(w) on [s, s + w]; the span sigma is the largest such w over s, -1 when
there is none. With every state free and T the complement of H, the time-0 clauses of M1 hold
for every nonconstant f of T, so (T1, MeasRec.lean) a span-w record from s exists iff some
nonzero functional supported on T's coordinates vanishes on G[s, s+w], the sum of the record
kernels ker(P_H M^t), t in [s, s+w]. Since ker(P_H M^t) is spanned by the columns of M^-t
outside H's coordinates, this is: the T-rows of those columns have rank below 2|T|.

The window kernel G_w = G[0, w] and its stabilization index nu (least w with G_(w+1) = G_w) are
the objects of SK1 (SpanK.lean); dim W_w = 2n - dim G_w.

Windows from s are searched over one period of M (computed); a system whose period exceeds
PERIOD_CAP is not evaluated and is counted as skipped.
"""

import itertools
import random

PERIOD_CAP = 4000
FAILED = []


def check(name, ok, detail=""):
    print(f"  [{'PASS' if ok else 'FAIL'}] {name}" + (f": {detail}" if detail else ""))
    if not ok:
        FAILED.append(name)
    return ok


# ---------------------------------------------------------------- linear algebra over Z/q

class Basis:
    """Incremental row-echelon basis over Z/q; add() returns True when the rank grows."""

    def __init__(self, q):
        self.q, self.rows = q, {}

    def add(self, v):
        q = self.q
        v = [x % q for x in v]
        for piv, r in self.rows.items():
            if v[piv]:
                f = v[piv]
                v = [(a - f * b) % q for a, b in zip(v, r)]
        nz = next((i for i, x in enumerate(v) if x), None)
        if nz is None:
            return False
        inv = pow(v[nz], q - 2, q)
        v = [(x * inv) % q for x in v]
        for piv in list(self.rows):
            r = self.rows[piv]
            if r[nz]:
                f = r[nz]
                self.rows[piv] = [(a - f * b) % q for a, b in zip(r, v)]
        self.rows[nz] = v
        return True

    def rank(self):
        return len(self.rows)


def rank(rows, q):
    b = Basis(q)
    for r in rows:
        b.add(r)
    return b.rank()


def step_matrix(F, q):
    n = len(F)
    M = [[0] * (2 * n) for _ in range(2 * n)]
    for m in range(n):
        M[2 * m][2 * m + 1] = 1
        for j in range(n):
            M[2 * m + 1][2 * j + 1] += F[m][j]
        M[2 * m + 1][2 * m] -= 1
    return [[x % q for x in r] for r in M]


def inv_step_matrix(F, q):
    # inverse step: c = p', p = F p' - c'
    n = len(F)
    Mi = [[0] * (2 * n) for _ in range(2 * n)]
    for m in range(n):
        Mi[2 * m + 1][2 * m] = 1
        for j in range(n):
            Mi[2 * m][2 * j] += F[m][j]
        Mi[2 * m][2 * m + 1] -= 1
    return [[x % q for x in r] for r in Mi]


def matmul(A, B, q):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) % q for j in range(len(B[0]))]
            for i in range(len(A))]


def inv_powers(F, q, cap=PERIOD_CAP):
    """[M^0, M^-1, ..., M^-(P-1)] over one period P, or None when P > cap."""
    Mi = inv_step_matrix(F, q)
    N = len(Mi)
    I = [[int(i == j) for j in range(N)] for i in range(N)]
    P = [I]
    while True:
        nxt = matmul(P[-1], Mi, q)
        if nxt == I:
            return P
        if len(P) >= cap:
            return None
        P.append(nxt)


def coords(sites):
    return [c for m in sites for c in (2 * m, 2 * m + 1)]


class System:
    def __init__(self, F, q, H):
        self.F, self.q, self.n = F, q, len(F)
        self.H = tuple(sorted(H))
        self.k = len(self.H)
        self.Tc = [c for c in range(2 * self.n) if c not in coords(self.H)]
        self.pows = inv_powers(F, q)

    def kernel_cols(self, t):
        """Columns of M^-t outside H's coordinates (a spanning set of ker P_H M^t)."""
        A = self.pows[t % len(self.pows)]
        return [[A[r][c] for r in range(2 * self.n)] for c in self.Tc]

    def chain(self):
        """dims of G_w for w = 0, 1, ... until stable; returns (nu, [dim W_w], dim W_inf)."""
        b, dimsW, w = Basis(self.q), [], 0
        while True:
            for v in self.kernel_cols(w):
                b.add(v)
            dimsW.append(2 * self.n - b.rank())
            if w > 0 and dimsW[-1] == dimsW[-2]:
                return w - 1, dimsW[:-1], dimsW[-1]
            w += 1

    def span_from(self, s):
        """Largest d with a record on [s, s + d], -1 if none (d < period)."""
        b, per, d = Basis(self.q), len(self.pows), -1
        for e in range(per):
            for v in self.kernel_cols(s + e):
                b.add([v[c] for c in self.Tc])
            if b.rank() == len(self.Tc):
                break
            d = e
        return d

    def sigma(self):
        return max(self.span_from(s) for s in range(len(self.pows)))

    def N_H(self):
        """dim of the left kernel of F_HT (k x |T| coupling into the holder)."""
        T = [i for i in range(self.n) if i not in self.H]
        FHT = [[self.F[h][t] % self.q for t in T] for h in self.H]
        return self.k - rank(FHT, self.q)


def ring_F(L):
    F = [[0] * L for _ in range(L)]
    for m in range(L):
        F[m][(m + 1) % L] += 1
        F[m][(m - 1) % L] += 1
    return F


def path_F(n):
    return [[1 if abs(i - j) == 1 else 0 for j in range(n)] for i in range(n)]


def regions(L, k):
    return [R for R in itertools.combinations(range(L), k) if R[0] == 0]


# ---------------------------------------------------------------- brute force (no linear algebra)

def span_brute(F, m, H):
    """Partition method on all m^(2n) states over Z/m: the finest f of T recorded over a window
    from s is generated by 'same T coordinates at time 0' and 'same holder state at t'."""
    n = len(F)
    states = list(itertools.product(range(m), repeat=2 * n))
    idx = {x: i for i, x in enumerate(states)}

    def step(x):
        c = [x[2 * i + 1] for i in range(n)]
        return tuple(v for i in range(n)
                     for v in (c[i], (sum(F[i][j] * c[j] for j in range(n)) - x[2 * i]) % m))
    nxt = [idx[step(x)] for x in states]
    traj = [list(range(len(states)))]
    while True:
        t = [nxt[j] for j in traj[-1]]
        if t == traj[0]:
            break
        traj.append(t)
    per = len(traj)
    Hc = coords(H)
    Tc = [c for c in range(2 * n) if c not in Hc]

    def classes(win):
        par = list(range(len(states)))

        def find(a):
            while par[a] != a:
                par[a] = par[par[a]]
                a = par[a]
            return a

        def uni(key):
            seen = {}
            for i in range(len(states)):
                kk = key(i)
                if kk in seen:
                    a, b = find(i), find(seen[kk])
                    if a != b:
                        par[a] = b
                else:
                    seen[kk] = i
        uni(lambda i: tuple(states[i][c] for c in Tc))
        for t in win:
            uni(lambda i, t=t: tuple(states[traj[t][i]][c] for c in Hc))
        return len({find(i) for i in range(len(states))})
    best = -1
    for s in range(per):
        w = -1
        for d in range(per):
            if classes([(s + e) % per for e in range(d + 1)]) < 2:
                break
            w = d
        best = max(best, w)
    return best


# ---------------------------------------------------------------- controls

def ring_table(L, q):
    """{k: (min, max)} of sigma over regions up to rotation."""
    F = ring_F(L)
    out = {}
    for k in range(1, L):
        vals = [System(F, q, R).sigma() for R in regions(L, k)]
        out[k] = (min(vals), max(vals))
    return out


def c_replay():
    print("== C-REPLAY: ring any-class minima and maxima against MEAS-REC sigma.out (L = 3..8, q = 3, 5)")
    ref = {}
    with open("../../meas-rec-914-20261206/comp/sigma.out") as fh:
        for line in fh:
            line = line.strip()
            if line.startswith("L=") and "any=" in line:
                parts = dict(p.split("=") for p in line.split() if "=" in p)
                a, b = parts["any"].split("..")
                ref[(int(parts["L"]), int(parts["q"]), int(parts["k"].rstrip(":")))] = (int(a), int(b))
    n_ok, n_all = 0, 0
    for q in (3, 5):
        for L in range(3, 9):
            tab = ring_table(L, q)
            for k, v in tab.items():
                n_all += 1
                n_ok += ref.get((L, q, k)) == v
    check("C-REPLAY", n_ok == n_all and n_all == 2 * sum(L - 1 for L in range(3, 9)),
          f"{n_ok}/{n_all} entries identical")


def c_brute():
    print("== C-BRUTE: linear span against partition brute force")
    cases = []
    for L, q in ((3, 3), (4, 3), (5, 2)):
        for k in range(1, L):
            for R in regions(L, k):
                cases.append((f"ring L={L} q={q} H={R}", ring_F(L), q, R))
    for q in (2, 3):
        cases.append((f"path n=3 q={q} H=(1, 2)", path_F(3), q, (1, 2)))
        cases.append((f"path n=4 q={q} H=(1, 2, 3)", path_F(4), q, (1, 2, 3)))
        cases.append((f"path n=4 q={q} H=(2, 3)", path_F(4), q, (2, 3)))
    ok = 0
    for name, F, q, R in cases:
        lin, br = System(F, q, R).sigma(), span_brute(F, q, R)
        ok += check(name, lin == br, f"linear {lin}, brute {br}")
    return ok == len(cases)


def zmod4_sample():
    print("== ZMod 4 sample (brute force alone): single-site holder, coupling into it not onto")
    rng = random.Random(4)
    counts, n_sys = {}, 0
    while n_sys < 40:
        n = rng.choice((2, 3))
        F = [[rng.randrange(4) for _ in range(n)] for _ in range(n)]
        h = 0
        # onto into h from some j != h: F[h][j] a unit mod 4
        if any(F[h][j] % 2 == 1 for j in range(n) if j != h):
            continue
        n_sys += 1
        s = span_brute(F, 4, (h,))
        counts[s] = counts.get(s, 0) + 1
    print(f"  {n_sys} systems (n = 2, 3; seed 4); sigma counts {dict(sorted(counts.items()))}")
    return counts


def k_path2():
    print("== K-PATH2 (computed side): path 0-1-2, q = 3, holder (1, 2)")
    S = System(path_F(3), 3, (1, 2))
    nu, dims, winf = S.chain()
    sig = S.sigma()
    check("K-PATH2 computed", nu == 4 and sig == 3 and S.span_from(2) == 3,
          f"nu = {nu}, sigma = {sig}, span from s = 2: {S.span_from(2)}, dim W_w = {dims}")


def cc_m1():
    print("== CC-M1: ring, k = L - 1; dropping M1's time-0 clause")
    any_case = False
    for q in (3, 5):
        for L in range(4, 9):
            S = System(ring_F(L), q, tuple(range(L - 1)))
            nu, dims, winf = S.chain()
            if winf > 0:
                any_case = True
                # a functional readable from the holder at every time of the period:
                # W_inf != 0 means some nonzero functional vanishes on G_inf, hence a record held
                # at every t >= 0, including t = 0 (the clause M1 excludes).
                print(f"  L={L} q={q}: dim W_inf = {winf} > 0; nu = {nu}; with the clause, sigma = {S.sigma()}")
    check("CC-M1 (some ring k = L - 1 case has dim W_inf > 0: a record held at every t)", any_case)


def cc_mut():
    print("== CC-MUT: SK1 with nu - 2 in place of nu - 1, on the path family (holder = last k sites, n = k + 1)")
    allok = True
    for q in (2, 3, 5):
        for k in range(1, 7 if q < 5 else 6):
            S = System(path_F(k + 1), q, tuple(range(1, k + 1)))
            nu, dims, winf = S.chain()
            sig = S.sigma()
            allok &= sig > nu - 2
            print(f"  q={q} k={k}: nu = {nu}, sigma = {sig}, 2k - 1 = {2 * k - 1}")
    check("CC-MUT (sigma > nu - 2 on every path case: the mutated bound fails)", allok)


# ---------------------------------------------------------------- tables (X)

def path_table():
    print("== SK3: path of n sites, holder = last k sites")
    rows = []
    for q in (2, 3, 5):
        for k in range(1, 7 if q < 5 else 6):
            for n in (k + 1, k + 2):
                if n > 7:
                    continue
                S = System(path_F(n), q, tuple(range(n - k, n)))
                if S.pows is None:
                    print(f"  q={q} k={k} n={n}: period above cap, skipped")
                    continue
                sig = S.sigma()
                rows.append(sig == 2 * k - 1)
                print(f"  q={q} k={k} n={n}: sigma = {sig}")
    print(f"  sigma = 2k - 1 in {sum(rows)} of {len(rows)} cases")
    return all(rows)


def random_battery():
    print("== Random systems: sigma <= nu - 1 <= 2k - 1; dim W_1 = k + dim N_H; N_H = 0 => sigma <= 1")
    rng = random.Random(1147)
    stats = dict(n=0, skipped=0, sk1=0, sk2=0, w1=0, nh0=0, nh0_ok=0, chain=0, eq=0, gtk=0)
    while stats["n"] + stats["skipped"] < 400:
        q = rng.choice((3, 5))
        n = rng.randint(3, 6)
        dens = rng.choice((0.3, 0.5, 0.8))
        F = [[(rng.randrange(1, q) if rng.random() < dens else 0) for _ in range(n)] for _ in range(n)]
        if rng.random() < 0.5:
            for i in range(n):
                for j in range(i):
                    F[i][j] = F[j][i]
        k = rng.randint(1, n - 1)
        H = tuple(sorted(rng.sample(range(n), k)))
        S = System(F, q, H)
        if S.pows is None:
            stats["skipped"] += 1
            continue
        stats["n"] += 1
        nu, dims, winf = S.chain()
        sig, NH = S.sigma(), S.N_H()
        stats["sk1"] += sig <= nu - 1
        stats["sk2"] += nu - 1 <= 2 * k - 1
        stats["w1"] += (len(dims) < 2) or dims[1] == k + NH
        stats["chain"] += nu - 1 <= k + NH - winf or nu == 0
        stats["eq"] += sig == nu - 1
        stats["gtk"] += sig > k
        if NH == 0:
            stats["nh0"] += 1
            stats["nh0_ok"] += sig <= 1
    N = stats["n"]
    print(f"  evaluated {N}, skipped (period > {PERIOD_CAP}) {stats['skipped']}; seed 1147")
    check("sigma <= nu - 1 (SK1)", stats["sk1"] == N, f"{stats['sk1']}/{N}")
    check("nu - 1 <= 2k - 1 (SK2)", stats["sk2"] == N, f"{stats['sk2']}/{N}")
    print(f"  dim W_1 = k + dim N_H (where nu >= 1): {stats['w1']}/{N}")
    print(f"  nu - 1 <= k + dim N_H - dim W_inf (nu >= 1): {stats['chain']}/{N}")
    check("N_H = 0 => sigma <= 1", stats["nh0_ok"] == stats["nh0"], f"{stats['nh0_ok']}/{stats['nh0']}")
    print(f"  sigma = nu - 1 in {stats['eq']}/{N}; sigma > k in {stats['gtk']}/{N}")


def ring_shapes(qs_L):
    print("== SK4: ring, every shape (regions up to rotation); max sigma by k")
    pat_ok = True
    for q, Ls in qs_L:
        for L in Ls:
            tab = ring_table(L, q)
            mx = {k: v[1] for k, v in tab.items()}
            expect = {k: (k if (L % 2 == 0 and k % 2 == 1) else k - 1) for k in mx}
            if q != 2:
                pat_ok &= all(mx[k] == expect[k] for k in mx if k <= L - 2)
            le_k = all(mx[k] <= k for k in mx)
            print(f"  q={q} L={L}: " + " ".join(f"k{k}:{a}..{b}" for k, (a, b) in tab.items())
                  + f"  [max <= k: {le_k}]")
            pat_ok &= le_k
    return pat_ok


def ring_intervals():
    print("== SK4(a): ring intervals, nu - 1 against 2*ceil(k/2) - 1")
    ok = True
    for q in (2, 3, 5):
        for L in range(4, 13 if q < 5 else 11):
            row = []
            for k in range(1, L):
                nu, dims, winf = System(ring_F(L), q, tuple(range(k))).chain()
                row.append(nu - 1)
                if k <= L - 2:
                    ok &= nu - 1 == 2 * ((k + 1) // 2) - 1
            print(f"  q={q} L={L}: nu-1 by k = {row}")
    return ok


def even_gap():
    print("== SK4(d): holders whose complement is two sites at even separation (nu - 1 against k)")
    for q in (3,):
        for L in (6, 8, 10):
            k = L - 2
            for g in range(2, L // 2 + 1, 2):
                T = (0, g)
                H = tuple(i for i in range(L) if i not in T)
                S = System(ring_F(L), q, H)
                nu, dims, winf = S.chain()
                print(f"  q={q} L={L} complement {T}: nu - 1 = {nu - 1}, k = {k}, sigma = {S.sigma()}")


def main():
    c_replay()
    c_brute()
    k_path2()
    cc_m1()
    cc_mut()
    zm4 = zmod4_sample()
    controls_pass = not FAILED
    print("controls: " + ("all pass" if controls_pass else "FAILED " + ", ".join(FAILED)))
    if not controls_pass:
        return
    p3 = path_table()
    random_battery()
    rs = ring_shapes([(3, range(3, 13)), (5, range(3, 11)), (7, range(3, 11)), (2, range(3, 13))])
    ri = ring_intervals()
    even_gap()
    print("== Verdict booleans (X, within the sizes printed)")
    print(f"  path: sigma = 2k - 1 in every case computed: {p3}")
    print(f"  ring q = 3, 5, 7: max over shapes is k for L even and k odd, k - 1 otherwise (k <= L - 2), and every span <= k (all q): {rs}")
    print(f"  ring intervals: nu - 1 = 2*ceil(k/2) - 1 for k <= L - 2: {ri}")
    print(f"  ZMod 4 sample sigma counts: {dict(sorted(zm4.items()))}")
    print("failed checks after controls: " + (", ".join(FAILED) if FAILED else "none"))


if __name__ == "__main__":
    main()
