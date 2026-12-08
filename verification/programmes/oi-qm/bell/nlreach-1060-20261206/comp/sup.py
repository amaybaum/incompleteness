"""NLREACH-1060 N4 (plan section 6): the values reached by the mechanism of the T-NL
counterexample, exact integer arithmetic.

The counterexample's response (lean/NLReach.lean, section W; comp/witness.py) gives, on the
herald-selected law, readouts whose setting-relevant components are
    y_A = x + tau_A(a) + sigma_A(b),   y_B = g(x) + sigma_B(a) + tau_B(b),
with x uniform on Z_n, g the bijection built into F_C, and the four shifts set freely by the kicks
(tau_A(1) = -kappa^p_1, sigma_A(1) = mu^c_1, sigma_B(1) = kappa^c_1, tau_B(1) = -mu^p_1; the zero
setting shifts nothing). Every such law is no-signalling in these components (each is uniform).
For n = 4, 5, 6 this enumerates every bijection g and every shift quadruple and reports the
largest |S| over +-1 outcome functions, for affine and for non-affine g.

Discovery aid; not a verdict input.
"""
import itertools
import os
import sys
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402

import nl  # noqa: E402


def run(n):
    perms = np.array(list(itertools.permutations(range(n))), dtype=np.int64)
    x = np.arange(n)
    affine = np.array([any(all(p[i] == (u * i + c) % n for i in range(n)) for u in range(n) for c in range(n))
                       for p in perms])
    SA = nl.signs(n)
    best = {True: 0, False: 0}
    wit = None
    for tA, sA, sB, tB in itertools.product(range(n), repeat=4):
        M = np.zeros((len(perms), n, n), dtype=np.int64)
        for a in (0, 1):
            for b in (0, 1):
                yA = (x + a * tA + b * sA) % n
                yB = (perms + a * sB + b * tB) % n
                sgn = -1 if a and b else 1
                np.add.at(M, (np.arange(len(perms))[:, None], yA[None, :], yB), sgn)
        v = np.abs(np.einsum("iy,pyz->piz", SA, M)).sum(-1).max(-1)
        for aff in (True, False):
            sel = affine == aff
            if sel.any() and v[sel].max() > best[aff]:
                best[aff] = int(v[sel].max())
                if not aff:
                    p = int(np.nonzero(sel & (v == v[sel].max()))[0][0])
                    wit = (tuple(int(z) for z in perms[p]), (tA, sA, sB, tB))
    return Fraction(best[True], n), Fraction(best[False], n), wit, int(affine.sum()), len(perms)


if __name__ == "__main__":
    for n in (4, 5, 6):
        va, vn, wit, na, nt = run(n)
        print(f"N4 Z_{n}: {nt} bijections ({na} affine); max |S| affine {va}, non-affine {vn} "
              f"(S^2 = {vn * vn}); witness (g, (tau_A, sigma_A, sigma_B, tau_B)) = {wit}", flush=True)
