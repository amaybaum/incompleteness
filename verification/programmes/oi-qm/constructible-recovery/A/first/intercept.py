"""Deterministic full raw updates. Run python3 -IB intercept.py with assertions."""
from itertools import product

assert __debug__
M = 44
AXIS = range(-M, M + 1)
CELLS = tuple(product(AXIS, range(4), range(4)))
PAIRS = tuple(product((0, 1), repeat=2))
SHOTS = tuple(product((0, 1), repeat=3))
BLANK = [3] * len(CELLS)
QUIET = [3] * 16
NAMES = ('plain', 'cold', 'late', 'echo', 'turn', 'middle')


def ix(w, i=0, j=0):
    return 16*((w+M) % len(AXIS)) + 4*(i % 4) + j % 4


NB = [(ix(w-1, i, j), ix(w+1, i, j), ix(w, i-1, j), ix(w, i+1, j),
       ix(w, i, j-1), ix(w, i, j+1)) for w, i, j in CELLS]


def step(a, b):
    return [((1+b[l]+b[r]+b[u]+b[v]+b[h]+b[k])//3 - y) % 8
            for y, (l, r, u, v, h, k) in zip(a, NB)]


def make(name, shot, base=0, *, single=False, missing=False, dt=0, polarity=1):
    # shot is the two actual physical loads and the ordinary request.
    x, y, q = shot
    s = 1 - 2*q
    events = []

    def site(t, w, i, j, d):
        events.append((t+base, ix(w, i, j), d))

    def stripe(t, w, d):
        for j in range(4):
            site(t, w, -j, j, (-1)**j*d)

    for a, bit in ((-3, x), (3, y)):
        for side in (-1, 1):
            stripe(-4, a+side, 1)
            stripe(0, a+side, -s*side)
        stripe(-3, a, 1-bit)
    if missing:
        site(-4, -4, 0, 0, -1)
    if name in ('cold', 'late', 'echo'):
        for side in ((s,) if single else (-1, 1)):
            if name == 'echo':
                site(9+dt, side*9, 0, 0, -polarity)
            else:
                site((-5 if name == 'cold' else 7)+dt, side*6, 1, 0, polarity)
    elif name == 'middle':
        site(dt, 0, 2, 2, polarity)
    elif name == 'turn':
        stripe(15+dt, 7*s, 2*polarity)
        stripe(15+dt, 9*s, -2*polarity)
    elif name == 'cross':
        # Two extra slices force the centre and arm differences of an
        # isolated left-going zero. dt=0 puts it in the opposite sector.
        stripe(7+dt, 10, -2)
        stripe(8+dt, 9, -1)
        stripe(8+dt, 11, 1)
    else:
        assert name == 'plain'
    return events


def evolve(events, end, start=-5, a=None, b=None):
    # All later uses start from their actual two slices, with additive drives.
    if a is None:
        a = b = BLANK
    by = {}
    for t, k, val in events:
        by.setdefault(t, []).append((k, val))
    out = {}
    for t in range(start, end+1):
        c = step(a, b)
        for k, val in by.get(t, []):
            c[k] = (c[k] + val) % 8
        # Crossing either boundary would require a nonblank outer plane.
        assert c[:16] == c[-16:] == QUIET
        out[t] = c
        a, b = b, c
    return out


def digits(values):
    return ''.join(map(str, values))


def bounds(h):
    return max(3*abs(w)-t for t, c in h.items() for w in AXIS
               if c[ix(w):ix(w)+16] != QUIET)


def tail(h, s, a, b):
    # Directed z=sw-5. Verify signed lifting over every computed late row.
    rows = {}
    for t in range(84, 92):
        c = h[t]
        row = {s*w-5: c[ix(w)]-3 for w in AXIS}
        assert all(-3 <= d <= 3 for d in row.values())
        assert all(c[ix(w, i, j)] == 3 + ((-1)**j*row[s*w-5] if (i+j)%4 == 0 else 0)
                   for w, i, j in CELLS)
        rows[t] = row
    for t in range(84, 90):
        r = rows[t]
        for z in r:
            curr = rows[t+1]
            avg = (curr.get(z-1, 0) + curr.get(z+1, 0) + 1)//3
            assert rows[t+2][z] == avg - r[z]
        for z in (7, 8, -7, -8):
            assert r[z] == -r[z-(2 if z > 0 else -2)]
        assert r[0] == (0, -1, 0, 1, 0, -1)[t-84]*(a^b)
    for t in (84, 85):
        r, new = rows[t], rows[t+6]
        for z in range(-54, 55):
            val = -r[z] if abs(z) < 8 else r.get(z-(2 if z > 0 else -2), 0)
            assert val == new.get(z, 0)
    assert rows[84][-13]+3 == 4-a
    assert rows[86][-13]+3 == (1, 2, 3, 2)[2*a+b]


def sample(name, s):
    return {
        'plain': (4, 0, 0),
        'cold': (32, 0, 0),
        'late': (32, 0, 0),
        'echo': (26, 4*s, 0),
        'middle': (26, 0, 0),
        'turn': (57, 5*s, 0),
    }[name]


def readout(h, name, shot, base=0):
    x, y, q = shot
    a, b = shot[q], shot[1-q]
    t, w, i = sample(name, 1-2*q)
    val = h[base+t][ix(w, i)]
    goal = {'plain': 4-a, 'cold': 2+2*a+b, 'late': 1+2*a+b,
            'echo': 2-a+2*b, 'middle': (7, 2, 4, 5)[2*a+b], 'turn': 3-(a^b)}[name]
    return val, val == goal


def check(h, name, shot):
    x, y, q = shot
    s = 1 - 2*q
    a, b = shot[q], shot[1-q]
    val = lambda t, w=0, i=0: h[t][ix(s*w, i)]
    assert val(4) == 4-a
    assert readout(h, name, shot)[1]
    if name == 'plain':
        assert val(4, 6) == 4-b and val(22, 6) == 4-a
        assert h[4][ix(6)] == (3 if q else 4-y)
        assert h[22][ix(6)] == (3 if q else 4-x)
        assert all(val(t, 6) == 5 for t in (8, 26))
    if name == 'cold':
        assert val(4, 6) == 5-b and val(22, 6) == 3
        assert val(27, 6, 1) == 4-2*(a^b)
        k = ix(0, 1)
        assert val(33, 0, 1) == 3+(a & b)
        other = sum(h[32][j] for j in NB[k] if j != ix(0))
        assert other == (13, 15, 17, 18)[2*a+b]
        assert h[31][k] == (2, 3, 4, 4)[2*a+b]
        cut = h[32].copy()
        cut[ix(0)] = 3
        assert step(h[31], cut)[k] == 3
    if name == 'late':
        assert val(4, 6) == 4-b and val(22, 6) == 3+b
        assert val(25, 6, 1) == 4-2*a+b
        assert val(28, 6) == 2-a+2*b
        k = ix(-s)
        assert h[31][k] == 3
        assert all(h[32][j] == 3 for j in NB[k] if j != ix(0))
        assert h[33][k] == 3-int(a+b == 0)
        assert val(39, 6, 1) == 2+(a^b)
    if name == 'echo':
        assert val(4, 6) == 4-b and val(22, 6) == 4-a
        assert val(24, 6) == 2-(a^b)
        assert val(27, 4, 1) == 3-a+2*b
        assert val(27, 6, 1) == 3+(a^b)
    if name == 'middle':
        assert val(4, 6) == 4-b
        for k in NB[ix(0)][2:]:
            assert h[27][k] == (7, 3, 4, 5)[2*a+b]
            cut = h[26].copy()
            cut[ix(0)] = 3
            assert step(h[25], cut)[k] == (5, 3, 3, 4)[2*a+b]
    if name == 'turn':
        assert val(14, 8) == 5 and val(14, 2) == 5
        assert val(17, 5) == 3+int(a+b == 0)
        assert val(19, 5) == 1+int(a+b > 0)
        tail(h, s, a, b)


def ordinary_next(h, second):
    g = evolve(make('plain', second, 48), 52, 44, h[42], h[43])
    return readout(g, 'plain', second, 48)[1]


def repeated(name, h, second):
    g = evolve(make(name, second, 48), 80, 43, h[41], h[42])
    return readout(g, 'plain', second, 48)[1], readout(g, name, second, 48)[1]


def bank_outputs(h, age, shot):
    q = shot[2]
    s = 1-2*q
    a, b = shot[q], shot[1-q]
    n = 2*a+b
    w = 16*age + 5
    k = ix(s*w, 2, 2)
    assert h[29][k] == (5, 6, 2, 4)[n]
    assert h[29][ix(-s*w, 2, 2)] == 3
    assert h[30][ix(s*(w+1), 2, 2)] == (1, 5, 6, 7)[n]
    assert h[30][ix(-s*(w+1), 2, 2)] == 3
    for p in NB[k][2:]:
        assert h[28][p] == 3
        assert h[30][p] == 4-2*a+b
        # Counterfactual replacement of this one neighbour by a blank.
        other = sum(h[29][j] for j in NB[p] if j != k)
        assert ((other+4)//3-3) % 8 == (3, 4, 2, 3)[n]


def bank():
    for shot in SHOTS:
        q = shot[2]
        s = 1-2*q
        h = evolve(make('echo', shot, single=True), 30)
        for t in range(8, 30):
            for k, (w, i, j) in enumerate(CELLS):
                if h[t][k] != 3:
                    assert s*w >= -1
                    assert -23 <= 3*s*w-t <= 18
                    assert -23 <= 3*abs(w)-t <= 18
        # At an empty slot the isolated unit returns every other tick.
        assert all(-23 <= 27-t <= 18 for t in range(9, 30, 2))
        bank_outputs(h, 0, shot)
    for first, last in product(SHOTS, repeat=2):
        acts = make('plain', first, -48) + make('echo', last)
        acts += [(9, ix(25*s), -1) for s in (-1, 1)]
        h = evolve(acts, 30, -53)
        assert readout(h, 'plain', first, -48)[1]
        assert readout(h, 'plain', last)[1]
        bank_outputs(h, 1, first)
        bank_outputs(h, 0, last)
    print('bank: bounds -23..18, t29 5624, blank 3, t30 1567 and 4 copies 4523')
    print('64 ordered two-frame histories, both ordinary replies and all bank outputs')


def main():
    print('directed order 00 01 10 11 = asked then unasked')
    for name in NAMES:
        cap, clear, hits, r1, r2, joint = -100, 0, 0, 0, 0, 0
        logs = {0: [], 1: []}
        for shot in SHOTS:
            q = shot[2]
            h = evolve(make(name, shot), 91 if name == 'turn' else 43)
            check(h, name, shot)
            cap = max(cap, bounds(h))
            clear += all(h[t][k] == 3 for t in (42, 43)
                         for k in range(ix(-7), ix(8)))
            if name in ('cold', 'late', 'echo'):
                single = evolve(make(name, shot, single=True), 43)
                check(single, name, shot)
                cap = max(cap, bounds(single))
            for second in SHOTS:
                hits += ordinary_next(h, second)
                if name in ('cold', 'late', 'echo', 'middle'):
                    e, f = repeated(name, h, second)
                    r1 += e
                    r2 += f
                    joint += e and f
            logs[q].append((2*shot[q]+shot[1-q], readout(h, name, shot)[0]))
        assert cap <= 25
        results = [digits(v for _, v in sorted(logs[q])) for q in (0, 1)]
        print(name, *results, 'band', cap, 'clear/8', clear, 'next/64', hits)
        if name in ('cold', 'late', 'echo', 'middle'):
            print('  new install/64 ordinary, joint, both', r1, r2, joint)
    print('controls/8 ordinary and same designated terminal digit')
    for name in ('cold', 'late', 'echo', 'middle'):
        for change in (dict(dt=1), dict(dt=2), dict(polarity=-1), dict(missing=True)):
            outcomes = []
            for shot in SHOTS:
                h = evolve(make(name, shot, **change), 32)
                outcomes.append((readout(h, 'plain', shot)[1], readout(h, name, shot)[1]))
            print(name, change, *(sum(x) for x in zip(*outcomes)))
    # An actual previous stage, and interference when echo is installed too early.
    for name, dt in (('cold', 0), ('late', 0), ('echo', 0), ('echo', -14)):
        values = []
        for x, y in PAIRS:
            shot = (x, y, 0)
            controls = make(name, shot, dt=dt, polarity=-1 if dt == -14 else 1)
            h = evolve(make('plain', (0, 0, 0), -48)+controls, 43, -53)
            if not dt:
                check(h, name, shot)
            values.append((h[22][ix(6)], h[24][ix(6)], readout(h, name, shot)[0]))
        print('previous 000', name, dt, 't22 t24 terminal', *(digits(c) for c in zip(*values)))
    # A failed clock choice for an incoming pulse. Active sectors remain disjoint.
    for x, y in PAIRS:
        shot = (x, y, 0)
        h = evolve(make('cross', shot), 43)
        g = evolve(make('plain', shot), 43)
        for t in range(-5, 44):
            assert all(h[t][k] == g[t][k] for k, (w, i, j) in enumerate(CELLS)
                       if (w+i+j+t)%2 == 0)
    print('opposite-sector crossing all even sites unchanged, 4/4')
    bank()


if __name__ == '__main__':
    main()
