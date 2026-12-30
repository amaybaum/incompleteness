# (a) few decisions: far plan never visible (b) size of the error: plain ring against stirred store, one recipe known (c) undoing after a copy of the result
from t4 import *
import sys
rng = random.Random(9)
def runp(p, M, st, n):
    ptr = [0, 0]
    for a in p:
        note = None
        if a[0] == 'D' and M: k = a[1] // 2; note = nv + k * M + ptr[k] % M; ptr[k] += 1
        st = [world(s, a, n, note, 0) for s in st]
    return st
def side(S, D, L):
    w = []
    for _ in range(L): w.append(rng.choice(acts(S)))
    for _ in range(D):
        c = rng.choice(S); t = [i for i in S if i != c][0]; w.insert(rng.randrange(len(w) + 1), ('D', c, ('H', t), rng.randrange(2)))
    return w
for M in (1, 2):
  for D in (M, M + 2):
    n = nv + 2 * M; st0 = [(blank(n), 0, y) for y in range(2 ** n)]; sig = 0; big = 0
    for t in range(150):
        pre = [rng.choice(acts(range(nv))) for _ in range(12)]; own = side((0, 1), D, 10); ds = []
        for g in (side((2, 3), D, 10), []):
            w = pre + own[:6] + g + own[6:]
            ds.append(np.bincount([s[1] & 3 for s in runp(w, M, st0, n)], minlength=4) / len(st0))
        d = abs(ds[0] - ds[1]).max(); sig += d > 1e-9; big = max(big, d)
    print('ring', M, 'per side,', D, 'decisions per side: far plan visible in', sig, 'of 150, largest', big, flush=True)
import t5b as T
for M in (1, 2, 3, 4, 5, 6): T.size(M, 10 if M > 4 else 20)
n = 3; z = 0
for y in range(8):
    s = (blank(3), 0, y)
    for a in [('H', 0), ('D', 0, ('H', 1), 1), ('C', 1, 2), ('D', 0, ('H', 1), 1), ('H', 0)]: s = world(s, a, 3, None, 0)
    z += s[1] & 1 == 0
print('decide, copy the result, un-decide, turn back: digit 0 in', z, 'of 8 (quantum: 6 of 8 if nobody knows the decision, 4 of 8 if it left a trace)')
