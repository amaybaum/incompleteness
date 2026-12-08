"""OI-POSTQM-1060 stage 2: timing pilot (plan section 4, owner condition of #914 comment 7488341164).

Measures computational cost only. It computes no CHSH value and nothing derived from correlators:
per block it times the simulation, the herald classes, the NS-obs equations and the exact extreme
rays for one rule per Q, records the number of rays and the readout alphabet sizes of the ray laws,
and estimates the cost of the later exact evaluation from those sizes by timing a synthetic array
operation of the same shape (random integers, not a law). It writes the cost table and the
selected sub-space to subspace.json.

Pilot rule, one per Q, fixed before the pilot: h(s) = s * s + 1 (mod q).
Blocks: (q, B, d, n) with B a representative of graph distance r in {1, 2, 3}, d in {1, 2, 3},
n in {0, 1, 2, 3} free sites. Per block the pilot times 20 arranged sets evenly spaced in the
canonical order (all of them when fewer exist), every kick pair with both kicks nonzero and every
herald choice. (A first pass that timed the first 3 sets of each block was replaced by this one
before any search, because 3 sets from the start of the order do not bound a block's cost.)

Cost rule (fixed before the pilot): the estimated cost of a block is (mean measured seconds per
arranged set, including the estimated evaluation cost) x (number of arranged sets up to the wing
pair's symmetries) x (number of rules for q). For each q, blocks are taken in increasing order of
estimated cost (ties broken by (r, B, d, n)) while the cumulative estimate stays at most 900 s,
half the 30-minute run limit; the first block that does not fit ends the selection for that q.
"""
import json
import os
import sys
import time

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, '..', '..', 'postqm-1060-20261207', 'comp'))
import s2lib  # noqa: E402
import t2h  # noqa: E402  (stage 1: exact extreme rays by double description)

NRULES = {2: 4, 3: 27, 4: 256}
BUDGET = 900.0
NSAMPLE = 20


def sample(Sn):
    if len(Sn) <= NSAMPLE:
        return Sn
    return [Sn[(i * (len(Sn) - 1)) // (NSAMPLE - 1)] for i in range(NSAMPLE)]


def calib():
    """Seconds per element of the evaluation's inner array operation, from a synthetic array."""
    rng = np.random.default_rng(0)
    n = 1024
    a = rng.integers(-50, 50, n)
    b = rng.integers(-50, 50, n)
    X = np.zeros((n, n), dtype=np.int64)
    t0 = time.perf_counter()
    for _ in range(8):
        X += np.abs(a[:, None] + b[None, :])
    return (time.perf_counter() - t0) / (8 * n * n)


def eval_cost(ma, mb, per):
    lo, hi = min(ma, mb), max(ma, mb)
    if lo > 12:
        return 0.0
    n = 2 ** lo
    return 2 * hi * n * n * per + 1e-4


def time_set(geo, S, q, h, per):
    t0 = time.perf_counter()
    X, YA, YB = s2lib.simulate(geo, list(S), h, q)
    nrays, est = 0, 0.0
    for kA in range(1, q):
        for kB in range(1, q):
            for P, classes in s2lib.boxes(X, YA, YB, list(S), geo, kA, kB, q):
                eqs = s2lib.ns_equations(classes, q)
                rays = t2h.extreme_rays(len(classes), eqs)
                nrays += len(rays)
                for r in rays:
                    law = s2lib.law_of_ray(r, classes)
                    ys = [s2lib.decode(c, q) for c in law]
                    ma = len({y[i] for y in ys for i in range(4)})
                    mb = len({y[i] for y in ys for i in range(4, 8)})
                    est += eval_cost(ma, mb, per)
    return time.perf_counter() - t0 + est, nrays


def main():
    T0 = time.time()
    per = calib()
    blocks, geos = [], {}
    for q in (2, 3, 4):
        h = [(s * s + 1) % q for s in range(q)]
        for r in (1, 2, 3):
            for B in s2lib.BPOS[r]:
                for d in (1, 2, 3):
                    if (B, d) not in geos:
                        g_ = s2lib.Geometry(B, d)
                        geos[(B, d)] = (g_, s2lib.canonical_sets(g_, 3))
                    geo, sets = geos[(B, d)]
                    for n in range(4):
                        Sn = [S for S in sets if len(S) == n]
                        ts, nr = [], 0
                        for S in sample(Sn):
                            t, k = time_set(geo, S, q, h, per)
                            ts.append(t)
                            nr += k
                        mean = sum(ts) / len(ts)
                        blocks.append(dict(q=q, r=r, B=list(B), d=d, n=n, nsets=len(Sn), sampled=len(ts),
                                           sec_per_set=mean, rays_sampled=nr,
                                           est=mean * len(Sn) * NRULES[q]))
                        print(f"q={q} r={r} B={B} d={d} n={n}: sets {len(Sn)}, sampled {len(ts)}, "
                              f"{mean:.4f} s/set, est {mean * len(Sn) * NRULES[q]:.1f} s "
                              f"[{time.time() - T0:.0f} s]", flush=True)
    selected = {}
    for q in (2, 3, 4):
        bq = sorted([b for b in blocks if b['q'] == q],
                    key=lambda b: (b['est'], b['r'], b['B'], b['d'], b['n']))
        tot, sel = 0.0, []
        for b in bq:
            if tot + b['est'] > BUDGET:
                break
            tot += b['est']
            sel.append(dict(r=b['r'], B=b['B'], d=b['d'], n=b['n'], nsets=b['nsets'], est=round(b['est'], 2)))
        selected[str(q)] = dict(blocks=sel, est_total=round(tot, 1))
        print(f"q={q}: {len(sel)} blocks selected, estimated {tot:.0f} s")
    out = dict(pilot_rule="h(s) = s*s + 1 mod q", budget_s=BUDGET, sample_sets_per_block=NSAMPLE,
               calib_sec_per_elem=per, cost_rule=__doc__.split("Cost rule")[1].strip(),
               blocks=blocks, selected=selected, wall_s=round(time.time() - T0, 1))
    with open(os.path.join(HERE, 'subspace.json'), 'w') as f:
        json.dump(out, f, indent=1, sort_keys=True)
        f.write('\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())
