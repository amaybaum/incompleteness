# card 2, point 3: is the law without sign term "two definite digits per cell"?
import itertools, random
from law import W
class A(W):                      # additive law: no x*x term, phases added without carry
    sign = False
    def phase(w, c, S, k):
        k %= 4
        if c: k = -k % 4
        L = list(w.bits(S))
        for i in L: w.s[i] ^= k
        if k & 1:
            for a in range(len(L)):
                for b in range(a): w.tog(L[a], L[b])
    def copy(w):
        v = A(w.n); v.F = w.F[:]; v.N = w.N[:]; v.s = w.s[:]; v.x = w.x[:]; return v
    def turn(w, a, t, m):
        if w.F[a] and w.s[a] % 2 and w.tiedto(a) is None:
            k = w.s[a]; w.s[a] = 0; nb = w.N[a]
            for j in list(w.bits(nb)): w.tog(a, j)
            w.phase(0, nb | 1 << a, k); w.canon(); return t, m
        return W.turn(w, a, t, m)
def act(w, o, t=0, m=0):
    if o[0] == 'add': w.add(o[1], o[2])
    elif o[0] == 'shift': w.shift(o[1])
    else: return w.turn(o[1], t, m)
def dact(z, o):                  # ordinary digits z = [x], [p]
    x, p = list(z[0]), list(z[1])
    if o[0] == 'add': x[o[2]] ^= x[o[1]]; p[o[1]] ^= p[o[2]]
    elif o[0] == 'shift': p[o[1]] ^= x[o[1]]
    else: a = o[1]; x[a], p[a] = p[a], x[a]
    return tuple(x), tuple(p)
def Lam(w):                      # all digit worlds that fit a link picture
    R = set()
    for x in itertools.product((0, 1), repeat=w.n):
        for p in itertools.product((0, 1), repeat=w.n):
            ok = True
            for v in range(w.n):
                if w.F[v]: z = p[v] ^ (w.s[v] >> 1) ^ (w.s[v] & 1 & x[v]) ^ (sum(x[j] if w.F[j] else p[j] for j in w.bits(w.N[v])) & 1)
                else: z = x[v] ^ w.s[v] ^ (sum(x[j] for j in w.bits(w.N[v])) & 1)
                if z: ok = False; break
            if ok: R.add((x, p))
    return R
def explore(s0, ops):
    seen = {s0.key(): s0}; todo = [s0]; T = {}
    while todo:
        w = todo.pop()
        for o in ops:
            u = w.copy(); act(u, o); T[w.key(), o] = u.key()
            if u.key() not in seen: seen[u.key()] = u; todo.append(u)
    return seen, T
if __name__ == '__main__':
    for name, C, sg in (('quantum sign', W, True), ('x*x term off only', W, False), ('fully additive', A, False)):
        for ph in (False, True):
            for n in (2, 3):
                s0 = C(n); s0.sign = sg
                ops = [('turn', a) for a in range(n)] + ([('shift', a) for a in range(n)] if ph else []) + [('add', a, b) for a in range(n) for b in range(n) if a != b]
                seen, T = explore(s0, ops); L = {k: Lam(w) for k, w in seen.items()}
                bad = sum({dact(z, o) for z in L[k]} != L[u] for (k, o), u in T.items())
                spread = sum(sorted({x for x, p in L[k]}) != sorted({x for x in itertools.product((0, 1), repeat=n) if all(w.F[v] or x[v] == w.s[v] ^ (sum(x[j] for j in w.bits(w.N[v])) & 1) for v in range(n))}) for k, w in seen.items())
                print(name, '| phase cells', ph, '| n', n, 'pictures', len(seen), 'contacts checked', len(T), 'not matched by two digits per cell:', bad, 'spread of x wrong:', spread, flush=True)
