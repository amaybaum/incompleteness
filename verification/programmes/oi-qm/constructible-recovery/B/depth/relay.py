"""Raw period-four experiment. Standard Python 3 with assertions."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product

assert __debug__
D = tuple(product((0, 1), repeat=2))
ALL = tuple(product((0, 1), repeat=3))
O = (0, 0, 0)
S = ((-8, 1, 3, 0, 1), (-7, 1, 2, 0, -1))
U, V, OR, FIX = "4433", "4343", "4333", "4444"
ROWS = (OR, U, V, FIX)
BLANK = (0, 1, -1)
CENTRE = (1, 1, 0)
ARMS = ((1, 1, -2), (1, 1, 2))


def ix(i, j):
    return (i % 4)*4 + (j % 4)


def neighbours(i, j, w):
    return ((i+1) % 4, j, w), ((i-1) % 4, j, w), (i, (j+1) % 4, w), (i, (j-1) % 4, w), (i, j, w+1), (i, j, w-1)


trans = tuple(tuple(ix(i, j) for i, j, _ in neighbours(a, b, 0)[:4]) for a, b in product(range(4), repeat=2))
channel = tuple(ix(-j, j) for j in range(4))
outside = tuple(k for k in range(16) if k not in channel)


def lanes(n):
    return ((1 << (16*n))-1)//65535


def get(a, i, j, w):
    return (a[ix(i, j)] >> (16*(w % WIDTH))) & 7


def bump(a, i, j, w, h):
    before = get(a, i, j, w)
    a[ix(i, j)] += ((before+h) % 8 - before) << (16*(w % WIDTH))


def set_width(n):
    global WIDTH, MASK, UNIT, FLAT
    WIDTH, MASK, UNIT = n, (1 << (16*n))-1, lanes(n)
    FLAT = [3*UNIT]*16


set_width(256)


def next_field(a, b):
    result = []
    for old, now, (i, j, k, l) in zip(a, b, trans):
        r = (now >> 16) | ((now & 65535) << (16*(WIDTH-1)))
        s = ((now << 16) & MASK) | (now >> (16*(WIDTH-1)))
        z = UNIT + b[i]+b[j]+b[k]+b[l]+r+s
        result.append(((((171*z) >> 9) & (127*UNIT)) + 8*UNIT - old) & (7*UNIT))
    return result


def schedule(events):
    at = defaultdict(list)
    for t, i, j, w, h in events:
        if h:
            at[t].append((i, j, w, h))
    return at


def walk(events, start, stop, initial=None, keep=()):
    a, b = initial or (FLAT, FLAT)
    at = schedule(events)
    out = {}
    for t in range(start, stop+1):
        a, b = b, next_field(a, b)
        for op in at.get(t, ()):
            bump(b, *op)
        if t in keep:
            out[t] = b
    out[stop-1], out[stop] = a, b
    return out


def end(h, t):
    return h[t-1], h[t]


def stripe(t, w, value, plane=0):
    return tuple((t, (plane-j) % 4, j, w, value*(-1)**j) for j in range(4))


def frame(t, w, plane, x, y, q=None):
    terms = ()
    for c, d in ((w-3, x), (w+3, y)):
        for side in (-1, 1):
            terms += stripe(t-4, c+side, 1, plane)
            if q is not None:
                terms += stripe(t, c+side, -side*(1-2*q), plane)
        terms += stripe(t-3, c, 1-d, plane)
    return terms


def supply(a, b, i, j, distance=20):
    t = 14 - 3*distance
    return (frame(t, -distance, 2, i, a, 0), frame(t, distance, 2, b, j, 1))


def control(a, b, x, y):
    return 4 - ((x & (1-a)) | (y & (1-b)))


def pairdigits(values):
    return ''.join(map(str, values))


def room(z, r):
    return all(get(field, i, j, w) == 3 for field, i, j, w in
               product(z, range(4), range(4), range(-r, r+1)))


def cone(r):
    for i, j in product(range(4), repeat=2):
        m = r - min(i, 4-i) - min(j, 4-j)
        for w in range(-m, m+1):
            yield i, j, w


def aperture(h, a, b):
    # The older digit and the current digit after the marker of Actuator.lean.
    for t in (-5, -4):
        for i, j, w in cone(t+12):
            s = (-1)**j
            if t == -5:
                val = -2*s if (i+j) % 4 == 2 and abs(w) == 3 else 0
                val += (i, j, w) == (1, 2, 0)
            else:
                val = int((i, j, w) == (1, 3, 0))
                if abs(w) in (2, 4):
                    if (i+j) % 4 == 2:
                        val += s*((a if w < 0 else b)-2*(abs(w) == 2))
                    if (i+j) % 4 == 0:
                        val += s
            assert get(h[t], i, j, w) == 3+val


def compare_raw():
    assert all((171*z >> 9) == z//3 for z in range(44))
    cells = list(product(range(4), range(4), range(WIDTH)))
    x, y = FLAT.copy(), FLAT.copy()
    for i, j, w in cells:
        bump(x, i, j, w, i*w+j+3*w)
        bump(y, i, j, w, 3*i+j*w-w)
    for _ in range(3):
        z = next_field(x, y)
        for p in cells:
            q = sum(get(y, *n) for n in neighbours(*p))
            assert get(z, *p) == ((1+q)//3-get(x, *p)) % 8
        x, y = y, z
    print('scalar comparisons', 3*len(cells))


def use(h, changes=()):
    z = h[0].copy()
    for p, amount in changes:
        bump(z, *p, amount)
    return get(walk((), 1, 4, (h[-1], z))[4], *O)


def common_cut():
    prior = {word: frame(-48, 0, 0, *word) for word in ALL}
    ordinary = {(word, d): walk(prior[word]+frame(0, 0, 0, *d), -54, 0, keep=range(-8, 1))
                for word, d in product(ALL, D)}
    samples = {}
    n = 0
    for first, spare, (a, b) in product(ALL, D, D):
        p, q, r = first
        e, f = supply(a, b, *spare)
        pre = prior[first]+e+f+S
        h = walk(pre, -54, -4, keep=(-44, -42, -8, -7, -6))
        assert get(h[-44], *O) == 4-first[r]
        assert get(h[-42], 2, 0, -20) == 4-spare[0]
        assert get(h[-42], 2, 0, 20) == 4-spare[1]
        # Include marker material at -4, absent in pre.
        m = h[-4].copy()
        for op in frame(0, 0, 0, 0, 0):
            if op[0] == -4:
                bump(m, *op[1:])
        h[-4] = m
        aperture(h, a, b)
        base = {}
        for d in D:
            x, y = d
            g = h | walk(frame(0, 0, 0, x, y), -3, 4, end(h, -4), keep=range(-3, 4))
            ref = ordinary[first, d]
            for t in range(-8, 1):
                refstripe = ref[t].copy()
                if t % 2 == 0:
                    bump(refstripe, 1, 3, 0, (-1)**((8+t)//2))
                assert all(g[t][j] == refstripe[j] for j in channel)
                material = tuple(g[t][j] for j in outside)
                assert material == base.setdefault(t, material)
            assert get(g[0], *CENTRE) == 1+a+b
            assert get(g[0], *BLANK) == 3
            assert [get(g[0], *p) for p in ARMS] == [4+a, 4+b]
            assert get(g[1], 0, 0, -1) == (3 if a and b else 2+x)
            assert get(g[1], 0, 0, 1) == (3 if a and b else 2+y)
            assert get(g[2], 0, 0, -2) == 4 - x*(1-a)
            assert get(g[2], 0, 0, 2) == 4 - y*(1-b)
            assert get(g[4], *O) == control(a, b, x, y)
            n += 1
            if first == ALL[0] and spare == D[0]:
                samples[(a, b), d] = g
    print('full histories, apertures, factorizations and responses', n)
    return samples


def interventions(cases):
    for u in D:
        def row(changes):
            return pairdigits(use(cases[u, d], changes) for d in D)
        print('program', u, 'physical response', row(()))
        assert row(()) == ROWS[D.index(u)]
        test = []
        for v in D:
            changes = tuple((p, j-i) for p, i, j in zip(ARMS, u, v))
            test.append(row(changes))
        print('replace two sites by 00,01,10,11', test)
        assert test == (list(ROWS) if u[0] == u[1] else [row(())]*4)
        if u == (0, 1):
            out = [row(((BLANK, j),)) for j in (-1, 0, 1)]
            print('one blank at zero, additions -1,0,1', out)
            assert out == [V, U, "4443"]
        if u == (0, 0):
            out = [row(((CENTRE, j),)) for j in range(5)]
            print('central control +0 through +4', out)
            assert out[3] == "3443"


def causal_tests(cases):
    for u in D:
        vals = []
        for r, s in D:
            row = []
            for d in D:
                g = cases[u, d]
                z = g[2].copy()
                for w, bit in ((-2, r), (2, s)):
                    bump(z, 0, 0, w, 4-bit-get(z, 0, 0, w))
                row.append(get(walk((), 3, 4, (g[1], z))[4], *O))
            vals.append(pairdigits(row))
        print('force gated bits 00,01,10,11', u, vals)
    for h in (-1, 0, 1):
        required = []
        for d in D:
            g = cases[(0, 1), d]
            v = g[0].copy()
            bump(v, *BLANK, h)
            prev = next_field(v, g[-1])
            old = next_field(g[-1], prev)
            required.append((get(old, 0, 0, -1), get(old, 3, 1, -1)))
            if not h:
                assert prev == g[-2] and old == g[-3]
            if h == 1:
                assert required[-1][0] == 3-d[0]
            if h == -1:
                assert required[-1][1] == 3+d[0]
        print('blank change', h, 'forced pair on -3', required)


def faults(cases):
    # One extra signed unit at -2,-1 or 0 in the relevant sector and cone.
    events = [(t, i, j, w, h) for t in (-2, -1, 0) for i, j, w in cone(4-t)
              if (t+i+j+w) % 2 == 0 for h in (-1, 1)]
    print('single faults per command', len(events))
    m = lanes(len(events))
    extra = defaultdict(int)
    for k, (t, i, j, w, h) in enumerate(events):
        extra[t, i, j, w] += (h % 8) << (16*k)

    def many(g):
        old = {p: m*get(g[-4], *p) for p in cone(6)}
        now = {p: m*get(g[-3], *p) for p in cone(7)}
        for t in range(-2, 5):
            new = {}
            for p in cone(4-t):
                s = m+sum(now[n] for n in neighbours(*p))
                new[p] = ((((171*s) >> 9) & (127*m)) + 8*m - old[p] +
                          extra.get((t, *p), 0)) & (7*m)
            old, now = now, new
        return now[O].to_bytes(2*len(events), 'little')[::2]

    for u in D:
        rows = [pairdigits(r) for r in zip(*(many(cases[u, d]) for d in D))]
        changed = [(c, r) for c, r in zip(events, rows) if r != ROWS[D.index(u)]]
        invalid = sum(not set(row) <= {'3', '4'} for row in rows)
        print('faults', u, 'changed, invalid rows', len(changed), invalid, 'example', changed[0])
        c, r = changed[0]
        errs = tuple(get(walk((c,), -2, 4, end(cases[u, d], -3))[4], *O) for d in D)
        assert pairdigits(errs) == r


def deletions():
    for variant in ('first absent', 'second absent', 'no oscillators', 'reverse T', 'reverse S',
                    'no T', 'no S', 'off phase S', 'missing marker', 'late blank'):
        rows = []
        for a, b in D:
            x, y = supply(a, b, 0, 0)
            u, v = S
            t, i, j, w, z = v
            aux = {'no oscillators': (), 'reverse T': (u[:-1]+(-1,), v),
                   'reverse S': (u, v[:-1]+(1,)), 'no T': (v,), 'no S': (u,),
                   'off phase S': (u, (t+1, i, j, w, z)),
                   'missing marker': (u, v, (-4, 0, 0, -4, -1)),
                   'late blank': (u, v, (2, *BLANK, -1))}.get(variant, S)
            word = (() if variant == 'first absent' else x) + (() if variant == 'second absent' else y)
            start = walk(word+aux+frame(-48, 0, 0, *ALL[0]), -54, -5)
            rows.append(pairdigits(get(walk(frame(0, 0, 0, *d)+aux, -4, 4,
                                     end(start, -5))[4], *O) for d in D))
        print(variant, rows)


def label_test():
    scores = []
    nominal = []
    for a, b in D:
        hits = assumed = 0
        for (i, j), (c, d, e) in product(D, product((0, 1), repeat=3)):
            goal = i if (a, b) == D[1] else j if (a, b) == D[2] else i ^ j
            x, y = i ^ e, j ^ e
            weight = (3 if c else 17)*(3 if d else 17)*(3 if e else 17)
            hits += weight*(control(a, b, x, y) == 4-goal)
            assumed += weight*(control(a ^ c, b ^ d, x, y) == 4-goal)
        scores.append(Fraction(hits, 32000))
        nominal.append(Fraction(assumed, 32000))
    assert scores == [Fraction(3, 4), Fraction(17, 20), Fraction(17, 20), Fraction(1, 2)]
    for label, values in [('actual command', scores), ('nominal command', nominal)]:
        biases = sum((2*p-1)**2 for p in values[:3])
        print(label, 'scores', *map(str, values), 'squared biases', biases)


def next_service(cases):
    hits = 0
    full = 0
    second = Counter()
    idle = 0
    subsequent = [0, 0]
    examples = []
    for (u, d), start in cases.items():
        # The sources have a new marker on -2, after the receiver loaded.
        for r, s in product(ALL, repeat=2):
            events = frame(2, -20, 2, *r) + frame(2, 20, 2, *s)
            h = walk(events, -2, 6, end(start, -3), keep=(4,))
            assert get(h[4], *O) == control(*u, *d)
            assert get(h[6], 2, 0, -20) == 4-r[r[2]]
            assert get(h[6], 2, 0, 20) == 4-s[s[2]]
            hits += 1
        for v in D:
            events = frame(2, -20, 2, 0, v[0], 0) + frame(2, 20, 2, v[1], 0, 1)
            h = walk(events, -2, 39, end(start, -3), keep=(4,))
            assert get(h[4], *O) == control(*u, *d)
            idle += room(end(h, 39), 7)
            again = tuple((t+48, i, j, w, z) for t, i, j, w, z in S)
            for e in D:
                g = walk(again+frame(48, 0, 0, *e), 40, 52, end(h, 39))
                second[v] += get(g[52], *O) == control(*v, *e)
                full += 1
            # Do not reinstall. Ask both nearby sources again with both loads 00.
            ev = frame(50, -20, 2, 0, 0, 0)+frame(50, 20, 2, 0, 0, 1)
            k = walk(ev, 40, 54, end(h, 39))
            z = [get(k[54], 2, 0, w) for w in (-20, 20)]
            for j in range(2):
                subsequent[j] += z[j] == 4
            if z != [4, 4]:
                examples.append((u, d, v, z))
    print('second source launches, all simultaneous hits', hits)
    print('radius seven idle at 38,39 of 64', idle)
    print('new receiver, ordered words', full, 'matches /64 each by new command', sorted(second.items()))
    print('third source launches /64 each with no reinstall', subsequent, 'first miss', examples[:1])


def continued(m):
    # Fixed deterministic directions on the extended pipelines.
    dist = 20+48*(m-1)
    t0 = 14-3*dist
    set_width(2*(dist-t0+48*m+60))
    a, b = 1, 0
    word = S + frame(0, 0, 0, 1, 0)
    needed = {4: [(O, control(a, b, 1, 0))]}
    for n in range(1, 3*m+1):
        q = (n+1) % 2
        word += frame(-48*n, 0, 0, n % 2, q, q)
    for n in range(4*(m-1)+2):
        t = t0+48*n
        f = (1, a, 0) if not n else ALL[(3*n+1) % 8]
        g = (b, 1, 1) if not n else ALL[(5*n+2) % 8]
        word += frame(t, -dist, 2, *f)+frame(t, dist, 2, *g)
        needed[t+4] = [((2, 0, -dist), 4-f[f[2]]), ((2, 0, dist), 4-g[g[2]])]
    h = walk(word, -144*m-6, 6+48*(m-1), keep=needed)
    for t, checks in needed.items():
        for p, z in checks:
            assert get(h[t], *p) == z
    print('extended pipeline distance, first epoch, ring width, each source hits, post-terminal hits',
          dist, t0, WIDTH, len(needed)-1, sum(t > 4 for t in needed))
    set_width(256)


def factory(delay, d=(0, 1), turn=True):
    # Turn a preceding unasked packet on transverse plane 2.
    events = frame(-delay, -8, 2, *d, 0)
    if turn:
        events += stripe(15-delay, -1, 2, 2) + stripe(15-delay, 1, -2, 2)
    return events


def tail():
    # Test the initial two six-step blocks and the seam for the open extension.
    times = range(84, 92)
    h = walk(factory(0), -4, 91, keep=(4, *times))
    assert get(h[4], 2, 0, -8) == 4
    zset = range(-66, 67)
    r = {(t, z): get(h[t], 2, 0, z-3)-3 for t in times for z in zset}
    for t in times:
        for w in range(-WIDTH//2, WIDTH//2):
            d = r.get((t, w+3), 0)
            assert abs(d) <= 3
            for i, j in product(range(4), repeat=2):
                assert get(h[t], i, j, w) == 3+(d*(-1)**j if (i+j) % 4 == 2 else 0)
    for t in range(84, 90):
        for z in zset:
            a = r.get((t+1, z-1), 0)
            b = r.get((t+1, z+1), 0)
            assert r[t+2, z] == (a+b+1)//3-r[t, z]
            if abs(z) in (7, 8):
                assert r[t, z] == -r[t, z-(2 if z > 0 else -2)]
        for z in range(-4, 11):
            assert r[t, z] == -r[84+(t-84+2) % 4, z]
            assert z < 4 or r[t, z] == 0
    for t in (84, 85):
        for z in zset:
            expected = -r[t, z] if abs(z) < 8 else r[t, z-(2 if z > 0 else -2)]
            assert r[t+6, z] == expected
        print('oscillator supply, age', t, 'z from -4 to 10', [r[t, z] for z in range(-4, 11)])
    assert max(abs(z) for t, z in r if r[t, z]) < 64
    return r


def clock():
    r = tail()
    step_in = ((-5, 0, 1, 0, -1),)
    target = (V, "4443", U)
    full = 0
    initial = 0
    after = 0
    for delay, f in product((90, 92, 96), ALL):
        pre = factory(delay) + frame(-48, 0, 0, *f)+step_in
        h = walk(pre, -delay-6, -5, keep=(-delay+4, -44))
        assert get(h[-delay+4], 2, 0, -8) == 4
        assert get(h[-44], *O) == 4-f[f[2]]
        for t in (-6, -5):
            for i, j, w in cone(t+14):
                d = r[84+(delay+t-84) % 4, w+3]*(-1)**j if (i+j) % 4 == 2 else 0
                assert get(h[t], i, j, w) == 3+d-int((t, i, j, w) == step_in[0][:4])
        initial += 1
        for k, d in enumerate(D):
            receiver = frame(0, 0, 0, *d)
            state = walk(receiver, -4, 0, end(h, -5), range(-4, 1))
            ref = walk(receiver+frame(-48, 0, 0, *f), -54, 0, keep=range(-4, 1))
            for t in range(-4, 1):
                if t == 0:
                    bump(ref[t], 2, 2, 0, 1)
                    bump(ref[t], 1, 3, 0, 1)
                assert all(state[t][j] == ref[t][j] for j in channel)
            assert get(state[0], *BLANK) == 3
            for sign, row in zip((-1, 0, 1), target):
                z = state[0].copy()
                bump(z, *BLANK, sign)
                g = walk((), 1, 4, (state[-1], z))
                assert get(g[4], *O) == int(row[k])
                full += 1
                if delay == 90 and f == ALL[0]:
                    after += room(end(walk((), 5, 43, end(g, 4)), 43), 7)
    print('clock apertures, hits, next idle /12', initial, full, after)
    for name, events in (
        ('factory and timing', factory(90)+step_in),
        ('no turn', factory(90, turn=False)+step_in),
        ('no place unit', factory(90)),
        ('other sector', factory(91)+step_in),
        ('factory 00', factory(90, (0, 0))+step_in),
        ('factory 10', factory(90, (1, 0))+step_in),
        ('factory 11', factory(90, (1, 1))+step_in),
        ('place earlier', factory(90)+((-9, 0, 1, 0, -1),)),
        ('reverse place', factory(90)+((-5, 0, 1, 0, 1),))):
        h = walk(events+frame(-48, 0, 0, *ALL[0]), -98, -5)
        a = [walk(frame(0, 0, 0, *d), -4, 0, end(h, -5)) for d in D]
        rows = [pairdigits(use(g, ((BLANK, sign),)) for g in a) for sign in (-1, 0, 1)]
        print(name, rows)
        if name == 'factory and timing':
            for i, j in D:
                actions = (((2, 2, 0), -i), ((1, 3, 0), -j))
                rs = [pairdigits(use(g, actions+((BLANK, s),)) for g in a) for s in (-1, 0, 1)]
                print('erase generated units', i, j, rs)
    base = [walk(frame(0, 0, 0, *d), -4, 0) for d in D]
    actions = (((2, 2, 0), 1), ((1, 3, 0), 1))
    print('insert generated units alone',
          [pairdigits(use(g, actions+((BLANK, s),)) for g in base) for s in (-1, 0, 1)])


def main():
    compare_raw()
    cases = common_cut()
    interventions(cases)
    causal_tests(cases)
    faults(cases)
    deletions()
    next_service(cases)
    continued(2)
    continued(3)
    label_test()
    clock()


if __name__ == '__main__':
    main()
