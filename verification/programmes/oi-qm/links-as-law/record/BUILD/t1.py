# test 1: link law against exact state vectors, one-to-one check, counts
import itertools, random, sys, cmath
import numpy as np
from law import W
def vec(w):
    n = w.n; v = np.zeros(1 << n, complex)
    for X in range(1 << n):
        x = [X >> i & 1 for i in range(n)]; ok = True; ph = 0
        for i in range(n):
            if w.F[i]:
                ph += w.s[i] * x[i] + sum(2 * x[i] * x[j] for j in w.bits(w.N[i]) if j < i and w.F[j])
            elif (w.s[i] + sum(x[j] for j in w.bits(w.N[i]))) % 2 != x[i]: ok = False; break
        if ok: v[X] = 1j ** (ph % 4)
    return v / np.linalg.norm(v)
def U(v, n, op):
    X = np.arange(1 << n)
    if op[0] == 'add': return v[X ^ (((X >> op[1]) & 1) << op[2])]
    if op[0] == 'shift': return v * 1j ** ((X >> op[1]) & 1)
    a = op[1]; b = (X >> a) & 1; return (v[X & ~(1 << a)] + (-1.) ** b * v[X | (1 << a)]) / 2 ** .5
def act(w, op, t=0, m=0):
    if op[0] == 'add': w.add(op[1], op[2]); return t, m
    if op[0] == 'shift': w.shift(op[1]); return t, m
    return w.turn(op[1], t, m)
if __name__ == '__main__':
    for n in (1, 2, 3, 4):
        ops = [('turn', a) for a in range(n)] + [('shift', a) for a in range(n)] + [('add', a, b) for a in range(n) for b in range(n) if a != b]
        s0 = W(n); seen = {s0.key(): s0}; todo = [s0]; bad = 0; chk = 0
        while todo:
            w = todo.pop()
            v0 = vec(w) if n < 4 else None
            for op in ops:
                u = w.copy(); act(u, op); k = u.key()
                if n < 4:
                    chk += 1; bad += abs(abs(np.vdot(vec(u), U(v0, n, op))) - 1) > 1e-9
                if k not in seen: seen[k] = u; todo.append(u)
        print('n', n, 'link pictures', len(seen), 'links+marks checked against vectors', chk, 'wrong', bad)
        if n < 4:                      # one-to-one on the full space, legal and illegal digits
            for op in ops:
                im = set(); tot = 0
                for w in seen.values():
                    for X in range(1 << n):
                        for t, m in itertools.product((0, 1), repeat=2):
                            u = w.copy(); u.x = [X >> i & 1 for i in range(n)]
                            r = act(u, op, t, m); im.add((u.key(), tuple(u.x), r)); tot += 1
                assert len(im) == tot, op
            print('   one-to-one on', tot, 'states for each of', len(ops), 'contacts')
