import numpy as np, itertools
def F(vals, q):   # rounded 2 arg z in grid steps, None if z = 0
    z = np.exp(2j * np.pi * np.array(vals) / q).sum()
    if abs(z) < 1e-9: return None
    return int(np.rint(2 * np.angle(z) * q / (2 * np.pi))) % q
for q in range(3, 14):
    bad = [(a, b) for a in range(q) for b in range(q) if F((a, b), q) != (a + b) % q]
    print("d=1 q", q, "differences", len(bad), "all opposite:", all((a - b) % q * 2 == q for a, b in bad))
for q in (5, 7): print("d=2 q", q, "differences", sum(F(v, q) != sum(v) % q for v in itertools.product(range(q), repeat=4)), "of", q ** 4)
def period(q, L):
    tab = [[F((a, b), q) for b in range(q)] for a in range(q)]; best = 1
    for i in range(2 * L):   # basis states; the map is linear for odd q
        s = [0] * (2 * L); s[i] = 1; y, x = s[:L], s[L:]; y0, x0 = list(y), list(x); t = 0
        while True:
            y, x = x, [(tab[x[k - 1]][x[(k + 1) % L]] - y[k]) % q for k in range(L)]; t += 1
            if y == y0 and x == x0: break
        best = np.lcm(best, t)
    return best
print("periods", [(q, L, int(period(q, L)), q * L) for q, L in ((3, 4), (3, 5), (5, 4), (5, 6), (7, 5))])
q = 101; r = np.random.default_rng(0); c2 = cm = 0
for _ in range(2000):
    v = r.integers(0, q, 6); f = F(v, q); c2 += F(2 * v % q, q) != 2 * f % q; cm += F(-v % q, q) != -f % q
print("lambda=2 violations", c2, "lambda=-1 violations", cm, "of 2000; one neighbour 1, five 0:", F((1, 0, 0, 0, 0, 0), q), F((2, 0, 0, 0, 0, 0), q))
