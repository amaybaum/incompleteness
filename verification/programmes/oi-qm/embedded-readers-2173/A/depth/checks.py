"""Autonomous records. Run python3 -IB checks.py with standard Python 3."""
from collections import Counter, defaultdict
from itertools import product

assert __debug__
BITS = tuple(product(range(2), repeat=2))
WORDS = tuple(product(range(2), repeat=3))
SIDES = (1, -1)
IJ = tuple(product(range(4), repeat=2))
SHORT = ((18, -1),)
FAST = ((15, -2), (18, 1))
STORE = ((16, 1), (20, -2))
CODE = (5, 3, 2, 4)
GATE = (3, 2, 2, 3)
ZERO = (0, 0, 0)


def index(i, j):
    return 4*(i % 4)+j % 4


NEAR = [(index(i-1, j), index(i+1, j), index(i, j-1), index(i, j+1)) for i, j in IJ]


def stripe(e, t, w, value, c=0):
    e[t].extend((w, c-j, j, value*(-1)**j) for j in range(4))


def ordered(word):
    x, y, q = word
    return (1, x, y) if q == 0 else (-1, y, x)


def station(e, T, word):
    s = 1-2*word[2]
    for c, x in zip((-3, 3), word):
        for u in SIDES:
            stripe(e, T-4, c+u, 1)
            stripe(e, T, c+u, -s*u)
        stripe(e, T-3, c, 1-x)


def install(e, t, obs, sides, mode=False):
    for z, d in obs:
        for s in sides:
            stripe(e, t+z % 2, s*z, -d if mode else d)


def positional(word, mode=False):
    """Two possible initial stocks. The only drives occur at -3."""
    s = ordered(word)[0]
    e = defaultdict(list)
    install(e, -6, STORE, [s], mode)
    for c, x in zip((-3, 3), word):
        if mode:
            stripe(e, -6, c-s, 2)
            stripe(e, -6, c-3*s, -1)
            stripe(e, -5, c, 1)
            stripe(e, -5, c-2*s, -2)
        else:
            stripe(e, -6, c-s, -2)
            stripe(e, -5, c-2*s, 1)
        stripe(e, -3, c-2*x*s, 1-2*x)
    return e


class Grid:
    # Six-neighbour raw evolution with blank exterior. Axial positions
    # occupy 12-bit lanes as in the first account. All neighbours
    # are integers 0 to 7, hence h below is at most 43 in every lane.
    def __init__(self, radius):
        self.r = radius
        self.unit = ((1 << (12*(2*radius+1)))-1)//4095
        self.edge = 1+(1 << (24*radius))
        self.blank = [3*self.unit]*16

    def get(self, row, w, i=0, j=0):
        assert -self.r <= w <= self.r
        return (row[index(i, j)] >> (12*(w+self.r))) & 7

    def add(self, row, w, i, j, d):
        old = self.get(row, w, i, j)
        row[index(i, j)] += ((old+d) % 8-old) << (12*(w+self.r))

    def advance(self, x, y):
        out = []
        u = self.unit
        low = 15*u
        for a, b, (i, j, k, l) in zip(x, y, NEAR):
            axial = (((b << 12)+(b >> 12)) & low)+3*self.edge
            h = u+axial+y[i]+y[j]+y[k]+y[l]
            q = ((h*43) >> 7) & low
            out.append((q+8*u-a) & (7*u))
        return out

    def run(self, e, lo, hi, initial=None):
        first = initial or (self.blank, self.blank)
        h = {}
        for t in range(lo, hi+1):
            y = first[t-lo].copy() if t < lo+2 else self.advance(h[t-2], h[t-1])
            for args in e.get(t, ()):
                self.add(y, *args)
            assert all((a & (7*self.edge)) == 3*self.edge for a in y)
            h[t] = y
        return h

    def launch(self, word, obs=STORE, end=52, both=False, prev=None, nxt=None):
        e = defaultdict(list)
        s, a, b = ordered(word)
        lo = -6 if prev is None else -54
        install(e, lo, obs, SIDES if both else [s])
        if prev is not None:
            station(e, -48, prev)
        station(e, 0, word)
        if nxt is not None:
            station(e, 48, nxt)
        return self.run(e, lo, end)

    def signed(self, row):
        r = {w: self.get(row, w)-3 for w in range(-self.r, self.r+1)}
        assert min(r.values()) >= -3 and max(r.values()) <= 3
        # Check the sign pattern and every off-stripe digit including
        # both copies of each axial sign.
        for i, j in IJ:
            if (i+j) % 4:
                assert row[index(i, j)] == 3*self.unit
            else:
                assert row[index(i, j)] == (row[0] if j % 2 == 0 else 6*self.unit-row[0])
        return r

    def visits(self, h, word):
        s, a, b = ordered(word)
        return (self.get(h[4], 0) == 4-a and self.get(h[4], 6*s) == 4-b and
                self.get(h[22], 6*s) == 4-a)


def scalar():
    g = Grid(15)
    assert all((n*43) >> 7 == n//3 for n in range(44))
    x, y = g.blank.copy(), g.blank.copy()
    for r, u in enumerate((x, y)):
        for w, (i, j) in product(range(-14, 15), IJ):
            g.add(u, w, i, j, i*(w+r)-j*w+(2*r+1)*w+i*j)
    count = 0
    for _ in range(3):
        z = g.advance(x, y)
        for w, (i, j) in product(range(-15, 16), IJ):
            sites = ((w-1, i, j), (w+1, i, j), (w, i-1, j), (w, i+1, j),
                     (w, i, j-1), (w, i, j+1))
            total = sum(3 if abs(q[0]) > 15 else g.get(y, *q) for q in sites)
            assert g.get(z, w, i, j) == ((1+total)//3-g.get(x, w, i, j)) % 8
            count += 1
        x, y = y, z
    print('scalar checks including exterior', count)


def trial_paths():
    g = Grid(77)
    d = g.get
    for name, obs in [('short', SHORT), ('fast', FAST), ('store', STORE)]:
        good = visits = ordinary = prior = second = 0
        after = Counter()
        for word in WORDS:
            s, a, b = ordered(word)
            k = 2*a+b
            bare = g.launch(word, obs, 99, both=True)
            assert g.visits(bare, word)
            if name == 'short':
                assert d(bare[43], -13*s) == d(bare[43], -15*s) == 3
            elif name == 'fast':
                assert d(bare[46], -8*s) == 3
            else:
                assert d(bare[98], -16*s) == 4
                assert d(bare[98], 16*s) == CODE[k] and d(bare[99], 17*s) == GATE[k]
            for other in WORDS:
                h = g.launch(word, obs, 99, both=True, nxt=other)
                visits += g.visits(h, word)
                ordinary += d(h[52], 0) == 4-ordered(other)[1]
                second += g.visits({t-48: row for t, row in h.items()}, other)
                if name == 'short':
                    result = (d(h[43], 13*s), d(h[43], 15*s), d(h[44], 14*s))
                    good += result == (2+a, 5-b, 3+a*(1-b))
                    assert d(h[42], 14*s) == 3
                    assert all(d(h[43], 14*s, i, j) == 3
                               for i, j in ((1, 0), (3, 0), (0, 1), (0, 3)))
                    for u, v in BITS:
                        y = h[43].copy()
                        g.add(y, 13*s, 0, 0, u-a)
                        g.add(y, 15*s, 0, 0, b-v)
                        assert d(g.advance(h[42], y), 14*s) == 3+u*(1-v)
                if name == 'fast':
                    result = (d(h[46], 8*s), d(h[47], 7*s))
                    good += result == ((3, 1, 4, 2)[k], (3, 2, 3, 3)[k])
                    assert d(h[45], 7*s) == d(h[46], 6*s) == 3
                    assert all(d(h[46], 7*s, i, j) == 3
                               for i, j in ((1, 0), (3, 0), (0, 1), (0, 3)))
                    for j, m in enumerate((3, 1, 4, 2)):
                        y = h[46].copy()
                        g.add(y, 8*s, 0, 0, m-result[0])
                        assert d(g.advance(h[45], y), 7*s) == (3, 2, 3, 3)[j]
                if name == 'store':
                    same = s == ordered(other)[0]
                    good += d(h[98], 16*s) == CODE[k] and d(h[99], 17*s) == GATE[k]
                    m = d(h[98], 16*s)
                    after[(same, 'complement')] += m == CODE[3-k]
                    after[(same, 'invalid')] += m not in CODE
                    tests = []
                    for j, value in enumerate(CODE):
                        y = h[98].copy()
                        g.add(y, 16*s, 0, 0, value-m)
                        tests.append(d(g.advance(h[97], y), 17*s) == GATE[j])
                    after[(same, 'exchange')] += all(tests)
                    after[(same, 'M')] += d(h[98], 16*s) == CODE[k]
                    after[(same, 'L')] += d(h[99], 17*s) == GATE[k]
                    after[(same, 'both')] += d(h[98], 16*s) == CODE[k] and d(h[99], 17*s) == GATE[k]
                old = g.launch(word, obs, 99, both=True, prev=other)
                if name == 'short':
                    prior += (d(old[43], 13*s), d(old[43], 15*s)) == (2+a, 5-b)
                if name == 'fast':
                    prior += d(old[46], 8*s) == (3, 1, 4, 2)[k]
                if name == 'store':
                    prior += d(old[98], 16*s) == CODE[k]
        print(name, 'of 64, visits, record and gate, ordinary 52, second visits, record with prefix',
              visits, good, ordinary, second, prior)
        if after:
            print('store after second launch, same direction and result /32', sorted(after.items()))


def defects():
    g = Grid(77)
    # Screen outcomes at the designated raw digit. This survey selects
    # one severe failure of the actuator despite a high joint score.
    histogram = Counter()
    for z, d in product(range(12, 24), (-1, 1)):
        hits = 0
        for x, y in BITS:
            e = positional((x, y, 0))
            e[-6+(z+1) % 2].append((z, 1, 0, d))
            h = g.run(e, -6, 98)
            hits += g.get(h[98], 16) == CODE[2*x+y]
        histogram[hits] += 1
    print('one defect, right direction. joint hits of 4 and frequencies', sorted(histogram.items()))
    n = l = 0
    for word, fault in product(WORDS, range(2)):
        s, a, b = ordered(word)
        k = 2*a+b
        e = positional(word)
        e[-6].append((s*23, 1, 0, -fault))
        h = g.run(e, -6, 99)
        assert g.visits(h, word)
        m = g.get(h[98], s*16)
        gate = g.get(h[99], s*17)
        assert m == ((5, 3, 4, 4) if fault else CODE)[k]
        assert gate == ((2, 3, 1, 2) if fault else GATE)[k]
        n += m == CODE[k]
        l += gate == GATE[k]
    print('fair inserted fault, joint and exact gate hits /16', n, l)


def pulse_and_clock():
    g = Grid(107)
    offset = Counter()
    for word in WORDS:
        s, a, b = ordered(word)
        k = 2*a+b
        h = g.launch(word, end=239)
        assert g.visits(h, word)
        assert all(g.get(h[t], 16*s) == CODE[k] and g.get(h[t+1], 17*s) == GATE[k]
                   for t in range(98, 239, 20))
        p = g.run(positional(word), -6, 239)
        assert all(h[t] == p[t] for t in range(-1, 240))
        # The sign-inverted prepared stock uses the same labelled drives.
        neg = positional(word, True)
        assert neg[-3] == positional(word)[-3]
        y = g.run(neg, -6, 239)
        c = g.launch((1-word[0], 1-word[1], word[2]), end=239)
        assert all(all(a+b == 6*g.unit for a, b in zip(c[t], y[t])) for t in range(-1, 240))
        assert g.get(y[98], 16*s) == 6-CODE[3-k]
        assert g.get(y[98], 18*s) == 2
        assert g.get(y[99], 17*s) == 6-GATE[k]
        # Two signed auxiliary channels. One marks the first designated
        # recurrence. The second keeps phase. They do not trigger each other.
        e = positional(word)
        for z, val in STORE:
            stripe(e, -6, s*z, val, 2)
        for t in (-6, -5):
            for z in range(-25, 0):
                j = 3*(z+17)-t+1
                v = (1 if t % 2 else -1)*{0: 1, 2: -2, 4: 2, 6: -1}.get(j, 0)
                if v:
                    stripe(e, t, s*z, v, 1)
        clock = g.run(e, -6, 239)
        assert [t for t in clock if g.get(clock[t], 16*s, 1, 0) == 5] == [98]
        mono = defaultdict(list)
        install(mono, -6, STORE, [s])
        alone = g.run(mono, -6, 42)
        assert all(alone[t] == alone[t+20] for t in (-6, -5))
        assert all(g.get(alone[t], w, i, j) == 3 for t in range(-6, 16)
                   for w, (i, j) in product(range(-g.r, g.r+1), IJ) if s*w not in (16, 19, 20, 21))
        for t in range(-6, 240):
            phase = (g.get(clock[t], 16*s, 2, 0), g.get(clock[t], 20*s, 2, 0))
            assert (phase == (4, 2)) == (t % 20 == 18)
            assert all(clock[t][index(i, j)] == p[t][index(i, j)] for i, j in IJ if (i+j) % 4 in (0, 3))
        for dt in range(-3, 4):
            z = g.get(h[98+dt], 16*s)
            offset[(dt, 'hit')] += z == CODE[k]
            offset[(dt, 'invalid')] += z not in CODE
        for j, m in enumerate(CODE):
            yy = h[98].copy()
            g.add(yy, 16*s, 0, 0, m-CODE[k])
            assert g.get(g.advance(h[97], yy), 17*s) == GATE[j]
    print('clock, both loading histories, signed complement, substituted immediate gate 8/8')
    print('timing hits and invalid /8', sorted(offset.items()))


if __name__ == '__main__':
    scalar()
    trial_paths()
    pulse_and_clock()
    defects()
