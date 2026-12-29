# test 2: random plans, all coin values, against exact quantum chances. Modes: plain, decide, decide-then-turn, no sign term, reused turners
import itertools, random, collections, sys
import numpy as np
from law import W
from t1 import U
def runplan(n, plan, coins, sign=True, reuse=False):
    w = W(n); w.sign = sign; k = 0; T = {}
    for op in plan:
        if op[0] == 'turn' or (op[0] == 'dturn'):
            if op[0] == 'dturn' and not w.x[op[2]]: k += 1; continue
            if reuse:                       # one turner per cell, used again and again
                t, m = T.get(op[1], (coins[op[1]], 0)); T[op[1]] = w.turn(op[1], t, m)
            else: w.turn(op[1], coins[k], 0); k += 1
        elif op[0] == 'add': w.add(op[1], op[2])
        elif op[0] == 'shift': w.shift(op[1])
    return sum(b << i for i, b in enumerate(w.x))
def quantum(n, plan):
    v = np.zeros(1 << n, complex); v[0] = 1; X = np.arange(1 << n)
    for op in plan:
        if op[0] == 'dturn': v = np.where((X >> op[2]) & 1, U(v, n, ('turn', op[1])), v)
        else: v = U(v, n, op)
    return abs(v) ** 2
def dist(n, plan, **k):
    c = np.zeros(1 << n); m = sum(o[0] in ('turn', 'dturn') for o in plan)
    if k.get('reuse'): m = n
    for co in itertools.product((0, 1), repeat=m): c[runplan(n, plan, co, **k)] += 1
    return c / 2 ** m
def mk(rng, n, mode, L=14, mt=6):
    p = []; frozen = set(); nt = 0
    for _ in range(L):
        r = rng.random(); a = rng.randrange(n); b = rng.choice([i for i in range(n) if i != a])
        if r < .45 and nt < mt:
            if mode != 'plain' and rng.random() < .5: p.append(('dturn', a, b)); frozen.add(b); nt += 1
            else: p.append(('turn', a)); nt += 1
        elif r < .6: p.append(('shift', a))
        else: p.append(('add', a, b))
    return p
def okdec(p):       # after a cell has decided, nothing may turn a cell that carries its digit: strict version, decider never touched again except as source
    fr = set()
    for o in p:
        if o[0] in ('turn', 'dturn') and o[1] in fr: return False
        if o[0] == 'add' and o[2] in fr: return False
        if o[0] == 'dturn': fr.add(o[2])
    return bool(fr)
rng = random.Random(1)
for mode, kw, N in (('plain', {}, 250), ('decide', {}, 150), ('undone', {}, 150), ('plain', dict(sign=False), 150), ('plain', dict(reuse=True), 150)):
    bad = 0; worst = 0; i = 0
    while i < N:
        n = rng.choice((3, 4, 5)); p = mk(rng, n, mode)
        if mode == 'decide' and not okdec(p): continue
        if mode == 'undone' and (okdec(p) or not any(o[0] == 'dturn' for o in p)): continue
        i += 1; d = abs(dist(n, p, **kw) - quantum(n, p)).sum() / 2; worst = max(worst, d); bad += d > 1e-9
    print(mode, kw, 'plans', N, 'differing', bad, 'largest distance', round(worst, 4), flush=True)
