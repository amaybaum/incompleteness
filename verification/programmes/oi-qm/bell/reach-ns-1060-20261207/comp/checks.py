"""REACH-NS-1060 controls K1-K5 (plan section 6), exact arithmetic.

K1  W (NLREACH, Z_4 triangle): no-signalling in the cells of C's history; R-pair and R-tab false;
    |S| = 3 and 4 for the two kick pairs.
K2  R4 (NLREACH, Z_2 ring of 6, rule l and not r): R-pair true on its support; the history-form
    refinement signals; |S| = 3. (The census checks separately that its filter rejects R4.)
K3  sum rule, ring of 6, wings (0, D) for D = 1, 2, 3, t = 2, 3: R-pair at every state (L-REACH);
    countercontrol: R-pair fails at t = 1; NPREP's S2 totals reproduce through NLREACH's evaluator
    (242112 laws; max 2 over those whose herald components are no-signalling).
K4  countercontrol, PR one-time pad y_A = lambda, y_B = lambda + ab: no-signalling, R-tab false,
    |S| = 4; recording lambda gives R-det and signalling.
K5  P-3 re-derived: the point mass of a response table is no-signalling iff local (256 tables, 16
    local).

Exit status 0 iff every control is green.
"""
import itertools
import os
import sys
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import rn  # noqa: E402
from rn import check  # noqa: E402


# ---------- W ----------
G4 = [3, 1, 0, 2]


def w_F(i, c):
    if i == 0:
        return c[1] if c[2] == 1 else 0
    if i == 1:
        return c[0] if c[2] == 1 else 0
    return (c[1] - G4[c[0]]) % 4


def w_upd(x):
    c = [s[1] for s in x]
    return tuple((x[i][1], (w_F(i, c) - x[i][0]) % 4) for i in range(3))


def w_law():
    states = [((0, u), (0, v), (0, 0)) for u in range(4) for v in range(4)]
    w = {x: int(w_upd(x)[2] == (0, 1)) for x in states}
    return states, w


def k1():
    states, w = w_law()
    hist = lambda x: (x[2], w_upd(x)[2])  # noqa: E731  C's complete history over t'' <= t = 1
    rpair = rn.det_by(states, w, hist, lambda x: (w_upd(x)[0], w_upd(x)[1]))
    out = []
    for (kA, kB), target in (((3, 1), (3, 1)), 3), (((0, 1), (0, 2)), 4):
        def ro(x, a, b, s, kA=kA, kB=kB):
            y = list(w_upd(x))
            if a:
                y[0] = ((y[0][0] + kA[0]) % 4, (y[0][1] + kA[1]) % 4)
            if b:
                y[1] = ((y[1][0] + kB[0]) % 4, (y[1][1] + kB[1]) % 4)
            return w_upd(tuple(y))[s]
        d = rn.analyse(states, w, hist, lambda x, a, b: ro(x, a, b, 0), lambda x, a, b: ro(x, a, b, 1))
        out.append((kA, kB, d))
        check(f"K1 W kicks {kA}, {kB}: {sum(w.values())} states, {d['cells']} history cell(s), "
              f"no-signalling {d['ns']}, R-pair {rpair}, R-tab {d['rtab']}, |S| = {d['S']}",
              d["ns"] and not rpair and not d["rtab"] and d["S"] == target)


# ---------- R4 ----------
def r4_step(x):
    c = [s[1] for s in x]
    return tuple((x[i][1], (c[(i - 1) % 6] * (1 - c[(i + 1) % 6])) ^ x[i][0]) for i in range(6))


def r4_it(x, n):
    for _ in range(n):
        x = r4_step(x)
    return x


def r4_law():
    P = list(itertools.product((0, 1), repeat=2))
    states = [(pA, (0, 1), (0, 0), pB, (1, 0), (0, 0)) for pA in P for pB in P]
    return states, {x: 1 for x in states}


def r4_ro(x, a, b, s):
    y = list(r4_it(x, 2))
    if a:
        y[0] = (y[0][0] ^ 1, y[0][1])
    if b:
        y[3] = (y[3][0] ^ 1, y[3][1] ^ 1)
    return r4_it(tuple(y), 3)[s]


def r4_hist(x):
    return tuple(tuple(r4_it(x, s)[i] for i in (1, 2, 4, 5)) for s in range(3))


def k2():
    states, w = r4_law()
    rpair = rn.det_by(states, w, r4_hist, lambda x: (r4_it(x, 2)[0], r4_it(x, 2)[3]))
    yA = lambda x, a, b: r4_ro(x, a, b, 0)  # noqa: E731
    yB = lambda x, a, b: r4_ro(x, a, b, 3)  # noqa: E731
    d = rn.analyse(states, w, r4_hist, yA, yB)
    law = rn.analyse(states, w, lambda x: 0, yA, yB)
    check(f"K2 R4: R-pair {rpair}, law no-signalling {law['ns']}, history cells {d['cells']}, "
          f"history-form no-signalling {d['ns']}, |S| = {d['S']}",
          rpair and law["ns"] and not d["ns"] and d["S"] == 3)


# ---------- K3 ----------
def rpair_all(nl, g, D, t):
    """R-pair at every state of the ring g, wings 0 and D, setting time t."""
    S = g.states
    key = np.zeros(len(S), dtype=np.int64)
    for s in range(t + 1):
        key = key * 256 + g.region_index(g.evolve(S, s), [i for i in range(6) if i not in (0, D)])
    St = g.evolve(S, t)
    val = g.pair_index(St, 0) * 4 + g.pair_index(St, D)
    uk, inv = np.unique(key, return_inverse=True)
    first = np.full(len(uk), -1, dtype=np.int64)
    first[inv[::-1]] = val[::-1]
    return bool((first[inv] == val).all())


def k3():
    nl, nlc = rn.nlreach_modules()
    g = nl.ring(6, 2, nl.sum_table(2))
    ok = all(rpair_all(nl, g, D, t) for D in (1, 2, 3) for t in (2, 3))
    fail1 = not any(rpair_all(nl, g, D, 1) for D in (1, 2, 3))
    check("K3 sum rule, ring of 6, wings (0, D) for D = 1, 2, 3, t = 2, 3: R-pair at every one of the 4096 "
          "states (L-REACH)", ok)
    check("K3 countercontrol: at t = 1 the same test finds R-pair false for D = 1, 2, 3 (rpair_fails_t1)", fail1)

    def h_z2(m):
        return list(range(1, 1 << m))

    def h_z3(m):
        small = [(1 << i) for i in range(m)] + [(1 << i) | (1 << j) for i in range(m) for j in range(i + 1, m)]
        return sorted(set(small + [(1 << m) - 1]))

    tot = {"laws": 0, "ns_n": 0, "ns_max": Fraction(0)}
    for L, q, D, k in [(6, 2, 3, 3), (6, 2, 2, 2), (6, 2, 2, 3), (6, 2, 1, 1), (4, 3, 2, 2), (4, 3, 1, 1)]:
        st = nlc.s2_mode(nl.ring(L, q, nl.sum_table(q)), D, k, h_z2 if q == 2 else h_z3)
        tot["laws"] += st["laws"]
        tot["ns_n"] += st["ns_n"]
        tot["ns_max"] = max(tot["ns_max"], st["ns_max"])
    check(f"K3 NPREP S2 totals through NLREACH's evaluator: {tot['laws']} laws, {tot['ns_n']} with no-signalling "
          f"herald components, max |S| = {tot['ns_max']} (expected 242112; max 2)",
          tot["laws"] == 242112 and tot["ns_max"] == 2)


# ---------- K4, K5 ----------
def k4():
    states, w = [0, 1], {0: 1, 1: 1}
    yA = lambda x, a, b: x  # noqa: E731
    yB = lambda x, a, b: x ^ (a & b)  # noqa: E731
    d = rn.analyse(states, w, lambda x: 0, yA, yB)
    r = rn.analyse(states, w, lambda x: x, yA, yB)
    check(f"K4 countercontrol, one-time-pad PR law: no-signalling {d['ns']}, R-tab {d['rtab']}, |S| = {d['S']}",
          d["ns"] and not d["rtab"] and d["S"] == 4)
    check(f"K4 recording lambda: R-det {r['rdet']}, no-signalling {r['ns']}", r["rdet"] and not r["ns"])


def k5():
    agree, nloc = True, 0
    for t in itertools.product((0, 1), repeat=8):
        yA = lambda x, a, b, t=t: t[2 * a + b]  # noqa: E731
        yB = lambda x, a, b, t=t: t[4 + 2 * a + b]  # noqa: E731
        ns = rn.cell_ns([0], {0: 1}, yA, yB)
        loc = t[0] == t[1] and t[2] == t[3] and t[4] == t[6] and t[5] == t[7]
        nloc += loc
        agree &= ns == loc
    check(f"K5 P-3: the point mass of a response table is no-signalling iff local (256 tables, {nloc} local)",
          agree and nloc == 16)


def run():
    k4()
    k5()
    k1()
    k2()
    k3()
    return not rn.FAIL


if __name__ == "__main__":
    ok = run()
    print("CONTROLS", "GREEN" if ok else "FAILED: " + ", ".join(rn.FAIL))
    sys.exit(0 if ok else 1)
