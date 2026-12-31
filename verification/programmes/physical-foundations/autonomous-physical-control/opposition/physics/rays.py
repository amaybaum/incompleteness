"""Independent B schedule check in characteristic coordinates, with actual readers.
Run with python3 -I -B. All unspecified rays are vacant. Static tile locations
are selected explicitly. A moving object is indexed by its intercept at t=0.
"""
from itertools import product
from collections import Counter

assert __debug__


def cube(n):
    return product((0, 1), repeat=n)


class Rays:
    def __init__(self, sites, table, hidden=()):
        self.ports = sites
        self.table = table
        self.stock = iter(hidden)
        self.work = {}
        self.tape = {}
        self.charges = {}

    def load(self, lane, intercept, q, p=None):
        key = (lane, intercept)
        assert key not in self.work
        self.work[key] = (key, q, next(self.stock) if p is None else p)

    def supply(self, x, t, p=None):
        assert (x, t) not in self.charges
        self.charges[x, t] = next(self.stock) if p is None else p

    def install(self, t, seq):
        # Tape intercept at x=0. Ordered arrival at all programmable tiles.
        for j, letter in enumerate(seq):
            if letter:
                assert -t-j not in self.tape
                self.tape[-t-j] = letter

    def run(self, start, end):
        for t in range(start, end):
            for x, fixed in self.ports.items():
                letter = fixed or self.tape.get(x-t)
                if not letter:
                    continue
                keys = {lane: (lane, x - t*vel)
                        for lane, vel in zip('TMAUBW', (0, 0, 0, 1, 1, -1))}
                if letter[0] == 'S':
                    _, sense, op, b, c = letter
                    meter = self.work.get(keys[sense])
                    if (x, t) not in self.charges or meter is None:
                        continue
                    tag, q, p = meter
                    row = self.table[q, c]
                    z = row[2*p+self.charges[x, t]]
                    self.work[keys[sense]] = tag, q, z//2
                    self.charges[x, t] = z % 2  # departs in transverse column
                    self.tape[x-t] = 'S', sense, op, b, c^q
                    if c^q != b:
                        continue
                    letter = op
                i = keys[letter[1]]
                if letter[0] == 'H':
                    if i in self.work:
                        tag, q, p = self.work[i]
                        self.work[i] = tag, p, q
                else:
                    j = keys[letter[2]]
                    if letter[0] == 'X':
                        u = self.work.pop(i, None)
                        v = self.work.pop(j, None)
                        if u is not None:
                            self.work[j] = u
                        if v is not None:
                            self.work[i] = v
                    elif i in self.work and j in self.work:
                        assert letter[0] == 'C'
                        s, a, u = self.work[i]
                        r, b, v = self.work[j]
                        self.work[i], self.work[j] = (s, a, u^v), (r, b^a, v)
        assert len({a[0] for a in self.work.values()}) == len(self.work)


# Index 2*p+r. One balanced alternative writes incoming p into the charge.
BAL = (0, 2, 1, 3)
RIG = [(1, 0, 2, 3), (3, 2, 0, 1)]


def mixed(c, d, k):
    return {key: RIG[k] if key == (d, c) else BAL for key in cube(2)}


def install_sample(r, j, c, d, k, candidate=None):
    r.install(j, ['XMW', 'HM', ('S', 'M', 'XAW', c^d, c),
                  ('S', 'A', 'XMT', 1, 0), '', 'XMW', 'XAW', '',
                  ('S', 'W', 'XTM', 1, 0)])
    r.load('W', j, k, candidate)
    for dt in [2, 3]:
        r.load('W', j+dt, 1)
        r.supply(0, j+dt)
    r.supply(-1, j+7)


def install_final(r, j, d, a, u=None, fallback=None):
    r.install(j, ['XMW', 'HM', 'CMT', 'HM', 'XMW', 'CTW', '', '', 'XTW'])
    r.load('W', j, a, u)
    for dt, q in [(3, 0), (5, d), (6, 0)]:
        r.load('W', j+dt, q)
    r.load('W', j+8, d, fallback)
    for dt in [5, 7]:
        r.load('B', -2-j-dt, 0)


def result(r, j):
    w = r.work
    f, t, y = [w['W', j+dt] for dt in (3, 4, 5)]
    assert [f[0], t[0], y[0]] == [('W', j+dt) for dt in (3, 0, 5)]
    for dt, q in [(5, f[1]), (7, y[1])]:
        assert w['B', -2-j-dt][:2] == (('B', -2-j-dt), q)
    return f[1], t[1:], y[1]


def ready(r, j, d):
    assert r.work['T', 0][:2] == (('W', j+8), d)
    assert r.work['T', -1][:2] == (('W', j+6), 0)
    assert all((lane, x) not in r.work for lane in 'MA' for x in (-1, 0))


def one_sample():
    counts = Counter()
    for a, *stock in cube(16):  # each p, r including two extra downstream blanks
        r = Rays({-2:'CWB', -1:None, 0:None}, mixed(1, 1, 1), stock)
        r.load('T', 0, 1)
        r.load('T', -1, 0)
        install_sample(r, 0, 1, 1, 1)
        install_final(r, 9, 1, a)
        assert next(r.stock, None) is None
        u = r.work['W', 9][2]
        flag = r.work['W', 0][2]
        fallback = r.work['T', 0][2]
        r.run(0, 18)
        out = result(r, 9)
        assert out == (flag, (a^(fallback & (1^flag)), u), u)
        ready(r, 9, 1)
        counts[flag, int(out[1] == (a,u))] += 1
    print('N=1, 65536 starts incl. downstream readers, (flag,exact)', sorted(counts.items()))


def repeated():
    n = 0
    for c, d, k, p, a, u, v, w, p2, b, t, g, h in cube(13):
        # Actual installation by an earlier X at the two tiles.
        r = Rays({-2:'CWB', -1:None, 0:None}, mixed(c, d, k), (0, 1, 1, 0)*20)
        r.install(-1, ['XTW'])
        r.load('W', -3, 0)
        r.load('W', -1, d, p)
        for j, first, second, x, y, fresh in [(0, v, w, a, u, p2), (27, g, h, b, t, 1)]:
            install_sample(r, j, c, d, k, first)
            install_sample(r, j+9, c, d, k, second)
            install_final(r, j+18, d, x, y, fresh)
        r.run(-3, 27)
        ready(r, 18, d)
        r.run(27, 54)
        ready(r, 45, d)
        for j, first, second, x, y, old in [(18, v, w, a, u, p), (45, g, h, b, t, p2)]:
            good = int(d in (first, second))
            assert result(r, j) == (good, (x^(old & (1^good)), y), y)
        n += 1
    print('loaded then back-to-back N=2 pairs, selected starts', n)


def adverse():
    for missing in ((0, 2), (0, 3), (-1, 7)):
        stats = Counter()
        for p, a, u, v in cube(4):
            r = Rays({-2:'CWB', -1:None, 0:None}, mixed(1, 1, 1), (1, 0)*20)
            r.load('T', 0, 1, p)
            r.load('T', -1, 0)
            install_sample(r, 0, 1, 1, 1, v)
            install_final(r, 9, 1, a, u)
            del r.charges[missing]
            r.run(0, 18)
            f, body, q = result(r, 9)
            stats[f, int(body == (a,u) and q == u)] += 1
        print('missing charge', missing, '(flag,exact and correct)', sorted(stats.items()))


def deterministic():
    stats = Counter()
    for a, *stock in cube(15):
        c, k, l = 1, 1, 0
        table = {(q,b): RIG[(k,l)[q]] if b == c else BAL for q,b in cube(2)}
        r = Rays({-2:'CWB', 0:None, 1:None}, table, stock)
        r.load('M', 0, 0)
        r.load('A', 0, k^l)
        r.load('A', 1, 1)
        r.load('U', 0, a)
        u = r.work['U', 0][2]
        r.load('B', -8, k)
        r.load('B', -13, 0)
        for pos in [3, 7, 9]:
            r.load('W', pos, 0)
        for x,t in [(0,6), (1,2), (1,6), (1,7), (1,14)]:
            r.supply(x, t)
        assert next(r.stock, None) is None
        load_m = ('S','A','XMW',1,0)
        r.install(0, ['XTU', ('S','A','XTW',1,0), 'HT', 'CTM', 'HT', load_m,
                      ('S','M','CAT',1^c,c), 'CTW', 'CBT', 'HT', 'CTM', 'HT',
                      'XTW', load_m])
        r.run(0, 18)
        assert r.work['W', 12] == (('U', 0), a, u)
        assert r.work['W', 9][:2] == (('W', 9), u)
        assert r.work['B', -13][:2] == (('B', -13), u)
        assert ('T', 0) not in r.work and ('T', 1) not in r.work and ('M', 1) not in r.work
        # Look up the current W intercepts by tag. Their difference is displacement.
        flight = {body[0]: s for (lane,s),body in r.work.items() if lane == 'W'}
        stats[flight['U',0] - flight['W',9]] += 1
    print('deterministic, observed target minus answer W separation', sorted(stats.items()))


if __name__ == '__main__':
    one_sample()
    repeated()
    adverse()
    deterministic()


def capture():
    # Check a longer finite prefix including returned reports from all sites.
    hist = Counter()
    for c,d,k,a,u,*vv in cube(10):
        locs = [4+24*i for i in range(len(vv))]
        sites = {-1:'CWB'}
        for x in locs:
            sites[x] = sites[x+12] = None
        r = Rays(sites,mixed(c,d,k),(1,0,1,1,0,0,1)*20)
        r.load('U',0,a,u)
        r.install(-3,['HM', ('S','A','XMW',0,0), ('S','M','XAW',c^d,c),
                      ('S','A','XTU',1,0),'HT','CTM','HT','CMW','XMW','CMA',
                      'CTA','CMT','CTA','CMT','CAW','XTW'])
        for x,v in zip(locs,vv):
            y = x+12
            r.load('M',x,k,v)
            r.load('A',y,0)
            for site,offset in [(x,-1),(x,0),(y,-2),(y,-1)]:
                r.supply(site,site+offset)
            for j,q in [(-1,1),(4,d),(5,1),(11,0)]:
                r.load('W',2*x+j,q)
            r.load('W',2*y-2,1^d)
            for j in [4,11]:
                r.load('B',-2*x-j-2,0)
        r.run(0,2*locs[-1]+15)
        first = vv.index(d) if d in vv else len(vv)
        hist[first] += 1
        for i,x in enumerate(locs):
            assert r.work['B',-2*x-13][1]==(i==first)
            if i == first:
                assert r.work['B',-2*x-6][1]==u
                assert r.work['W',2*x+12]==(('U',0),a,u)
            else:
                assert ('W',2*x+12) not in r.work
        if first == len(vv):
            assert r.work['U',0]==(('U',0),a,u)
        else:
            assert ('U',0) not in r.work
    print('first capture, indices 0..4 or 5 (no capture)',sorted(hist.items()))


if __name__=='__main__':
    capture()
