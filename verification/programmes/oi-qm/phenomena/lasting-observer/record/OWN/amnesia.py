"""Own check of the endless reader's forgetting, with the stepping of the earlier program reader.py (#2145): raw rounded rule, 3-D, three wrong cells on stripes.
Bits of a word a arrive in lane (2,2), 4 ticks apart. After J bits read at tick 2E, E = 1 + 2J + ones: is the slab |z| <= R the same for two pasts?
Prediction: from slice 2E + 3R - 1 on exactly if E is equal. Also: which numbers about the past does it still show (exhaustive over 64 pasts)?"""
import numpy as np, itertools
K = 12; o = 3; R = 3
def run(a, T, kick=None):
    H = T + 8; x, y, z = np.indices((K, K, 2 * H), sparse=True); bg = lambda t: ((t // 2 + x + y) % 2).astype(np.int8)
    w = [np.zeros((K, K, 2 * H), np.int8) for _ in range(2)]
    for s, p, q, c in ((0, 0, 0, 0), (1, 0, 2, -1), (1, 1, 1, 1)): w[s][p + o, q + o, c + H] = 1
    for j, b in enumerate(a):
        for s in (0, 1):
            if b and s - 2 * (1 + 2 * j) > -H: w[s][2 + o, 2 + o, H + s - 2 * (1 + 2 * j)] = 1
    P, C = bg(0) ^ w[0], bg(1) ^ w[1]; out = [None, None]
    for t in range(2, T):
        s = sum(np.roll(C, d, i) for i in range(3) for d in (1, -1)); P, C = C, (((s + 1) // 3 - P) % 2).astype(np.int8)
        if kick and t == kick[0]: C[kick[1] + o, kick[2] + o, kick[3] + H] ^= 1
        out.append((C ^ bg(t))[:, :, H - R:H + R + 1].copy())
    return out
r = np.random.default_rng(77); J = 6; rest = list(r.integers(0, 2, 12)); T = 2 * (1 + 4 * J) + 60; ok = True
pasts = list(itertools.product((0, 1), repeat=J)); W = [run(list(p) + rest, T) for p in pasts]
E = [1 + 2 * J + sum(p) for p in pasts]; late = 2 * max(E) + 3 * R - 1
sig = [np.array([m[t] for t in range(late, T)]).tobytes() for m in W]
A = all((sig[i] == sig[j]) == (E[i] == E[j]) for i in range(64) for j in range(i)); ok &= A
print("64 pasts of 6 bits: the slab shows from slice", late, "on", len(set(sig)), "different histories; they depend on the number of ones and nothing else:", A)
B = all((W[i][t] == W[j][t]).all() for i in range(64) for j in range(i) if E[i] == E[j] for t in range(2 * E[i] + 3 * R - 1, T)); ok &= B
last = max(t - 2 * E[i] for i in range(64) for j in range(i) if E[i] == E[j] for t in range(2, T) if (W[i][t] != W[j][t]).any())
ok &= last > -2 * max(E)
print("equal already from slice 2E + 3R - 1:", B, "; pasts of equal E do differ before: last difference at slice 2E +", last, "(the theorem allows up to 2E +", 3 * R - 2, ")")
u, v = [0, 1] + [1] * 60, [1, 0] + [1] * 60; k = (75, -1, 2, -2); a, b = run(u, 175, k), run(v, 175, k); c, d = run(u, 175), run(v, 175)
near = lambda p, q: [t for t in range(76, 175) if (p[t][:, :, 1:-1] != q[t][:, :, 1:-1]).any()]
print("pasts 01 and 10, dense stream: with one cell changed at slice 75 the slab |z| <= 2 differs again from slice", (near(a, b) or [None])[0], "; without the change:", near(c, d))
ok &= bool(near(a, b)) and not near(c, d); print("all as expected" if ok else "UNEXPECTED")
