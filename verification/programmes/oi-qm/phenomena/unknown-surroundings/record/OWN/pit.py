"""Finite observer, everything outside random. Observer O = a block with a pit: the column (0,0,z >= 0) above the stored bit s = (0,0,-1) is outside, as is all z > top.
b sits at s in slice 0. n = (0,0,0) is the outside cell just above s. For a known pattern inside O test over random outsides w:
 loss   : with n of slice 1 flipped together with b, O sees the same at ticks 2 and 3 (an exact pairing of equally likely outsides: no information on b)
 return : at tick 4 a fixed function of O gives b. Here: view(b=0,w) never equals view(b=1,w') -> tested by a reader rule: b = parity of a few known cells (found below)."""
import numpy as np, sys
R = 6; N = 2 * R + 1; c = R
def masks(top): x, y, z = np.indices((N, N, N)) - c; return (z <= top) & ~((x == 0) & (y == 0) & (z >= 0))
def run(A, B, T):
    S = [A, B]
    for t in range(2, T + 1):
        s = sum(np.roll(S[-1], d, a) for a in (-1, -2, -3) for d in (1, -1)); S.append(S[-2] ^ ((s >= 2) & (s <= 4)).astype(np.uint8))
    return S
def trial(P, O, M, g, T=4):
    w = g.integers(0, 2, (2, M, N, N, N), dtype=np.uint8); A, B = np.where(O, P[0], w[0]), np.where(O, P[1], w[1]); A[:, c, c, c - 1] = 0
    A2 = A.copy(); A2[:, c, c, c - 1] = 1; B2 = B.copy(); B2[:, c, c, c] ^= 1
    X, Y, Yb = run(A, B, T), run(A2, B2, T), run(A2, B, T); inn = O.copy(); inn[[0, -1]] = False; inn[:, [0, -1]] = False; inn[:, :, [0, 1]] = False
    loss = all((X[i] == Y[i])[:, inn].all() for i in (1, 2, 3))
    s = (c, c, c - 1); d0, d1 = X[4][:, *s], Yb[4][:, *s]                              # value of the bit's own cell at tick 4
    ret = (d0 == d0[0]).all() and (d1 == 1 - d0[0]).all()
    return loss, ret
if __name__ == "__main__":
    g = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    for top in (0, 1, 2):
        O = masks(top); n = [0, 0, 0]; keep = None
        for k in range(1500):
            P = g.integers(0, 2, (2, N, N, N), dtype=np.uint8); l, r = trial(P, O, 6, g)
            if l or r: l, r = trial(P, O, 60, g)
            n[0] += l; n[1] += r; n[2] += l and r
            if l and r and keep is None: keep = P
        print("pit depth", top + 1, ": known patterns tried 1500; bit lost at ticks 2, 3:", n[0], "; own cell shows b at tick 4 in every run:", n[1], "; both:", n[2], flush=True)
        if keep is not None:
            v = [trial(keep, O, 300, g) for _ in range(6)]; np.save("pit_%d.npy" % top, keep); print("   first of them, 1800 further random outsides: lost", all(a for a, _ in v), ", returned", all(b for _, b in v))
