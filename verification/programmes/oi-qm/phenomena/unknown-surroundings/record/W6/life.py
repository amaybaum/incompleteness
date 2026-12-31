"""Finite ring (heights -M..M) in random space: first 4j at which the cell s fails to show b.  Guaranteed by the theorem: none while 4j <= M+1."""
import numpy as np
g = np.random.default_rng(3); ROWS = {0: ("100", "0.0", "001"), 1: ("111", "0.0", "111"), 2: ("001", "0.0", "100"), 3: ("101", "1.1", "101")}
def life(M, W, T, R=9):
    Z = 2*M + 41 + 0; o = Z // 2; P = [g.integers(0, 2, (W, R, R, Z), dtype=np.uint8) for _ in (0, 1)]
    for X in P:
        for z in range(-M, M+1):
            for y in range(3):
                for x in range(3):
                    if ROWS[z % 4][y][x] != ".": X[:, 3+x, 3+y, o+z] = int(ROWS[z % 4][y][x])
    b = P[0][:, 4, 4, o].copy(); first = np.full(W, T)
    for t in range(2, T):
        m = np.zeros(P[1].shape, np.uint8)
        for a in (1, 2, 3): m += np.roll(P[1], 1, a) + np.roll(P[1], -1, a)
        P = [P[1], P[0] ^ ((m >= 2) & (m <= 4))]
        if t % 4 == 0: k = (P[1][:, 4, 4, o] != b) & (first == T); first[k] = t
    return first
for M, W, T in ((3, 400, 400), (7, 200, 600), (15, 100, 900), (31, 60, 1200)):
    f = np.sort(life(M, W, T)); print("M", M, "guaranteed to", (M+1)//4*4, " first failure: min", f[0], " quarter", f[W//4], " median", f[W//2], " three quarters", f[3*W//4], " none within", T, ":", int((f == T).sum()), "of", W, flush=True)
