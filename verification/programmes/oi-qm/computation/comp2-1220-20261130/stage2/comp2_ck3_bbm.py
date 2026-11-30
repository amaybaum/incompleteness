"""COMP-2 Stage 2, control CK3 (plan section 6): FO2 and CMP2 constructed exactly on the Margolus
billiard-ball CA, relative to its own postulates (ENC2 = particle presence, RD2 = occupancy).
The block rule is UNIV-1's bbm_step (univ-1-20261119/checks/univ_checks.py), copied unchanged.
Criterion: as for Q (comp2_q_compose.py) with the dependency neighbourhood of the model: a g1 instance is
a cell k and tick t1 whose occupancy is an odd-weight function of (A, B) only, present or absent (ENC2
form for a one-slice model); it is consumed at t1 + 1 by a cell m of the block containing k at phase t1,
whose occupancy equals g2(g1, x) with g2 odd-weight and degree 3. FO2 follows plan section 2.2 directly:
the same bit consumed by two disjoint downstream instances, possibly at different cells k_a, k_b
(revision of comp2_ck3_bbm_v1.py, whose FO2 test required k_a = k_b and found none in 2000 tests).
Candidate pairs are tested with k_a != k_b first, then by consumption tick (revision of
comp2_ck3_bbm_v2.py, which tested in plain sorted order and found none in 2000 tests). The L + 2 check runs
unshifted (revision of comp2_ck3_bbm_v3.py, whose shift by one cell broke the block partition's parity).
Set-up: UNIV-1's interaction gate translated by (20, 20) on a 64 x 64 torus: A at (24, 24), B at (33, 33);
x3 and x4 are single particles at any cell of the window rows 0..63, cols 0..63 not occupied by A or B.
Horizon 16 ticks, as for Q (revision of comp2_ck3_bbm_v4.py, whose 40 ticks let outgoing particles wrap
the 64-torus and failed the no-wrap check); no particle crosses the torus edge for the construction printed
(checked by rerunning on a 66 x 66 torus, unshifted, elementwise, with the two added rows and columns empty). Every run is repeated."""
import itertools, sys, time
import numpy as np


def bbm_step(g, t):
    o = t % 2
    g = np.roll(g, (-o, -o), (0, 1))
    a, b, cc, d = g[0::2, 0::2], g[0::2, 1::2], g[1::2, 0::2], g[1::2, 1::2]
    cnt = a + b + cc + d
    na, nb, nc, nd = a.copy(), b.copy(), cc.copy(), d.copy()
    one = cnt == 1
    na[one], nb[one], nc[one], nd[one] = d[one], cc[one], b[one], a[one]
    d1 = (cnt == 2) & (a == 1) & (d == 1)
    d2 = (cnt == 2) & (b == 1) & (cc == 1)
    na[d1], nd[d1], nb[d1], nc[d1] = 0, 0, 1, 1
    nb[d2], nc[d2], na[d2], nd[d2] = 0, 0, 1, 1
    h = np.zeros_like(g)
    h[0::2, 0::2], h[0::2, 1::2], h[1::2, 0::2], h[1::2, 1::2] = na, nb, nc, nd
    return np.roll(h, (o, o), (0, 1))


def anf_degree(table, n):
    a = list(table)
    for i in range(n):
        s = 1 << (n - 1 - i)
        for j in range(len(a)):
            if j & s:
                a[j] ^= a[j ^ s]
    return max((bin(j).count("1") for j, v in enumerate(a) if v), default=-1)


N, TT = 64, 16
A0, B0 = (24, 24), (33, 33)


def traj(sites, combos, n=N, shift=0):
    out = np.empty((TT + 1, len(combos), n, n), np.int64)
    gs = []
    for bits in combos:
        g = np.zeros((n, n), np.int64)
        for (r, cc), b in zip(sites, bits):
            if b:
                g[r + shift, cc + shift] = 1
        gs.append(g)
    for b, g in enumerate(gs):
        out[0, b] = g
        for t in range(TT):
            g = bbm_step(g, t)
            out[t + 1, b] = g
    return out


def block_cells(k, t):
    o = t % 2
    r0 = ((k[0] - o) // 2) * 2 + o
    c0 = ((k[1] - o) // 2) * 2 + o
    return [((r0 + i) % N, (c0 + j) % N) for i in (0, 1) for j in (0, 1)]


def g1_instances(V, n):
    combos = list(itertools.product((0, 1), repeat=n))
    base = [combos.index((a, b) + (0,) * (n - 2)) for a, b in itertools.product((0, 1), repeat=2)]
    out = []
    for t1 in range(1, TT):
        tab = V[t1][base]
        odd = (tab[0] ^ tab[1] ^ tab[2] ^ tab[3]).astype(bool)
        for k in map(tuple, np.argwhere(odd)):
            col = V[(t1, slice(None)) + k]
            g1 = {cb[:2]: int(col[i]) for i, cb in enumerate(combos) if all(v == 0 for v in cb[2:])}
            if all(int(col[i]) == g1[cb[:2]] for i, cb in enumerate(combos)):
                out.append((t1, k, tuple(g1[x] for x in itertools.product((0, 1), repeat=2))))
    return out


def consumer(V, t1, m, g1tab, n, which):
    col = V[(t1 + 1, slice(None)) + m].astype(int)
    combos = list(itertools.product((0, 1), repeat=n))
    g2 = {}
    for i, cb in enumerate(combos):
        key = (g1tab[cb[0] * 2 + cb[1]], cb[which])
        if g2.setdefault(key, col[i]) != col[i]:
            return None
    if len(g2) < 4 or (g2[(0, 0)] ^ g2[(0, 1)] ^ g2[(1, 0)] ^ g2[(1, 1)]) == 0:
        return None
    h = [g2[(g1tab[a * 2 + b], x)] for a, b, x in itertools.product((0, 1), repeat=3)]
    return tuple(g2[k] for k in itertools.product((0, 1), repeat=2)) if anf_degree(h, 3) == 3 else None


def cmp2_for_x3(x3):
    combos3 = list(itertools.product((0, 1), repeat=3))
    V = traj([A0, B0, x3], combos3)
    out = []
    for t1, k, g1tab in g1_instances(V, 3):
        for m in block_cells(k, t1):
            g2 = consumer(V, t1, m, g1tab, 3, 2)
            if g2 is not None:
                out.append((t1, k, g1tab, x3, m, g2))
    return out


if __name__ == "__main__":
    from multiprocessing import Pool
    t0 = time.time()
    ok = True
    V2 = traj([A0, B0], list(itertools.product((0, 1), repeat=2)))
    gate = {(t1, k): g for t1, k, g in g1_instances(V2, 2)}
    print(f"GATE g1 instances (A,B only): {len(gate)}; at tick 12: {sorted((k, g) for (t, k), g in gate.items() if t == 12)}")
    xs = [x for x in itertools.product(range(N), repeat=2) if x not in (A0, B0)]
    with Pool(4) as pool:
        res = pool.map(cmp2_for_x3, xs, chunksize=32)
    hits = sorted(h for r in res for h in r)
    print(f"CMP2 consumers={len(hits)} g1_instances_with_consumers={len(set((h[0], h[1], h[2]) for h in hits))}")
    # FO2 (plan section 2.2): one bit, here the g1 function of (A, B) produced by the gate, consumed by two
    # disjoint downstream gate instances (distinct consumer cells m, distinct x3 and x4) in one run.
    # The two instances may consume the bit at different cells k_a, k_b. Pairs in sorted order, at most 2000.
    combos4 = list(itertools.product((0, 1), repeat=4))
    found = None
    tested = 0
    cands = [(a, b) for a, b in itertools.combinations(hits, 2)
             if a[2] == b[2] and a[4] != b[4] and a[3] != b[3]]
    # order: pairs consuming the bit at different cells first (one particle is consumed once),
    # then by the earlier consumption tick; stable otherwise
    cands.sort(key=lambda ab: (ab[0][1] == ab[1][1], ab[0][0] + ab[1][0]))
    print(f"FO2 candidate_pairs={len(cands)}")
    for (ta, ka, ga1, xa, ma, _), (tb, kb, gb1, xb, mb, _) in cands:
        if tested >= 2000:
            break
        tested += 1
        V = traj([A0, B0, xa, xb], combos4)
        inst = set(g1_instances(V, 4))
        if (ta, ka, ga1) not in inst or (tb, kb, gb1) not in inst:
            continue
        g2, g3 = consumer(V, ta, ma, ga1, 4, 2), consumer(V, tb, mb, gb1, 4, 3)
        if g2 is not None and g3 is not None:
            found = ((ta, ka, ga1, xa, ma, g2), (tb, kb, gb1, xb, mb, g3), V)
            break
    if found:
        (ta, ka, g1t, xa, ma, g2), (tb, kb, _, xb, mb, g3), V = found
        again = traj([A0, B0, xa, xb], combos4)
        big = traj([A0, B0, xa, xb], combos4, n=N + 2)    # unshifted: a shift by 1 changes the block partition
        same = np.array_equal(V, again)
        nowrap = np.array_equal(V, big[:, :, :N, :N]) and int(big[:, :, N:, :].sum() + big[:, :, :, N:].sum()) == 0
        ok &= same and nowrap
        print(f"FO2 FOUND after {tested} tests: g1={g1t}; consumer a: k={ka} tick {ta}, x3={xa}, m={ma}, g2={g2}; consumer b: k={kb} tick {tb}, x4={xb}, m={mb}, g3={g3}")
        print(f"FO2 replay={'PASS' if same else 'FAIL'} nowrap(L+2)={'PASS' if nowrap else 'FAIL'}")
    else:
        ok = False
        print(f"FO2 none_found tested={tested}")
    print(f"CK3 {'GREEN' if ok else 'NOT GREEN'} seconds={time.time() - t0:.1f}")
    sys.exit(0 if ok else 1)
