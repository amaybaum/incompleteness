# test 7: a decision made inside the self-running world; larger random plans; order of far contacts; links and digits in use
import itertools, random, collections
import numpy as np
from world import World
from law import W
from t1 import act
from t2lib import dist, quantum, mk
def run(co, Bask, listen=1):
    w = World(200); co = iter(co)
    for k in (0, 1):
        d = 12 * k                                            # pair 2 is made later, so that its left half trails the carrier
        w.cell('S', 104 + d, -1, lab=k); w.cell('R', 96 + d, 1, lab=k); w.cell('T', 98 + d, 1, mask=1 << k, t=next(co))
    n1 = w.cell('N', 80, 1, mask=1, lab=3)                    # first note copies half 1
    car = w.cell('C', 110, -1, mask=8, lab=7)                 # carrier follows the halves, copies the note, arms the turner behind it
    T = w.cell('T', 70, 1, mask=2, t=next(co), u=0, listen=7 * listen)
    n2 = w.cell('N', 60, 1, mask=2, lab=4)
    B = []
    for m, k in ((1, 0), (2, 1)):
        if Bask[k]: w.cell('T', 130 + 2 * k, -1, mask=m, t=next(co))
        B.append(w.cell('N', 140 + 2 * k, -1, mask=m, lab=6))
    w.start()
    for _ in range(60): w.step()
    return w, [w.x(i) for i in (n1, n2)] + [w.x(i) for i in B], w.c[T]['u']

# exact quantum: cells 0,1 = pair 1; 2,3 = pair 2; notes 4,5; carrier 6; far notes 7,8
for Bask in itertools.product((0, 1), repeat=2):
    n = 3 + sum(Bask); D = collections.Counter(); U = 0
    for co in itertools.product((0, 1), repeat=n):
        w, r, u = run(co, Bask); D[tuple(r)] += 2. ** -n; U += u
    p = [('turn', 0), ('add', 0, 1), ('turn', 2), ('add', 2, 3), ('add', 0, 4), ('add', 4, 6), ('dturn', 2, 6), ('add', 2, 5)]
    p += [('turn', 1)] * Bask[0] + [('turn', 3)] * Bask[1] + [('add', 1, 7), ('add', 3, 8)]
    q = quantum(9, p); Q = collections.Counter()
    for X in range(512): Q[tuple(X >> i & 1 for i in (4, 5, 7, 8))] += q[X]
    far = collections.Counter()
    for k, v in D.items(): far[k[2:]] += v
    print('decision in the world, far side asks', Bask, 'turner armed in', U, 'of', 2 ** n, 'largest difference from quantum', max(abs(D[k] - Q[k]) for k in set(D) | set(Q)), 'far chances', dict(far), flush=True)
rng = random.Random(9); bad = 0
for i in range(30):
    n = 8; p = mk(rng, n, 'plain', L=30, mt=8); bad += abs(dist(n, p) - quantum(n, p)).sum() > 1e-9
print('8 cells, 30 plans of 30 contacts, differing', bad, flush=True)
# order of two far contacts
diff = 0
for co in itertools.product((0, 1), repeat=3):
    R = []
    for o in ((0, 1), (1, 0)):
        w = W(2); w.turn(0, co[0], 0); w.add(0, 1)
        for a in o: w.turn(a, co[1 + a], 0)
        R.append((w.key(), tuple(w.x)))
    assert R[0][0] == R[1][0]; diff += R[0][1] != R[1][1]
print('two far turns in either order: same links, but shown digits differ in', diff, 'of 8 coin values')
# links in use
for n in (4, 8, 16, 32):
    s = d = k = 0
    for tr in range(20):
        w = W(n)
        for _ in range(12 * n):
            r = rng.random(); a, b = rng.sample(range(n), 2)
            act(w, ('turn', a) if r < .4 else ('shift', a) if r < .5 else ('add', a, b), rng.randrange(2))
        dg = [bin(x).count('1') for x in w.N]; s += sum(dg) / 2; d = max(d, max(dg)); k += 1
    print('cells', n, 'links in use after long random contacts', s / k, 'of', n * (n - 1) // 2, 'largest number at one cell', d)
