"""COMP-2 Stage 2, Q TGT-0 search (plan section 9): input pairs at lattice (l1) separation <= 4,
ticks <= 8, ENC2 pairs from {c, c +- 1, c +- 2} (20 ordered pairs), empty program,
L = 21 >= 2(8 + 2) + 1 (inputs within l_inf radius 2 of the centre). A cell and tick is a TGT-0 hit
when its RD2 bit (value mod 2) has an odd-weight truth table over (x1, x2). ENC2 form of the hit:
previous slice equal to c and current value in {s0, s1} for all four inputs."""
import os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from comp2_lib import *

L, T = 21, 8
o = (10, 10, 10)
t0 = time.time()
total_hits = 0
all_ok = True
summary = []
for d in canonical_displacements(4):
    p1, p2 = placements(d, o)
    for pair in PAIRS:
        traj = run(L, T, [p1, p2], pair, COMBOS2)
        same, nowrap = replay_checks(L, T, [p1, p2], pair, COMBOS2, traj, o)
        all_ok &= same and nowrap
        bits = traj % 2
        odd = (bits[:, 0] ^ bits[:, 1] ^ bits[:, 2] ^ bits[:, 3]).astype(bool)   # (T+2, L, L, L)
        odd[0] = False                                       # tick -1 is not a read
        hits = np.argwhere(odd)
        s0, s1 = pair
        enc2 = 0
        for h in hits:
            t = h[0]
            cur = traj[t, :, h[1], h[2], h[3]]
            prev = traj[t - 1, :, h[1], h[2], h[3]] if t >= 1 else None
            if t >= 1 and np.all(prev == c) and np.all(np.isin(cur, [s0, s1])) and len(set(cur.tolist())) == 2:
                enc2 += 1
        first = int(hits[:, 0].min()) - 1 if len(hits) else None
        total_hits += len(hits)
        summary.append((d, pair, len(hits), first, enc2))
for d, pair, n, first, enc2 in summary:
    print(f"d={d} pair=(c{pair[0]-c:+d},c{pair[1]-c:+d}) hits={n} first_tick={first} enc2_form_hits={enc2}")
nd = len(canonical_displacements(4))
print(f"configurations={nd * len(PAIRS)} total_hits={total_hits}")
print(f"configs_with_hit={sum(1 for s in summary if s[2])} configs_with_enc2_hit={sum(1 for s in summary if s[4])}")
print(f"REPLAY_AND_NOWRAP {'PASS' if all_ok else 'FAIL'}")
print(f"seconds={time.time() - t0:.1f}")
sys.exit(0 if all_ok else 1)
