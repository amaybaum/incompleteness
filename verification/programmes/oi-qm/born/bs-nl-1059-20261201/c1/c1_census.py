#!/usr/bin/env python3
"""BS-NL C1 cycle census (BS-PLAN.md section 9, question Q4c), with controls K-LIN-C1 and K-DEG (section 8).

Plan: verification/programmes/oi-qm/born/bs-nl-1059-20261201/BS-PLAN.md, blob
5e9f0723edf98c37f086bec6bcb811d9f7fd0cc4.

Carrier S-tor: torus (Z/L)^d, each site a (current, previous) pair in Z/q. The step is the (xiii) form
    phi(u, v) = (F(u) - v, u),   u = x(t), v = x(t-1),
with F local and translation-commuting. Neighbours of a site are the 2d sites i +/- e_j, read as a multiset
(on L = 2 a neighbour is read twice, SM:294). [[v]] is the representative of v in {0, ..., q-1}.

Integer state encoding: N = L^d sites, sites in lexicographic coordinate order; base-q digits 0..N-1 hold
the current slice u, digits N..2N-1 the previous slice v; index = sum_k digit_k q^k.

Modes
  --controls OUTDIR   run K-LIN-C1 and K-DEG (section 8) and write OUTDIR/controls.json.
  --census OUTDIR     run the C1 census cells under the owner's RESOLUTION of OPEN_POINTS, apply the Q4c rule
                      (governing carrier-pair reading, secondary current-value reading), generate the section 7
                      verdict, and write OUTDIR/census.json. It refuses to run unless OUTDIR/controls.json was
                      written by this exact script (sha256) and K-LIN-C1 and K-DEG passed.
  --worker TASK       internal: run one instance (JSON task) and print its JSON record.

Resource enforcement: every instance runs in its own subprocess under RLIMIT_AS = 4 GiB and RLIMIT_CPU =
the remaining total budget (7200 CPU seconds over all runs, kept in OUTDIR/cpu_ledger.json). An instance that
hits either limit stops the run; there is no fallback.

Output schema (controls.json; census.json has the same envelope)
  {"schema": "bs-nl-c1/1", "plan_blob": str, "mode": "controls"|"census", "status": str,
   "records": [record, ...], "controls": {id: {"pass": bool, "detail": ...}},
   "open_points": [{"id": str, "plan_text": [exact plan lines], "readings": [str, ...]}],
   "resources": {"cpu_seconds_total": float, "cpu_budget_seconds": 7200, "rlimit_as_bytes": int,
                 "peak_rss_kib_max": int}}
  record = {"instance": {"d","L","q","states"}, "member": str, "role": str,
            "bijective": bool,
            "cycle_lengths": {length(str): count},            # compact length -> count map
            "cycles": int, "longest_length": int, "longest_count": int,
            "largest_cycle_fraction": "num/den",              # exact rational
            "longest_invariance": {"translations": {axis(str): n_invariant}, "all_translations": n,
                                   "R": n_invariant},       # number of longest cycles mapped to themselves
            "q4b_instance_label": "UNIQUE"|"NON-UNIQUE",
            "marginal_summary": null | {"governing": summary, "secondary": summary},
            "q4c_label": null | "TYPICAL"|"NOT-TYPICAL", "q4c_secondary_label": ..., "q4c_note": str,
            "cpu_seconds": float, "peak_rss_kib": int, ...control- or cell-specific fields}
  summary = {"reading", "K_site", "K_pair", "tabulated_cycles", "by_length_tabulated": {length: [cycles,
             passing]}, "typical_cycles", "typical_mass": "num/den", "min_over_tabulated_of_max_tv",
             "longest_cycles": {...}, "label"}
  census.json adds "resolution", "controls_record", "label_table" and "verdict" {"rule_fired", "sentence",
  "paper_inputs", "ec_comparisons"}.
"""
import json
import math
import os
import resource
import signal
import subprocess
import sys
from fractions import Fraction

PLAN_BLOB = "5e9f0723edf98c37f086bec6bcb811d9f7fd0cc4"
CPU_BUDGET_SECONDS = 7200
AS_LIMIT_BYTES = 4 * 1024 ** 3
SCHEMA = "bs-nl-c1/1"

# Points on which BS-PLAN.md does not fix the computation, quoted exactly, and the owner's resolution of them
# (RESOLUTION), which governs the census.
OPEN_POINTS = [
    {
        "id": "OP-1 Q4c marginals",
        "plan_text": ["- *Q4c (computation C1, only if approved).* Per instance: the Q4b label, the fraction of phase space in the largest cycle, and TYPICAL or NOT-TYPICAL.", "- TYPICAL: cycles whose one-site and adjacent-pair empirical marginals lie within total variation 0.05 of uniform hold at least 0.99 of phase space."],
        "readings": [
            "site variable: the (current, previous) pair in (Z/q)^2 (section 2, S-tor) or the current value in Z/q",
            "per cycle: the marginal at every site and every adjacent pair (each within 0.05), or the marginal "
            "averaged over sites and over adjacent pairs",
            "adjacent pairs at d >= 2: along every axis, or along one axis",
        ],
    },
    {
        "id": "OP-2 d = 2 analogs, R_q",
        "plan_text": ["All the rules are test objects, not premises (\u00a7A.50 item 6). The definitions are those on `main`. The d = 1 analogs, which only the computations of \u00a79 use, are fixed here.", "| `R_q` | `\u230a(\u03a3_{j\u223ci}\u27e6x_j\u27e7 + 1)/3\u230b`; d = 1: `\u230a(\u03a3 + 1)/2\u230b` | SM:294 | member, flag MS3 | way out (i) of SM:294, motivated by the target; credited only with the flag |", "- The d = 1 analogs replace the six neighbours by two and keep each formula; S3's count lies in `{0, 1, 2}`.", "- d = 2, L = 3, `q = 2`: 2\u00b9\u2078 states."],
        "readings": [
            "the plan fixes the d = 3 and d = 1 forms only; for members written over the neighbours the "
            "four-neighbour reading at d = 2 is literal, but R_q's divisor at d = 2 is not fixed (3 as at d = 3, "
            "2 as at d = 1, or no R_q cell at d = 2)",
        ],
    },
]

RESOLUTION = {
    "record": "#1059 comment 7445531577, owner amaybaum, 2026-12-05",
    "quote": ["- OP-1: adopt the strict full-carrier-pair reading at every site and adjacent pair along every "
              "axis. Report the current-value-only reading as a secondary, non-governing result.",
              "- OP-2: select option (a), omitting the undefined two-dimensional R_q case."],
    "governing_rule": ("a cycle counts toward TYPICAL iff (i) at every site its empirical marginal of the carrier "
                       "pair in (Z/q)^2 and (ii) at every adjacent pair of sites along every axis its empirical "
                       "marginal of the joint carrier pairs in (Z/q)^4 are each within TV 0.05 of uniform (TV <= "
                       "1/20, exact); TYPICAL iff such cycles cover at least 99/100 of phase space; marginals over "
                       "the cycle's states, each weighted equally"),
    "secondary_rule": "the same rule with current values: Z/q at one site, (Z/q)^2 at an adjacent pair",
}


# ----------------------------------------------------------------------------------------------- the model

def torus_sites(d, L):
    import itertools
    coords = list(itertools.product(range(L), repeat=d))
    index = {c: i for i, c in enumerate(coords)}
    return coords, index


def neighbour_lists(d, L):
    """For each site, the 2d neighbours i + e_j, i - e_j (multiset), and the distinct neighbours."""
    coords, index = torus_sites(d, L)
    multi, distinct = [], []
    for c in coords:
        m = []
        for j in range(d):
            for s in (1, -1):
                c2 = list(c)
                c2[j] = (c2[j] + s) % L
                m.append(index[tuple(c2)])
        multi.append(m)
        seen = []
        for k in m:
            if k not in seen:
                seen.append(k)
        distinct.append(seen)
    return multi, distinct


def translation_perm(d, L, axis):
    """site permutation of the unit translation along axis: (T u)_i = u_{i - e_axis}."""
    coords, index = torus_sites(d, L)
    src = []
    for c in coords:
        c2 = list(c)
        c2[axis] = (c2[axis] - 1) % L
        src.append(index[tuple(c2)])
    return src


def all_digits(q, n_digits):
    import numpy as np
    S = q ** n_digits
    idx = np.arange(S, dtype=np.int64)
    D = np.empty((n_digits, S), dtype=np.uint8)
    t = idx.copy()
    for k in range(n_digits):
        D[k] = (t % q).astype(np.uint8)
        t //= q
    return D


def index_of_rows(rows, q):
    import numpy as np
    out = np.zeros(rows[0].shape[0], dtype=np.int64)
    w = 1
    for r in rows:
        out += r.astype(np.int64) * w
        w *= q
    return out


def is_power_of_two(q):
    return q >= 2 and q & (q - 1) == 0


def drive(member, rows, q, d, alpha=None):
    """F at one site from its neighbour rows (list of uint8 arrays, the multiset). Returns int64 array in [0, q)."""
    import numpy as np
    r = [x.astype(np.int64) for x in rows]
    if member == "LIN":
        s = r[0].copy()
        for x in r[1:]:
            s += x
        return (alpha * s) % q
    if member == "LIN-ONCE":                       # rows here are the distinct neighbours
        s = r[0].copy()
        for x in r[1:]:
            s += x
        return s % q
    if member == "S4":
        s = np.zeros_like(r[0])
        for a in range(len(r)):
            for b in range(a + 1, len(r)):
                s += r[a] * r[b]
        return s % q
    if member == "R_q":
        s = r[0].copy()
        for x in r[1:]:
            s += x
        if d == 3:
            return ((s + 1) // 3) % q
        if d == 1:
            return ((s + 1) // 2) % q
        raise ValueError("R_q has no fixed form at d = %d (open point OP-2)" % d)
    if member == "S1":
        m = r[0].copy()
        for x in r[1:]:
            m = np.maximum(m, x)
        return m % q
    if member == "S2":
        mx = r[0].copy()
        mn = r[0].copy()
        for x in r[1:]:
            mx = np.maximum(mx, x)
            mn = np.minimum(mn, x)
        return (mx + mn) % q
    if member == "S3":
        c = np.zeros_like(r[0])
        for x in r:
            c += (2 * x >= q).astype(np.int64)     # [[x]] >= q/2, exact in integers
        return c % q
    if member == "X-NL":
        if not is_power_of_two(q):
            raise ValueError("X-NL needs q = 2^n")
        n = q.bit_length() - 1
        y = r[0].copy()
        for x in r[1:]:
            y ^= x
        return ((y >> 1) | ((y & 1) << (n - 1))) % q   # digit k of rho(y) is digit k+1 of y
    raise ValueError("unknown member " + member)


def step_permutation(member, d, L, q, alpha=None, D=None):
    """The step phi as a permutation of state indices: P[s] = index of phi(s)."""
    import numpy as np
    N = L ** d
    if D is None:
        D = all_digits(q, 2 * N)
    multi, distinct = neighbour_lists(d, L)
    nbrs = distinct if member == "LIN-ONCE" else multi
    new_u = []
    for i in range(N):
        F = drive(member, [D[k] for k in nbrs[i]], q, d, alpha)
        new_u.append(((F - D[N + i].astype(np.int64)) % q).astype(np.uint8))
    rows = new_u + [D[i] for i in range(N)]       # new previous slice = old current slice
    return index_of_rows(rows, q), D


def cycle_labels(P):
    """lab[s] = least index on the cycle of s, by pointer doubling (exact for a permutation)."""
    import numpy as np
    n = P.size
    lab = np.arange(n, dtype=np.int64)
    Q = P.copy()
    for _ in range(max(1, math.ceil(math.log2(max(n, 2)))) + 1):
        lab = np.minimum(lab, lab[Q])
        Q = Q[Q]
    return lab


def traversal_lengths(P):
    """Independent cycle census by plain traversal (used as a cross-check on the control instances)."""
    import numpy as np
    n = P.size
    seen = np.zeros(n, dtype=bool)
    Pl = P.tolist()
    out = {}
    for s in range(n):
        if seen[s]:
            continue
        x, c = s, 0
        while not seen[x]:
            seen[x] = True
            c += 1
            x = Pl[x]
        out[c] = out.get(c, 0) + 1
    return out


def census_record(P, D, d, L, q):
    """Unambiguous C1 outputs for one map: cycle multiset, longest cycles, their invariance under the unit
    translations and under R(u, v) = (v, u)."""
    import numpy as np
    N = L ** d
    S = P.size
    bij = bool(np.bincount(P, minlength=S).max() == 1) if S > 0 else True
    lab = cycle_labels(P)
    sizes = np.bincount(lab, minlength=S)
    reps = np.nonzero(sizes)[0]
    lens = sizes[reps]
    ul, uc = np.unique(lens, return_counts=True)
    multiset = {str(int(a)): int(b) for a, b in zip(ul, uc)}
    longest = int(ul[-1])
    longest_reps = reps[lens == longest]
    longest_mask = np.zeros(S, dtype=bool)
    longest_mask[longest_reps] = True                      # indexed by label
    rows = [D[k] for k in range(2 * N)]

    def invariant_count(img):
        lab_img = lab[img]
        bad = lab_img != lab
        bad_labels = np.unique(lab[bad])
        is_bad = np.zeros(S, dtype=bool)
        is_bad[bad_labels] = True
        return int(np.count_nonzero(longest_mask & ~is_bad)), is_bad

    trans = {}
    any_bad = np.zeros(S, dtype=bool)
    for j in range(d):
        src = translation_perm(d, L, j)
        img = index_of_rows([rows[src[i]] for i in range(N)] + [rows[N + src[i]] for i in range(N)], q)
        n_inv, is_bad = invariant_count(img)
        trans[str(j)] = n_inv
        any_bad |= is_bad
    all_trans = int(np.count_nonzero(longest_mask & ~any_bad))
    imgR = index_of_rows([rows[N + i] for i in range(N)] + [rows[i] for i in range(N)], q)
    n_R, _ = invariant_count(imgR)
    return {
        "instance": {"d": d, "L": L, "q": q, "states": int(S)},
        "bijective": bij,
        "cycle_lengths": multiset,
        "cycles": int(reps.size),
        "longest_length": longest,
        "longest_count": int(longest_reps.size),
        "largest_cycle_fraction": str(Fraction(longest, int(S))),
        "longest_invariance": {"translations": trans, "all_translations": all_trans, "R": n_R},
        "q4b_instance_label": "UNIQUE" if longest_reps.size == 1 else "NON-UNIQUE",
        "marginal_summary": None,
        "q4c_label": None,
        "q4c_note": "Q4c is not part of a control record",
    }, lab


# ------------------------------------------------------------------------------------- Q4c marginals (exact)

def forward_neighbour(d, L, axis):
    coords, index = torus_sites(d, L)
    out = []
    for c in coords:
        c2 = list(c)
        c2[axis] = (c2[axis] + 1) % L
        out.append(index[tuple(c2)])
    return out


def fr(num, den):
    return str(Fraction(int(num), int(den)))


def q4c_evaluate(lab, sizes, D, d, L, q, reading):
    """Exact Q4c evaluation under one reading ("carrier-pair" governs, "current-value" is secondary).

    For a cycle of length l and a marginal on K values with counts n_x, TV = sum_x |K n_x - l| / (2 K l).
    TV <= 1/20  iff  10 * sum_x |K n_x - l| <= K l   (integers, exact).
    Support bound: a cycle of length l has at most l support points, so TV >= (K - l)/K; if 20 l < 19 K then
    TV > 1/20 and the cycle fails. Only cycles with 20 l >= 19 K_pair are tabulated (K_pair >= K_site)."""
    import numpy as np
    N = L ** d
    S = lab.size
    if reading == "carrier-pair":
        K1 = q * q

        def code(i, idx):
            return D[i][idx].astype(np.int64) + q * D[N + i][idx].astype(np.int64)
    else:
        K1 = q

        def code(i, idx):
            return D[i][idx].astype(np.int64)
    K2 = K1 * K1
    lens_state = sizes[lab]
    cand_states = np.nonzero(20 * lens_state >= 19 * K2)[0]
    uniq, inv = np.unique(lab[cand_states], return_inverse=True)
    nc = int(uniq.size)
    ell = sizes[uniq].astype(np.int64)
    max1 = np.zeros(nc, dtype=np.int64)
    max2 = np.zeros(nc, dtype=np.int64)
    if nc:
        base1 = inv.astype(np.int64) * K1
        for i in range(N):
            h = np.bincount(base1 + code(i, cand_states), minlength=nc * K1).reshape(nc, K1)
            s = np.abs(K1 * h - ell[:, None]).sum(axis=1)
            np.maximum(max1, s, out=max1)
            del h
        base2 = inv.astype(np.int64) * K2
        for j in range(d):
            fwd = forward_neighbour(d, L, j)
            for i in range(N):
                c = code(i, cand_states) + K1 * code(fwd[i], cand_states)
                h = np.bincount(base2 + c, minlength=nc * K2).reshape(nc, K2)
                s = np.abs(K2 * h - ell[:, None]).sum(axis=1)
                np.maximum(max2, s, out=max2)
                del h
    pass1 = 10 * max1 <= K1 * ell
    pass2 = 10 * max2 <= K2 * ell
    typ = pass1 & pass2
    mass = int(ell[typ].sum())
    label = "TYPICAL" if 100 * mass >= 99 * S else "NOT-TYPICAL"
    by_len = {}
    for l_, t_ in zip(ell.tolist(), typ.tolist()):
        e = by_len.setdefault(str(l_), [0, 0])
        e[0] += 1
        e[1] += int(t_)
    longest = int(sizes.max())
    lmask = ell == longest
    if lmask.any():
        lo = {"tabulated": True, "count": int(lmask.sum()), "pass": int(typ[lmask].sum()),
              "max_tv_site_range": [fr(max1[lmask].min(), 2 * K1 * longest), fr(max1[lmask].max(), 2 * K1 * longest)],
              "max_tv_pair_range": [fr(max2[lmask].min(), 2 * K2 * longest), fr(max2[lmask].max(), 2 * K2 * longest)]}
    else:
        lo = {"tabulated": False, "pass": 0,
              "note": "20 l < 19 K_pair: every longest cycle has adjacent-pair TV > 1/20 by the support bound"}
    best = None
    if nc:
        tv = [max(Fraction(int(a), 2 * K1 * int(l)), Fraction(int(b), 2 * K2 * int(l)))
              for a, b, l in zip(max1.tolist(), max2.tolist(), ell.tolist())] if nc <= 200000 else None
        if tv is not None:
            best = str(min(tv))
    return {
        "reading": reading, "K_site": K1, "K_pair": K2,
        "tabulation_rule": "cycles with 20 l >= 19 K_pair; all others fail by the support bound",
        "tabulated_cycles": nc,
        "by_length_tabulated": by_len,                     # length -> [cycles, cycles meeting (i) and (ii)]
        "typical_cycles": int(typ.sum()),
        "typical_mass": fr(mass, S),
        "threshold": "99/100",
        "min_over_tabulated_of_max_tv": best,
        "longest_cycles": lo,
        "label": label,
    }, (uniq, max1, max2, ell)


def direct_cycle_tv(P, D, d, L, q, start, reading):
    """Independent check: walk one cycle and compute the worst site and adjacent-pair TV with Fractions."""
    N = L ** d
    Pl = P
    states = [int(start)]
    x = int(Pl[start])
    while x != start:
        states.append(x)
        x = int(Pl[x])
    l = len(states)
    Dc = [[int(D[k][s]) for s in states] for k in range(2 * N)]

    def val(i, t):
        return Dc[i][t] + q * Dc[N + i][t] if reading == "carrier-pair" else Dc[i][t]
    K1 = q * q if reading == "carrier-pair" else q

    def tv(counts, K):
        return sum(abs(Fraction(counts.get(k, 0), l) - Fraction(1, K)) for k in range(K)) / 2
    w1 = max(tv(_count([val(i, t) for t in range(l)]), K1) for i in range(N))
    w2 = Fraction(0)
    for j in range(d):
        fwd = forward_neighbour(d, L, j)
        for i in range(N):
            w2 = max(w2, tv(_count([val(i, t) + K1 * val(fwd[i], t) for t in range(l)]), K1 * K1))
    return l, w1, w2


def _count(vals):
    c = {}
    for v in vals:
        c[v] = c.get(v, 0) + 1
    return c


def task_census(t):
    import numpy as np
    d, L, q = t["d"], t["L"], t["q"]
    P, D = step_permutation(t["member"], d, L, q, t.get("alpha"))
    rec, lab = census_record(P, D, d, L, q)
    sizes = np.bincount(lab, minlength=P.size)
    gov, gdat = q4c_evaluate(lab, sizes, D, d, L, q, "carrier-pair")
    sec, sdat = q4c_evaluate(lab, sizes, D, d, L, q, "current-value")
    checks = []
    if P.size <= 2 ** 20:
        longest_rep = int(np.nonzero(sizes == sizes.max())[0][0])
        for reading, (uniq, m1, m2, ell) in (("carrier-pair", gdat), ("current-value", sdat)):
            K1 = q * q if reading == "carrier-pair" else q
            K2 = K1 * K1
            order = np.argsort(-ell, kind="stable")[:3].tolist() if uniq.size else []
            for k in order:
                l, w1, w2 = direct_cycle_tv(P, D, d, L, q, int(uniq[k]), reading)
                checks.append(bool(l == int(ell[k]) and w1 == Fraction(int(m1[k]), 2 * K1 * l)
                                   and w2 == Fraction(int(m2[k]), 2 * K2 * l)))
            if not uniq.size or longest_rep not in set(uniq.tolist()):
                l, w1, w2 = direct_cycle_tv(P, D, d, L, q, longest_rep, reading)
                checks.append(bool(20 * l < 19 * K2 and w2 > Fraction(1, 20)))
    rec.update({
        "member": t["member"] + ("" if t.get("alpha") is None else " (alpha = %d)" % t["alpha"]),
        "role": "census cell", "comparable_to_LIN": t["comparable"],
        "marginal_summary": {"governing": gov, "secondary": sec},
        "q4c_label": gov["label"], "q4c_secondary_label": sec["label"],
        "q4c_note": "[EC] at this instance only; governing reading carrier-pair, secondary current-value",
        "implementation_check_direct_tv": checks,
    })
    rec["pass"] = bool(rec["bijective"] and all(checks))
    return rec


def census_tasks():
    tasks = []

    def add(d, L, q, member, alpha=None, comparable=True):
        tasks.append({"kind": "census", "d": d, "L": L, "q": q, "member": member, "alpha": alpha,
                      "comparable": comparable,
                      "id": "%s%s d=%d L=%d q=%d" % (member, "" if alpha is None else " a=%d" % alpha, d, L, q)})
    for L in (5, 6, 7, 8):                         # R_q = S1 duplicate, S2, S3 degenerate; X-NL at q = 4 only
        for m in ("LIN", "S4", "S1"):
            add(1, L, 2, m, 1 if m == "LIN" else None)
    for L in (5, 6):                               # S2 degenerate at d = 1
        add(1, L, 4, "LIN", 1)
        add(1, L, 4, "LIN", 3)
        for m in ("S4", "R_q", "S1", "S3", "X-NL"):
            add(1, L, 4, m)
    for m in ("LIN", "S4", "S1", "S2"):            # S3, X-NL degenerate; R_q omitted (OP-2 resolution)
        add(2, 3, 2, m, 1 if m == "LIN" else None)
    for m in ("R_q", "S1", "S2"):                  # LIN, S3, S4, X-NL degenerate; no DISCRIMINATES counted
        add(3, 2, 2, m, comparable=False)
    return tasks


# Paper cells read by the section 7 rule, from BS-PAPER-RESULT.md on main (blob 0502f2372dfd34d9085a7d8dcec3bf9cb67ab808),
# with its independent ACCEPT (BS-PAPER-RESULT-REVIEW.md). Inputs to the unchanged rule, not recomputed here.
PAPER_CELLS = {
    "paper_void_controls_pass": True,
    "ck0_precedes": True,
    "eligible_selects_cells": [],        # no SELECTS (Q3 discriminating, Q3b, Q4b), SELECTED-ON-D+ or PREDICTION-FIXED
    "relocates_cells": [],
    "discriminating_cells": ["Q5 (M6) DEEP-DEPENDENT at t0 = t1 = 1 for R_q, X-NL, S1, S2, S3; LIN CLOSED"],
}


def generate_verdict(controls_green, census_records):
    """Q6 comparison of the [EC] cells with LIN at the same instance, then section 7, first match, unchanged."""
    by_inst = {}
    for r in census_records:
        i = r["instance"]
        by_inst.setdefault((i["d"], i["L"], i["q"]), []).append(r)
    comparisons = []
    ec_differs = []
    for key in sorted(by_inst):
        rs = by_inst[key]
        lins = [r for r in rs if r["member"].startswith("LIN")]
        for r in rs:
            if r["member"].startswith("LIN") or not r["comparable_to_LIN"]:
                continue
            for lr in lins:
                for fld in ("q4b_instance_label", "q4c_label"):
                    same = r[fld] == lr[fld]
                    comparisons.append({"instance": "d=%d L=%d q=%d" % key, "member": r["member"],
                                        "against": lr["member"], "field": fld, "member_label": r[fld],
                                        "LIN_label": lr[fld], "comparison": "SAME" if same else "DISCRIMINATES"})
                    if not same:
                        ec_differs.append("%s at d=%d L=%d q=%d: %s %s, %s %s" % (
                            r["member"], key[0], key[1], key[2], fld, r[fld], lr["member"], lr[fld]))
    if not controls_green:
        rule, sentence = "1 VOID", "VOID: a computation control (K-LIN-C1 or K-DEG) failed; every computed cell is void."
    elif not (PAPER_CELLS["paper_void_controls_pass"] and PAPER_CELLS["ck0_precedes"]):
        rule, sentence = "1 VOID", "VOID: a paper control failed or CK-0 did not precede Q1-Q5."
    elif PAPER_CELLS["eligible_selects_cells"]:
        rule, sentence = "2/3 POS or POS-COND", "requires the paper cells; not generated here"
    elif PAPER_CELLS["relocates_cells"]:
        rule, sentence = "4 RELOCATES", "requires the paper cells; not generated here"
    elif PAPER_CELLS["discriminating_cells"] or ec_differs:
        rule = "5 DIFFERS"
        sentence = ("DIFFERS. Discriminating paper cells: " + "; ".join(PAPER_CELLS["discriminating_cells"]) +
                    ". [EC] cells at the listed instances that differ from LIN at the same instance: " +
                    ("; ".join(ec_differs) if ec_differs else "none") +
                    ". Q4c cells cannot carry POS or POS-COND (section 6, Q4c) and support no class statement.")
    else:
        rule, sentence = "7 INCONCLUSIVE", "INCONCLUSIVE."
    return {"rule_fired": rule, "sentence": sentence, "paper_inputs": PAPER_CELLS,
            "ec_comparisons": comparisons}


# ------------------------------------------------------------------------------------------- worker tasks

def lin_energy(D, d, L, q, alpha):
    """E(u, v) = u.u + v.v - u.A v mod q, A = alpha * sum_j (T_j + T_j^-1) (SM:296; symmetric in u, v)."""
    import numpy as np
    N = L ** d
    multi, _ = neighbour_lists(d, L)
    E = np.zeros(D.shape[1], dtype=np.int64)
    for i in range(N):
        u = D[i].astype(np.int64)
        v = D[N + i].astype(np.int64)
        Av = np.zeros_like(v)
        for k in multi[i]:
            Av += D[N + k].astype(np.int64)
        E += u * u + v * v - alpha * u * Av
    return E % q


def task_klin_c1(t):
    import numpy as np
    d, L, q, alpha = 1, 5, 3, 1
    P, D = step_permutation("LIN", d, L, q, alpha)
    rec, lab = census_record(P, D, d, L, q)
    E = lin_energy(D, d, L, q, alpha)
    conserved = bool(np.array_equal(E[P], E))
    shell = E == 1
    shell_states = int(np.count_nonzero(shell))
    shell_cycles = int(np.unique(lab[shell]).size)
    expect = {"shell_E1_states": 19440, "shell_E1_cycles": 2160}
    trav = traversal_lengths(P)
    rec.update({
        "member": "LIN (alpha = 1)", "role": "control K-LIN-C1",
        "energy_conserved_mod_q": conserved,
        "shell_E1_states": shell_states, "shell_E1_cycles": shell_cycles,
        "expected": expect,
        "traversal_crosscheck": trav == {int(k): v for k, v in rec["cycle_lengths"].items()},
    })
    rec["pass"] = bool(rec["bijective"] and conserved and shell_states == 19440 and shell_cycles == 2160
                       and rec["traversal_crosscheck"])
    return rec


def task_kdeg(t):
    import numpy as np
    d, L, q = t["d"], t["L"], t["q"]
    mem, mem_alpha = t["member"], t.get("member_alpha")
    ref, ref_alpha = t["reference"], t.get("reference_alpha")
    P, D = step_permutation(mem, d, L, q, mem_alpha)
    Pr, _ = step_permutation(ref, d, L, q, ref_alpha, D=D)
    equal = bool(np.array_equal(P, Pr))
    rec, _ = census_record(P, D, d, L, q)
    rref, _ = census_record(Pr, D, d, L, q)
    same_outputs = all(rec[k] == rref[k] for k in
                       ("cycle_lengths", "longest_length", "longest_count", "longest_invariance",
                        "largest_cycle_fraction"))
    trav = traversal_lengths(P)
    tr_ok = trav == {int(k): v for k, v in rec["cycle_lengths"].items()}
    rec.update({"member": mem + ("" if mem_alpha is None else " (alpha = %d)" % mem_alpha),
                "role": "control K-DEG", "reference": ref + ("" if ref_alpha is None else
                                                             " (alpha = %d)" % ref_alpha),
                "reference_cycle_lengths": rref["cycle_lengths"],
                "map_equal_on_every_state": equal, "outputs_equal": bool(same_outputs),
                "traversal_crosscheck": bool(tr_ok)})
    ok = equal and same_outputs and tr_ok and rec["bijective"]
    if t.get("check_involution"):
        inv = bool(np.array_equal(P[P], np.arange(P.size, dtype=np.int64)))
        rec["phi_squared_is_identity"] = inv
        ok = ok and inv
    rec["pass"] = bool(ok)
    return rec


def run_worker(task_json):
    t = json.loads(task_json)
    os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
    if t["kind"] == "klin_c1":
        out = task_klin_c1(t)
    elif t["kind"] == "kdeg":
        out = task_kdeg(t)
    elif t["kind"] == "census":
        out = task_census(t)
    else:
        raise ValueError(t["kind"])
    sys.stdout.write(json.dumps(out))
    sys.stdout.flush()


# --------------------------------------------------------------------------------------------- the driver

def control_tasks():
    tasks = [{"kind": "klin_c1", "id": "K-LIN-C1"}]
    q2 = [(1, 5), (1, 6), (1, 7), (1, 8), (2, 3), (3, 2)]
    for d, L in q2:
        tasks.append({"kind": "kdeg", "d": d, "L": L, "q": 2, "member": "X-NL", "reference": "LIN",
                      "reference_alpha": 1, "note": "X-NL at n = 1 is the exclusive-or of bits"})
        tasks.append({"kind": "kdeg", "d": d, "L": L, "q": 2, "member": "S3", "reference": "LIN",
                      "reference_alpha": 1, "note": "S3 at q = 2: count of ones mod 2 is the neighbour sum",
                      "check_involution": (d, L) == (3, 2)})
    for L in (5, 6, 7, 8):
        tasks.append({"kind": "kdeg", "d": 1, "L": L, "q": 2, "member": "S2", "reference": "LIN",
                      "reference_alpha": 1, "note": "S2 at d = 1: max + min of two values is their sum"})
        tasks.append({"kind": "kdeg", "d": 1, "L": L, "q": 2, "member": "R_q", "reference": "S1",
                      "note": "R_q at d = 1, q = 2 is OR, the duplicate of S1"})
    for L in (5, 6):
        tasks.append({"kind": "kdeg", "d": 1, "L": L, "q": 4, "member": "S2", "reference": "LIN",
                      "reference_alpha": 1, "note": "S2 at d = 1: max + min of two values is their sum"})
    tasks.append({"kind": "kdeg", "d": 3, "L": 2, "q": 2, "member": "LIN", "member_alpha": 1,
                  "reference": "LIN", "reference_alpha": 1, "check_involution": True,
                  "note": "d = 3, L = 2, q = 2: F = 2(a + b + c) = 0, phi^2 = id"})
    tasks.append({"kind": "kdeg", "d": 3, "L": 2, "q": 2, "member": "S4", "reference": "LIN-ONCE",
                  "note": "d = 3, L = 2, q = 2: e2 of {a,a,b,b,c,c} = a + b + c, the once-read neighbour sum"})
    for t in tasks:
        if t["kind"] == "kdeg":
            t["id"] = "K-DEG %s d=%d L=%d q=%d" % (t["member"], t["d"], t["L"], t["q"])
    return tasks


def load_ledger(path):
    try:
        with open(path) as f:
            return json.load(f)
    except FileNotFoundError:
        return {"cpu_seconds_total": 0.0, "runs": []}


def save_ledger(path, led):
    with open(path, "w") as f:
        json.dump(led, f, indent=1)
        f.write("\n")


def run_task(task, remaining_cpu):
    """Run one task in a subprocess under RLIMIT_AS and RLIMIT_CPU; return (record, cpu_s, rss_kib, status)."""
    soft = max(1, int(math.floor(remaining_cpu)))

    def limits():
        resource.setrlimit(resource.RLIMIT_AS, (AS_LIMIT_BYTES, AS_LIMIT_BYTES))
        resource.setrlimit(resource.RLIMIT_CPU, (soft, soft + 5))

    env = dict(os.environ, OPENBLAS_NUM_THREADS="1", OMP_NUM_THREADS="1", MKL_NUM_THREADS="1")
    proc = subprocess.Popen([sys.executable, "-I", os.path.abspath(__file__), "--worker", json.dumps(task)],
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE, preexec_fn=limits, env=env)
    out, err = proc.stdout.read(), proc.stderr.read()
    _, status, ru = os.wait4(proc.pid, 0)
    proc.returncode = os.waitstatus_to_exitcode(status)
    cpu = ru.ru_utime + ru.ru_stime
    rss = ru.ru_maxrss
    if proc.returncode != 0:
        sig = -proc.returncode if proc.returncode < 0 else None
        reason = ("cpu limit" if sig in (signal.SIGXCPU, signal.SIGKILL) and cpu >= soft - 1 else
                  "memory limit" if b"MemoryError" in err else "error")
        return None, cpu, rss, {"failed": reason, "returncode": proc.returncode,
                                "stderr_tail": err.decode(errors="replace")[-400:]}
    return json.loads(out), cpu, rss, None


def script_digest():
    import hashlib
    with open(os.path.abspath(__file__), "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def run_tasks(mode, tasks, envelope, led, ledger_path):
    """Run tasks in order under the limits; return (stop reason or None, peak rss)."""
    peak = 0
    for t in tasks:
        remaining = CPU_BUDGET_SECONDS - led["cpu_seconds_total"]
        if remaining <= 1:
            return "cpu budget exhausted before " + t["id"], peak
        rec, cpu, rss, fail = run_task(t, remaining)
        led["cpu_seconds_total"] += cpu
        led["runs"].append({"mode": mode, "id": t["id"], "cpu_seconds": round(cpu, 3), "peak_rss_kib": rss})
        save_ledger(ledger_path, led)
        peak = max(peak, rss)
        if fail is not None:
            envelope["controls"][t["id"]] = {"pass": False, "detail": fail}
            return "%s: %s" % (t["id"], fail), peak
        rec["cpu_seconds"] = round(cpu, 3)
        rec["peak_rss_kib"] = rss
        if "note" in t:
            rec["degenerate_form"] = t["note"]
        envelope["records"].append(rec)
        envelope["controls"][t["id"]] = {"pass": rec["pass"]}
    return None, peak


def drive_mode(mode, outdir):
    os.makedirs(outdir, exist_ok=True)
    ledger_path = os.path.join(outdir, "cpu_ledger.json")
    led = load_ledger(ledger_path)
    envelope = {"schema": SCHEMA, "plan_blob": PLAN_BLOB, "mode": mode, "script_sha256": script_digest(),
                "records": [], "controls": {}, "open_points": OPEN_POINTS, "resolution": RESOLUTION,
                "resources": {}}
    if mode == "census":
        try:
            with open(os.path.join(outdir, "controls.json")) as f:
                ctl = json.load(f)
        except FileNotFoundError:
            ctl = {}
        green = (ctl.get("script_sha256") == envelope["script_sha256"] and ctl.get("status") == "complete"
                 and ctl.get("summary", {}).get("K-LIN-C1") == "PASS" and ctl.get("summary", {}).get("K-DEG") == "PASS")
        envelope["controls_record"] = {"script_sha256_match": ctl.get("script_sha256") == envelope["script_sha256"],
                                       "K-LIN-C1": ctl.get("summary", {}).get("K-LIN-C1"),
                                       "K-DEG": ctl.get("summary", {}).get("K-DEG"), "green": green}
        if not green:
            envelope["status"] = "NOT-RUN: controls from this exact script are not green (run --controls first)"
            envelope["verdict"] = generate_verdict(False, [])
            write_json(os.path.join(outdir, "census.json"), envelope, led, 0)
            print(envelope["status"])
            return 3
        stopped, peak = run_tasks(mode, census_tasks(), envelope, led, ledger_path)
        impl_ok = stopped is None and all(r["pass"] for r in envelope["records"])
        envelope["status"] = "stopped: " + stopped if stopped else ("complete" if impl_ok else
                                                                    "implementation check failed")
        if stopped is None and impl_ok:
            envelope["label_table"] = [{"instance": "d=%(d)d L=%(L)d q=%(q)d" % r["instance"], "member": r["member"],
                                        "longest_count": r["longest_count"],
                                        "largest_cycle_fraction": r["largest_cycle_fraction"],
                                        "q4b_instance_label": r["q4b_instance_label"],
                                        "q4c_label": r["q4c_label"], "q4c_secondary_label": r["q4c_secondary_label"],
                                        "comparable_to_LIN": r["comparable_to_LIN"], "tag": "[EC]"}
                                       for r in envelope["records"]]
            envelope["verdict"] = generate_verdict(True, envelope["records"])
        write_json(os.path.join(outdir, "census.json"), envelope, led, peak)
        print(envelope["status"])
        if "verdict" in envelope:
            print(envelope["verdict"]["sentence"])
        return 0 if envelope["status"] == "complete" else 4
    stopped, peak = run_tasks(mode, control_tasks(), envelope, led, ledger_path)
    all_pass = stopped is None and all(v["pass"] for v in envelope["controls"].values())
    kl = [r for r in envelope["records"] if r["role"] == "control K-LIN-C1"]
    kd = [r for r in envelope["records"] if r["role"] == "control K-DEG"]
    klin_ok = bool(kl) and kl[0]["pass"]
    kdeg_ok = stopped is None and bool(kd) and all(r["pass"] for r in kd)
    envelope["summary"] = {
        "K-LIN-C1": "PASS" if klin_ok else "FAIL",
        "K-DEG": "PASS" if kdeg_ok else "FAIL",
        "K-DEG_instances": len(kd),
        "verdict_rule": ("K-LIN-C1 and K-DEG are in the VOID set (BS-PLAN section 8): if either fails, every "
                         "computed cell is void"),
        "verdict": ("controls green: census cells may be computed" if all_pass and klin_ok and kdeg_ok else
                    "VOID: a control failed or the run stopped; no census cell is computed"),
    }
    envelope["status"] = "stopped: " + stopped if stopped else "complete"
    write_json(os.path.join(outdir, "controls.json"), envelope, led, peak)
    print(json.dumps(envelope["summary"], indent=1))
    return 0 if envelope["status"] == "complete" else 4


def write_json(path, envelope, led, peak):
    envelope["resources"] = {"cpu_seconds_total": round(led["cpu_seconds_total"], 3),
                             "cpu_budget_seconds": CPU_BUDGET_SECONDS, "rlimit_as_bytes": AS_LIMIT_BYTES,
                             "peak_rss_kib_max": peak}
    with open(path, "w") as f:
        json.dump(envelope, f, indent=1, sort_keys=False)
        f.write("\n")


def main(argv):
    if len(argv) >= 3 and argv[1] == "--worker":
        run_worker(argv[2])
        return 0
    if len(argv) >= 3 and argv[1] in ("--controls", "--census"):
        return drive_mode(argv[1][2:], argv[2])
    sys.stderr.write("usage: c1_census.py --controls OUTDIR | --census OUTDIR\n")
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))
