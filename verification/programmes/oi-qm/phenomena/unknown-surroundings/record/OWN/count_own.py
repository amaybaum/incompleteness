"""Own check of the counter (written from the description): raw rounded rule in 3-D, stripes in a rod of 4 x 5 columns around the two inner ones, everything outside random.
Source E: slice 0 wrong at (0,0,0); slice 1 wrong at (0,0,1) and (0,1,0). Signals come up on column (0,1) and down on column (0,0), free places 2 apart twice.
Claim: E ends at height (number from above) - (number from below)."""
import numpy as np
K = 12
def go(up, dn, gap, seed, E=True, hole=False):
    n = len(up); T = 4 * gap * n + 120; H = T + 30; g = np.random.default_rng(seed); x, y, z = np.indices((K, K, 2 * H), sparse=True)
    bg = lambda t: ((t // 2 + x + y) % 2).astype(np.uint8); X, Y = x - 5, y - 5
    rod = (X >= -1) & (X <= 1) & (Y >= -1) & (Y <= 2) & np.ones((1, 1, 2 * H), bool)
    w = [np.zeros((K, K, 2 * H), np.uint8) for _ in range(2)]
    if E: w[0][5, 5, H] = 1; w[1][5, 5, H + 1] = 1; w[1][5, 6, H] = 1
    for s in (0, 1):
        for j in range(n):
            d = 8 + 2 * gap * j * 1
            if up[j]: w[s][5, 6, H - d - par[0] + s] = 1
            if dn[j]: w[s][5, 5, H + d + par[1] - s] = 1
    A = [np.where(rod, bg(s) ^ w[s], g.integers(0, 2, (K, K, 2 * H))).astype(np.uint8) for s in (0, 1)]
    if hole: A[0][4, 4, H - 20:H + 20] ^= 1
    P, C = A
    for t in range(2, T):
        s = sum(np.roll(C, d, a) for a in range(3) for d in (1, -1)); P, C = C, P ^ ((s >= 2) & (s <= 4)); last = (last if t > 2 else []) + [(C ^ bg(t))[5, 5:7, :]]
    return np.array(last[-40:]), H                 # wrong cells of the two inner columns, last 40 slices
par = (0, 0)
def found(up, dn, gap, seed):      # E is found by comparison with E alone, shifted in height and in phase
    n = len(up); a, H = go(up, dn, gap, seed); b, H0 = go([0] * n, [0] * n, gap, 99); long = b
    return [h for h in range(-n - 3, n + 4) for s in range(1) if any((a[6:34, :, H + h - 4:H + h + 5] == b[6 + s:34 + s, :, H0 - 4:H0 + 5]).all() for s in range(-6, 7))]
rng = np.random.default_rng(4); good = tot = bad = nb = 0; par = (1, 0)
for gap in (2, 3, 5):
    for k in range(8):
        n = 10; up, dn = rng.integers(0, 2, n), rng.integers(0, 2, n); tot += 1; good += found(up, dn, gap, 10 * k + gap) == [int(sum(dn) - sum(up))]
print("signals of the right class:", good, "of", tot, "words (10 + 10 places, spacings 4, 6, 10) give height = from above - from below; outside random")
for par in ((0, 0), (1, 1), (0, 1)):
    for k in range(4): up, dn = rng.integers(0, 2, 10), rng.integers(0, 2, 10); nb += 1; bad += found(up, dn, 2, k) != [int(sum(dn) - sum(up))]
print("control, other classes of ticks: law fails in", bad, "of", nb)
print("all as expected" if good == tot and bad > 0 else "UNEXPECTED")
