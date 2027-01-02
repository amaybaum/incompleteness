"""Driven width-four rounded law. python3 -IB lab.py"""
from collections import defaultdict
from itertools import product

assert __debug__
BITS = tuple(product(range(2), repeat=2))
WORDS = tuple(product(range(2), repeat=3))
R = 70
U = sum(1 << (12*k) for k in range(2*R+1))
MASK = 7*U
BG = [3*U]*16
H = tuple(product(range(4), repeat=2))


def idx(i, j):
    return 4*(i % 4)+j % 4


def P(w):
    return w, 0, 0


def get(row, site):
    w, i, j = site
    assert abs(w) <= R
    return (row[idx(i, j)] >> (12*(w+R))) & 7


def add(row, site, delta):
    old = get(row, site)
    w, i, j = site
    row[idx(i, j)] += ((old+delta) % 8-old) << (12*(w+R))


NEAR = [(idx(i-1, j), idx(i+1, j), idx(i, j-1), idx(i, j+1)) for i, j in H]
EDGE = 1+(1 << (24*R))


def step(previous, now):
    out = []
    for old, z, (i, j, k, l) in zip(previous, now, NEAR):
        total = (((z << 12)+(z >> 12)) & (15*U))+3*EDGE
        n = total+now[i]+now[j]+now[k]+now[l]+U
        out.append(((((n*43) >> 7) & (15*U))+8*U-old) & MASK)
    return out


def stripe(e, t, w, v, c=0):
    e[t].extend(((w, c-j, j), v*(-1)**j) for j in range(4))


def launch(e, t, word, w=0, c=0):
    x, y, q = word
    for z, b in ((w-3, x), (w+3, y)):
        stripe(e, t-3, z, 1-b, c)
        for d in (-1, 1):
            stripe(e, t-4, z+d, 1, c)
            stripe(e, t, z+d, (2*q-1)*d, c)


def evolve(e, lo, hi, first=BG, second=BG):
    rows = {}
    for t in range(lo, hi+1):
        row = (first if t == lo else second).copy() if t <= lo+1 else step(rows[t-2], rows[t-1])
        for u, v in e.get(t, ()):
            add(row, u, v)
        assert all(z & (7*EDGE) == 3*EDGE for z in row)
        rows[t] = row
    return rows


def controls():
    assert all((n*43) >> 7 == n//3 for n in range(44))
    x, y = [BG.copy() for _ in range(2)]
    for m, a in enumerate((x, y)):
        for w, (i, j) in product(range(-R+2, R-1), H):
            add(a, (w, i, j), (m+1)*(w+i)*j-w+2*i)
    count = 0
    for _ in range(3):
        r = step(x, y)
        for w, (i, j) in product(range(1-R, R), H):
            nb = [(w-1, i, j), (w+1, i, j), (w, i-1, j), (w, i+1, j),
                  (w, i, j-1), (w, i, j+1)]
            total = sum(get(y, k) for k in nb)
            assert get(r, (w, i, j)) == ((1+total)//3-get(x, (w, i, j))) % 8
            count += 1
        x, y = y, r
    print("independent scalar comparisons", count)


def trial(word, split=False, prior=None):
    e = defaultdict(list)
    if prior is not None:
        launch(e, -48, prior)
    if split:
        e[-54].append(((0, 2, 0), -1))
        for s in (-1, 1):
            launch(e, -48, (0, 0, int(s == 1)), s*24, 2)
    launch(e, 0, word)
    return e


def values(word):
    q = word[2]
    return (1-2*q, word[q], word[1-q])


def check_visits(h, word):
    s, a, b = values(word)
    assert get(h[4], P(0)) == 4-a and get(h[4], P(6*s)) == 4-b
    assert get(h[22], P(6*s)) == 4-a


def split_diagnostics():
    baseline = amended = tests = 0
    for word in WORDS:
        s, a, b = values(word)
        h = evolve(trial(word, True, WORDS[0]), -54, 43)
        check_visits(h, word)
        assert get(h[42], P(0)) == 4-2*a-b
        assert get(h[43], P(-s)) == 4-2*a and get(h[43], P(s)) == 1+b
        mods = [(P(-s), 4), (P(s), 6), (P(3*s), 3)]
        for u, v in BITS:
            for source in range(1, 5):
                e = defaultdict(list)
                e[42].append((P(0), source-get(h[42], P(0))))
                e[43] = [(P(-s), 2*(a-u)), (P(s), v-b)]+mods
                r = evolve(e, 42, 47, h[42], h[43])
                assert (get(r[44], (-s, 1, 0)) in (2, 3, 6, 7)) == bool(u)
                assert (get(r[44], P(2*s)) in (3, 5)) == bool(v)
                assert (get(r[47], (-3*s, 1, 3)) in (3, 6)) == bool(u)
                assert (get(r[47], (3*s, 1, 1)) in (3, 5)) == bool(v)
                tests += 1
        for nxt in WORDS:
            e = defaultdict(list)
            launch(e, 48, nxt)
            want = 4-values(nxt)[1]
            baseline += get(evolve(e, 42, 52, h[42], h[43])[52], P(0)) == want
            e[43] = mods
            k = evolve(e, 42, 52, h[42], h[43])
            assert (get(k[44], P(2*s)) in (4, 6)) == bool(b)
            assert (get(k[44], (-s, 1, 0)) in (2, 3, 6, 7)) == bool(a)
            amended += get(k[52], P(0)) == want
    assert baseline == 8
    print("split substitute pairs x source x direction x context", tests)
    print("52 ordinary hits of 64, original and 3 shifts", baseline, amended)
    # U request. Bare split substitutions against all natural contexts.
    for mods in ([], [(P(-1), 4), (P(1), 6), (P(3), 3)]):
        cases = []
        for (a, b), (u, v) in product(BITS, repeat=2):
            h = evolve(trial((a, b, 0), True, WORDS[0]), -54, 43)
            e = {43: [(P(-1), 2*(a-u)), (P(1), v-b)]+mods}
            cases.append(evolve(e, 42, 52, h[42], h[43]))
        print("changes", len(mods), "single-site exact u,v,both counts at 44..52")
        for t in range(44, 53):
            scores = [0]*3
            for w, (i, j) in product(range(-10, 11), H):
                r = [get(h[t], (w, i, j)) for h in cases]
                left = set(r[::4]+r[1::4]).isdisjoint(r[2::4]+r[3::4])
                right = set(r[::2]).isdisjoint(r[1::2])
                scores[0] += left
                scores[1] += right
                scores[2] += left and right
            print(t, *scores)


def later_drive():
    # Exact 43 unmodified on the physical path, shifts start at 44.
    for source, marker in ((None, False), (3, False), (None, True)):
        hits = 0
        for word in WORDS:
            s, a, b = values(word)
            h = evolve(trial(word, True, WORDS[0]), -54, 43)
            for u, v in BITS:
                e = defaultdict(list)
                if source is not None:
                    e[42] = [(P(0), source-get(h[42], P(0)))]
                e[43] = [(P(-s), 2*(a-u)), (P(s), v-b)]
                e[44] = [(P(0), 6), ((-s, 1, 0), 2), ((s, 1, 0), 5)]
                if marker:
                    launch(e, 48, WORDS[0])
                r = evolve(e, 42, 45, h[42], h[43])
                hits += all((get(r[45], P(w)) in (3, 5)) == bool(x)
                            for w, x in ((-s, u), (s, v)))
        print("45 joint of 32, source and new marker", source, marker, hits)


def write(e, s, offset=0, key=0, shift=0):
    for d in (10, 16):
        stripe(e, 41+offset, s*(d+1+shift), 2)
        if not key:
            stripe(e, 42+offset, s*(d+shift), -1)


def restart(e, s, delay):
    for d in (10, 16):
        stripe(e, 41+delay, s*(d+1), -2)
        stripe(e, 42+delay, s*d, 1)


def read(e, s, delay=0, gate=True):
    for t, z, i, v in [(46, 12, 0, 5), (46, 14, 0, 1), (47, 13, 0, 4), (47, 15, 0, 4)]:
        e[t+delay].append(((z*s, i, 0), v))
    if gate:
        e[48+delay].extend([(P(14*s), 4), ((14*s, 2, 0), 2)])


CODE = (7, 4, 0, 6)


def expected(s, a, b):
    e = defaultdict(list)
    for d, bit in [(10, a), (16, b)]:
        stripe(e, 0, s*(d+2-2*bit), 2*bit-1)
    out = BG.copy()
    for pos, v in e[0]:
        add(out, pos, v)
    return out


def pulse_diagnostics():
    hits = [0]*5
    equality_failures = 0
    for word in WORDS:
        s, a, b = values(word)
        k = 2*a+b
        free = evolve(trial(word), -6, 82)
        for d, x in ((10, a), (16, b)):
            assert [get(free[40], P(s*q)) for q in (d, d+2)] == [2-x, 4-x]
            assert get(free[41], P(s*(d+1))) == 1
            assert [get(free[42], P(s*q)) for q in (d, d+2)] == [3+x, 1+x]
        check_visits(free, word)
        for delay in (4, 12, 24):
            e = trial(word)
            write(e, s)
            restart(e, s, delay)
            h = evolve(e, -6, 82)
            assert h[41] == BG and h[42] == expected(s, a, b)
            assert all(h[t] == h[t-4] for t in range(45, 41+delay))
            assert all(h[t] == free[t-delay] for t in range(41+delay, 83))
        e = trial(word)
        write(e, s)
        read(e, s, gate=False)
        assert get(evolve(e, -6, 48)[48], P(14*s)) == (3, 0, 4, 2)[k]
        for delay in (0, 88):
            e = trial(word)
            write(e, s)
            read(e, s, delay)
            h = evolve(e, -6, 49+delay)
            assert h[45+delay] == BG
            assert get(h[47+delay], P(13*s)) == 1+5*a
            assert get(h[47+delay], P(15*s)) == 7-7*b
            assert get(h[48+delay], P(14*s)) == CODE[k]
            assert get(h[49+delay], (14*s, 1, 0)) == (5, 4, 3, 5)[k]
        for case in range(5):
            e = trial(word)
            if case != 1:
                write(e, s, int(case == 2), int(case == 3))
            read(e, s, int(case == 4))
            r = evolve(e, -6, 49)
            hits[case] += get(r[48], P(14*s)) == CODE[k]
        for u, v in BITS:
            # Keep other copies in the context (a,b). Transplant only the two records.
            e = defaultdict(list)
            e[46] = [(P(12*s), u-a), (P(16*s), v-b)]
            read(e, s)
            z = evolve(e, 45, 49, BG, expected(s, a, b))
            assert get(z[48], P(14*s)) == CODE[2*u+v]
            other = [(13*s, 1, 0), (15*s, 1, 0), (14*s, 2, 0), (14*s, 1, 1), (14*s, 1, 3)]
            assert get(z[47], (14*s, 1, 0)) == 3
            assert sum(get(z[48], q) for q in other) == 18+u-2*v
            for l, digit in enumerate(CODE):
                y = z[48].copy()
                add(y, P(14*s), digit-get(y, P(14*s)))
                response = get(step(z[47], y), (14*s, 1, 0))
                equality_failures += (response == 3) != (l == 2)
                assert (response <= 3) == (l == 2)
    print("failed stricter equality test, errors of 128", equality_failures)
    print("terminal delay, release and gate controls passed, 8 loads and directions")
    print("joint of 8, nominal, omit write, write +1 tick, omit second, read +1 tick", *hits)


def noise():
    raw = invalid = extended = 0
    for word in WORDS:
        s, a, b = values(word)
        for fm, fp in BITS:
            e = trial(word)
            write(e, s)
            read(e, s)
            e[-6].extend([((-14, 2, 0), fm), ((14, 2, 0), fp)])
            h = evolve(e, -6, 49)
            check_visits(h, word)
            digit = get(h[48], P(14*s))
            k = 2*a+b
            assert digit == ((7, 5, 1, 7) if (fm, fp)[int(s > 0)] else CODE)[k]
            raw += digit == CODE[k]
            invalid += digit not in CODE
            extended += digit == CODE[k] or (digit, k) in ((5, 1), (1, 2))
    print("binary defects, 32 trials. strict correct, invalid, extended correct", raw, invalid, extended)


def mirrored():
    for adjusted in (False, True):
        hits = 0
        for word, nxt in product(WORDS, repeat=2):
            e = trial(word)
            s, a, b = values(word)
            for side in (1, -1):
                write(e, side)
                read(e, side)
                if adjusted:
                    e[47].append((P(13*side), 1))
                    e[48].append((P(14*side), -1))
            launch(e, 48, nxt)
            h = evolve(e, -6, 52)
            check_visits(h, word)
            assert get(h[48], P(14*s)) == ((6, 4, 0, 5) if adjusted else CODE)[2*a+b]
            assert get(h[48], P(-14*s)) == (3 if adjusted else 4)
            assert get(h[49], (14*s, 1, 0)) == ((5, 4, 3, 4) if adjusted else (5, 4, 3, 5))[2*a+b]
            assert get(h[49], (-14*s, 1, 0)) == (2 if adjusted else 3)
            hits += get(h[52], P(0)) == 4-values(nxt)[1]
        print("mirrored, adjusted", adjusted, "ordinary hits of 64", hits)


def histories():
    total = normal = later = repeat = 0
    for prev, word in product(WORDS, repeat=2):
        s, a, b = values(word)
        e = trial(word, prior=prev)
        write(e, s)
        read(e, s)
        h = evolve(e, -54, 43)
        assert get(h[-44], P(0)) == 4-values(prev)[1]
        check_visits(h, word)
        for nxt in WORDS:
            follow = defaultdict(list, {t: list(coords) for t, coords in e.items() if t > 43})
            launch(follow, 48, nxt)
            r = evolve(follow, 42, 52, h[42], h[43])
            assert get(r[48], P(14*s)) == CODE[2*a+b]
            assert (get(r[49], (14*s, 1, 0)) == 3) == (a == 1 and b == 0)
            normal += get(r[52], P(0)) == 4-values(nxt)[1]
            total += 1
            if prev == WORDS[0]:
                sn, an, bn = values(nxt)
                write(follow, sn, 48)
                read(follow, sn, 48)
                launch(follow, 96, WORDS[0])
                m = evolve(follow, 42, 100, h[42], h[43])
                repeat += get(m[96], P(14*sn)) == CODE[2*an+bn]
                later += get(m[100], P(0)) == 4
    print("all previous, current and next. ordinary hits", normal, "of", total)
    print("one prefix 000. reinstall joint, third ordinary (000) of 64", repeat, later)


if __name__ == "__main__":
    controls()
    split_diagnostics()
    later_drive()
    pulse_diagnostics()
    noise()
    mirrored()
    histories()
