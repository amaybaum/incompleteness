# worst parity plan: turn, decide, add the fresh digit to a kept cell or not; all 2^T choices by a Walsh sum, all 2^M starts
import numpy as np
rng = np.random.default_rng(5)
def lin(M):
    while 1:
        c = rng.integers(1, 2 ** M, M); m = np.zeros(2 ** M, int)
        for i in range(M): m ^= np.where(np.arange(2 ** M) >> i & 1, c[i], 0)
        if len(set(m)) == 2 ** M: return m
def worst(P, M, T):
    z = np.arange(2 ** M); w = np.zeros(2 ** M, int)
    for t in range(T): w |= (z >> (M - 1) & 1) << t; z = P[z]
    f = np.bincount(w, minlength=2 ** T).astype(float) / 2 ** M; h = 1
    f = f.reshape((2,) * T)
    for ax in range(T): a, b = np.take(f, 0, ax), np.take(f, 1, ax); f = np.stack((a + b, a - b), ax)
    f = abs(f.ravel()); f[0] = 0; return f.max() / 2, (f[1:].mean()) / 2
for name in ('random', 'one-cycle', 'linear', 'places', 'none'):
    for M in (4, 6, 8, 10, 12, 14):
        out = []
        for T in (4, 8, 12, 16):
            r = []
            for k in range(3):
                z = np.arange(2 ** M)
                if name == 'random': P = rng.permutation(2 ** M)
                elif name == 'one-cycle': o = rng.permutation(2 ** M); P = np.empty_like(o); P[o] = np.roll(o, -1)
                elif name == 'linear': P = lin(M)
                elif name == 'places': P = (z << 1 | z >> (M - 1)) & (2 ** M - 1)
                else: P = z
                r.append(worst(P, M, T))
            out.append(f'T={T}: {np.mean([a for a, b in r]):.3f} (typical {np.mean([b for a, b in r]):.4f})')
        print(name, 'M', M, 'worst plan', *out, flush=True)
