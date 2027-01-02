# test 6: the whole world step is one-to-one (all link pictures, all digits, sampled places); a long run on a small ring
import itertools, random, copy
from world import World
from law import W
from t1 import act
n = 3; seen = {}; s0 = W(n); seen[s0.key()] = s0; todo = [s0]
ops = [('turn', a) for a in range(n)] + [('shift', a) for a in range(n)] + [('add', a, b) for a in range(n) for b in range(n) if a != b]
while todo:
    w = todo.pop()
    for o in ops:
        u = w.copy(); act(u, o)
        if u.key() not in seen: seen[u.key()] = u; todo.append(u)
rng = random.Random(2); tot = 0; col = 0
for tr in range(12):
    im = set(); k = 0; P = [rng.randrange(3) for _ in range(4)]
    for g in seen.values():
        for z in range(64):
            w = World(4); w.cell('S', P[0], -1); w.cell('R', P[1], 1); w.cell('N', P[2], 1, mask=1, lab=5); w.cell('T', P[3], rng.choice((1,)) , mask=1, listen=0, t=z >> 3 & 1, u=z >> 4 & 1)
            w.c[3]['m'] = z >> 5 & 1; w.start(); w.g = g.copy(); w.g.x = [z & 1, z >> 1 & 1, z >> 2 & 1]; w.step()
            im.add((w.g.key(), tuple(w.g.x), tuple((q['pos'], q['t'], q['m'], q['u']) for q in w.c))); k += 1
    tot += k; col += k - len(im)
print('world step: states', tot, 'collisions', col)
# long run
def world(t):
    w = World(12); w.cell('S', 4, -1); w.cell('R', 8, 1); w.cell('T', 10, 1, mask=1, t=t); w.cell('N', 6, 1, mask=1); w.cell('P', 0, 1, mask=1); w.start(); return w
for t in (0, 1):
    w = world(t); f = lambda: (w.g.key(), tuple(w.g.x), tuple((q['pos'], q['t'], q['m']) for q in w.c)); a = f(); T = 0
    while True:
        w.step(); T += 1
        if f() == a: break
    print('small ring, coin', t, 'world returns to its start after', T, 'steps')
