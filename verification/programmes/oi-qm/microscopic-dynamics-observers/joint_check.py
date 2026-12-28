"""Trigger the unchanged local B collision using an exact incident plane.
Small finite tori test the letter dynamics, not the independence of infinite trains.
"""
from itertools import product
from random import Random
from pathlib import Path
import runpy

if not __debug__:
    raise SystemExit('Assertions required')
bmap = runpy.run_path(str(Path(__file__).parent/'B'/'check.py'))
col = bmap['collision']
L = 12
Z = 48
sites = list(product(range(L), range(L), range(Z)))


def site(x, y, z):
    return ((x % L)*L + y % L)*Z + z % Z


adj = [(site(x+s, y, z), site(x-s, y, z), site(x, y-s, z), site(x, y+s, z),
        site(x, y, z-s)) for x, y, z in sites for s in [1]]


def move(a, back=False):
    out = []
    for xp, xm, ym, yp, zm in adj:
        other = a[zm if not back else (zm//Z)*Z + (zm+2)%Z]
        out.append((a[xp][1], a[xm][0], a[yp if back else ym][2],
                    a[ym if back else yp][3], other[4], other[5]))
    return out


def probe(c):
    rng = Random(413)
    gas = [rng.randrange(4)*2 for u in sites]

    def setbits(y, tau, q):
        gas[site(0, y, -2*tau)] = q

    setbits(0, 0, 0)
    setbits(2, 0, 0)
    setbits(4, 0, 2)
    setbits(0, 3, 2)
    setbits(2, 3, 0)
    setbits(2, 11, 0)
    profile = [0, 1, 1, 0, 1, 1, c, 0, 1, 1, 0, 1]
    field = [(('raw',) if z == 0 else (), (), (), (), gas[j] | profile[(-x+y-z)%L], ())
             for j,(x,y,z) in enumerate(sites)]
    lag = [col(k) for k in move(field, True)]
    ids = {():0}

    def number(state):
        # Inject just the traversed symbols. Unused codes can be padded upward.
        i = state[4]
        for item in state[:4]+state[5:]:
            j = ids.setdefault(item,len(ids))
            assert j < 65536
            i = (i << 16) | j
        return i
    checks = []
    for t in range(37):
        def tok(y):
            return field[site(0,y,0)][0]
        if t in [6,22,36]:
            assert [tok(j)[0] for j in (0,2,4)] == ['start']*3
        if t == 4:
            assert field[site(0,4,0)][4] & 1 == 1  # preview H
        if t == 14:
            assert field[site(0,4,0)][4] & 1 == c
        if t == 16:
            assert field[site(0,2,0)][3] == ('command',1^c)
            assert field[site(0,2,0)][4] & 1 == c
        if t == 18:
            assert tok(2) == ('drain',1,c)
        if t == 30:
            assert field[site(0,2,0)][3] == ('command',c)
        if t == 32:
            assert tok(2) == ('drain',0,0)
        direct = move(list(map(col,field)))
        inverse = list(map(col,move(field, True)))
        assert inverse == lag
        assert list(map(col, move(direct,True))) == field
        for j,(x,y,z) in enumerate(sites):
            assert number(lag[j]) ^ number(inverse[j]) ^ number(direct[j]) == number(direct[j])
            a = lambda i: field[i][4] & 1
            assert a(j) == profile[(t-x+y-z)%L]
            xp,xm,ym,yp,zm = adj[j]
            zp = site(x,y,z+1)
            assert sum(map(a,(xp,xm,ym,yp,zm,zp))) == 3*((direct[j][4]&1)+(lag[j][4]&1))
            assert (direct[j][4]^field[zp][4]) == (field[zm][4]^lag[j][4])
        checks.append(sum((field[nb[4]][4]^lag[j][4]) & 1 for j,nb in enumerate(adj)))
        lag,field = field,direct
    assert len(set(checks)) == 1
    print('c, wall count, space-time sites checked', c, checks[0],len(sites)*len(checks))


# Also test off-graph q, with unrelated free initial slots.
for bits in product((0,1),repeat=3):
    p,r,l = bits
    out = l ^ r ^ p
    assert (out ^ r) == (l ^ p)
    assert (out ^ l) == (r ^ p)

probe(0)
probe(1)
