"""COMP-2 Stage 2, Q FO2 and CMP2 search (plan section 9), empty program.

Fixed before the run (operationalization of plan sections 2.2 and 2.3):
- Gate instance: one update of a cell. g1 instance: a cell k and tick t1 (1 <= t1 <= 15) whose RD2 bit
  is an odd-weight function of (x1, x2) only, with k in ENC2 form at t1 (previous slice c, current value
  in {s0, s1}, both values occurring).
- CMP2: a neighbour m of k whose RD2 bit at t1 + 1 equals g2(g1(x1, x2), x3) on all eight inputs, for an
  odd-weight g2, with GF(2) degree 3.
- FO2: one run with inputs x1..x4 in which the same g1 instance is consumed at two distinct neighbours
  m_a, m_b of k at t1 + 1, reading g2(g1, x3) (independent of x4) and g3(g1, x4) (independent of x3),
  both odd-weight and of degree 3; x3 and x4 at distinct cells.
Family: x1, x2 at the TGT-0 placements (canonical l1 displacement <= 4), one ENC2 pair from
{c, c +- 1, c +- 2} for every input, x3 (and x4) at any other cell of the l_inf ball of radius 2 about the
centre, empty program. Horizon T = 16, r = 2, L = 37 = 2(16 + 2) + 1; every run is repeated and run at
L + 2 in lockstep, both compared elementwise at every tick.
Phase A (x1, x2 only) lists the (displacement, pair) configurations with an ENC2-form g1 instance;
Phase B searches x3 for those configurations only (a stated restriction of the family).
FO2 joint tests: candidates in deterministic order, stopping at the first verified success, at most 2000.
"""
import os, sys, time, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from multiprocessing import Pool
from comp2_lib import q, c, PAIRS, step, canonical_displacements, placements, anf_degree

T, R = 16, 2
L = 2 * (T + R) + 1
o = (L // 2,) * 3
NB = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
CUBE = [tuple(o[i] + v[i] for i in range(3)) for v in itertools.product(range(-R, R + 1), repeat=3)]


def init(Lb, sites, pair, combos, shift=0):
    s0, s1 = pair
    xp = np.full((len(combos), Lb, Lb, Lb), c, np.int64)
    x = xp.copy()
    for b, bits in enumerate(combos):
        for cell, bit in zip(sites, bits):
            x[(b,) + tuple(v + shift for v in cell)] = s1 if bit else s0
    return xp, x


def simulate(sites, pair, combos):
    """Lockstep: main run at L, repeat at L, run at L + 2 (shifted by one). Returns (vals, ok) where vals
    has shape (T + 2, B, L, L, L): index 0 is x(-1), index t + 1 is x(t); ok is the replay/no-wrap flag."""
    a = init(L, sites, pair, combos)
    b = init(L, sites, pair, combos)
    g = init(L + 2, sites, pair, combos, shift=1)
    vals = np.empty((T + 2,) + a[1].shape, np.int64)
    vals[0], vals[1] = a
    ok = np.array_equal(a[1], b[1]) and np.array_equal(a[1], g[1][:, 1:L + 1, 1:L + 1, 1:L + 1])
    for t in range(T):
        a = step(*a); b = step(*b); g = step(*g)
        ok &= np.array_equal(a[1], b[1]) and np.array_equal(a[1], g[1][:, 1:L + 1, 1:L + 1, 1:L + 1])
        vals[t + 2] = a[1]
    return vals, bool(ok)


def g1_instances(vals, pair, n, dep):
    """Cells/ticks with an odd-weight g1 of (x1, x2) only, in ENC2 form. n inputs, combos over product."""
    s0, s1 = pair
    bits = (vals % 2).astype(np.uint8)
    out = []
    for t1 in range(1, T):                       # tick t1 = index t1 + 1; consumer at t1 + 1 <= T
        cur, prev, bt = vals[t1 + 1], vals[t1], bits[t1 + 1]
        enc = np.all(prev == c, axis=0) & np.all((cur == s0) | (cur == s1), axis=0) \
            & np.any(cur == s0, axis=0) & np.any(cur == s1, axis=0)
        if not enc.any():
            continue
        # value of the bit at (x1, x2) with all other inputs 0, and independence of the other inputs
        tab = bt[dep]                                  # (4, L, L, L): combos (x1, x2) with others 0
        odd = (tab[0] ^ tab[1] ^ tab[2] ^ tab[3]).astype(bool)
        cand = enc & odd
        if not cand.any():
            continue
        for k in (tuple(int(v) for v in a) for a in np.argwhere(cand)):
            col = bt[(slice(None),) + k]
            combos = list(itertools.product((0, 1), repeat=n))
            g1 = {cb[:2]: int(col[i]) for i, cb in enumerate(combos) if all(v == 0 for v in cb[2:])}
            if all(int(col[i]) == g1[cb[:2]] for i, cb in enumerate(combos)):
                out.append((t1, k, tuple(int(g1[cb]) for cb in itertools.product((0, 1), repeat=2))))
    return out


def consumer(vals, t1, m, g1tab, n, which):
    """RD2 table at (m, t1 + 1) as a function of (g1, x_which); None unless it is g2(g1, x) with g2
    odd-weight, independent of the other extra inputs, and of degree 3 in (x1, x2, x_which)."""
    col = (vals[(t1 + 2, slice(None)) + m] % 2).astype(int)
    combos = list(itertools.product((0, 1), repeat=n))
    g2 = {}
    for i, cb in enumerate(combos):
        key = (g1tab[cb[0] * 2 + cb[1]], cb[which])
        if g2.setdefault(key, int(col[i])) != int(col[i]):
            return None
    if len(g2) < 4 or (g2[(0, 0)] ^ g2[(0, 1)] ^ g2[(1, 0)] ^ g2[(1, 1)]) == 0:
        return None
    h = [g2[(g1tab[a * 2 + b], x)] for a, b, x in itertools.product((0, 1), repeat=3)]
    if anf_degree(h, 3) != 3:
        return None
    return tuple(int(g2[k]) for k in itertools.product((0, 1), repeat=2))


def phase_a(task):
    d, pair = task
    p1, p2 = placements(d, o)
    combos = list(itertools.product((0, 1), repeat=2))
    vals, ok = simulate([p1, p2], pair, combos)
    inst = g1_instances(vals, pair, 2, [0, 1, 2, 3])
    return d, pair, ok, inst


def phase_b(task):
    d, pair, x3 = task
    p1, p2 = placements(d, o)
    combos = list(itertools.product((0, 1), repeat=3))
    vals, ok = simulate([p1, p2, x3], pair, combos)
    hits = []
    for t1, k, g1tab in g1_instances(vals, pair, 3, [0, 2, 4, 6]):
        for v in NB:
            m = tuple(k[i] + v[i] for i in range(3))
            g2 = consumer(vals, t1, m, g1tab, 3, 2)
            if g2 is not None:
                hits.append((t1, k, g1tab, m, g2))
    return d, pair, x3, ok, hits


def fo2_test(task):
    d, pair, k, t1, g1tab, (x3, ma), (x4, mb) = task
    p1, p2 = placements(d, o)
    combos = list(itertools.product((0, 1), repeat=4))
    vals, ok = simulate([p1, p2, x3, x4], pair, combos)
    inst = [i for i in g1_instances(vals, pair, 4, [0, 4, 8, 12]) if i[0] == t1 and i[1] == k and i[2] == g1tab]
    if not inst:
        return task, ok, None
    ga = consumer(vals, t1, ma, g1tab, 4, 2)
    gb = consumer(vals, t1, mb, g1tab, 4, 3)
    return task, ok, (ga, gb) if (ga is not None and gb is not None) else None


if __name__ == "__main__":
    t0 = time.time()
    allok = True
    with Pool(4) as pool:
        A = pool.map(phase_a, [(d, p) for d in canonical_displacements(4) for p in PAIRS])
        allok &= all(r[2] for r in A)
        cfgs = [(d, p) for d, p, ok, inst in A if inst]
        print(f"PHASE_A configurations=200 with_enc2_g1={len(cfgs)} replay_nowrap={'PASS' if allok else 'FAIL'}")
        for d, p, ok, inst in A:
            if inst:
                print(f"  A d={d} pair=(c{p[0]-c:+d},c{p[1]-c:+d}) g1_instances={len(inst)} ticks={sorted(set(i[0] for i in inst))}")
        tasks = []
        for d, p in cfgs:
            p1, p2 = placements(d, o)
            tasks += [(d, p, x3) for x3 in CUBE if x3 not in (p1, p2)]
        B = pool.map(phase_b, tasks, chunksize=4)
        okb = all(r[3] for r in B)
        allok &= okb
        nhit = sum(len(r[4]) for r in B)
        print(f"PHASE_B runs={len(tasks)} cmp2_hits={nhit} replay_nowrap={'PASS' if okb else 'FAIL'} seconds={time.time()-t0:.1f}")
        # group CMP2 hits by g1 instance
        groups = {}
        for d, p, x3, ok, hits in B:
            for t1, k, g1tab, m, g2 in hits:
                groups.setdefault((d, p, k, t1, g1tab), []).append((x3, m, g2))
        for key in sorted(groups)[:20]:
            d, p, k, t1, g1tab = key
            print(f"  CMP2 d={d} pair=(c{p[0]-c:+d},c{p[1]-c:+d}) k={tuple(v-o[i] for i,v in enumerate(k))} t1={t1} g1={g1tab} consumers={len(groups[key])} first={[(tuple(v-o[i] for i,v in enumerate(x3)), tuple(v-o[i] for i,v in enumerate(m)), g2) for x3, m, g2 in groups[key][:3]]}")
        print(f"  CMP2 g1_instances_with_consumers={len(groups)}")
        ftasks = []
        for key in sorted(groups):
            d, p, k, t1, g1tab = key
            for (x3, ma, _), (x4, mb, _) in itertools.combinations(groups[key], 2):
                if ma != mb and x3 != x4:
                    ftasks.append((d, p, k, t1, g1tab, (x3, ma), (x4, mb)))
        print(f"FO2 candidate_pairs={len(ftasks)}")
        found = None
        tested = 0
        okf = True
        for start in range(0, min(len(ftasks), 2000), 8):
            for task, ok, res in pool.map(fo2_test, ftasks[start:start + 8]):
                tested += 1
                okf &= ok
                if res is not None and found is None:
                    found = (task, res)
            if found:
                break
        allok &= okf
        if found:
            (d, p, k, t1, g1tab, (x3, ma), (x4, mb)), (ga, gb) = found
            rel = lambda v: tuple(v[i] - o[i] for i in range(3))
            print(f"FO2 FOUND after {tested} tests: d={d} pair=(c{p[0]-c:+d},c{p[1]-c:+d}) p1={rel(placements(d,o)[0])} p2={rel(placements(d,o)[1])} "
                  f"k={rel(k)} t1={t1} g1={g1tab} x3={rel(x3)} m_a={rel(ma)} g2={ga} x4={rel(x4)} m_b={rel(mb)} g3={gb}")
        else:
            print(f"FO2 none_found tested={tested}")
        print(f"FO2 replay_nowrap={'PASS' if okf else 'FAIL'}")
    print(f"ALL_REPLAY_NOWRAP {'PASS' if allok else 'FAIL'} seconds={time.time()-t0:.1f}")
    sys.exit(0 if allok else 1)
