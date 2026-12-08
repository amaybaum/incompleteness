"""Shared exact helpers for REACH-NS-1060 (no output on import).

A law is a finite list of states with nonnegative integer weights that do not depend on the
settings; readouts yA(x, a, b), yB(x, a, b) are deterministic. A record map rec(x) partitions the
states into cells. All arithmetic is exact (integers and Fractions).

NLREACH's evaluator (`nl.py` on its record directory) is imported where its tensor code is reused
(the census and control K3); the functions here are an independent implementation for single laws.
"""
import os
import sys
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product

HERE = os.path.dirname(os.path.abspath(__file__))
NLREACH_COMP = os.path.normpath(os.path.join(HERE, "..", "..", "nlreach-1060-20261206", "comp"))

FAIL = []


def check(name, ok):
    print(("PASS " if ok else "FAIL ") + name, flush=True)
    if not ok:
        FAIL.append(name)
    return ok


def nlreach_modules():
    """NLREACH's nl.py and controls.py, imported from its record directory."""
    if NLREACH_COMP not in sys.path:
        sys.path.insert(0, NLREACH_COMP)
    import controls as nlc  # noqa: E402
    import nl  # noqa: E402
    return nl, nlc


def cells(states, w, rec):
    out = defaultdict(list)
    for x in states:
        if w[x]:
            out[rec(x)].append(x)
    return out


def tables(xs, yA, yB):
    return [(tuple(yA(x, a, b) for a in (0, 1) for b in (0, 1)),
             tuple(yB(x, a, b) for a in (0, 1) for b in (0, 1))) for x in xs]


def cell_ns(xs, w, yA, yB):
    for a in (0, 1):
        c0, c1 = Counter(), Counter()
        for x in xs:
            c0[yA(x, a, 0)] += w[x]
            c1[yA(x, a, 1)] += w[x]
        if c0 != c1:
            return False
    for b in (0, 1):
        c0, c1 = Counter(), Counter()
        for x in xs:
            c0[yB(x, 0, b)] += w[x]
            c1[yB(x, 1, b)] += w[x]
        if c0 != c1:
            return False
    return True


def cell_rdet(xs, yA, yB):
    return len(set(tables(xs, yA, yB))) == 1


def cell_rtab(xs, w, yA, yB):
    T = tables(xs, yA, yB)
    n = sum(w[x] for x in xs)
    J, MA, MB = Counter(), Counter(), Counter()
    for x, (p, q) in zip(xs, T):
        J[(p, q)] += w[x]
        MA[p] += w[x]
        MB[q] += w[x]
    return all(J[(p, q)] * n == MA[p] * MB[q] for p in MA for q in MB)


def remote_dep(xs, yA, yB):
    return any(yA(x, a, 0) != yA(x, a, 1) or yB(x, 0, a) != yB(x, 1, a) for x in xs for a in (0, 1))


def det_by(states, w, key, val):
    """True iff val(x) is a function of key(x) on the support."""
    seen = {}
    for x in states:
        if w[x] and seen.setdefault(key(x), val(x)) != val(x):
            return False
    return True


def max_chsh(states, w, yA, yB):
    """Exact max over outcome functions into [-1, 1] of |S_CHSH| (extremal functions are +-1;
    A's are enumerated, B's are optimal in closed form)."""
    n = sum(w[x] for x in states)
    VA = [sorted({yA(x, a, b) for x in states if w[x] for b in (0, 1)}, key=repr) for a in (0, 1)]
    best = Fraction(0)
    for s0 in product((1, -1), repeat=len(VA[0])):
        for s1 in product((1, -1), repeat=len(VA[1])):
            q = [dict(zip(VA[0], s0)), dict(zip(VA[1], s1))]
            tot = 0
            for b in (0, 1):
                c = defaultdict(int)
                for a in (0, 1):
                    for x in states:
                        if w[x]:
                            c[yB(x, a, b)] += (-1 if (a and b) else 1) * q[a][yA(x, a, b)] * w[x]
                tot += sum(abs(v) for v in c.values())
            best = max(best, Fraction(tot, n))
    return best


def analyse(states, w, rec, yA, yB):
    """Cell-wise no-signalling, R-det, R-tab, remote dependence and the exact max |S|."""
    C = cells(states, w, rec)
    return dict(
        cells=len(C),
        ns=all(cell_ns(v, w, yA, yB) for v in C.values()),
        rdet=all(cell_rdet(v, yA, yB) for v in C.values()),
        rtab=all(cell_rtab(v, w, yA, yB) for v in C.values()),
        remote=remote_dep([x for x in states if w[x]], yA, yB),
        S=max_chsh(states, w, yA, yB),
    )
