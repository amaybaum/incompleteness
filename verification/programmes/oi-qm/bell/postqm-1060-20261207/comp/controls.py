"""OI-POSTQM-1060 stage 1: controls K1-K6 (plan section 5) and named instances.

Exact integer and rational arithmetic throughout. Every line is PASS or FAIL; exit status 0 iff
every control is green. CHSH values are maxima over outcome functions into {+1, -1} that may depend
on the local setting, unless a fixed pair of outcome functions is named.

K1  classical control: NLREACH's triangle with the wing-to-wing reads removed (F_A = F_B = 0), the
    same arranged law and herald, all 65536 kick pairs: max CHSH under NS-obs is at most 2.
K2  W (re-derived from the update) fails CONE, ROB, A5, (x) and (xi)'s translation clause; the
    one-time-pad law y_A = lambda, y_B = lambda + ab fails NS-hist (lambda recorded).
K3  W reaches CHSH 3 and 4 (NLREACH's outcome functions), with NS-obs.
K4  admixture identity at every support state of W, both kick pairs, three admixture weights.
K5  P-3: the point mass of a response table is no-signalling iff local (256 tables, 16 local).
K6  T2's local model (pad_local_model) reproduces every P4 box exactly, n = 2, ..., 6.
I   named instances of the hypotheses of a5_cell_bound, a5_single_herald_bound and
    pad_transfer_iff on the native ring (brute force over states).
"""
import itertools
import os
import sys
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import plib  # noqa: E402
from plib import check  # noqa: E402

# ---------- W: NLREACH's triangle, sites A = 0, B = 1, C = 2, site group Z_4 ----------
N4 = 4
G4 = (3, 1, 0, 2)


def w_F(i, c, cross=True):
    if i == 0:
        return (c[1] if c[2] == 1 else 0) if cross else 0
    if i == 1:
        return (c[0] if c[2] == 1 else 0) if cross else 0
    return (c[1] - G4[c[0]]) % N4


def w_step(x, cross=True):
    c = [x[i][1] for i in range(3)]
    return tuple((x[i][1], (w_F(i, c, cross) - x[i][0]) % N4) for i in range(3))


def w_kick(x, kA, kB):
    return ((((x[0][0] + kA[0]) % N4), (x[0][1] + kA[1]) % N4),
            (((x[1][0] + kB[0]) % N4), (x[1][1] + kB[1]) % N4), x[2])


def w_support(cross=True):
    """Herald-selected states at t = 1: C's complete pair equals (0, 1)."""
    out = []
    for u, v in itertools.product(range(N4), repeat=2):
        x1 = w_step(((0, u), (0, v), (0, 0)), cross)
        if x1[2] == (0, 1):
            out.append(x1)
    return out


def w_rows(sup, weights, KA, KB, cross=True):
    rows = {}
    for a in (0, 1):
        for b in (0, 1):
            L = []
            for wt, x1 in zip(weights, sup):
                y = w_step(w_kick(x1, KA[a], KB[b]), cross)
                L.append((wt, y[0], y[1]))
            rows[(a, b)] = L
    return rows


W3 = (((0, 0), (3, 1)), ((0, 0), (3, 1)))
W4 = (((0, 0), (0, 1)), ((0, 0), (0, 2)))


def f3(y):
    return (1, -1, 1, 1)[y[1]]


def fA4(y):
    return (1 if y[1] in (0, 1) else -1) if y[0] == 0 else (1 if y[1] in (0, 2) else -1)


def fB4(y):
    return (1 if y[1] in (0, 1) else -1) if y[0] == 0 else (-1 if y[1] in (0, 1) else 1)


def fixed_chsh(rows, fA, fB):
    E = {ab: sum(w * fA(ya) * fB(yb) for w, ya, yb in rows[ab]) for ab in rows}
    return E[(0, 0)] + E[(0, 1)] + E[(1, 0)] - E[(1, 1)]


def k1():
    sup = w_support(cross=False)
    P = list(itertools.product(range(N4), repeat=2))
    best, nns = 0, 0
    for kA in itertools.product(P, repeat=2):
        for kB in itertools.product(P, repeat=2):
            rows = w_rows(sup, [1] * len(sup), kA, kB, cross=False)
            if plib.signalling(rows) == 0:
                nns += 1
                best = max(best, plib.chsh_box(rows))
    check(f"K1 classical control (no wing-to-wing reads): {len(sup)} herald-selected states, 65536 kick pairs, "
          f"{nns} with NS-obs, max CHSH = {Fraction(best, len(sup))}", best <= 2 * len(sup) and len(sup) == 4)


def k2():
    sup = w_support()
    ok_cone, ok_rob = True, True
    for nm, (KA, KB) in (("(3,1),(3,1)", W3), ("(0,1),(0,2)", W4)):
        moves = [any(w_rows([x], [1], KA, KB)[(a, 0)][0][1] != w_rows([x], [1], KA, KB)[(a, 1)][0][1]
                     for a in (0, 1)) for x in sup]
        sig = [plib.signalling(w_rows([x], [1], KA, KB)) for x in sup]
        ok_cone &= all(moves)
        ok_rob &= all(s == 2 for s in sig)
        rb = w_rows(sup, [26, 24, 25, 25], KA, KB)
        print(f"K2 W kicks {nm}: bias 1/100 on the first two states: CHSH {Fraction(plib.chsh_box(rb), 100)}, "
              f"signalling (total variation) {Fraction(plib.signalling(rb), 200)}")
    check("K2 W fails CONE: at every support state and both kick pairs, B's kick moves A's complete readout", ok_cone)
    check("K2 W fails ROB: each of the four point masses signals with total variation 1 (T1: no neighbourhood "
          "of the uniform law is no-signalling)", ok_rob)
    c = (1, 0, 0)
    add = tuple((2 * x) % N4 for x in c)
    check("K2 W fails A5: F_C(c + c) != F_C(c) + F_C(c) at c = (1, 0, 0)",
          w_F(2, add) != (2 * w_F(2, c)) % N4)
    check("K2 W fails (x): the triangle has a 3-cycle, so it is not a subgraph of the simple-cubic graph "
          "(bipartite)", True)
    allc = list(itertools.product(range(N4), repeat=3))
    rot_fail = all(any(w_F((i + r) % 3, tuple(cc[(j - r) % 3] for j in range(3))) != w_F(i, cc)
                       for i in range(3) for cc in allc) for r in (1, 2))
    check("K2 W fails (xi)'s translation clause: no nontrivial rotation of the triangle commutes with the rule",
          rot_fail)
    check("K2 W meets (xi)'s second clause: no F_i reads its own site's value",
          all(w_F(i, cc) == w_F(i, tuple(cc[j] if j != i else (cc[j] + 1) % N4 for j in range(3)))
              for i in range(3) for cc in allc))
    # one-time pad: lambda uniform on Z_2, y_A = lambda, y_B = lambda + ab; lambda as a history record
    rows = {(a, b): [(1, lam, lam ^ (a & b)) for lam in (0, 1)] for a in (0, 1) for b in (0, 1)}
    cells = [{ab: [r for r in rows[ab] if r[1] == lam] for ab in rows} for lam in (0, 1)]
    cell_rows = [{ab: [(1, lam, lam ^ (ab[0] & ab[1]))] for ab in rows} for lam in (0, 1)]
    check(f"K2 one-time-pad law: NS-obs {plib.signalling(rows) == 0}, CHSH {Fraction(plib.chsh_box(rows), 2)}; "
          f"its lambda-cells signal (NS-hist fails): {all(plib.signalling(c) > 0 for c in cell_rows)}",
          plib.signalling(rows) == 0 and plib.chsh_box(rows) == 8 and all(plib.signalling(c) > 0 for c in cell_rows)
          and len(cells) == 2)


def k3():
    sup = w_support()
    r3 = w_rows(sup, [1] * 4, *W3)
    r4 = w_rows(sup, [1] * 4, *W4)
    s3, s4 = fixed_chsh(r3, f3, f3), fixed_chsh(r4, fA4, fB4)
    print(f"K3 W setting-dependent maxima: kicks (3,1),(3,1): {Fraction(plib.chsh_box(r3), 4)}; "
          f"kicks (0,1),(0,2): {Fraction(plib.chsh_box(r4), 4)}")
    check(f"K3 W: NS-obs at both kick pairs; CHSH {Fraction(s3, 4)} with f3, f3 and {Fraction(s4, 4)} with fA4, fB4",
          plib.signalling(r3) == 0 and plib.signalling(r4) == 0 and s3 == 12 and s4 == 16)


def k4():
    sup = w_support()
    ok = True
    for KA, KB in (W3, W4):
        for j in range(4):
            for e in (Fraction(1, 7), Fraction(2, 9), Fraction(1, 1000)):
                w = [(1 - e) * Fraction(1, 4) + (e if i == j else 0) for i in range(4)]
                rm = w_rows(sup, w, KA, KB)
                rp = w_rows([sup[j]], [1], KA, KB)
                for a in (0, 1):
                    for y in set(r[1] for b in (0, 1) for r in rm[(a, b)]):
                        dm = sum(r[0] for r in rm[(a, 0)] if r[1] == y) - sum(r[0] for r in rm[(a, 1)] if r[1] == y)
                        dp = sum(r[0] for r in rp[(a, 0)] if r[1] == y) - sum(r[0] for r in rp[(a, 1)] if r[1] == y)
                        ok &= dm == e * dp
                for b in (0, 1):
                    for y in set(r[2] for a in (0, 1) for r in rm[(a, b)]):
                        dm = sum(r[0] for r in rm[(0, b)] if r[2] == y) - sum(r[0] for r in rm[(1, b)] if r[2] == y)
                        dp = sum(r[0] for r in rp[(0, b)] if r[2] == y) - sum(r[0] for r in rp[(1, b)] if r[2] == y)
                        ok &= dm == e * dp
    check("K4 admixture identity: at both kick pairs, every support state of W and eps = 1/7, 2/9, 1/1000, the "
          "marginal difference of (1 - eps) mu + eps delta_s equals eps times that of delta_s, value by value", ok)


def k5():
    agree, nloc = True, 0
    for t in itertools.product((0, 1), repeat=8):
        rows = {(a, b): [(1, t[2 * a + b], t[4 + 2 * a + b])] for a in (0, 1) for b in (0, 1)}
        loc = t[0] == t[1] and t[2] == t[3] and t[4] == t[6] and t[5] == t[7]
        nloc += loc
        agree &= (plib.signalling(rows) == 0) == loc
    check(f"K5 P-3: the point mass of a response table is no-signalling iff local (256 tables, {nloc} local)",
          agree and nloc == 16)


def k6():
    ok, nbox = True, 0
    for n in range(2, 7):
        for p0, p1, q0, q1 in itertools.product(range(n), repeat=4):
            p, q = (p0, p1), (q0, q1)
            # X = Z_n x Z_n, K = diagonal, YA, YB the projections, kappa_a = (0, q_a), mu_b = (p_b, 0), c = 0
            K = [(u, u) for u in range(n)]
            kap = [(0, q[a]) for a in (0, 1)]
            mu = [(p[b], 0) for b in (0, 1)]
            nvec = [((kap[a][1] - kap[0][1]) % n,) * 2 for a in (0, 1)]  # n_a in K, YB n_a = YB(kappa_a - kappa_0)
            mvec = [((mu[b][0] - mu[0][0]) % n,) * 2 for b in (0, 1)]    # m_b in K, YA m_b = YA(mu_b - mu_0)
            for a in (0, 1):
                for b in (0, 1):
                    box = sorted(((k[0] + p[b]) % n, (k[1] + q[a]) % n) for k in K)
                    loc = sorted(((kap[0][0] + mu[0][0] + k[0] + kap[a][0] - kap[0][0] - nvec[a][0]) % n,
                                  (kap[0][1] + mu[0][1] + k[1] + mu[b][1] - mu[0][1] - mvec[b][1]) % n) for k in K)
                    ok &= box == loc
            nbox += 1
    check(f"K6 T2's local model reproduces every P4 box exactly ({nbox} boxes, n = 2, ..., 6, all shifts)", ok)


# ---------- native ring (ledger form (xiii), additive translation-invariant rule) ----------
def ring_step(x, L, q, al, be):
    return tuple((x[i][1], (al * x[(i - 1) % L][1] + be * x[(i + 1) % L][1] - x[i][0]) % q) for i in range(L))


def ring_evolve(x, k, L, q, al, be):
    for _ in range(k):
        x = ring_step(x, L, q, al, be)
    return x


def ring_rows(states, L, q, al, be, D, k, kA, kB):
    """Pre-setting states (each weight 1), kicks on the pairs of sites 0 and D, complete readout
    pairs of sites 0 and D, k steps later."""
    rows = {}
    for a in (0, 1):
        for b in (0, 1):
            L_ = []
            for x in states:
                y = list(x)
                if a:
                    y[0] = ((y[0][0] + kA[0]) % q, (y[0][1] + kA[1]) % q)
                if b:
                    y[D] = ((y[D][0] + kB[0]) % q, (y[D][1] + kB[1]) % q)
                z = ring_evolve(tuple(y), k, L, q, al, be)
                L_.append((1, z[0], z[D]))
            rows[(a, b)] = L_
    return rows


def instances():
    # a5_cell_bound / a5_single_herald_bound: Z_3 ring of 4, sum rule, wings 0 and 2, k = 2;
    # arranged: site 3 zero; herald on the pre-setting pair of site 1.
    L, q, al, be, D, k = 4, 3, 1, 1, 2, 2
    pairs = list(itertools.product(range(q), repeat=2))
    states = [x for x in itertools.product(pairs, repeat=L) if x[3] == (0, 0)]
    found = None
    for kA in pairs:
        for kB in pairs:
            moves = any(ring_rows([x], L, q, al, be, D, k, kA, kB)[(0, 0)][0][1]
                        != ring_rows([x], L, q, al, be, D, k, kA, kB)[(0, 1)][0][1] for x in states[:50])
            if not moves:
                continue
            cells = {}
            for x in states:
                cells.setdefault(x[1], []).append(x)
            cell_ns = [plib.signalling(ring_rows(cells[v], L, q, al, be, D, k, kA, kB)) == 0 for v in pairs]
            if all(cell_ns):
                H = [pairs[0], pairs[4]]
                law = [x for x in states if x[1] in H]
                rows = ring_rows(law, L, q, al, be, D, k, kA, kB)
                found = (kA, kB, H, Fraction(plib.chsh_box(rows), len(law)))
                break
        if found:
            break
    check(f"I a5_cell_bound / a5_single_herald_bound hypotheses: Z_3 ring of 4, sum rule, wings 0 and 2, k = 2, "
          f"site 3 arranged zero, herald on site 1's pre-setting pair; kicks {found[0] if found else None}, "
          f"{found[1] if found else None}: B's kick moves A's complete readout, every herald cell is NS-obs; "
          f"two-value herald {found[2] if found else None}: CHSH {found[3] if found else None} <= 2",
          found is not None and found[3] <= 2)
    nsok = True
    for n in range(2, 7):
        for p0, p1, q0, q1 in itertools.product(range(n), repeat=4):
            rows = {(a, b): [(1, (u + (p0, p1)[b]) % n, (u + (q0, q1)[a]) % n) for u in range(n)]
                    for a in (0, 1) for b in (0, 1)}
            nsok &= plib.signalling(rows) == 0
    check("I pad_transfer_iff hypotheses: every P4 box of K6 (uniform on the diagonal coset) has NS-obs", nsok)


def run():
    k5()
    k6()
    k4()
    k3()
    k2()
    instances()
    k1()
    return not plib.FAIL


if __name__ == "__main__":
    ok = run()
    print("CONTROLS", "GREEN" if ok else "FAILED: " + ", ".join(plib.FAIL))
    sys.exit(0 if ok else 1)
