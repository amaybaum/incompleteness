"""Own check of the 58-cell block (written from the printed pattern): raw rounded rule, everything else random. Lost at ticks 2, 3 (all cells but n, both slices, partner start), shown at tick 4."""
import numpy as np
G = {0: "100/0s0/001", 1: "111/0n0/111", 2: "001/0?0/100", 3: "101/1p1/101"}; N = 13; c = 6; g = np.random.default_rng(8); M = 200
O = np.zeros((N, N, N), bool); V = np.zeros((N, N, N), np.uint8)
for z in range(-3, 4):
    for y, row in enumerate(G[z % 4].split("/")):
        for x, ch in enumerate(row):
            if ch in "01": O[c + x - 1, c + y - 1, c + z] = True; V[c + x - 1, c + y - 1, c + z] = int(ch)
O[c, c, c - 1] = True; V[c, c, c - 1] = 1; O[c, c, c] = True          # the plug below, and s itself (0 in slice 1)
F = lambda B: (lambda s: ((s >= 2) & (s <= 4)).astype(np.uint8))(sum(np.roll(B, d, a) for a in (1, 2, 3) for d in (1, -1)))
def run(A, B, T): S = [A, B]; [S.append(S[-2] ^ F(S[-1])) for _ in range(2, T + 1)]; return S
def start(ring_err=0):
    A, B = [np.where(O, V, g.integers(0, 2, (M, N, N, N), dtype=np.uint8)) for _ in (0, 1)]; b = g.integers(0, 2, M, dtype=np.uint8); A[:, c, c, c] = b
    if ring_err: B[:, c - 1, c, c] ^= 1
    return A, B, b
A, B, b = start(); S = run(A, B, 4); print("known cells", O.sum(), "; shown at tick 4 in", (S[4][:, c, c, c] == b).sum(), "of", M)
B2 = B.copy(); B2[:, c, c, c + 1] ^= 1; A2 = A ^ F(B) ^ F(B2); S2 = run(A2, B2, 4); off = np.ones((N, N, N), bool); off[c, c, c + 1] = False
same = all((S[t][:, off] == S2[t][:, off]).all() for t in (1, 2, 3)); d = (A2 != A)[:, O]; print("partner start: inside the block only the bit differs:", bool((d.sum(1) == 1).all() and (A2[:, c, c, c] != b).all()), "; slices 1, 2, 3 equal everywhere but at n:", same)
A, B, b = start(1); e = (run(A, B, 4)[4][:, c, c, c] == b).mean(); print("control, one wrong ring cell in slice 1: right in", e)
print("all as expected" if O.sum() == 58 and (S[4][:, c, c, c] == S[0][:, c, c, c]).all() and same and e < 1 else "UNEXPECTED")
