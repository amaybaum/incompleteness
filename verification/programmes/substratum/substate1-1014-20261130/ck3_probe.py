#!/usr/bin/env python3
"""SUBSTATE-1 (#1014) CK-3: bounded exact computations used by the scoring.

Python standard library only; exact integer and rational arithmetic.
Wave map on a ring of L sites, phase-space coordinates (a, b) = (u_{t-1}, u_t):
    F(a, b) = (b, A b - a),  (A b)_n = b_{n+1} + b_{n-1}.
Coordinate index: a_n -> n, b_n -> L + n. Characters are integer row vectors m,
with (m F) . x = m . (F x). Prints one JSON object; exit 0 iff every internal
check holds.
"""
import json
import sys
from fractions import Fraction
from itertools import product

CHECKS = {"ok": True, "failed": []}


def check(cond, msg):
    if not cond:
        CHECKS["ok"] = False
        CHECKS["failed"].append(msg)


def wave_matrix(L):
    n = 2 * L
    F = [[0] * n for _ in range(n)]
    for i in range(L):
        F[i][L + i] = 1                      # new a_i = b_i
        F[L + i][i] = -1                     # new b_i = -a_i + b_{i+1} + b_{i-1}
        F[L + i][L + (i + 1) % L] += 1
        F[L + i][L + (i - 1) % L] += 1
    return F


def matmul(X, Y):
    return [[sum(X[i][k] * Y[k][j] for k in range(len(Y))) for j in range(len(Y[0]))]
            for i in range(len(X))]


def transpose(X):
    return [list(r) for r in zip(*X)]


def identity(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def matpow(X, e):
    R = identity(len(X))
    for _ in range(e):
        R = matmul(R, X)
    return R


def rowvec_mat(m, X):
    return [sum(m[k] * X[k][j] for k in range(len(m))) for j in range(len(X[0]))]


def nullspace_rank(rows, ncols):
    """Dimension over Q of {m : rows . m = 0} (rows act on column vector m)."""
    R = [[Fraction(x) for x in r] for r in rows]
    rank, col = 0, 0
    while rank < len(R) and col < ncols:
        piv = next((i for i in range(rank, len(R)) if R[i][col] != 0), None)
        if piv is None:
            col += 1
            continue
        R[rank], R[piv] = R[piv], R[rank]
        p = R[rank][col]
        R[rank] = [x / p for x in R[rank]]
        for i in range(len(R)):
            if i != rank and R[i][col] != 0:
                f = R[i][col]
                R[i] = [a - f * b for a, b in zip(R[i], R[rank])]
        rank += 1
        col += 1
    return ncols - rank


def proportional(m, v):
    """True iff m is a rational multiple of v (v nonzero)."""
    k = next(i for i, x in enumerate(v) if x != 0)
    return all(m[i] * v[k] == v[i] * m[k] for i in range(len(v)))


def readouts(L):
    n = 2 * L
    def vec(pairs):
        v = [0] * n
        for idx, c in pairs:
            v[idx] += c
        return v
    return {
        "u0": vec([(L + 0, 1)]),
        "u0-u1": vec([(L + 0, 1), (L + 1, -1)]),
        "u0-u2": vec([(L + 0, 1), (L + 2, -1)]),
        "u0+u0prev": vec([(L + 0, 1), (0, 1)]),
    }


# Part R: torus (R/Z)^{2L}; premises of the NO-GO theorem and B-only invariant characters.
def part_R():
    out = {}
    for L in range(3, 9):
        n = 2 * L
        F = wave_matrix(L)
        J = [[0] * n for _ in range(n)]
        for i in range(L):
            J[i][L + i] = 1
            J[L + i][i] = -1
        check(matmul(matmul(transpose(F), J), F) == J, f"symplectic L={L}")
        FL = matpow(F, L)
        M = [[FL[i][j] - int(i == j) for j in range(n)] for i in range(n)]
        MM = matmul(M, M)
        check(any(any(r) for r in M) and not any(any(r) for r in MM), f"M!=0, M^2=0 L={L}")
        # Lambda_fin = {m : m M = 0}; m M = 0  <=>  M^T m^T = 0
        lam_fin_dim = nullspace_rank(transpose(M), n)
        rows = {}
        for name, v in readouts(L).items():
            in_fin = not any(rowvec_mat(v, M))
            orbit_prop = []
            w = v
            for s in range(1, 2 * L + 1):
                w = rowvec_mat(w, F)
                orbit_prop.append(proportional(w, v))
            hidden_influence = not all(orbit_prop)
            vcoords = [i for i, x in enumerate(v) if x != 0]
            # B-only invariant characters: m M = 0 and (m F^s)_j = 0 for j in V, s = 0..L-1
            cons = [list(r) for r in transpose(M)]
            Fs = identity(n)
            for s in range(L):
                for j in vcoords:
                    cons.append([Fs[k][j] for k in range(n)])   # (m F^s)_j = sum_k m_k Fs[k][j]
                Fs = matmul(Fs, F)
            b_only_dim = nullspace_rank(cons, n)
            rows[name] = {"v_in_Lambda_fin": in_fin, "hidden_influence": hidden_influence,
                          "B_only_invariant_character_dim": b_only_dim}
        out[str(L)] = {"Lambda_fin_dim": lam_fin_dim, "readouts": rows}
    return out


# Part P: p-adic carrier through its quotient (Z/p^J)^{2L}; search 𝓔 for a member
# with nonconstant e_V, and compute shell weights, invariance and flux.
def solve_affine(eqs, nunk):
    """Gaussian elimination over Q for sparse equations {var: coeff}, rhs.
    Returns (consistent, rank)."""
    pivots = {}  # var -> (row dict, rhs)
    for row, rhs in eqs:
        row = {k: Fraction(v) for k, v in row.items() if v != 0}
        rhs = Fraction(rhs)
        changed = True
        while changed:
            changed = False
            for var in list(row):
                if var in pivots:
                    prow, prhs = pivots[var]
                    f = row[var]
                    for k, c in prow.items():
                        row[k] = row.get(k, 0) - f * c
                        if row[k] == 0:
                            del row[k]
                    rhs -= f * prhs
                    changed = True
                    break
        if not row:
            if rhs != 0:
                return False, len(pivots)
            continue
        var = min(row)
        c = row[var]
        row = {k: v / c for k, v in row.items()}
        rhs = rhs / c
        # back-substitute into existing pivots
        for pv, (prow, prhs) in list(pivots.items()):
            if var in prow:
                f = prow[var]
                for k, cc in row.items():
                    prow[k] = prow.get(k, 0) - f * cc
                    if prow[k] == 0:
                        del prow[k]
                pivots[pv] = (prow, prhs - f * rhs)
        pivots[var] = (row, rhs)
    return True, len(pivots)


def solution(eqs, nunk):
    """Return one rational solution (free variables set to 0) or None."""
    pivots = {}
    for row, rhs in eqs:
        row = {k: Fraction(v) for k, v in row.items() if v != 0}
        rhs = Fraction(rhs)
        for var in sorted(pivots):
            if var in row:
                prow, prhs = pivots[var]
                f = row[var]
                for k, c in prow.items():
                    row[k] = row.get(k, 0) - f * c
                    if row[k] == 0:
                        del row[k]
                rhs -= f * prhs
        if not row:
            if rhs != 0:
                return None
            continue
        var = min(row)
        c = row[var]
        row = {k: v / c for k, v in row.items()}
        rhs /= c
        for pv in list(pivots):
            prow, prhs = pivots[pv]
            if var in prow:
                f = prow[var]
                for k, cc in row.items():
                    prow[k] = prow.get(k, 0) - f * cc
                    if prow[k] == 0:
                        del prow[k]
                pivots[pv] = (prow, prhs - f * rhs)
        pivots[var] = (row, rhs)
    x = [Fraction(0)] * nunk
    for var, (row, rhs) in pivots.items():
        x[var] = rhs - sum(c * x[k] for k, c in row.items() if k != var)
    return x


def part_P(L, p, J, readout, vcoords, theta):
    n = 2 * L
    q = p ** J
    F = wave_matrix(L)
    bcoords = [i for i in range(n) if i not in vcoords]
    def apply(x):
        return tuple(sum(F[i][k] * x[k] for k in range(n)) % q for i in range(n))
    def theta_map(x):  # time reversal (a, b) -> (b, a)
        return tuple(x[L:]) + tuple(x[:L])
    def cell(x):
        return readout(x) % p
    bindex = {}
    for y in product(range(q), repeat=len(bcoords)):
        bindex[y] = len(bindex)
    nunk = p + len(bindex)          # e_V(0..p-1), E_B(y)
    def evars(x):
        d = {cell(x): 1}
        k = p + bindex[tuple(x[i] for i in bcoords)]
        d[k] = d.get(k, 0) + 1
        return d
    eqs = []
    pts = list(product(range(q), repeat=n))
    maps = [apply] + ([theta_map] if theta else [])
    for x in pts:
        for g in maps:
            y = g(x)
            row = dict(evars(x))
            for k, c in evars(y).items():
                row[k] = row.get(k, 0) - c
            row = {k: c for k, c in row.items() if c != 0}
            if row:
                eqs.append((row, 0))
    base_ok, _ = solve_affine(eqs, nunk)
    res = {"L": L, "p": p, "J": J, "V_coords": vcoords, "theta_invariance_required": theta,
           "points": len(pts)}
    sol = solution(eqs + [({0: 1, 1: -1}, 1)], nunk)
    res["nonconstant_eV_exists"] = sol is not None
    if sol is None:
        return res
    eV = sol[:p]
    EB = {y: sol[p + i] for y, i in bindex.items()}
    e = {x: eV[cell(x)] + EB[tuple(x[i] for i in bcoords)] for x in pts}
    check(all(e[apply(x)] == e[x] for x in pts), "found e is F-invariant")
    if theta:
        check(all(e[theta_map(x)] == e[x] for x in pts), "found e is Theta-invariant")
    res["e_V"] = [str(t) for t in eV]
    # shells: weights, Omega_B, flux, invariance of the conditioned law
    shells = {}
    for E in sorted(set(e.values())):
        S = [x for x in pts if e[x] == E]
        Sset = set(S)
        inv = all(apply(x) in Sset for x in S)
        cm = [Fraction(sum(1 for x in S if cell(x) == i), len(S)) for i in range(p)]
        # Omega_B(E - e_V(i)) = Haar mass of {y : E_B(y) = E - e_V(i)} (counting on quotient / q^|B|)
        omega = [Fraction(sum(1 for y in bindex if EB[y] == E - eV[i]), len(bindex)) for i in range(p)]
        Z = sum(Fraction(1, p) * w for w in omega)   # visible cell mass 1/p each (checked below)
        pred = [Fraction(1, p) * w / Z if Z else None for w in omega]
        flux01 = sum(1 for x in S if cell(x) == 0 and cell(apply(x)) == 1)
        flux10 = sum(1 for x in S if cell(x) == 1 and cell(apply(x)) == 0)
        shells[str(E)] = {"size": len(S), "invariant": inv,
                          "cell_weights": [str(c) for c in cm],
                          "Omega_B_formula_weights": [str(c) for c in pred],
                          "formula_matches": cm == pred, "flux01": flux01, "flux10": flux10}
        check(inv, f"shell E={E} invariant")
    vis_mass = [Fraction(sum(1 for x in pts if cell(x) == i), len(pts)) for i in range(p)]
    check(all(m == Fraction(1, p) for m in vis_mass), "visible cells have equal Haar mass")
    res["shells"] = shells
    res["two_cell_shell_with_positive_flux"] = any(
        s["flux01"] > 0 and s["flux10"] > 0 for s in shells.values())
    return res


# Solver controls: maps with a known answer for the existence of a nonconstant e_V.
def solver_controls():
    global wave_matrix
    orig = wave_matrix
    L = 3
    def ident(L):
        return identity(2 * L)
    def bperm(L):
        n = 2 * L
        F = [[0] * n for _ in range(n)]
        B = [i for i in range(n) if i != L]
        F[L][L] = 1
        for a, b in zip(B, B[1:] + B[:1]):
            F[b][a] = 1
        return F
    res = {}
    for name, fn in (("identity", ident), ("B_permutation", bperm)):
        wave_matrix = fn
        r = part_P(L, 2, 1, lambda x: x[L], [L], False)
        res[name] = r["nonconstant_eV_exists"]
        check(r["nonconstant_eV_exists"], "solver control " + name + " finds a solution")
    wave_matrix = orig
    return res


# Orbit supports of each readout under F (exact), for the measurable case.
def orbit_supports():
    out = {}
    for L in range(3, 9):
        F = wave_matrix(L)
        row = {}
        for name, v in readouts(L).items():
            vc = [i for i, x in enumerate(v) if x]
            w, per, ok = v, None, []
            for s in range(1, 2 * L + 1):
                w = rowvec_mat(w, F)
                if w == v:
                    per = s
                    break
                ok.append(all(w[i] == 0 for i in vc) or proportional(w, v))
            row[name] = {"period": per, "images_V_free_or_proportional": all(ok) if per else None}
        out[str(L)] = row
    return out


def main():
    out = {"part_R": part_R(), "orbit_supports": orbit_supports(),
           "solver_controls": solver_controls()}
    P = []
    L = 3
    u0 = lambda x: x[L + 0]
    u0sym = lambda x: x[L + 0] + x[0]
    for J in (1, 2):
        P.append(part_P(L, 2, J, u0, [L + 0], False))
        P.append(part_P(L, 2, J, u0, [L + 0, 0], False))
        P.append(part_P(L, 2, J, u0sym, [L + 0, 0], True))
    for Lx in (4, 5):
        u = lambda x, Lx=Lx: x[Lx + 0]
        us = lambda x, Lx=Lx: x[Lx + 0] + x[0]
        P.append(part_P(Lx, 2, 1, u, [Lx + 0], False))
        P.append(part_P(Lx, 2, 1, us, [Lx + 0, 0], True))
    out["part_P"] = P
    out["checks"] = CHECKS
    print(json.dumps(out, indent=1, sort_keys=True))
    return 0 if CHECKS["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
