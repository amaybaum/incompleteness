"""Quantum-compatibility tests for tables produced by candidate carriers. Needs numpy; npa() needs cvxpy and clarabel.

A REJECT is reliable up to the stated tolerance (and is exact where 'exact' is
printed). A PASS IS NOT A PROOF of quantum compatibility: these are necessary
conditions. A positive claim needs one explicit list of states and measurements
that reproduces the whole family of accessible experiments.

correlators(E): 2 settings, 2 outcomes per side, E[x][y] in [-1,1].
   Tsirelson-Landau-Masanes condition, sufficient for the correlators alone.
exact_reject(E): rational certificate for tables with unit correlators.
npa(P): behaviour P[a][b][x][y], any number of settings/outcomes, level 1+AB
   of the Navascues-Pironio-Acin hierarchy; returns the largest admixture v of
   the table with white noise that passes (v < 1: rejected).
"""
from fractions import Fraction as F
from math import asin, pi
import itertools

def correlators(E, tol=1e-9):
    a = [asin(max(-1, min(1, float(E[x][y])))) for x in (0, 1) for y in (0, 1)]
    s = sum(a)
    worst = max(abs(s - 2*t) for t in a)
    return worst <= pi + tol, worst/pi

def exact_reject(E):
    """If |E_xy|=1 the two answers are tied; ties propagate signs around the
    square. Reject when three unit correlators do not fix the fourth."""
    E = [[F(v) for v in r] for r in E]
    cells = [(x, y) for x in (0, 1) for y in (0, 1)]
    for c in cells:
        o = [d for d in cells if d != c]
        if all(abs(E[x][y]) == 1 for x, y in o):
            p = 1
            for x, y in o: p *= E[x][y]
            if E[c[0]][c[1]] != p: return True
    return False

def chsh(E):
    return max(abs(sum(s*E[x][y] for s, (x, y) in zip(sg, itertools.product((0, 1), repeat=2))))
               for sg in itertools.product((1, -1), repeat=4) if sg[0]*sg[1]*sg[2]*sg[3] == -1)

def npa(P):
    import numpy as np, cvxpy as cp
    P = np.asarray(P, float); oa, ob, na, nb = P.shape
    A = [(x, a) for x in range(na) for a in range(oa-1)]
    B = [(y, b) for y in range(nb) for b in range(ob-1)]
    ops = [((), ())] + [((s,), ()) for s in A] + [((), (t,)) for t in B] + [((s,), (t,)) for s in A for t in B]
    def red(w):
        out = []
        for s in w:
            if out and out[-1] == s: continue
            if out and out[-1][0] == s[0]: return None
            out.append(s)
        return tuple(out)
    pa = lambda a, x: P[a, :, x, 0].sum(); pb = lambda b, y: P[:, b, 0, y].sum()
    v = cp.Variable(); var = {}
    def known(wa, wb):
        if len(wa) > 1 or len(wb) > 1: return None
        if not wa and not wb: return (1., 1.)
        if not wb: return pa(wa[0][1], wa[0][0]), 1/oa
        if not wa: return pb(wb[0][1], wb[0][0]), 1/ob
        return P[wa[0][1], wb[0][1], wa[0][0], wb[0][0]], 1/oa/ob
    n = len(ops); G = cp.Variable((n, n), symmetric=True); con = [G >> 0, v <= 1, v >= 0]
    for i, j in itertools.combinations_with_replacement(range(n), 2):
        wa = red(ops[i][0][::-1] + ops[j][0]); wb = red(ops[i][1][::-1] + ops[j][1])
        if wa is None or wb is None: con.append(G[i, j] == 0); continue
        k = known(wa, wb)
        if k: con.append(G[i, j] == v*k[0] + (1-v)*k[1]); continue
        key = min((wa, wb), (wa[::-1], wb[::-1]))
        if key in var: con.append(G[i, j] == G[var[key]])
        else: var[key] = (i, j)
    pr = cp.Problem(cp.Maximize(v), con); pr.solve(solver=cp.CLARABEL)
    return float(v.value), pr.status

def table(E, ma=(0, 0), mb=(0, 0)):
    return [[[[(1 + (1-2*a)*ma[x] + (1-2*b)*mb[y] + (1-2*a)*(1-2*b)*float(E[x][y]))/4
               for y in (0, 1)] for x in (0, 1)] for b in (0, 1)] for a in (0, 1)]

if __name__ == "__main__":
    r = 2**-.5
    tests = {"negative control 1,1,1,1/2": ([[1, 1], [1, F(1, 2)]], False), "PR box": ([[1, 1], [1, -1]], False),
             "quantum maximum": ([[r, r], [r, -r]], True), "classical": ([[1, 1], [1, 1]], True),
             "random signs": ([[0, 0], [0, 0]], True), "2.6 isotropic": ([[.65, .65], [.65, -.65]], True)}
    for name, (E, want) in tests.items():
        ok, w = correlators(E); v, st = npa(table(E))
        assert ok == want and (v > 1-1e-5) == want, (name, ok, v)
        print(f"{name}: CHSH {float(chsh(E)):.4f}, correlator test {'pass' if ok else 'REJECT'} ({w:.4f}), NPA visibility {v:.5f} {st}")
    assert exact_reject([[1, 1], [1, F(1, 2)]]) and not exact_reject([[1, 1], [1, 1]])
    print("all as expected")
