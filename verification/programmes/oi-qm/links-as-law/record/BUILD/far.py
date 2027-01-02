# card 2, point 4: how far away do links change? all pictures without signs, n = 4 and 5, all contacts, numbering included
import collections
from law import W
import dig
def strip(w):
    w.s = [(x & 1) if w.F[i] else 0 for i, x in enumerate(w.s)]; return w
class Raw(W):
    def canon(w): pass
def dist(N, T, n):
    d = {t: 0 for t in T}; fr = list(T)
    while fr:
        nx = []
        for i in fr:
            for q in range(n):
                if N[i] >> q & 1 and q not in d: d[q] = d[i] + 1; nx.append(q)
        fr = nx
    return d
for n in (3, 4, 5):
    ops = [('turn', a) for a in range(n)] + [('shift', a) for a in range(n)] + [('add', a, b) for a in range(n) for b in range(n) if a != b]
    s0 = W(n); seen = {s0.key(): s0}; todo = [s0]; H = collections.defaultdict(collections.Counter)
    while todo:
        w = todo.pop()
        for o in ops:
            u = w.copy(); dig.act(u, o); strip(u); r = Raw(n); r.F = w.F[:]; r.N = w.N[:]; r.s = w.s[:]; r.x = w.x[:]; dig.act(r, o)
            d = dist(w.N, o[1:], n)
            for nm, z in (('with numbering', u), ('rewriting only', r)):
                m = max([max(d.get(i, 99), d.get(j, 99)) for i in range(n) for j in range(i) if (w.N[i] ^ z.N[j ] if 0 else (w.N[i] ^ z.N[i])) >> j & 1] or [0]); H[o[0], nm][m] += 1
            k = u.key()
            if k not in seen: seen[k] = u; todo.append(u)
    print('n', n, 'pictures without signs', len(seen))
    for k, v in sorted(H.items()): print('   ', k, 'farthest changed link:', dict(sorted(v.items())))
