"""Own check of the recovery on request (raw rounded rule, 3-D, one world per word): endless reader at height 0, six-cell gate 28 above, two helper signals from above.
Words of 8 bits, one of bits 0..3 is asked back. Looked for: ticks at which the contact cell of the reader shows a given bit for all words."""
import numpy as np, sys
def lane(n, z):    # train of the reader's source at slice n
    return (z < 0 and z + n >= 0 and (z + n) % 4 == 0) or (z > 0 and z + 2 <= n and (n - z) % 4 == 2) or (z == 0 and n == 2)
def world(w, back, T, gate=True):
    h, c = 28, T + 3; Z = c + 4 * T; w0 = [np.zeros((10, 8, Z), np.uint8) for _ in (0, 1)]
    for n in (0, 1):
        if n == 0: w0[0][1, 1, c] = 1
        for z in range(-3, 4):
            w0[n][1, 3, c + z] ^= lane(n, z); w0[n][2, 2, c + z] ^= lane(n, -z)
        if gate:
            for x, y, z in ([(5, 3, 0), (6, 3, 1), (6, 3, -1)], [(6, 3, 0), (6, 2, -1), (7, 3, 1)])[n]: w0[n][x, y, c + h + z] ^= 1
        for j, v in enumerate(w):
            z = c + n - 2 - 16 * j - (0 if v else 4)
            if z >= 0: w0[n][3, 3, z] ^= 1
        for j in back:
            for i in (0, 1): w0[n][4, 4, c + 2 * h + 2 * (1 + 9 * j + 2 * i) - n] ^= 1
    x, y, z = np.indices((10, 8, Z), sparse=True); bg = lambda t: ((t // 2 + x + y) % 2).astype(np.uint8); P, C = w0[0] ^ bg(0), w0[1] ^ bg(1); out = [w0[0][2, 3, c], w0[1][2, 3, c]]
    for t in range(2, T):
        s = sum(np.roll(C, d, a) for a in range(3) for d in (1, -1)); P, C = C, P ^ ((s >= 2) & (s <= 4)); out.append(C[2, 3, c] ^ bg(t)[2, 3, 0])
    return np.array(out, np.uint8)
K, T = 8, 150; g = np.random.default_rng(3); W = np.vstack([g.integers(0, 2, (14, K)), np.eye(K, dtype=int), 1 - np.eye(K, dtype=int)]); fine = True
def ticks(R): return [[int(t) for t in np.nonzero((R == W[:, [j]]).all(0))[0]] for j in range(K)]
sel = [int(a) for a in sys.argv[1:]] or [-1, 0, 1, 2, 3]
for r in sel:
    f = ticks(np.array([world(w, [r] if r >= 0 else [], T) for w in W]))
    good = all(len(q) >= 1 for q in f) and (f == [[18 * j + 3] for j in range(K)] if r < 0 else f[r] == [18 * r + 3, 18 * r + 67] and all(len(q) == 1 for j, q in enumerate(f) if j != r)); fine &= good
    print("asked back:", "nothing" if r < 0 else "bit %d" % r, "| ticks at which bits 0..7 are shown for all", len(W), "words:", f, "" if good else "<- not as claimed", flush=True)
print("all as expected" if fine else "UNEXPECTED")
