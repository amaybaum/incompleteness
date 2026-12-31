"""One hidden cell n beside a stored bit (raw rounded rule, q = 2, 3-D). Observer = all cells of a box except n = (0,0,0). It knows its own start except the bit b at
s = (0,0,1) in slice 0. n holds two unknown fair bits h0, h1 (slices 0, 1). Search a known pattern so that the observer (two slices) has
 - exactly no information on b at tick 3 (slices 2, 3): same list of states over the four (h0,h1) for b = 0 and 1,
 - certainty on b at tick 4 (slices 3, 4) for EVERY value of the hidden bits."""
import numpy as np, itertools
R = 5; N = 2 * R + 1; c = R
def run(A, T):
    S = [A[0], A[1]]
    for t in range(2, T + 1):
        s = np.zeros(A[0].shape, int); B = S[-1]
        for a in range(3):
            s += np.roll(B, 1, a) + np.roll(B, -1, a)
        S.append(S[-2] ^ ((s >= 2) & (s <= 4)).astype(np.uint8))
    return S
def see(S, t):       # what the observer holds at tick t: slices t-1, t without n; the inner box only (nothing from the rim gets there)
    k = [x[1:-1, 1:-1, 1:-1].copy() for x in S[t - 1:t + 1]]
    for x in k: x[c - 1, c - 1, c - 1] = 9
    return b"".join(x.tobytes() for x in k)
def test(P, T=4):
    V = {}
    for b, h0, h1 in itertools.product((0, 1), repeat=3):
        A = P.copy(); A[0][c, c, c + 1] = b; A[0][c, c, c] = h0; A[1][c, c, c] = h1; V[b, h0, h1] = run(A, T)
    out = []
    for t in range(1, T + 1):
        u, v = [sorted(see(V[b, i, j], t) for i in (0, 1) for j in (0, 1)) for b in (0, 1)]
        out.append(0 if u == v else 1 if not set(u) & set(v) else .5)
    return out
if __name__ == "__main__":
    g = np.random.default_rng(1); from collections import Counter
    K = Counter(); found = None
    for k in range(6000):
        P = g.integers(0, 2, (2, N, N, N), dtype=np.uint8); o = tuple(test(P)); K[o] += 1
        if o[1:] == (0, 0, 1) and found is None: found = P
    print("what the observer knows about b at ticks 1,2,3,4 (0 nothing, 1 certain, .5 in between), 6000 random known patterns"); [print(o, m) for o, m in K.most_common(12)]
    if found is not None: np.save("hidden_P.npy", found)
