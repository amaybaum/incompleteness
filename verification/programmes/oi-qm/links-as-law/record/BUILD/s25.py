# card 3: S = 2.5 inside the moving world. Settings are arriving trains only; everything else is the same for all settings.
import itertools, collections, sys
from world import World
from law import W
import dig
class BW(World):
    law = 'quantum'
    def step(w):
        World.step(w)
        at = {}
        for c in w.c: at.setdefault(c['pos'], []).append(c)
        for p in sorted(at):                                   # bouncers exchange velocity with halves they are made for
            for m in at[p]:
                for h in at[p]:
                    if m['kind'] == 'M' and h['kind'] == 'R' and m['mask'] >> h['lab'] & 1 and m['v'] == -h['v']: m['v'], h['v'] = h['v'], m['v']
ntA = lambda s: 1 + s
def world(sa, sb, co, law):
    w = BW(400); co = iter(co)
    w.cell('S', 104, -1, lab=1); w.cell('S', 116, -1, lab=0)   # cell 2 of side A leads, cell 1 trails
    w.cell('R', 96, 1, lab=0); w.cell('R', 96, 1, lab=1)
    for k in (0, 1): w.cell('T', 98, 1, mask=1 << k, t=next(co))
    w.cell('C', 110, -1, mask=8, lab=7); w.cell('C', 94, 1, mask=4, lab=9)         # carriers, one per side
    for k in (0, 1): w.cell('M', 150, -1, mask=1 << k); w.cell('M', 86, 1, mask=1 << k)
    if sa: w.cell('T', 80, 1, mask=2, t=next(co))
    a0 = w.cell('N', 78, 1, mask=2, lab=3)
    w.cell('T', 70, 1, mask=1, t=next(co), u=0, listen=7); a1 = w.cell('N', 68, 1, mask=1, lab=4)
    if sb == 0:
        b0 = w.cell('N', 130, -1, mask=2, lab=2); w.cell('T', 160, -1, mask=1, t=next(co), u=0, listen=9); b1 = w.cell('N', 162, -1, mask=1, lab=4)
    else:
        w.cell('P', 130, -1, mask=3)
        for k in (0, 1): w.cell('T', 132, -1, mask=1 << k, t=next(co))
        b0 = w.cell('N', 134, -1, mask=3, lab=2)
        for k in (0, 1): w.cell('T', 136, -1, mask=1 << k, t=next(co))
        for k in range(3): w.cell('P', 138 + 2 * k, -1, mask=3)
        w.cell('T', 160, -1, mask=2, t=next(co), u=1, listen=9); b1 = w.cell('N', 162, -1, mask=3, lab=4)
    w.start()
    if law == 'additive': w.g = dig.A(w.g.n)
    for _ in range(60): w.step()
    A = w.x(a1); B = w.x(b1) ^ (sb and w.x(b0) ^ 1); return A, B, (w.x(a0), A), (w.x(b0), w.x(b1))
for law in ('quantum', 'additive'):
    E = {}; mA = {}; mB = {}
    for sa in (0, 1):
        for sb in (0, 1):
            n = 4 + sa + 4 * sb; s = 0; dA = collections.Counter(); dB = collections.Counter()
            for co in itertools.product((0, 1), repeat=n):
                A, B, na, nb = world(sa, sb, co, law); s += (-1) ** (A ^ B); dA[na] += 2. ** -n; dB[nb] += 2. ** -n
            E[sa, sb] = s / 2 ** n; mA.setdefault(sa, []).append(dA); mB.setdefault(sb, []).append(dB)
    v = list(E.values()); print(law, 'agreements', E, 'S', max(abs(sum(v) - 2 * x) for x in v), '| each side blind to the other setting', all(d[0] == d[1] for m in (mA, mB) for d in m.values()), flush=True)
# CRIT's signal: turn, far turn or not, turn back; own digit
for same in (True, False):
    for far in (0, 1):
        z = 0
        for c in itertools.product((0, 1), repeat=4):
            w = W(2); w.turn(0, c[0], 0); w.add(0, 1)
            t, m = w.turn(0, c[1], 0)
            if far: w.turn(1, c[2], 0)
            if same: w.turn(0, t, m)
            else: w.turn(0, c[3], 0)
            z += w.x[0] == 0
        print('turn back with', 'the same' if same else 'a fresh', 'turner, far side turned', far, ': own digit 0 in', z, 'of 16')
