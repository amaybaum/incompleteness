# long plans without decisions, all hidden starts, against a state vector; control: ring of coins without return
from w import *
import numpy as np, sys
def sv(psi, a, n):
    N = np.arange(2 ** n)
    if a[0] == 'H':
        b = 1 << a[1]; return (np.where(N & b, -1, 1) * psi + psi[N ^ b]) / 2 ** .5
    if a[0] == 'S': return psi * np.where(N >> a[1] & 1, 1j, 1)
    return psi[N ^ ((N >> a[1] & 1) << a[2])]
rng = random.Random(1); n = 5; A = acts(range(n)); worst = 0; cnt = 0; mx = 0
for plan in range(4):
    S = [(blank(n), 0, y) for y in range(2 ** n)]; q = np.zeros(2 ** n, complex); q[0] = 1
    for t in range(3000):
        a = rng.choice(A); S = [do(s, a, n) for s in S]; q = sv(q, a, n)
        if t % 5 == 0:
            h = np.bincount([s[1] for s in S], minlength=2 ** n) / 2 ** n; worst = max(worst, abs(h - abs(q) ** 2).max()); cnt += 1
print('own reserve: 4 plans of 3000 acts, 5 cells, all 32 starts; comparisons', cnt, 'largest difference', worst, flush=True)
def coin(s, a, n, K):               # one new coin per turn, no return into use
    psi, x, c, m, p = s; q, v, w_, kind, row = info(psi, a, n)
    if a[0] == 'C': return q, x ^ ((x >> a[1] & 1) << a[2]), c, m, p
    if a[0] == 'S': return q, x, c, m, p
    b = 1 << a[1]; old = x >> a[1] & 1
    if kind == 1: x = x & ~b | (b if c >> p & 1 else 0); c = c & ~(1 << p) | old << p
    elif kind >= 2:
        x &= ~b
        if (row[0] // 2) ^ par(row[2] & x): x |= b
        m ^= old << p
    return q, x, c, m, (p + 1) % K
n = 3; A = acts(range(n))
for K in (3, 5, 7):
    first = []
    for plan in range(40):
        S = [(blank(n), 0, c, 0, 0) for c in range(2 ** K)]; q = np.zeros(8, complex); q[0] = 1; turns = 0
        for t in range(400):
            a = rng.choice(A); turns += a[0] == 'H'; S = [coin(s, a, n, K) for s in S]; q = sv(q, a, n)
            if abs(np.bincount([s[1] for s in S], minlength=8) / 2 ** K - abs(q) ** 2).max() > 1e-9: first.append(turns); break
    first.sort(); print('CONTROL ring of', K, 'coins, 3 cells: wrong in', len(first), 'of 40 plans; first wrong at turn', first[0] if first else None, 'median', first[len(first) // 2] if first else None, flush=True)
