"""Independent raw field calculation. Use python3 -IB recovery.py."""
from itertools import product
from collections import defaultdict

assert __debug__
PAIRS = tuple(product((0, 1), repeat=2))
WORDS = tuple(product((0, 1), repeat=3))
SIDES = (1, -1)
IJ = tuple(product(range(4), repeat=2))


# This program packs axial rows only. The Lean module packs the complete
# cylinder in another order. Each 16-bit lane has three stored bits.
class Grid:
    def __init__(self, radius):
        self.radius = radius
        self.ws = range(-radius, radius+1)
        self.bits = 16*len(self.ws)
        self.mask = (1 << self.bits)-1
        self.u = self.mask//65535
        self.bg = [3*self.u]*16
        self.nb = [(self.idx(i+1, j), self.idx(i-1, j),
                    self.idx(i, j+1), self.idx(i, j-1)) for i, j in IJ]
        self.edge = (7 << (self.bits-16)) | 7

    def idx(self, i, j):
        return 4*(i % 4)+j % 4

    def digit(self, c, w, i=0, j=0):
        assert abs(w) <= self.radius
        return (c[self.idx(i, j)] >> (16*(w+self.radius))) & 7

    def put(self, c, w, i, j, delta):
        old = self.digit(c, w, i, j)
        c[self.idx(i, j)] += ((old+delta) % 8-old) << (16*(w+self.radius))

    def step(self, a, b):
        u = self.u
        m = self.bits-16
        out = []
        for old, z, (p, q, r, s) in zip(a, b, self.nb):
            l = ((z << 16) & self.mask) + (z >> m)
            h = (z >> 16) + ((z & 65535) << m)
            n = l+h+b[p]+b[q]+b[r]+b[s]+u
            val = ((171*n >> 9) & (127*u))
            out.append((val+8*u-old) & (7*u))
        return out

    def run(self, events, start, end, fixed_slices=False):
        a = b = self.bg
        h = {}
        for t in range(start, end+1):
            # A large change on the initial older slice is not a drive
            # that can modify the newer initial slice.
            c = self.bg.copy() if fixed_slices and t < start+2 else self.step(a, b)
            for pos in events.get(t, ()):
                self.put(c, *pos)
            assert all((z & self.edge) == (3*self.u & self.edge) for z in c)
            h[t] = c
            a, b = b, c
        return h

    def support(self, row):
        return [w for w in self.ws if any(self.digit(row, w, i, j) != 3 for i, j in IJ)]

    def local(self, h, t, w, i=0, j=0):
        # Replace only the central digit by 3 for one step.
        z = h[t].copy()
        self.put(z, w, i, j, 3-self.digit(z, w, i, j))
        return self.step(h[t-1], z)


def station(e, t, w, plane, word):
    a, b, q = word
    s = 1-2*q

    def stripe(k, z, v):
        for j in range(4):
            e[t+k].append((w+z, plane-j, j, v*(-1)**j))

    for c, d in ((-3, a), (3, b)):
        for side in SIDES:
            stripe(-4, c+side, 1)
            stripe(0, c+side, -s*side)
        stripe(-3, c, 1-d)


def source(e, t, r, side, spare, leading=0, epoch=0):
    # r is the detector centre radius. The station has a fixed inward request.
    assert (t-epoch) % 3 == 0
    code = (leading, spare, 1) if side == 1 else (spare, leading, 0)
    station(e, t, side*(r+14+(epoch-t)//3), 2, code)


def install(e, t, r, side, v=1):
    e[t].append((side*(r+6), 2, 0, v))


def ordered(word):
    s = 1-2*word[2]
    a = word[word[2]]
    b = word[1-word[2]]
    return s, a, b


def check_grid():
    assert all(171*n >> 9 == n//3 for n in range(44))
    g = Grid(5)
    h = [g.bg.copy(), g.bg.copy()]
    for t in range(2):
        for w, i, j in product(g.ws, range(4), range(4)):
            g.put(h[t], w, i, j, i*j+(2*t+1)*w+i+2*j)
    for t in range(2, 6):
        a, b = h[t-2:t]
        c = g.step(a, b)
        for w, i, j in product(g.ws, range(4), range(4)):
            cells = ((w, i-1, j), (w, i+1, j), (w, i, j-1), (w, i, j+1),
                     ((w+4) % 11-5, i, j), ((w+6) % 11-5, i, j))
            total = sum(g.digit(b, *site) for site in cells)
            assert g.digit(c, w, i, j) == ((1+total)//3-g.digit(a, w, i, j)) % 8
        h.append(c)
    print('scalar cross-checks', 4*11*16)


def ordinary(g, h, t, word):
    s, a, b = ordered(word)
    return g.digit(h[t+4], 0) == 4-a and g.digit(h[t+4], 6*s) == 4-b


def activation(g, h, word, spares):
    _, a, b = ordered(word)
    assert ordinary(g, h, 0, word)
    assert g.digit(h[32], 0) == 1+2*a+b
    req = word[2]
    p, q = spares[req], spares[1-req]
    cut = g.local(h, 32, 0)
    for i in (1, 3):
        assert g.digit(h[33], 0, i, 0) == (2, 3, 3, 5+p)[2*a+b]
        assert g.digit(cut, 0, i, 0) == (3, 3+q, 3, 5)[2*a+b]


def fixed(prev, word, spares, mode='nominal', next_shot=None):
    e = defaultdict(list)
    if prev is not None:
        station(e, -48, 0, 0, prev)
    station(e, 0, 0, 0, word)
    for s, spare in zip(SIDES, spares):
        if mode != 'no units':
            install(e, -54, 0, s, -1 if mode == 'reverse' else 1)
        if mode != 'no sources' and not (mode == 'positive only' and s == -1):
            z = -48
            code = (0, spare, 1) if s == 1 else (spare, 0, 0)
            if mode == 'ones':
                code = (1, spare, 1) if s == 1 else (spare, 1, 0)
            if mode == 'late':
                z += 2
            station(e, z, 30*s, 2, code)
    if mode == 'marker':
        e[-4].append((-4, 0, 0, -1))
    if next_shot is not None:
        station(e, 48, 0, 0, next_shot)
    return e


def packet(d, z, t):
    f = {0: 1, 2: -2, 4: 2, 6: -1}
    return (1 if (t+d) % 2 else -1)*f.get(3*z-t+1+2*d, 0)


def cut_expected(g, t, spares):
    c = g.bg.copy()
    for s, spare in zip(SIDES, spares):
        if t == -6:
            g.put(c, 6*s, 2, 0, 1)
        for w in g.ws:
            v = packet(0, 11-s*w, t)+packet(spare, 17-s*w, t)
            if v:
                for j in range(4):
                    g.put(c, w, 2-j, j, v*(-1)**j)
    return c


def fixed_tests():
    g = Grid(48)
    for prev, word, spares in product(WORDS, WORDS, PAIRS):
        h = g.run(fixed(prev, word, spares), -54, 33)
        assert ordinary(g, h, -48, prev)
        activation(g, h, word, spares)
    print('fixed site 256/256 prior, ordinary, joint, all spares')
    cap = -100
    for word, spares in product(WORDS, PAIRS):
        ref = defaultdict(list)
        station(ref, 0, 0, 0, word)
        unmodified = g.run(ref, -6, 10)
        h = g.run(fixed(None, word, spares), -54, 33)
        activation(g, h, word, spares)
        leaked = [t for t in range(-6, 11)
                  if any(h[t][g.idx(i,j)] != unmodified[t][g.idx(i,j)]
                         for i, j in IJ if (i+j)%4 != 2)]
        assert leaked == [10]
        for t in (-6, -5):
            assert h[t] == cut_expected(g, t, spares)
        for t in range(-6, 34):
            for w in g.ws:
                if 3*abs(w)-t <= cap:
                    continue
                if any((i+j) % 4 != 2 and g.digit(h[t], w, i, j) != 3 for i, j in IJ):
                    cap = max(cap, 3*abs(w)-t)
    assert cap <= 25
    print('fixed cuts and isolated successes 32/32, leakage begins 10, peak outside auxiliary stripe', cap)
    for mode in ('no units', 'no sources', 'positive only', 'reverse', 'ones', 'late', 'marker'):
        hit4 = hit32 = 0
        for word in WORDS:
            _, a, b = ordered(word)
            h = g.run(fixed((0, 0, 0), word, (0, 0), mode), -54, 32)
            hit4 += g.digit(h[4], 0) == 4-a
            hit32 += g.digit(h[32], 0) == 1+2*a+b
        print(mode, 'ordinary joint /8', hit4, hit32)
    clear = ordinary2 = joint2 = 0
    for word, nxt in product(WORDS, repeat=2):
        e = fixed((0, 0, 0), word, (0, 0), next_shot=nxt)
        h = g.run(e, -54, 80)
        clear += all(g.digit(h[t], w, i, j) == 3 for t in (42, 43)
                     for w in range(-7, 8) for i, j in IJ)
        _, a, b = ordered(nxt)
        ordinary2 += g.digit(h[52], 0) == 4-a
        joint2 += g.digit(h[80], 0) == 1+2*a+b
    print('fixed subsequent ordinary use /64 quiet, ordinary, same joint code',
          clear, ordinary2, joint2)


def remote_digits(g, h, t, base, live):
    # base is signed, in the positive orientation here if zero.
    s = 1 if base >= 0 else -1
    w = base+5*s
    close = base+4*s
    if live is None:
        return g.digit(h[t+21], w, 1, 3) == 3 and g.digit(h[t+22], close, 1, 3) == 3
    a, b = live
    n = 2*a+b
    cut = g.local(h, t+21, w, 1, 3)
    return (g.digit(h[t+21], w, 1, 3) == (2, 7, 1, 0)[n] and
            g.digit(h[t+22], close, 1, 3) == (4, 5, 3, 2)[n] and
            g.digit(cut, close, 1, 3) == 4-a and
            g.digit(h[t+22], w, 0, 3) == 4-2*a and
            g.digit(cut, w, 0, 3) == (4, 2, 3, 3)[n])


def remote(g, h, t, r, word):
    s, a, b = ordered(word)
    return (remote_digits(g, h, t, s*r, (a, b)) and
            remote_digits(g, h, t, -s*r, None))


def template(g, r, code):
    e = defaultdict(list)
    live, p = code
    if live is not None:
        station(e, 0, r, 0, (*live, 0))
    if p is not None:
        install(e, -6, r, 1)
        source(e, 0, r, 1, p)
    h = g.run(e, -6, 22)
    for t in range(-1, 23):
        assert all(-4 <= w-r <= 18 for w in g.support(h[t]))
    if p is not None:
        assert remote_digits(g, h, 0, r, live)
    return h


def merge(g, a, b):
    # Verify literal disjointness of the deviations before combining.
    out = []
    for x, y in zip(a, b):
        da = x ^ (3*g.u)
        db = y ^ (3*g.u)
        assert not ((da | (da >> 1) | (da >> 2)) & (db | (db >> 1) | (db >> 2)) & g.u)
        out.append(x ^ db)
    return out


def transfer():
    g = Grid(38)
    alphabet = tuple(product((None, *PAIRS), (None, 0, 1)))
    first, second = [[template(g, r, v) for v in alphabet] for r in (0, 16)]
    for a, b in product(first, second):
        old = merge(g, a[-1], b[-1])
        now = merge(g, a[0], b[0])
        for t in range(1, 23):
            new = merge(g, a[t], b[t])
            assert g.step(old, now) == new
            old, now = now, new
    # Transfer one template to a source and a target launched a period earlier.
    g1 = Grid(56)
    for code in alphabet:
        live, p = code
        e = defaultdict(list)
        if live is not None:
            station(e, -48, -16, 0, (*live, 0))
        if p is not None:
            install(e, -54, 0, 1)
            source(e, -48, 0, 1, p)
        h = g1.run(e, -54, 22)
        twin = template(g1, 0, code)
        assert all(h[t] == twin[t] for t in range(-1, 23))
    print('remote slots 15 local templates, 225 neighbour pairs x 22 transitions')
    print('remote occupied 2710, next 4532 and 4422, absent at both indexed sites 3')


def bank_tests():
    g = Grid(58)
    for lead in (0, -6):
        hits = [0, 0]
        for older, younger in product(WORDS, repeat=2):
            e = defaultdict(list)
            for k, word in enumerate((older, younger, older)):
                station(e, -48*k, 0, 0, word)
            for k, pair in enumerate((older[:2], younger[:2]), start=1):
                for s, p in zip(SIDES, pair):
                    install(e, -102, 16*k, s)
                    source(e, lead, 16*k, s, p)
            h = g.run(e, -102, 22)
            assert ordinary(g, h, -96, older)
            assert ordinary(g, h, -48, younger)
            if lead == 0:
                assert ordinary(g, h, 0, older)
            hits[0] += remote(g, h, 0, 16, younger)
            hits[1] += remote(g, h, 0, 32, older)
        print('bank launch', lead, 'age 1 and 2 complete effects /64', *hits)
        if lead == 0:
            assert hits == [64, 64]


def continuation():
    # The sensor and the clock sources are present from the first launch.
    g = Grid(164)
    for word in WORDS:
        e = defaultdict(list)
        for s in SIDES:
            install(e, -198, 64, s)
            source(e, -192, 64, s, word[0])
        schedule = [word, WORDS[3], WORDS[5], WORDS[1], WORDS[4], word]
        for j, later in enumerate(schedule):
            station(e, -192+48*j, 0, 0, later)
        h = g.run(e, -198, 52)
        assert remote(g, h, 0, 64, word)
        for j, later in enumerate(schedule):
            assert ordinary(g, h, -192+48*j, later)
    print('one distant earlier firing, 8 target words, all six ordinary stages intact')
    # Same central station, successive use of fresh side apparatus.
    g = Grid(208)
    for i, word in enumerate(WORDS):
        e = defaultdict(list)
        for j in (0, 1):
            r = 16*(1+8*(1-j))
            for s in SIDES:
                install(e, -438, r, s)
                source(e, 48*j-48, r, s, (i+j)%2, epoch=48*j)
        schedule = [word]+list(WORDS)+[WORDS[7-i], WORDS[i]]
        for j, prior in enumerate(schedule):
            station(e, -432+48*j, 0, 0, prior)
        h = g.run(e, -438, 70)
        assert remote(g, h, 0, 144, word) and remote(g, h, 48, 16, schedule[9])
        assert all(ordinary(g, h, -432+48*j, word0) for j, word0 in enumerate(schedule))
    print('two spaced activations, 8 scripts, eleven ordinary stages and both effects')
    # Try reusing the very same remote site, with another scheduled source.
    g = Grid(80)
    first = second = 0
    for x, y in product(WORDS, repeat=2):
        e = defaultdict(list)
        for s in SIDES:
            install(e, -102, 32, s)
            source(e, -48, 32, s, 0)
            source(e, 0, 32, s, 0, epoch=48)
        for j, word in enumerate((x, y, WORDS[3], WORDS[5])):
            station(e, -96+48*j, 0, 0, word)
        h = g.run(e, -102, 70)
        first += remote(g, h, 0, 32, x)
        second += remote(g, h, 48, 32, y)
    print('same remote site reused, first and second full effects /64', first, second)


def one_site():
    # A single physical site has two initial digits. Exactly one is in
    # the active spacetime sector. Enumerate every nonzero residue there.
    # At larger distance the opposite-request support argument applies.
    for t in range(-4, 43):
        front = 17-(t+7)//2
        active = 4 if t < 0 else (12-t)//3
        assert front-active >= 3
    g = Grid(47)
    representatives = {}
    for w, i, j in product(range(-16, 17), range(4), range(4)):
        # Global w reflection swaps the requested labels and q.
        # Exchange i,j or negate them simultaneously without changing
        # any stripe signs, the rule, or the origin.
        a, b = min((si*x % 4, si*y % 4) for si in SIDES for x, y in ((i, j), (j, i)))
        loc = (abs(w), a, b)
        representatives[loc] = representatives.get(loc, 0)+1
    counts = [[0]*3 for _ in range(5)]
    survivors = []
    cases = defaultdict(int)
    for ((w, i, j), weight), sign in product(representatives.items(), (-3,-2,-1,1,2,3,4)):
        start = -6+(w+i+j) % 2
        c = counts[abs(sign)]
        c[0] += weight
        shots = []
        hits = []
        for q in (1, 0):
            for x, y in PAIRS:
                e = defaultdict(list)
                e[start].append((w, i, j, sign))
                word = (x, y, q)
                station(e, 0, 0, 0, word)
                h = g.run(e, -6, 43, fixed_slices=True)
                if g.digit(h[4], 0) != 4-word[q]:
                    break
                shots.append(h)
            else:
                allowed = [t for t in range(0, 44, 2)
                           if len({g.digit(h[t], 0) for h in shots[-4:]}) == 4]
                if allowed:
                    hits.append(allowed)
                    continue
            break
        if len(hits) < 2:
            continue
        c[1] += weight
        # For every surviving first script print the two menus of
        # even ticks. One next failure is enough to reject a guarantee.
        print("single-site success", start, w, i, j, sign, "multiplicity", weight,
              "ticks q=1,0", hits)
        for u, word in product(range(8), WORDS):
            h = shots[u]
            e = defaultdict(list)
            station(e, 48, 0, 0, word)
            a, b = h[42], h[43]
            for t in range(44, 53):
                row = g.step(a, b)
                for event in e[t]:
                    g.put(row, *event)
                assert all((z & g.edge) == (3*g.u & g.edge) for z in row)
                a, b = b, row
            if g.digit(b, 0) != 4-word[word[2]]:
                first_word = (*PAIRS[u % 4], int(u < 4))
                cases[(first_word,word,g.digit(b,0))] += weight
                break
        else:
            survivors.append((w,i,j,sign,hits))
            c[2] += weight
    assert not survivors
    assert sum(c[0] for c in counts) == 33*16*7
    print('single-site totals, first successes, also next ordinary by magnitude', counts[1:])
    print('failure witnesses, first word then second then digit', sorted(cases.items()))


def echo_template(g, r, live):
    e = defaultdict(list)
    if live is not None:
        station(e, 0, r, 0, (*live, 0))
    e[9].append((r+9, 0, 0, -1))
    h = g.run(e, -6, 30)
    if live is not None:
        a, b = live
        assert g.digit(h[29], r+5, 2, 2) == (5, 6, 2, 4)[2*a+b]
        assert g.digit(h[30], r+6, 2, 2) == (1, 5, 6, 7)[2*a+b]
    else:
        assert g.digit(h[29], r+5, 2, 2) == g.digit(h[30], r+6, 2, 2) == 3
    for t in range(8, 31):
        assert all(-1 <= w-r <= 14 for w in g.support(h[t]))
    return h


def first_account_checks():
    g = Grid(37)
    for left, right in product((None, *PAIRS), repeat=2):
        a = echo_template(g, 0, left)
        b = echo_template(g, 16, right)
        for t in range(10, 31):
            assert (g.step(merge(g, a[t-2], b[t-2]), merge(g, a[t-1], b[t-1])) ==
                    merge(g, a[t], b[t]))
    print('earlier echo, exact simultaneous neighbours', 25*21)
    for a, b, q in WORDS:
        s = 1-2*q
        e = defaultdict(list)
        station(e, 0, 0, 0, (a, b, q))
        for w, v in ((7*s, 2), (9*s, -2)):
            for j in range(4):
                e[15].append((w, -j, j, (-1)**j*v))
        h = g.run(e, -6, 91)
        rows = {}
        for t in range(84, 92):
            rows[t] = {s*w-5: g.digit(h[t], w)-3 for w in g.ws}
            for w in g.ws:
                d = rows[t][s*w-5]
                assert abs(d) <= 3
                for i, j in IJ:
                    assert g.digit(h[t], w, i, j) == 3+(d*(-1)**j if (i+j)%4 == 0 else 0)
        for t in range(84, 90):
            for z in (-8, -7, 7, 8):
                assert rows[t][z] == -rows[t][z+(2 if z < 0 else -2)]
            assert rows[t][0] == (a^b)*(0, -1, 0, 1, 0, -1)[t-84]
            for z in range(-46, 47):
                n = 1+rows[t+1].get(z-1, 0)+rows[t+1].get(z+1, 0)
                assert rows[t+2].get(z, 0) == n//3-rows[t].get(z, 0)
        for t in (84, 85):
            for z in range(-46, 47):
                d = rows[t].get(z+(2 if z < 0 else -2), 0)
                assert rows[t+6].get(z, 0) == (d if abs(z) >= 8 else -rows[t].get(z, 0))
        x, y = ((a, b), (b, a))[q]
        assert rows[84][-13]+3 == 4-x
        assert rows[86][-13]+3 == (1, 2, 3, 2)[2*x+y]
    print('turn, initial conditions for expansion and both moving samples, 8/8')


def split_setup(prev, word, spares=(0, 0), unit=-1, nxt=None):
    e = defaultdict(list)
    if prev is not None:
        station(e, -48, 0, 0, prev)
    station(e, 0, 0, 0, word)
    e[-54].append((0, 2, 0, unit))
    for s, p in zip(SIDES, spares):
        station(e, -48, 24*s, 2, (0, p, 1) if s == 1 else (p, 0, 0))
    if nxt is not None:
        station(e, 48, 0, 0, nxt)
    return e


def split_count():
    g = Grid(40)
    cap = 0
    for prev, word in product((None, *WORDS), WORDS):
        h = g.run(split_setup(prev, word), -54, 43)
        s, a, b = ordered(word)
        if prev is not None:
            assert ordinary(g, h, -48, prev)
        else:
            for t in range(-6, 44):
                for w in g.ws:
                    if 3*abs(w)-t <= cap:
                        continue
                    if any((i+j)%4 != 2 and g.digit(h[t],w,i,j) != 3 for i,j in IJ):
                        cap = max(cap, 3*abs(w)-t)
            plain = defaultdict(list)
            station(plain, 0, 0, 0, word)
            g0 = g.run(plain, -6, 16)
            leaks = [t for t in range(-6, 17)
                     if any(h[t][g.idx(i,j)] != g0[t][g.idx(i,j)]
                            for i,j in IJ if (i+j)%4 != 2)]
            assert leaks == [16]
        assert ordinary(g, h, 0, word)
        assert g.digit(h[22], 6*s) == 4-a
        assert g.digit(h[38], 0) == 1+int(a+b != 0)
        assert g.digit(h[38], 6*s) == (2, 4, 7, 3)[2*a+b]
        assert g.digit(h[42], 0) == 4-2*a-b
        assert g.digit(h[43], -s) == 4-2*a
        assert g.digit(h[43], s) == 1+b
        cut = g.local(h, 42, 0)
        assert g.digit(cut, -s) == 4-2*a+a*b
        assert g.digit(cut, s) == 1+b+a*b
    assert cap <= 25
    print('central unit 72/72 joint and split, leakage starts 16, outer peak', cap)
    for spares, v in [((0, 0), 0), ((0, 0), 1), ((1, 1), -1), ((0, 1), -1), ((1, 0), -1)]:
        joint = 0
        for word in WORDS:
            h = g.run(split_setup((0, 0, 0), word, spares, v), -54, 43)
            _, a, b = ordered(word)
            joint += g.digit(h[42], 0) == 4-2*a-b
        print('central unit', v, 'spares', spares, 'joint /8', joint)
    onext = clear = 0
    for word, nxt in product(WORDS, repeat=2):
        h = g.run(split_setup((0, 0, 0), word, nxt=nxt), -54, 52)
        _, a, b = ordered(nxt)
        onext += g.digit(h[52], 0) == 4-a
        clear += all(g.digit(h[t], w, i, j) == 3 for t in (42, 43)
                     for w in range(-7, 8) for i, j in IJ)
    print('central unit, quiet and next ordinary /64', clear, onext)


def longer():
    # First epoch five periods earlier. Keep the entire intervening traffic.
    g = Grid(112)
    for j, word in enumerate(WORDS):
        for central in (False, True):
            e = defaultdict(list)
            for k in range(1, 6):
                station(e, -48*k, 0, 0, WORDS[(j+3*k) % 8])
            station(e, 0, 0, 0, word)
            if central:
                e[-246].append((0, 2, 0, -1))
            spares = word[:2]
            for side, spare in zip(SIDES, spares):
                if central:
                    station(e, -240, side*88, 2, (0, 0, int(side == 1)))
                else:
                    install(e, -246, 0, side)
                    source(e, -240, 0, side, spare)
            h = g.run(e, -246, 43, fixed_slices=True)
            assert all(ordinary(g, h, -48*k, WORDS[(j+3*k) % 8]) for k in range(1, 6))
            if central:
                s, a, b = ordered(word)
                readings = ((4, 0), (4, 6*s), (22, 6*s), (42, 0), (43, -s), (43, s))
                assert [g.digit(h[t], w) for t, w in readings] == [
                    4-a, 4-b, 4-a, 4-2*a-b, 4-2*a, 1+b]
            else:
                activation(g, h, word, spares)
    print('six-frame scripts with five earlier words, both installations 16/16')


if __name__ == '__main__':
    check_grid()
    fixed_tests()
    split_count()
    longer()
    transfer()
    bank_tests()
    continuation()
    one_site()
    first_account_checks()
