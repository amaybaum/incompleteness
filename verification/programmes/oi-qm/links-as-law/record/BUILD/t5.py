# test 5: decisions with an arm cell of their own; signals; reused turners; no-sign law; quick asking; one-to-one check of the whole world step
import itertools, random, collections
import numpy as np
from law import W
from t1 import act
from t2lib import runplan, dist, quantum, mk, okdec
def arms(n, p):                 # every decision first copies the deciding digit onto a fresh cell that is never touched again
    q = []; k = n
    for o in p:
        if o[0] == 'dturn': q += [('add', o[2], k), ('dturn', o[1], k)]; k += 1
        else: q.append(o)
    return k, q
rng = random.Random(5); i = bad = 0
while i < 150:
    n = rng.choice((3, 4)); p = mk(rng, n, 'undone')
    if okdec(p) or not any(o[0] == 'dturn' for o in p): continue
    k, q = arms(n, p)
    if k > 7: continue
    i += 1; bad += abs(dist(k, q) - quantum(k, q)).sum() > 1e-9
print('decisions with their own arm cell, decider turned later: plans', i, 'differing from quantum', bad, flush=True)
pre = [('turn', 0), ('add', 0, 1)]
acts = [('turn', 0), ('shift', 0), ('add', 0, 2), ('add', 2, 0), ('turn', 2), ('dturn', 0, 2)]
def far(k, d): return sum(d[X] for X in range(1 << k) if X & 2)
c = b = 0
for L in range(5):
    for p in itertools.product(acts, repeat=L):
        for B in ([], [('turn', 1)], [('shift', 1), ('turn', 1)]):
            k, q = arms(3, B + list(p) if L % 2 else list(p) + B)
            if k > 6: continue
            c += 1; b += abs(far(k, dist(k, pre + q)) - .5) > 1e-12
print('signals with arm cells: plans', c, 'with a changed far chance', b, flush=True)
pe = pre + [('add', 0, 2), ('dturn', 0, 2), ('add', 0, 2)]
# reused turner on side a: one coin for all uses
c = b = 0; ex = []
for L in range(1, 6):
    for p in itertools.product(acts[:3], repeat=L):
        for B in ([], [('turn', 1)], [('shift', 1), ('turn', 1)]):
            s = [0] * 8
            for co in itertools.product((0, 1), repeat=3):
                w = W(3); w.turn(0, co[0], 0); w.add(0, 1); t, m = co[1], 0
                for o in p:
                    if o[0] == 'turn': t, m = w.turn(0, t, m)
                    else: act(w, o)
                for o in B: act(w, o, co[2], 0)
                s[w.x[1]] += 1
            c += 1
            if s[0] != 4:
                b += 1
                if len(ex) < 2: ex.append((p, len(B), s[1] / 8))
print('one turner used again and again: plans', c, 'with a changed far chance', b, ex, flush=True)
# no-sign law one-to-one and legal
for n in (2, 3):
    s0 = W(n); s0.sign = False; seen = {s0.key(): s0}; todo = [s0]
    ops = [('turn', a) for a in range(n)] + [('shift', a) for a in range(n)] + [('add', a, d) for a in range(n) for d in range(n) if a != d]
    while todo:
        w = todo.pop()
        for o in ops:
            u = w.copy(); act(u, o)
            if u.key() not in seen: seen[u.key()] = u; todo.append(u)
    one = all(len({(lambda u: (act(u, o), u.key())[1])(w.copy()) for w in seen.values()}) == len(seen) for o in ops)
    print('sign term removed: n', n, 'link pictures', len(seen), 'one-to-one', one, flush=True)
# quick asking: neither side has news of the other
import t3
from t3 import build
tab = []; free = []
for r in range(3):
    for cc in range(3):
        nA = sum(K == 'T' for K, m in t3.ROW[r]); nB = sum(K == 'T' for K, m in t3.COL[cc]); win = 0
        for co in itertools.product((0, 1), repeat=2 + nA + nB):
            res = []
            for side in (0, 1):
                w, A, B = build(r, cc, co)
                for q in w.c:       # the other side's train is taken away from this side's picture
                    if q['kind'] in 'TN' and q['pos'] != 98 and (q['v'] < 0) == (side == 0): q['mask'] = 0
                for _ in range(40): w.step()
                res.append([w.x(i) for i in (A, B)[side]])
            a, bb = res; a.append(a[0] ^ a[1]); bb.append(bb[0] ^ bb[1] ^ (cc == 2)); win += a[cc] == bb[r]
        tab.append(win / 2 ** (2 + nA + nB))
print('both asked before any message arrives:', tab, 'mean', sum(tab) / 9, flush=True)
