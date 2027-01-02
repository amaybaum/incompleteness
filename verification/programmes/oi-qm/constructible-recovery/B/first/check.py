"""Period-four rounded station, simultaneous test words in separate 16-bit lanes."""
from collections import Counter, defaultdict
from itertools import product

D = tuple(product([0, 1], repeat=2))
U, V, T, S = (4, 4, 3, 3), (4, 3, 4, 3), (5, 4, 4, 3), (3, 4, 3, 3)
O = (0, 0, 0)
axis = (-4, -2, 2, 4)


def stripe(t, w, a):
    return tuple((t, -j % 4, j, w, a * (-1)**j) for j in range(4))


def command(s):
    return sum((stripe(0, w, a) for w, a in zip(axis, s)), ())


left = command((1, -1, 1, -1))
right = command((-1, 1, -1, 1))
uniform = command((-1, -1, -1, -1))
trit = left + ((0, 3, 1, 2, 2),)
flag = left + ((0, 0, 0, 2, -2),)
hardware = [left, right, uniform, trit, flag]


def prepare(d, t):
    if t == -4:
        return sum((stripe(t, w, 1) for w in axis), ())
    if t == -3:
        return stripe(t, -3, 1-d[0]) + stripe(t, 3, 1-d[1])
    return ()


def nb(i, j, w):
    return (((i+1) % 4, j, w), ((i-1) % 4, j, w),
            (i, (j+1) % 4, w), (i, (j-1) % 4, w),
            (i, j, w+1), (i, j, w-1))


def cone(t):
    n = 4-t
    for i, j in product(range(4), repeat=2):
        m = n - min(i, 4-i) - min(j, 4-j)
        for w in range(-m, m+1, 2):
            yield i, j, w


def tick(old, total, offset, unit):
    return ((((171*(unit + total)) >> 9) & (127*unit))
            - old + 8*unit + offset) & (7*unit)


def packed(words, d, t0, base):
    u = ((1 << (16*len(words))) - 1)//65535
    drive = defaultdict(int)
    for k, word in enumerate(words):
        for t, i, j, w, a in word:
            assert t >= t0
            drive[t, i % 4, j % 4, w] += (a % 8) << (16*k)
    for t, i, j, w, a in base:
        drive[t, i % 4, j % 4, w] += (a % 8)*u
    before, now = {}, {}
    for t in range(t0, 5):
        for _, i, j, w, a in prepare(d, t):
            drive[t, i, j, w] += (a % 8)*u
        nxt = {}
        for i, j, w in cone(t):
            z = 18*u if t == t0 else sum(now[key] for key in nb(i, j, w))
            nxt[i, j, w] = tick(before.get((i, j, w), 3*u), z,
                                 drive.get((t, i, j, w), 0), u)
        before, now = now, nxt
    return now[O].to_bytes(2*len(words), 'little')[::2]


def tables(words, t0=-4, base=()):
    return list(zip(*(packed(words, d, t0, base) for d in D)))


labels = ('U', 'V', 'OR')
OR = (4, 3, 3, 3)
target = (U, V, OR)
ordinary = (left, right)
centre = ((-6, 0, 0, 0, 1),)
guard = ((-6, 0, 2, -2, -1),)
hidden = ((-6, 1, 1, 0, -1), (-5, 1, 1, 1, -1), (-5, 3, 3, 1, 1))


def vary(prior, addr, levels):
    return tuple(prior + ((addr+(v,)),) for v in levels)


menus = {
    'N': tuple(((0, 0, 0, w, -1),) for w in (-2, 2, 0)),
    'P': vary(centre, (-1, 0, 0, 1), (1, 2, 0)),
    'Q': vary(centre, (0, 0, 0, 2), (-1, -3, 0)),
    'R': tuple(centre + (((-5, 0, 0, w, 1),) if w else ()) for w in (1, -1, 0)),
    'G': vary(guard, (-2, 0, 1, -1), (1, 3, 2)),
    'H': vary(hidden, (0, 0, 0, 0), (4, 2, -1)),
}
amps = tuple(range(-3, 5))


def parity(row):
    return sum((z == 3) == bool(x ^ y) for (x, y), z in zip(D, row))


def useful(row):
    return set(row) <= {3, 4} and parity(row) != 2


def probes(ts):
    return [((t, *k, a),) for t in ts for k in cone(t) for a in amps if a]


def census():
    print('old responses U V uniform trit flag', tables(hardware))
    assert tables(hardware) == [U, V, T, T, S]
    print('with no control', tables([()]))
    for name, arm in zip(('U', 'V'), ordinary):
        change = [(a[:-1]+(-a[-1],),) for a in arm]
        rows = tables(change, base=arm)
        print('omit one', name, sorted(Counter(rows).items()))
        assert not any(map(useful, rows))
        z = probes(range(5))
        rows = tables(z, base=arm)
        matches = [(c, r) for (c,), r in zip(z, rows) if abs(c[-1]) == 1 and useful(r)]
        print('unit change', name, len(matches), matches[:3])
    z = probes(range(-2, 5))
    rows = tables(z)
    available = defaultdict(set)
    for (c,), row in zip(z, rows):
        available[c[:-1]].add(row)
    for t in range(-2, 5):
        arms = [r for (c,), r in zip(z, rows) if c[0] == t]
        a = [r for k, r in available.items() if k[0] == t and U in r and V in r]
        print('one-site time, total, U, V, binary contrast, both-addresses, full-addresses',
              t, len(arms), arms.count(U), arms.count(V), sum(map(useful, arms)),
              len(a), sum(any(map(useful, r)) for r in a))
        assert not any(any(map(useful, r)) for r in a)
        if t >= 0:
            assert not a
    print('single-site exceptions at -2, address 0 1 -1 with all levels', amps,
          tables(vary((), (-2, 0, 1, -1), amps)))
    for name, menu in menus.items():
        answer = tuple(tables(menu, -6))
        print('menu', name, answer)
        assert answer == target
        if name in ('P', 'Q', 'G', 'H'):
            p = menu[0]
            print('levels', amps, tables(vary(p[:-1], p[-1][:-1], amps), -6))
    # Closed raw event scores. Invalid digits fail.
    for name, row in zip(labels, target):
        hits = 0
        for (a, b), (g, weight) in product(D, [(0, 17), (1, 3)]):
            w = row[2*(a ^ g)+(b ^ g)]
            correct = (a if name == 'U' else b if name == 'V' else a ^ b)
            hits += weight*(w == 4-correct)
        print(name, 'hits /80', hits)
        assert hits == (60 if name == 'OR' else 68)


def disturbances():
    for name in ('P', 'G', 'H'):
        menu = menus[name]
        for q, word in enumerate(menu):
            *prior, c = word
            t, i, j, w, h = c
            times = [-2, -1, 0, 1, 2]
            shifted = [tuple(prior)+((t+e, i, j, w, h),) for e in times]
            tt = tables(shifted, -6)
            print(name, labels[q], 'relative times', times, tt)
            assert tt[2] == target[q]
            extra = [(c,) for (c,) in probes([-2, -1, 0]) if abs(c[-1]) == 1]
            perturbed = tables(extra, -6, word)
            changed = [(fault, row) for (fault,), row in zip(extra, perturbed) if row != target[q]]
            print('one-unit disturbances, changed of', len(extra), len(changed),
                  'example', changed[:1])
        for m in range(len(menu[0])-1):
            arm = [p[:m] + p[m+1:] for p in menu]
            print(name, 'omit guard', m, tables(arm, -6))


# Separate recurrence packed over the 160 axial coordinates in the ring.
width = 160
width_bits = width*16
mask = (1 << width_bits)-1
unit = mask//65535
blank = [3*unit]*16
neighbors = [tuple(4*x+y for x, y, _ in nb(i, j, 0)[:4]) for i, j in product(range(4), repeat=2)]


def step(state):
    old, now = state
    new = []
    for h, (i, j, k, l) in enumerate(neighbors):
        a = now[h]
        r = (a >> 16) | ((a & 65535) << (width_bits-16))
        s = ((a << 16) & mask) | (a >> (width_bits-16))
        total = now[i]+now[j]+now[k]+now[l]+r+s
        new.append(tick(old[h], total, 0, unit))
    return now, new


def get(a, i, j, w):
    return (a[4*i+j] >> (16*(w % width))) & 7


def apply(a, i, j, w, v):
    raw = get(a, i, j, w)
    a[4*i+j] += ((raw+v) % 8 - raw) << (16*(w % width))


def advance(state, lo, hi, d=(0, 0), word=()):
    for t in range(lo, hi+1):
        state = step(state)
        for k, i, j, w, v in prepare(d, t)+word:
            if k == t:
                apply(state[1], i, j, w, v)
    return state


def validate():
    assert all((171*i >> 9) == i//3 for i in range(44))
    state = (blank.copy(), blank.copy())
    cells = list(product(range(4), range(4), range(width)))
    for i, j, w in cells:
        apply(state[0], i, j, w, i*w+j+w)
        apply(state[1], i, j, w, j*w+i-j)
    for _ in range(3):
        _, new = step(state)
        for p in cells:
            z = sum(get(state[1], *k) for k in nb(*p)) + 1
            assert get(new, *p) == (z//3-get(state[0], *p)) % 8
        state = state[1], new
    print('raw scalar comparisons', 3*len(cells))


def differs(state, r):
    return sum(get(a, i, j, w) != 3 for a, i, j, w in
               product(state, range(4), range(4), range(-r, r+1)))


def shot(start, d, word):
    return advance(start, -6, 4, d, word)


def histories():
    quiet = (blank, blank)
    firsts = [advance(shot(quiet, d, word), 5, 41)
              for d, word in product(D, ordinary)]
    for name, menu in menus.items():
        ok = 0
        for start, (k, d), (q, word) in product(firsts, enumerate(D), enumerate(menu)):
            end = shot(start, d, word)
            ok += get(end[1], *O) == target[q][k]
        print(name, 'after ordinary prefix', ok, '/96')
        assert ok == 96
        counts = Counter()
        for (q, word), (k, d) in product(enumerate(menu), enumerate(D)):
            end = shot(quiet, d, word)
            assert get(end[1], *O) == target[q][k]
            start = advance(end, 5, 41)
            counts['idle'] += not differs(advance(start, 42, 43), 7)
            for (l, e), (r, second) in product(enumerate(D), enumerate(menu)):
                val = get(shot(start, e, second)[1], *O)
                counts[labels[r]] += val == target[r][l]
        print(name, 'idle /12, next correct table entries /48 per command',
              sorted(counts.items()))
    # Can all three hidden units be present from the first frame?
    n = 0
    for d, word in product(D, ordinary):
        start = shot(quiet, d, hidden+word)
        b = shot(quiet, d, word)
        assert get(start[1], *O) == get(b[1], *O)
        start = advance(start, 5, 41)
        for (k, e), (q, w) in product(enumerate(D), enumerate(menus['H'])):
            end = shot(start, e, w[-1:])
            assert get(end[1], *O) == target[q][k]
            n += 1
    print('H installed in preceding ordinary frame, late symbol only', n)


def patch(end, canonical):
    # Paid external overwrite inferred from the command and retained data.
    instructions = []
    for t in (5, 6):
        end = step(end)
        canonical = step(canonical)
        for i, j, w in product(range(4), range(4), range(-8, 9)):
            a = (get(canonical[1], i, j, w)-get(end[1], i, j, w)+3) % 8-3
            if a:
                apply(end[1], i, j, w, a)
                instructions.append((t, i, j, w, a))
        assert end[1] == canonical[1]
    assert end == canonical
    return tuple(instructions)


def repair():
    quiet = (blank, blank)
    starts = [advance(shot(quiet, d, word), 5, 41)
              for d, word in product(D, ordinary)]
    for q, word in enumerate(menus['P']):
        ref = ordinary[int(q == 1)]
        patches = []
        for d in D:
            program = patch(shot(quiet, d, word), shot(quiet, d, ref))
            patches.append(program)
            for s in starts:
                e = advance(shot(s, d, word), 5, 6, word=program)
                assert e == advance(shot(s, d, ref), 5, 6)
        print('P repair', labels[q], 'sites by load', list(map(len, patches)),
              'distinct', len(set(patches)), 'max |w|, |addition|',
              max(abs(c[-2]) for p in patches for c in p),
              max(abs(c[-1]) for p in patches for c in p))


def emit(s, p, spare):
    # Shift an ordinary source by transverse (2, 0), axially by -20*s.
    # Its leading (unasked) packet is a logical zero.
    d = (spare, 0) if s == 1 else (0, spare)
    epoch = p-52
    word = prepare(d, -4) + prepare(d, -3) + (left if s == 1 else right)
    return tuple((t+epoch, (i+2) % 4, j, w-20*s, h) for t, i, j, w, h in word)


def tray(start, supply, first, load, sensor=True, check=False, release=None):
    # All prescribed drives. No receiver contact after -3.
    pres = prepare(first[0], -4) + prepare(first[0], -3) + first[1]
    older = tuple((t-48, i, j, w, h) for t, i, j, w, h in pres)
    word = older + supply + (((-19, 1, 2, 0, -1),) if sensor else ())
    state = start
    ref = start
    # Two labels at the receiving station, independent of every earlier symbol.
    for t in range(-56, 5):
        state = advance(state, t, t, load, word)
        if t == 0 and release is not None:
            release.append(state)
        if check and t <= 0:
            ref = advance(ref, t, t, load, older)
            assert all(state[1][4*(-j % 4)+j] == ref[1][4*(-j % 4)+j] for j in range(4))
    return state


def relay():
    quiet = blank, blank
    firsts = tuple(product(D, ordinary))
    targets = (U, V, (4, 4, 4, 3))
    cases = ((4, None), (None, 4), (4, 8), (10, 4), (4, 10))
    cut = []
    for n, z in enumerate(cases):
        count = 0
        words = [sum((emit(s, p, b) for s, p, b in zip([1, -1], z, pair) if p is not None), ())
                 for pair in product(*([0, 1] if p is not None else [0] for p in z))]
        q = n if n < 3 else n-3
        for first, supply in product(firsts, words):
            out = tuple(get(tray(quiet, supply, first, d, check=True, release=cut if n == 0 else None)[1], *O) for d in D)
            assert out == targets[q], (z, out)
            count += 4
        print('relay phases', z, 'stripe through zero, prior and spare tests', count, out)
        no = tuple(get(tray(quiet, words[0], firsts[0], d, sensor=False)[1], *O) for d in D)
        print('without local oscillator', no)
        if n < 3:
            idle = 0
            for d in D:
                end = tray(quiet, words[0], firsts[0], d)
                idle += not differs(advance(end, 5, 43), 7)
            print('idle with first prior and zero spares', idle, '/4')
    print('late command, one fixed early source, phase 4')
    addr = (1, 0, -1)
    values = Counter()
    for h, answer in zip([-1, 0, 1], (V, U, OR)):
        total = 0
        for j, (a, b) in enumerate(cut):
            values[get(b, *addr)] += 1
            c = b.copy()
            apply(c, *addr, h)
            e = advance((a, c), 1, 4)
            assert get(e[1], *O) == answer[j % 4]
            total += 1
        print('addition, correct, table', h, total, answer)
    print('pre-command values in all branches', sorted(values.items()))
    supply = emit(1, 4, 0)
    for t in [-6, -2, 2]:
        print('mistime at', t, [
            tuple(get(tray(quiet, supply+((t, *addr, h),), firsts[0], d)[1], *O) for d in D)
            for h in [-1, 1]])
    for p in (4, 6, 8, 10, 12):
        supply = emit(1, 4, 0) + emit(-1, p, 0)
        out = tuple(get(tray(quiet, supply, firsts[0], d)[1], *O) for d in D)
        print('second phase', p, 'with first phase 4', out)


if __name__ == '__main__':
    census()
    disturbances()
    validate()
    histories()
    repair()
    relay()
