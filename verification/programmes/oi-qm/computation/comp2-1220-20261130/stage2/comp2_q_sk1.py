"""COMP-2 Stage 2, SK1 for Q's FO2 (plan section 10): the same search and FO2 test as comp2_q_compose.py,
restricted to the encoding pair (c, c + 1) and the displacement (1, 1, 0); stops at the first verified
FO2. Prints the full truth tables of the g1 cell and both consumers over (x1, x2, x3, x4)."""
import os, sys, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from multiprocessing import Pool
import comp2_q_compose as M
from comp2_lib import c, placements

d, pair = (1, 1, 0), (c, c + 1)
if __name__ == "__main__":
    p1, p2 = placements(d, M.o)
    with Pool(4) as pool:
        B = pool.map(M.phase_b, [(d, pair, x3) for x3 in M.CUBE if x3 not in (p1, p2)])
    ok = all(r[3] for r in B)
    groups = {}
    for _, _, x3, _, hits in B:
        for t1, k, g1tab, m, g2 in hits:
            groups.setdefault((k, t1, g1tab), []).append((x3, m))
    tested, found = 0, None
    for key in sorted(groups):
        k, t1, g1tab = key
        for (x3, ma), (x4, mb) in itertools.combinations(groups[key], 2):
            if ma == mb or x3 == x4:
                continue
            tested += 1
            task, okf, res = M.fo2_test((d, pair, k, t1, g1tab, (x3, ma), (x4, mb)))
            ok &= okf
            if res is not None:
                found = (key, x3, ma, x4, mb, res)
                break
        if found:
            break
    rel = lambda v: tuple(int(v[i] - M.o[i]) for i in range(3))
    if found:
        (k, t1, g1tab), x3, ma, x4, mb, (ga, gb) = found
        vals, okr = M.simulate([p1, p2, x3, x4], pair, list(itertools.product((0, 1), repeat=4)))
        ok &= okr
        tab = lambda cell, t: ''.join(str(int(v) % 2) for v in vals[(t + 1, slice(None)) + cell])
        print(f"SK1 pair=(c,c+1) FO2 FOUND after {tested} tests: p1={rel(p1)} p2={rel(p2)} k={rel(k)} t1={t1} g1={g1tab} "
              f"x3={rel(x3)} m_a={rel(ma)} g2={ga} x4={rel(x4)} m_b={rel(mb)} g3={gb}")
        print("  tables over (x1,x2,x3,x4) in product order:")
        print(f"  k   at t1:   {tab(k, t1)}\n  m_a at t1+1: {tab(ma, t1 + 1)}\n  m_b at t1+1: {tab(mb, t1 + 1)}")
    else:
        print(f"SK1 pair=(c,c+1) FO2 none_found tested={tested}")
    print(f"SK1 replay_nowrap={'PASS' if ok else 'FAIL'}")
    sys.exit(0 if ok else 1)
