"""Unit HMT (#1794): first decisive check (plan section 7, step 1) and controls.

Every check prints one line `name: pass` or `name: FAIL ...`; the last line counts them.
Deterministic (fixed seed). Information is in units of log q."""
import itertools
import random
import re
import subprocess
import sys
from fractions import Fraction
from math import gcd

import hmtlib as h

random.seed(20261206)
results = []


def check(name, ok, detail=""):
    results.append(ok)
    print(f"{name}: {'pass' if ok else 'FAIL'}{(' ' + detail) if detail else ''}")


# ---------------- G0: the simulator ----------------
def g0():
    for L, q in [(4, 3), (6, 3), (6, 5), (8, 3)]:
        # independent form x(t+1) = A x(t) - x(t-1), A the ring adjacency
        ok = True
        for _ in range(20):
            prev = [random.randrange(q) for _ in range(L)]
            cur = [random.randrange(q) for _ in range(L)]
            v = [x for pc in zip(prev, cur) for x in pc]
            for _ in range(7):
                nxt = [(cur[(i - 1) % L] + cur[(i + 1) % L] - prev[i]) % q for i in range(L)]
                prev, cur = cur, nxt
                v = h.step(v, L, q)
                ok &= v == [x for pc in zip(prev, cur) for x in pc]
        basis = [h.unit(L, i, s) for i in range(L) for s in (0, 1)]
        full = all(h.evolve(e, q * L, L, q) == e for e in basis)
        half = all(h.evolve(e, q * L // 2, L, q) == h.shift(e, L // 2, L) for e in basis)
        check(f"G0 (L={L}, q={q}) step = recurrence, M^(qL) = 1, M^(qL/2) = half-turn", ok and full and half)
    # M^(qL) = 1 at every decided (L, q) and every size the coverage classification uses,
    # so that 1 <= s <= qL runs over a full period of the rule
    for L in range(2, 17, 2):
        for q in (3, 5, 7):
            basis = [h.unit(L, i, s) for i in range(L) for s in (0, 1)]
            check(f"G0 (L={L}, q={q}) M^(qL) = 1", all(h.evolve(e, q * L, L, q) == e for e in basis))


# ---------------- SUB: invariant submodules ----------------
def all_subspaces(n, q):
    """All subspaces of F_q^n as canonical RREF tuples (brute force over RREF shapes)."""
    out = [()]
    for k in range(1, n + 1):
        for piv in itertools.combinations(range(n), k):
            free = [(r, c) for r in range(k) for c in range(n) if c > piv[r] and c not in piv]
            for vals in itertools.product(range(q), repeat=len(free)):
                rows = [[0] * n for _ in range(k)]
                for r, pc in enumerate(piv):
                    rows[r][pc] = 1
                for (r, c), x in zip(free, vals):
                    rows[r][c] = x
                out.append(tuple(tuple(r) for r in rows))
    return out


def sub():
    for L, q in [(2, 3), (2, 5), (4, 3), (4, 5), (6, 3), (6, 5), (8, 3)]:
        facs = h.invariant_submodules_factors(L, q)
        ok = True
        for f, e, subs in facs:
            canon = {h.canon(B, q) for B in subs}
            ok &= len(canon) == len(subs)
            for B in subs:
                ok &= h.rank([h.shift(v, 1, L) for v in B] + B, q) == len(B)
            if e == 1:
                Q = q ** (len(f) - 1)
                ok &= len(subs) == Q + 3
        check(f"SUB-a (L={L}, q={q}) submodules distinct, translation-invariant; semisimple counts Q+3", ok)
    # independent brute force: every F_q-subspace of a component, tested for invariance
    for L, q in [(4, 3), (4, 5), (6, 3), (8, 3)]:
        for f, e, subs in h.invariant_submodules_factors(L, q):
            els, d = h.component_elements(L, q, f, e)
            basis = h.rref(els, q)[0]
            n = len(basis)
            if n > 6:
                continue
            # coordinates of shift(b_j) in the basis
            cnt = 0
            for S in all_subspaces(n, q):
                vecs = [[sum(c * b[k] for c, b in zip(row, basis)) % q for k in range(2 * L)] for row in S]
                if h.rank(vecs + [h.shift(v, 1, L) for v in vecs], q) == len(vecs):
                    cnt += 1
            check(f"SUB-b (L={L}, q={q}, factor {f}^{e}) brute-force invariant subspaces = {cnt}",
                  cnt == len(subs), f"enumerated {len(subs)}")


# ---------------- RED: rank formula against exact support counting ----------------
def support_info(K0, T, R, s, L, q):
    _, KT = h.K_T_parts(K0, T, L, q)
    pts = set()
    for c in itertools.product(range(q), repeat=len(KT)):
        pts.add(tuple(sum(a * v[k] for a, v in zip(c, KT)) % q for k in range(2 * L)))
    cR, cT = h.coords(R), h.coords(T)
    cRc = [c for c in range(2 * L) if c not in cR]
    rows = []
    for x in pts:
        y = h.evolve(list(x), s, L, q)
        rows.append((tuple(y[c] for c in cR), tuple(y[c] for c in cRc), tuple(x[c] for c in cT)))

    def lg(n):  # log_q of an integer power of q
        k = 0
        while n > 1:
            assert n % q == 0
            n //= q
            k += 1
        return k
    # every law here is uniform on a coset, so entropies are log_q of support sizes
    HR = lg(len({r[0] for r in rows}))
    HRc = lg(len({r[1] for r in rows}))
    HT = lg(len({r[2] for r in rows}))
    HRT = lg(len({(r[0], r[2]) for r in rows}))
    HRcT = lg(len({(r[1], r[2]) for r in rows}))
    IR, IRc = HR + HT - HRT, HRc + HT - HRcT
    return IR, IRc, IR + IRc - HT


def red():
    for L, q in [(4, 3), (4, 5), (6, 3)]:
        allK = [B for _, B in h.iter_invariant_submodules(L, q)]
        ok, n = True, 0
        for _ in range(150 if L < 6 else 40):
            K0 = random.choice(allK)
            T = {0} if random.random() < 0.5 else {0, random.randrange(1, L)}
            rest = [i for i in range(L) if i not in T]
            R = set(random.sample(rest, random.choice([1, 2])))
            s = random.randrange(1, q * L + 1)
            _, KT = h.K_T_parts(K0, T, L, q)
            if q ** len(KT) > 20000:
                continue
            ok &= h.red_quantities(K0, T, R, s, L, q) == support_info(K0, T, R, s, L, q)
            n += 1
        check(f"RED (L={L}, q={q}) rank formula = exact support counting on {n} random cases", ok)
    # media that need not be translation invariant (used by hmt_cover.py)
    for L, q in [(4, 3), (6, 3)]:
        ok, n = True, 0
        for _ in range(60):
            K0 = h.rref([[random.randrange(q) for _ in range(2 * L)] for _ in range(random.randrange(2 * L + 1))], q)[0]
            T = {0} if random.random() < 0.5 else {0, random.randrange(1, L)}
            rest = [i for i in range(L) if i not in T]
            R = set(random.sample(rest, random.choice([1, 2])))
            s = random.randrange(1, q * L + 1)
            _, KT = h.K_T_parts(K0, T, L, q)
            if q ** len(KT) > 20000:
                continue
            ok &= h.red_quantities(K0, T, R, s, L, q) == support_info(K0, T, R, s, L, q)
            n += 1
        check(f"RED-n (L={L}, q={q}) rank formula = exact support counting on {n} random non-invariant media", ok)


# ---------------- C-vs-Python agreement on whole enumerations ----------------
def py_enum(L, q):
    """Pure-Python recomputation of the C enumeration's counters."""
    tot = dict(cases=0, NCC=0, NCH=0, redpos=0, C3fail=0, L2xfail=0, NCH_ready=0, NCC_ready=0)
    Ts = [{0}] + [{0, a} for a in range(1, L // 2 + 1)]
    for _, K0 in h.iter_invariant_submodules(L, q):
        dl = {m: h.delta_loc(K0, m, L, q) for m in (2, 4)}
        for T in Ts:
            _, KT = h.K_T_parts(K0, T, L, q)
            rest = [i for i in range(L) if i not in T]
            Rs = [{a} for a in rest] + [set(p) for p in itertools.combinations(rest, 2)]
            for R in Rs:
                at0 = h.cur_prepared(KT, R, 0, L, q)
                before = False
                for s in range(1, q * L + 1):
                    _, _, rd = h.red_quantities(K0, T, R, s, L, q)
                    dc = h.d_cone(K0, T, R, s, L, q)
                    dR = h.d_region(KT, R, s, L, q)
                    tot["cases"] += 1
                    tot["redpos"] += rd > 0
                    tot["C3fail"] += dR > dc
                    tot["L2xfail"] += (dR == 2 * len(R)) and len(K0) > 0
                    rdy = (not at0) and before
                    if rd > dc:
                        tot["NCC"] += 1
                        tot["NCC_ready"] += rdy
                    if rd > dl[2 * len(R)]:
                        tot["NCH"] += 1
                        tot["NCH_ready"] += rdy
                    if h.cur_prepared(KT, R, s, L, q):
                        before = True
    return tot


def c_vs_py():
    import os
    here = os.path.dirname(os.path.abspath(__file__))
    for L, q in [(2, 3), (2, 5), (4, 3)]:
        out = subprocess.run([sys.executable, os.path.join(here, "hmt_enum.py"), str(L), str(q), "2"],
                             capture_output=True, text=True, check=True).stdout
        line = [x for x in out.splitlines() if x.startswith("TOTAL")][0]
        cv = {k: int(v) for k, v in re.findall(r"(\w+)=(-?\d+)", line)}
        pv = py_enum(L, q)
        ok = all(cv[k] == v for k, v in pv.items())
        check(f"CPY (L={L}, q={q}) C enumeration counters = Python recomputation",
              ok, " ".join(f"{k}={v}" for k, v in pv.items()))


# ---------------- first decisive check ----------------
def review_counterexample():
    L, q = 8, 3
    v = [0] * 16
    v[0], v[1], v[12], v[15] = 1, 2, 2, 2  # p_0 = 1, c_0 = 2, p_6 = 2, c_7 = 2
    K0 = h.tspan([v], L, q)
    dl2 = h.delta_loc(K0, 2, L, q)
    IR, IRc, rd = h.red_quantities(K0, {0}, {1}, 1, L, q)
    dc = h.d_cone(K0, {0}, {1}, 1, L, q)
    cp = h.linear_copy(K0, {0}, {1}, 1, L, q)
    print(f"  review medium: dim K0 = {len(K0)}, departure per site = {Fraction(16 - len(K0), 8)} log 3, "
          f"dloc(2) = {dl2}, Red_1({{1}}) = {rd} (I_R = {IR}, I_rest = {IRc}), Dcone = {dc}, linear copy = {cp}")
    check("REV NC-H counterexample reproduced: (8,3), T={0}, R={1}, s=1, Red = 1 > dloc(2) = 0, Red = Dcone",
          dl2 == 0 and rd == 1 and dc == 1)


def kw_check():
    for L in (6, 8):
        q = 3
        gens = []
        for k in range(L):
            g = [0] * (2 * L)
            g[2 * k + 1] = 1
            g[2 * ((k - 1) % L)] = 1
            g[2 * ((k + 1) % L)] = 1
            gens.append(g)
        KW = h.rref(gens, q)[0]
        inv = h.rank(KW + [h.shift(x, 1, L) for x in KW], q) == len(KW)
        dl2 = h.delta_loc(KW, 2, L, q)
        T = {0}
        _, KT = h.K_T_parts(KW, T, L, q)
        lines, viol, cap = [], 0, 0
        maxred = -99
        rest = [i for i in range(L) if i not in T]
        for R in [{a} for a in rest] + [set(p) for p in itertools.combinations(rest, 2)]:
            if not h.cur_prepared(KT, R, 1, L, q) or h.cur_prepared(KT, R, 0, L, q):
                continue
            for s in range(2, q * L + 1):
                _, _, rd = h.red_quantities(KW, T, R, s, L, q)
                dc = h.d_cone(KW, T, R, s, L, q)
                maxred = max(maxred, rd)
                if rd > dc:
                    viol += 1
                if rd > 0 and h.linear_copy(KW, T, R, s, L, q):
                    cap += 1
                    if len(lines) < 3:
                        lines.append(f"R={sorted(R)} s={s} Red={rd} Dcone={dc}")
        print(f"  K_W (L={L}): invariant={inv} dloc(2)={dl2} slice-ready-at-1 holders: max Red={maxred}, "
              f"NC-C violations={viol}, positive-Red linear copies={cap} {lines}")
        check(f"KW (L={L}, q=3) first check computed; dloc(2) = 0 as stated in the plan", inv and dl2 == 0)
        check(f"KW-NCC (L={L}, q=3) no NC-C violation for slice-ready holders", viol == 0)


# ---------------- C1, C2: uniform and vacuum media ----------------
def c1c2():
    for L, q in [(4, 3), (6, 3), (4, 5)]:
        X = [h.unit(L, i, s) for i in range(L) for s in (0, 1)]
        ok1 = ok2 = True
        recs = 0
        Ts = [{0}] + [{0, a} for a in range(1, L // 2 + 1)]
        for T in Ts:
            rest = [i for i in range(L) if i not in T]
            for R in [{a} for a in rest] + [set(p) for p in itertools.combinations(rest, 2)]:
                for s in range(1, q * L + 1):
                    _, _, r1 = h.red_quantities(X, T, R, s, L, q)
                    ok1 &= r1 <= 0 and not h.linear_copy(X, T, R, s, L, q)
                    _, _, r0 = h.red_quantities([], T, R, s, L, q)
                    recs += r0 > 0
                    ok2 &= r0 <= h.d_cone([], T, R, s, L, q)
                    ok2 &= h.pair_prepared([h.unit(L, i, sl) for i in T for sl in (0, 1)], R, 0, L, q)
        ok2 &= all(h.delta_loc([], m, L, q) == m for m in (2, 4)) and recs > 0
        check(f"C1 (L={L}, q={q}) uniform medium: Red <= 0 and no linear copy everywhere", ok1)
        check(f"C2 (L={L}, q={q}) vacuum: {recs} positive-Red cases, dloc maximal, NC-C holds, holder ready at 0", ok2)


# ---------------- C4: Q-CON reproduction ----------------
def c4():
    for L in (4, 6, 8):
        for q in (3, 5):
            # Q-CON Theorem Q4 at P = L: holder {0}, target {2}, p_0 = c_{L-1}, all else 0
            g = [0] * (2 * L)
            g[0] = 1
            g[2 * (L - 1) + 1] = 1
            K = [g] + [h.unit(L, 2, s) for s in (0, 1)]
            R, T = {0}, {2}
            i_ok = (not h.pair_prepared(K, R, 0, L, q)) and h.pair_prepared(K, R, 1, L, q)
            W = [h.evolve(v, 2, L, q) for v in K]
            rows = [h.proj(w, h.coords(R)) + h.proj(k, h.coords(T)) for w, k in zip(W, K)]
            B, piv = h.rref(rows, q)
            U = [r[2:] for r, pc in zip(B, piv) if pc >= 2]
            iii = h.rank(U, q) < 4
            check(f"C4 (L={L}, q={q}) Q-CON's P = L construction prepares at 1 and records at 2", i_ok and iii)
    # Q-CON's invariant_free_site_top: an invariant submodule containing one site's pairs is everything
    for L, q in [(4, 3), (6, 3), (4, 5)]:
        ok = True
        for _, K0 in h.iter_invariant_submodules(L, q):
            if h.rank(K0 + [h.unit(L, 0, 0), h.unit(L, 0, 1)], q) == len(K0):
                ok &= len(K0) == 2 * L
        check(f"C4b (L={L}, q={q}) an invariant subgroup with one free site is the whole group", ok)


# ---------------- countercontrols ----------------
def counter():
    p = Fraction(3, 4)
    pm = sum(Fraction(1) * (p ** k) * ((1 - p) ** (3 - k)) * [1, 3, 3, 1][k] for k in (2, 3))
    check("K-maj 3-bit majority at bias 3/4 gives P(maj = 1) = 27/32 > 3/4", pm == Fraction(27, 32) and pm > p)
    # x8: CNOT on the law uniform on {x0 = x1} makes site 1 ready
    vals = {(b, b ^ b) for b in (0, 1)}
    check("X8 controlled-not on the equal-bits law makes site 1 a point mass", {v[1] for v in vals} == {0})


# ---------------- GEN: NC-C needs the structure, not reversibility alone ----------------
def gen():
    """Three sites t, r, w over F_q and the linear bijection r' = x_t, t' = x_r, w' = x_w + x_t, with
    x_t uniform (the target), x_r uniform and x_w fixed. R = {r} at s = 1 depends on x_t alone, so its
    cone minus the target is empty and D_cone = 0, while R and the rest {t, w} both determine x_t:
    Red = H(x_t) = log q > D_cone. Exact support counting; the check must find the violation."""
    q = 3
    rows = []
    for xt, xr in itertools.product(range(q), repeat=2):
        xw = 0
        rows.append((xt, (xt,), (xr, (xw + xt) % q)))
    HT = len({r[0] for r in rows})
    IR = HT * len({r[1] for r in rows}) // len({(r[0], r[1]) for r in rows})
    IRc = HT * len({r[2] for r in rows}) // len({(r[0], r[2]) for r in rows})
    # supports are uniform, so I = log_q of (|T| |X| / |(T, X)|); here every ratio is a power of q
    red_q = (IR == q) + (IRc == q) - 1  # in units of log q
    check("GEN a local linear bijection with a non-invariant medium violates NC-C (Red = 1 > D_cone = 0)",
          red_q == 1, f"Red = {red_q} log q, D_cone = 0")


if __name__ == "__main__":
    g0()
    sub()
    red()
    c_vs_py()
    review_counterexample()
    kw_check()
    c1c2()
    c4()
    counter()
    gen()
    n = len(results)
    print(f"controls: {'all pass' if all(results) else 'FAILURES'} ({sum(results)}/{n})")
