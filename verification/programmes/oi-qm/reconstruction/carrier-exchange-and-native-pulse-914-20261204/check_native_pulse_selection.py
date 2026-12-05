#!/usr/bin/env python3
"""Exact checks for the native two-port feeder at two fixed reads.

Update F(x, y) = (A x - y, x) over F_3 on the side-six cubic torus, A the sum
over the six nearest neighbours.  All arithmetic is integer mod 3; laws are
exact rationals (fractions.Fraction); Fourier magnitudes are compared through
|sum_c p_c w^c|^2 = sum p_c^2 - sum_{c<c'} p_c p_c', which is rational.
Exits nonzero on any failed check.
"""
import itertools
import random
import sys
from fractions import Fraction as Fr

Q, N = 3, 6
SITES = list(itertools.product(range(N), repeat=3))
IDX = {s: k for k, s in enumerate(SITES)}
ORIGIN, P_PORT, Q_PORT = (0, 0, 0), (1, 0, 0), (N - 1, 0, 0)
FAIL = []


def check(name, ok):
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        FAIL.append(name)


def nbrs(s, axes=(0, 1, 2)):
    out = []
    for ax in axes:
        for d in (1, -1):
            t = list(s)
            t[ax] = (t[ax] + d) % N
            out.append(tuple(t))
    return out


def apply_A(x, axes=(0, 1, 2)):
    return [sum(x[IDX[t]] for t in nbrs(s, axes)) % Q for s in SITES]


def step(x, y):
    ax = apply_A(x)
    return [(a - b) % Q for a, b in zip(ax, y)], x


def step_inv(v, z):
    az = apply_A(z)
    return z, [(a - b) % Q for a, b in zip(az, v)]


def run(x, y, ticks):
    """Return u_1..u_ticks (current slices) from (u_0, u_-1) = (x, y)."""
    out = []
    for _ in range(ticks):
        x, y = step(x, y)
        out.append(x)
    return out


def zero():
    return [0] * len(SITES)


def signal_state(f):
    """(u_0, u_-1) of u_t(i) = (-1)^{i_2} f(i_1 - t)."""
    sg = lambda s: 1 if s[1] % 2 == 0 else -1
    x = [(sg(s) * f[s[0] % N]) % Q for s in SITES]
    y = [(sg(s) * f[(s[0] + 1) % N]) % Q for s in SITES]
    return x, y


def pulse_pair(a, sep):
    f = [0] * N
    f[a % N] += 1
    f[(a + sep) % N] -= 1
    return [v % Q for v in f]


def feed_state(L, M):
    x, y = zero(), zero()
    x[IDX[P_PORT]] = L % Q
    y[IDX[P_PORT]] = (-L) % Q
    x[IDX[Q_PORT]] = M % Q
    y[IDX[Q_PORT]] = M % Q
    return x, y


def add(u, v):
    return [(a + b) % Q for a, b in zip(u, v)]


def reads(state, ticks=(1, 2)):
    us = run(state[0], state[1], max(ticks))
    return tuple(us[t - 1][IDX[ORIGIN]] for t in ticks)


# ---------------------------------------------------------------- update
random.seed(20261204)
for _ in range(3):
    x = [random.randrange(Q) for _ in SITES]
    y = [random.randrange(Q) for _ in SITES]
    v, z = step(x, y)
    check("F^-1 F = id on a random state", step_inv(v, z) == (x, y))
symA = all(IDX[s] in [IDX[u] for u in nbrs(t)] for s in SITES for t in nbrs(s))
check("A symmetric, six neighbours per site", symA and all(len(set(nbrs(s))) == 6 for s in SITES))

# ------------------------------------------------- baseline travelling signal
ok_sol, ok_cancel = True, True
for k in range(N):
    f = [1 if j == k else 0 for j in range(N)]
    x, y = signal_state(f)
    us = run(x, y, 7)
    for t, u in enumerate(us, start=1):
        want, _ = signal_state([f[(j - t) % N] for j in range(N)])
        ok_sol &= (u == want)
    t23 = apply_A(x, axes=(1, 2))
    ok_cancel &= all(v == 0 for v in t23)
check("u_t(i)=(-1)^{i2} f(i1-t) solves the update for every f (basis, t=1..7)", ok_sol)
check("axis-2 and axis-3 neighbour sums cancel on the signal", ok_cancel)

# preparations: + at a, - at a+sep, sep in {2,3}; reads (u_1(0), u_2(0)) = (f(5), f(4))
def Yread(a, sep):
    return reads(signal_state(pulse_pair(a, sep)))

YTAB = {(a, s): Yread(a, s) for s in (2, 3) for a in range(N)}
check("reads equal (f(5), f(4)) for all 12 pulse preparations",
      all(YTAB[(a, s)] == (pulse_pair(a, s)[5], pulse_pair(a, s)[4]) for (a, s) in YTAB))
check("matched offset a=3: sep 2 reads (-1,0), sep 3 reads (0,0)",
      YTAB[(3, 2)] == (2, 0) and YTAB[(3, 3)] == (0, 0))
check("offset a=2: sep 2 reads (0,-1), sep 3 reads (-1,0)",
      YTAB[(2, 2)] == (0, 2) and YTAB[(2, 3)] == (2, 0))
check("pulse-pair reads never both nonzero",
      all(0 in v for v in YTAB.values()))

# ------------------------------------------------------- two-port feeder
rL = reads(feed_state(1, 0))
rM = reads(feed_state(0, 1))
check("L pattern response (L, L)", rL == (1, 1))
check("M pattern response (M, -M)", rM == (1, 2))
xL = feed_state(1, 0)[0]
A2 = apply_A(apply_A(xL))
check("no length-2 route from p back to origin: (A^2 e_p)(0)=0", A2[IDX[ORIGIN]] == 0)
u1L = run(*feed_state(1, 0), 1)[0]
check("L feed reaches 7 sites at tick 1 (routes outside the port)",
      sum(1 for v in u1L if v) == 7)
det = (rL[0] * rM[1] - rL[1] * rM[0]) % Q
check("live ports: responses span F_3^2 (det = 1 mod 3)", det == 1)
ok_sup = True
for (a, s), Y in YTAB.items():
    for L in range(Q):
        for M in range(Q):
            sx, sy = signal_state(pulse_pair(a, s))
            fx, fy = feed_state(L, M)
            R = reads((add(sx, fx), add(sy, fy)))
            want = ((Y[0] + L + M) % Q, (Y[1] + L - M) % Q)
            ok_sup &= (R == want)
check("full simulation: R = Y + (L+M, L-M) for 12 preparations x 9 donor pairs", ok_sup)

# timing failure: feed added after the tick-1 read, to (u_1, u_0)
def late_reads(L, M):
    x, y = zero(), zero()
    u1, u0 = step(x, y)
    fx, fy = feed_state(L, M)
    u1, u0 = add(u1, fx), add(u0, fy)
    r1 = u1[IDX[ORIGIN]]  # read before the feed reaches origin: feed at p,q only
    u2, _ = step(u1, u0)
    return (r1, u2[IDX[ORIGIN]])
check("late feed (one tick): response (0, L+M)",
      all(late_reads(L, M) == (0, (L + M) % Q) for L in range(Q) for M in range(Q)))

# repeat on the actual carrier at ticks 7, 8
r7L = reads(feed_state(1, 0), (7, 8))
r7M = reads(feed_state(0, 1), (7, 8))
print("  repeat responses at ticks 7,8: L ->", r7L, " M ->", r7M)
ok_rep_sig = all(reads(signal_state(pulse_pair(a, s)), (7, 8)) == Y for (a, s), Y in YTAB.items())
check("signal reads repeat with period 6", ok_rep_sig)

# ------------------------------------------------------------- laws
ALL2 = [(i, j) for i in range(Q) for j in range(Q)]


def law_R(Ylaw, LMlaw, resp=lambda L, M: ((L + M) % Q, (L - M) % Q)):
    out = {}
    for y, py in Ylaw.items():
        for (L, M), pd in LMlaw.items():
            d = resp(L, M)
            r = ((y[0] + d[0]) % Q, (y[1] + d[1]) % Q)
            out[r] = out.get(r, 0) + py * pd
    return out


def tv(p, q):
    keys = set(p) | set(q)
    return sum(abs(p.get(k, 0) - q.get(k, 0)) for k in keys) / 2


def absq(coeffs):
    """|sum_c coeffs[c] w^c|^2 for w = exp(2 pi i/3); coeffs over c in Z/3."""
    a, b, c = coeffs
    return a * a + b * b + c * c - a * b - b * c - c * a


def mode_coeffs(law, k):
    co = [0, 0, 0]
    for r, p in law.items():
        co[(k[0] * r[0] + k[1] * r[1]) % Q] += p
    return co


def indep(pL, pM):
    return {(L, M): pL[L] * pM[M] for L in range(Q) for M in range(Q)}


U = [Fr(1, 3)] * 3
UNIF2 = {r: Fr(1, 9) for r in ALL2}
pt = lambda y: {y: Fr(1)}
PA, PB = pt(YTAB[(3, 2)]), pt(YTAB[(3, 3)])
PC, PD = pt(YTAB[(2, 2)]), pt(YTAB[(2, 3)])

lu = indep(U, U)
check("uniform independent donors: output uniform for every point preparation",
      all(law_R(pt(Y), lu) == UNIF2 for Y in YTAB.values()))
Dlaw = law_R(pt((0, 0)), lu)
check("uniform donors: every nonconstant mode of D vanishes",
      all(absq(mode_coeffs(Dlaw, k)) == 0 for k in ALL2 if k != (0, 0)))
mixA = {}
for a in range(N):
    y = YTAB[(a, 2)]
    mixA[y] = mixA.get(y, 0) + Fr(1, N)
check("uniform donors: output uniform for a random-offset preparation",
      law_R(mixA, lu) == UNIF2)

# necessity: equality over the point preparations forces uniform donor pair law
def all_equal_over_family(LMlaw):
    laws = [law_R(pt(Y), LMlaw) for Y in set(YTAB.values())]
    return all(l == laws[0] for l in laws)
random.seed(7)
ok_nec = True
for _ in range(200):
    w = [random.randint(0, 4) for _ in range(9)]
    if sum(w) == 0:
        continue
    lm = {ALL2[i]: Fr(w[i], sum(w)) for i in range(9)}
    ok_nec &= (all_equal_over_family(lm) == all(v == Fr(1, 9) for v in lm.values()))
check("common law over the 12 point preparations <=> donor pair uniform (200 random laws)", ok_nec)

# comparisons
pNU = [Fr(1, 2), Fr(1, 4), Fr(1, 4)]
lnu = indep(pNU, U)
tvNU = tv(law_R(PA, lnu), law_R(PB, lnu))
check("nonuniform L (1/2,1/4,1/4), uniform M: preparations differ, TV = 1/4", tvNU == Fr(1, 4))
lnu2 = indep(pNU, pNU)
tvNU2 = tv(law_R(PA, lnu2), law_R(PB, lnu2))
print("  both donors (1/2,1/4,1/4): TV =", tvNU2)
lshared = {(L, L): Fr(1, 3) for L in range(Q)}
check("shared donor L=M: a=3 pair equal", tv(law_R(PA, lshared), law_R(PB, lshared)) == 0)
check("shared donor L=M: a=2 pair TV = 1", tv(law_R(PC, lshared), law_R(PD, lshared)) == 1)
lanti = {(L, (-L) % Q): Fr(1, 3) for L in range(Q)}
check("anti-shared donor M=-L: a=3 pair TV = 1", tv(law_R(PA, lanti), law_R(PB, lanti)) == 1)
blocked = {(L, 0): Fr(1, 3) for L in range(Q)}
check("blocked q port: a=3 pair TV = 1", tv(law_R(PA, blocked), law_R(PB, blocked)) == 1)

# Fourier bound: (2 TV)^2 <= sum_{k != 0} |dY^(k)|^2 |D^(k)|^2 <= 4 sum_{k!=0} |D^(k)|^2
ok_bd = True
cases = [lnu, lnu2, lshared, lanti, blocked, lu]
random.seed(11)
for _ in range(50):
    w1 = [random.randint(0, 5) + 1 for _ in range(3)]
    w2 = [random.randint(0, 5) + 1 for _ in range(3)]
    cases.append(indep([Fr(v, sum(w1)) for v in w1], [Fr(v, sum(w2)) for v in w2]))
pairs = [(PA, PB), (PC, PD), (mixA, PB)]
for lm in cases:
    D = law_R(pt((0, 0)), lm)
    for P1, P2 in pairs:
        dy = {k: [a - b for a, b in zip(mode_coeffs(P1, k), mode_coeffs(P2, k))] for k in ALL2}
        s1 = sum(absq(dy[k]) * absq(mode_coeffs(D, k)) for k in ALL2 if k != (0, 0))
        s2 = 4 * sum(absq(mode_coeffs(D, k)) for k in ALL2 if k != (0, 0))
        t = tv(law_R(P1, lm), law_R(P2, lm))
        ok_bd &= (4 * t * t <= s1 <= s2)
check("Fourier bound on full-law difference holds exactly (56 donor laws x 3 pairs)", ok_bd)
check("countercontrol: bound check is not vacuous (nonuniform case has TV > 0)", tvNU > 0)

# failures: silent leak of L (prob e1), silent leak of M (prob e2), missed reads
def mix(parts):
    out = {}
    for w, law in parts:
        for k, v in law.items():
            out[k] = out.get(k, 0) + w * v
    return out


def failure_law(Ylaw, e1, e2, m, sig_dep_miss=False):
    ideal = law_R(Ylaw, lu)
    leakL = law_R(Ylaw, {(0, M): Fr(1, 3) for M in range(Q)})
    leakM = law_R(Ylaw, {(L, 0): Fr(1, 3) for L in range(Q)})
    if sig_dep_miss:
        pnz = sum(p for y, p in Ylaw.items() if y != (0, 0))
        miss = {("miss", "miss"): Fr(1)}
        return mix([((1 - e1 - e2) * (1 - m * pnz), ideal), (e1, leakL), (e2, leakM),
                    ((1 - e1 - e2) * m * pnz, miss)])
    miss1 = {("miss", r[1]): p for r, p in ideal.items()}
    m1 = {}
    for k, v in miss1.items():
        m1[k] = m1.get(k, 0) + v
    return mix([(1 - e1 - e2 - m, ideal), (e1, leakL), (e2, leakM), (m, m1)])

e1, e2, m = Fr(1, 20), Fr(1, 50), Fr(1, 10)
t_fail = tv(failure_law(PA, e1, e2, m), failure_law(PB, e1, e2, m))
print("  silent leaks e1=1/20, e2=1/50, flat first-read miss 1/10: TV =", t_fail)
check("silent leaks: TV <= e1 + e2", t_fail <= e1 + e2)
check("flat missed read alone preserves equality",
      tv(failure_law(PA, 0, 0, m), failure_law(PB, 0, 0, m)) == 0)
t_sd = tv(failure_law(PA, 0, 0, m, True), failure_law(PB, 0, 0, m, True))
check("signal-dependent miss (only on nonzero signal): TV = m", t_sd == m)

# repeat with the donors left in the carrier (no fresh feed)
B2 = [[r7L[0], r7M[0]], [r7L[1], r7M[1]]]
check("carried feed at ticks 7,8 is minus the tick-1,2 response (so R + R' = 2Y)",
      r7L == (2, 2) and r7M == (2, 1))
def joint_repeat(Ylaw, fresh=False):
    out = {}
    for y, py in Ylaw.items():
        for L in range(Q):
            for M in range(Q):
                r = ((y[0] + L + M) % Q, (y[1] + L - M) % Q)
                r2 = ((y[0] + B2[0][0] * L + B2[0][1] * M) % Q,
                      (y[1] + B2[1][0] * L + B2[1][1] * M) % Q)
                if fresh:
                    for L2 in range(Q):
                        for M2 in range(Q):
                            rr = ((r2[0] + L2 + M2) % Q, (r2[1] + L2 - M2) % Q)
                            out[(r, rr)] = out.get((r, rr), 0) + py * Fr(1, 81)
                else:
                    out[(r, r2)] = out.get((r, r2), 0) + py * Fr(1, 9)
    return out
t_rep = tv(joint_repeat(PA), joint_repeat(PB))
print("  repeat at ticks 7,8 on the actual carrier: TV of joint record law =", t_rep)
check("repeat on the actual carrier distinguishes the a=3 preparations", t_rep > 0)
check("fresh independent uniform donor pair at the repeat restores equality",
      tv(joint_repeat(PA, True), joint_repeat(PB, True)) == 0)

# ------------------------------------------- classical control: scan vs alias
def table(a, s, starts):
    st = signal_state(pulse_pair(a, s))
    tmax = max(starts) + 1
    us = run(st[0], st[1], tmax)
    tab = {}
    for t0 in starts:
        r = (us[t0 - 1][IDX[ORIGIN]], us[t0][IDX[ORIGIN]])
        tab[r] = tab.get(r, 0) + 1
    return tab
scan = [1 + 5 * j for j in range(6)]
alias = [1 + 6 * j for j in range(6)]
scan_tabs = {(a, s): table(a, s, scan) for s in (2, 3) for a in range(N)}
alias_tabs = {(a, s): table(a, s, alias) for s in (2, 3) for a in range(N)}
ref = {(1, 0): 1, (0, 1): 1, (2, 0): 1, (0, 2): 1, (0, 0): 2}
check("clocked scan 1+5j: same table for all 12 preparations, 6 attempts each",
      all(t == ref for t in scan_tabs.values()))
check("aliased schedule 1+6j: table is six copies of the fixed-trigger read",
      all(alias_tabs[k] == {YTAB[k]: 6} for k in alias_tabs))
check("aliased schedule distinguishes a=3 preparations",
      alias_tabs[(3, 2)] != alias_tabs[(3, 3)])

print()
if FAIL:
    print("FAILED:", len(FAIL))
    sys.exit(1)
print("ALL CHECKS PASS")
