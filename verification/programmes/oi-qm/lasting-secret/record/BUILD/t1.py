# all hidden states, 1-3 cells: one-to-one, untouched digits, chances
from w import *
import numpy as np
def vec(psi, n):                     # independent: project a vector with the rows as matrices
    X = np.array([[0, 1], [1, 0]]); Z = np.diag([1, -1]); I = np.eye(2); P = np.eye(2 ** n, dtype=complex)
    for p, x, z in psi:
        m = np.array([[1.0]])
        for i in reversed(range(n)): m = np.kron(m, (X if x >> i & 1 else I) @ (Z if z >> i & 1 else I))
        P = P @ (np.eye(2 ** n) + 1j ** p * m) / 2
    return np.real(np.diag(P))
for n in (1, 2, 3):
    A = acts(range(n)); seen = {blank(n)}; todo = [blank(n)]
    while todo:
        p = todo.pop()
        for a in A:
            q = info(p, a, n)[0]
            if q not in seen: seen.add(q); todo.append(q)
    st = []; bad = 0
    for p in seen:
        pr = vec(p, n); f = [x for x in range(2 ** n) if pr[x] > 1e-9]; ys = [y for y in range(2 ** n) if red(y, V(p)) == y]
        bad += len(f) * len(ys) != 2 ** n or max(abs(pr[x] - 1 / len(f)) for x in f) > 1e-9
        st += [(p, x, y) for x in f for y in ys]
    S = set(st); far = 0; coll = 0; selfinv = 0; takes = [0, 0, 0]
    for a in A:
        im = set(); touch = sum(1 << c for c in a[1:]) if a[0] == 'C' else 1 << a[1]
        for s in st:
            t = do(s, a, n); im.add(t); far += (t[1] ^ s[1]) & ~touch != 0
            u = t
            for b in (inv(a) if a[0] != 'S' else [a] * 3): u = do(u, b, n)
            selfinv += u != s
            if a[0] == 'H': k = info(s[0], a, n)[3]; takes[min(k, 2)] += 1; assert k < 3 or n > 0
        coll += len(im) != len(S) or not im <= S
    print('cells', n, 'link pictures', len(seen), 'hidden states', len(S), 'acts', len(A), '| not one-to-one', coll, 'untouched digit changed', far, 'undoing fails', selfinv, 'uneven or wrong count', bad, '| turns: neutral/take/return', takes, flush=True)
