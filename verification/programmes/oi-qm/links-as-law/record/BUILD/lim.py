# card 2, point 1: bounded links
import itertools, random, sys
from law import W
import dig
def deg(w): return max(bin(x).count('1') for x in w.N)
def lim(w, o, g, mode, t=0, m=0):
    if mode == 'refuse':
        u = w.copy(); r = dig.act(u, o, t, m)
        return (w, (t, m)) if deg(u) > g else (u, r or (t, m))
    u = w.copy(); r = dig.act(u, o, t, m)
    for v in range(u.n):                       # drop: excess links with the lowest numbers go
        while bin(u.N[v]).count('1') > g: u.tog(v, next(u.bits(u.N[v])))
    return u, r or (t, m)
n = 4; ops = [('turn', a) for a in range(n)] + [('shift', a) for a in range(n)] + [('add', a, b) for a in range(n) for b in range(n) if a != b]
seen, T = dig.explore(W(n), ops)
for g in (1, 2):
    S = {k: w for k, w in seen.items() if deg(w) <= g}
    for mode in ('refuse', 'drop'):
        out = {}; big = 0
        for o in ops:
            c = len(S) - len({lim(w, o, g, mode)[0].key() for w in S.values()}); out[o[0]] = out.get(o[0], 0) + c
        print('n 4, g', g, mode, 'pictures', len(S), 'of', len(seen), 'merged states summed over contacts', out, flush=True)
# signals: near side cells 0..a-1, far side the rest; does one far contact list change the near side's digits?
def play(n, g, mode, plan, coins):
    w = W(n); k = 0
    for o in plan:
        if o[0] == 'turn': w, _ = lim(w, o, g, mode, coins[k], 0); k += 1
        else: w, _ = lim(w, o, g, mode)
    return w.x
def dist(n, g, mode, plan, near):
    k = sum(o[0] == 'turn' for o in plan); D = {}
    for co in itertools.product((0, 1), repeat=k):
        x = play(n, g, mode, plan, co); z = tuple(x[i] for i in near); D[z] = D.get(z, 0) + 2. ** -k
    return D
rng = random.Random(4)
for g in (2, 3, 99):
    for mode in ('refuse', 'drop'):
        n = 6 if g != 3 else 7; near = list(range(n // 2)); farc = list(range(n // 2, n)); hit = 0; tot = 0; best = None
        def rnd(cells, L, mt):
            p = []
            for _ in range(L):
                a, b = rng.sample(cells, 2)
                if rng.random() < .35 and mt: p.append(('turn', a)); mt -= 1
                else: p.append(('add', a, b))
            return p
        for tr in range(700):
            pre = rnd(list(range(n)), 10, 4); F = rnd(farc, 2, 1); N = rnd(near, 4, 2); tot += 1
            d0 = dist(n, g, mode, pre + N, near); d1 = dist(n, g, mode, pre + F + N, near)
            tv = sum(abs(d0.get(z, 0) - d1.get(z, 0)) for z in set(d0) | set(d1)) / 2
            if tv > 1e-12:
                hit += 1
                if best is None or tv > best[0]: best = (tv, pre, F, N)
        print('g', g, mode, 'cells', n, 'plans', tot, 'far contacts change my chances in', hit, 'largest', best and best[0], flush=True)
        if best and mode == 'refuse' and g == 2: print('   example', best[1:])
