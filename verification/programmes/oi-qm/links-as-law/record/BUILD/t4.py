# test 4: S; three-cell paradox; chain, joining of pairs, recombination, repeated preparation; signals over all plans; reach of link changes; delay
import itertools, random
import numpy as np
from fractions import Fraction as Fr
from law import W
from t2lib import runplan, dist, quantum
# (a) S with x and p on both sides
pre = [('turn', 0), ('add', 0, 1)]
E = {}
for A in 'xp':
    for B in 'xp':
        d = dist(2, pre + [('turn', 0)] * (A == 'p') + [('turn', 1)] * (B == 'p'))
        E[A + B] = sum(d[X] * (-1) ** bin(X).count('1') for X in range(4))
v = list(E.values()); print('pair', E, 'largest S', max(abs(sum(v) - 2 * q) for q in v))
# (b) three-cell paradox: x,p basis: prepare 000+111, ask p or y
g = [('turn', 0), ('add', 0, 1), ('add', 0, 2)]
for Q in ('ppp', 'pyy', 'ypy', 'yyp'):
    d = dist(3, g + [o for i, q in enumerate(Q) for o in ([('shift', i)] if q == 'y' else []) + [('turn', i)]])
    print('three cells', Q, 'chance of odd parity', sum(d[X] for X in range(8) if bin(X).count('1') % 2))
# (c) joining two pairs 01, 23: ask 1,2 jointly with notes 4,5; then agreement of 0,3
j = [('turn', 0), ('add', 0, 1), ('turn', 2), ('add', 2, 3), ('add', 1, 4), ('add', 2, 4), ('turn', 1), ('turn', 2), ('add', 1, 5), ('add', 2, 5)]
for nm, end, note in (('xx', [], 4), ('pp', [('turn', 0), ('turn', 3)], 5)):
    d = dist(6, j + end); print('joined pairs', nm, 'far agreement given the note', sum(d[X] for X in range(64) if (X ^ X >> 3 ^ X >> note) & 1 == 0))
    q = quantum(6, j + end); assert abs(d - q).max() < 1e-9
# (d) part, ask nothing, recombine: back to blank; and with a note taken in between
d = dist(3, pre + [('add', 0, 1), ('turn', 0)]); print('parted and recombined: chance both blank', d[0])
d = dist(3, pre + [('add', 0, 2), ('add', 0, 1), ('turn', 0)]); print('same with a note taken: chance x0=0', sum(d[X] for X in range(8) if not X & 1))
# (e) signals: one side holds half a plus two notes, all plans up to length 4 with decisions; other side's half b, asked x, p or y before, after
A = [0, 2]; acts = [('turn', 0), ('shift', 0), ('add', 0, 2), ('add', 2, 0), ('turn', 2), ('dturn', 0, 2)]
bad = {}; cnt = 0
for L in range(5):
    for p in itertools.product(acts, repeat=L):
        for B in ([], [('turn', 1)], [('shift', 1), ('turn', 1)]):
            for first in (0, 1):
                d = dist(3, pre + (B + list(p) if first else list(p) + B)); cnt += 1
                if abs(sum(d[X] for X in range(8) if X & 2) - .5) > 1e-12: bad.setdefault(p, 0)
print('plans tested', cnt, 'with a changed chance on the far side', len(bad), list(bad)[:3])
# control: the same without the turner's coin being fresh: coin always 0
c0 = 0
for p in itertools.product(acts, repeat=2):
    X = runplan(3, pre + list(p) + [('turn', 1)], [0] * 9); c0 += (X >> 1) & 1
print('control, all coins 0: far digit differs in', c0, 'of', len(acts) ** 2, 'plans')
# (f) reach: which links change in one contact, graph distance from the touched cells
rng = random.Random(3); mx = {}; ch = []; far = 0; tot = 0
for tr in range(1500):
    n = 12; w = W(n)
    for _ in range(40):
        r = rng.random(); a, b = rng.sample(range(n), 2); N0 = w.N[:]
        if r < .4: w.turn(a, rng.randrange(2), 0); T = [a]
        elif r < .5: w.shift(a); T = [a]
        else: w.add(a, b); T = [a, b]
        dist0 = {t: 0 for t in T}; fr = T
        while fr:
            nx = []
            for i in fr:
                for q in w.bits(N0[i]):
                    if q not in dist0: dist0[q] = dist0[i] + 1; nx.append(q)
            fr = nx
        C = [(i, q) for i in range(n) for q in range(i) if (N0[i] ^ w.N[i]) >> q & 1]; ch.append(len(C))
        for i, q in C:
            m = max(dist0.get(i, 99), dist0.get(q, 99)); mx[m] = mx.get(m, 0) + 1
print('links changed per contact: mean', np.mean(ch), 'max', max(ch), 'of 66; distance of the farther end:', dict(sorted(mx.items())))
