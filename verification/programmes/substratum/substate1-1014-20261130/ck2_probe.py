#!/usr/bin/env python3
"""SUBSTATE-1 (#1014) CK-2: computed controls of PLAN section 8.

Python standard library only. Exact integer and rational arithmetic except the
one labelled floating-point cross-check in C-REPARAM, which certifies nothing.
Prints one JSON object and exits 0 only if every control matches its known
answer; exits 1 otherwise.
"""
import json
import math
import sys
from collections import Counter
from fractions import Fraction
from itertools import product

RESULTS = []


def record(cid, ok, detail):
    RESULTS.append({"control": cid, "pass": bool(ok), "detail": detail})


def log2_pow2(fr):
    """Exact log2 of a positive power of two given as a Fraction."""
    n, d = fr.numerator, fr.denominator
    if n == 1 and d & (d - 1) == 0:
        return -(d.bit_length() - 1)
    if d == 1 and n & (n - 1) == 0:
        return n.bit_length() - 1
    raise ValueError("not a power of two")


def entropy_bits_uniform(counter):
    """Exact entropy, in bits, of the law given by a Counter whose weights are
    all equal and whose support size is a power of two; None otherwise."""
    weights = set(counter.values())
    size = len(counter)
    if len(weights) != 1 or size & (size - 1):
        return None
    return size.bit_length() - 1


def support_exponent(counter, q):
    """For a uniform law whose support size is a power of q, return the exponent."""
    weights = set(counter.values())
    if len(weights) != 1:
        return None
    size, e = len(counter), 0
    while size % q == 0 and size > 1:
        size //= q
        e += 1
    return e if size == 1 else None


# C-LEAK (B): an R/Z mode with Haar measure, read at resolution 2^-k.
def c_leak():
    ok, rows = True, []
    for k in range(1, 13):
        p = Fraction(1, 2 ** k)  # Haar mass of each dyadic cell [j/2^k, (j+1)/2^k)
        mass = p * 2 ** k
        h = -sum(p * log2_pow2(p) for _ in range(2 ** k))
        rows.append([k, str(h)])
        ok &= (mass == 1) and (h == k)
    record("C-LEAK", ok, {"k_and_entropy_bits": rows,
                          "known": "Shannon entropy of the k-bit readout under Haar = k bits; unbounded in k"})


# C-LEAK-acc (O): a finite (one-bit) readout applied each tick to a continuum
# mode. The mode is the compact group (Z/2)^Z with Haar (fair product) measure
# and the invertible left shift; the readout is the coordinate x_0. The record
# after t ticks is (x_0, ..., x_{t-1}); enumeration over those t coordinates is
# exact because the Haar marginal on them is uniform.
def c_leak_acc():
    ok, rows = True, []
    for t in range(1, 13):
        records = Counter()
        for word in product((0, 1), repeat=t):
            rec = tuple(word[s] for s in range(t))  # x_0 of shift^s(x) = x_s
            records[rec] += 1
        h = entropy_bits_uniform(records)
        rows.append([t, h])
        ok &= (h == t)
    record("C-LEAK-acc", ok, {"ticks_and_record_entropy_bits": rows,
                              "known": "cumulative record entropy unbounded in t (= t bits here)"})


def ring_boundary_edges(n_sites, region):
    region = set(region)
    return sum(1 for i in range(n_sites)
               if (i in region) != (((i + 1) % n_sites) in region))


# C-AREA+ (B): q = 2, uniform law on configurations of fixed global parity.
def c_area_plus():
    ok, rows = True, []
    for n_sites, region in ((8, (0, 1, 2)), (8, (0,)), (6, (0, 1, 2, 3, 4))):
        comp = tuple(i for i in range(n_sites) if i not in region)
        joint, mv, mc = Counter(), Counter(), Counter()
        for x in product((0, 1), repeat=n_sites):
            if sum(x) % 2:
                continue
            xv = tuple(x[i] for i in region)
            xc = tuple(x[i] for i in comp)
            joint[(xv, xc)] += 1
            mv[xv] += 1
            mc[xc] += 1
        hv, hc, hj = (entropy_bits_uniform(c) for c in (mv, mc, joint))
        mi = hv + hc - hj
        bnd = ring_boundary_edges(n_sites, region)
        rows.append({"N": n_sites, "V": list(region), "I_bits": mi, "boundary_edges": bnd})
        ok &= (mi == 1) and (mi <= bnd)
    record("C-AREA+", ok, {"cases": rows, "known": "I(V;V^c) = 1 bit"})


# C-AREA- (B): a law copying the interior of V into V^c on a ring.
def c_area_minus():
    ok, rows = True, []
    n_sites, region = 12, tuple(range(6))
    interior = tuple(i for i in region
                     if ((i - 1) % n_sites) in region and ((i + 1) % n_sites) in region)
    comp = tuple(i for i in range(n_sites) if i not in region)
    bnd = ring_boundary_edges(n_sites, region)
    for q in (2, 3):
        joint, mv, mc = Counter(), Counter(), Counter()
        for xv in product(range(q), repeat=len(region)):
            vals = dict(zip(region, xv))
            xc_list = [0] * len(comp)
            for j, i in enumerate(interior):
                xc_list[j] = vals[i]  # copy V-interior into the first sites of V^c
            xc = tuple(xc_list)
            joint[(xv, xc)] += 1
            mv[xv] += 1
            mc[xc] += 1
        ev, ec, ej = (support_exponent(c, q) for c in (mv, mc, joint))
        mi_exp = ev + ec - ej  # I = mi_exp * log2 q, exactly
        rows.append({"q": q, "interior_sites": len(interior), "boundary_edges": bnd,
                     "I_in_units_of_log2_q": mi_exp})
        ok &= (mi_exp == len(interior)) and (mi_exp > bnd)
    record("C-AREA-", ok, {"cases": rows,
                           "known": "I = |V interior| log2 q > |boundary| log2 q"})


# C-REPARAM (B): U(1) with normalized Haar d(theta)/2pi, e = 1 - cos(theta),
# e' = g(e) with g(e) = e^2. Exact identities checked on squared quantities
# (pi^2 Omega^2 is rational at rational E) and on log-slopes (rational).
def c_reparam():
    ok, rows = True, []

    def pi2_omega_sq(e):  # pi^2 Omega(E)^2 = 1/(E(2-E)), from P(e<=E) = arccos(1-E)/pi
        return 1 / (e * (2 - e))

    def pi2_omega_prime_sq_direct(ep):
        # P(e^2 <= E') = arccos(1 - sqrt(E'))/pi; with s = sqrt(E') rational here,
        # d/dE' = 1/(pi * 2s * sqrt(s(2-s)))  =>  pi^2 Omega'^2 = 1/(4 s^2 s(2-s))
        s = sqrt_rational(ep)
        return 1 / (4 * s * s * s * (2 - s))

    def beta(e):  # d/dE ln Omega(E) = -(1-E)/(E(2-E))
        return -(1 - e) / (e * (2 - e))

    for e in (Fraction(1, 4), Fraction(1, 3), Fraction(1, 2), Fraction(2, 3),
              Fraction(3, 4), Fraction(1), Fraction(5, 4), Fraction(3, 2)):
        gp, gpp = 2 * e, Fraction(2)
        ep = e * e
        jac_ok = pi2_omega_prime_sq_direct(ep) == pi2_omega_sq(e) / (gp * gp)
        # slope of ln Omega' in E: d/dE[-1/2 ln(E(2-E)) - ln(2E)] = beta - 1/E = beta - g''/g'
        slope_e_direct = -(2 - 2 * e) / (2 * e * (2 - e)) - 1 / e
        slope_e_ok = slope_e_direct == beta(e) - gpp / gp
        slope_ep = (beta(e) - gpp / gp) / gp
        rows.append({"E": str(e), "jacobian_rule": jac_ok, "slope_in_E": str(slope_e_direct),
                     "slope_in_Eprime": str(slope_ep)})
        ok &= jac_ok and slope_e_ok
    # floating-point cross-check of the normalization 1/(pi sqrt(E(2-E))) only
    fp = []
    for e in (0.25, 0.5, 1.0, 1.5):
        h = 1e-6
        num = (math.acos(1 - (e + h)) - math.acos(1 - (e - h))) / (2 * h * math.pi)
        fp.append([e, abs(num - 1 / (math.pi * math.sqrt(e * (2 - e))))])
    record("C-REPARAM", ok, {"exact": rows,
                             "float_cross_check_abs_diff (not certification)": fp,
                             "known": "Omega(E) = 1/(pi sqrt(E(2-E))); Omega'(E') = Omega(E)/g'(E); "
                                      "slope in E shifts by -g''/g'; in E' it is (beta - g''/g')/g'"})


def sqrt_rational(fr):
    n, d = fr.numerator, fr.denominator
    rn, rd = math.isqrt(n), math.isqrt(d)
    if rn * rn != n or rd * rd != d:
        raise ValueError("not a rational square")
    return Fraction(rn, rd)


# C-SCORE: the CK-3 cross-check must detect a flagged candidate given a label.
def cross_check(detector_record, label_table):
    errors = []
    for cand, label in label_table.items():
        flags = detector_record.get(cand, [])
        if flags and label not in ("EXCLUDED",):
            errors.append({"candidate": cand, "flags": flags, "label": label})
    return errors


def c_score():
    bad = cross_check({"X": ["A1-RESTORE (a)"]}, {"X": "PARTIAL"})
    good = cross_check({"X": ["A1-RESTORE (a)"], "Y": []}, {"X": "EXCLUDED", "Y": "PARTIAL"})
    record("C-SCORE", len(bad) == 1 and not good,
           {"mock_flagged_scored_PARTIAL_detected": bad, "consistent_mock_errors": good})


def main():
    for f in (c_leak, c_leak_acc, c_area_plus, c_area_minus, c_reparam, c_score):
        f()
    allok = all(r["pass"] for r in RESULTS)
    print(json.dumps({"controls": RESULTS, "all_pass": allok}, indent=1, sort_keys=True))
    return 0 if allok else 1


if __name__ == "__main__":
    sys.exit(main())
