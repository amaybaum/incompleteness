"""Memory exchange and an analytical continuation certificate."""
import sys
from collections import defaultdict
from itertools import product
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from checks import BITS, CODE, GATE, Grid, WORDS, ordered, stripe


def put(g, original, donor, t, positions, whole, end):
    e = defaultdict(list)
    for w in positions:
        p = t-(w-t) % 2
        value = g.get(donor[p], w)-g.get(original[p], w)
        if whole:
            stripe(e, p, w, value)
        else:
            e[p].append((w, 0, 0, value))
    return g.run(e, t-1, end, (original[t-1], original[t]))


def forever(g, h, k):
    # Raw signed row checks, including both transverse signs and
    # open-axis guards. This function takes the already exchanged history.
    rows = {t: g.signed(h[t]) for t in range(97, 240)}
    for t in range(178, 238):
        r = rows[t]
        assert r[-14] == r[6] and r[-13] == r[7] and r[41] == r[21] and r[42] == r[22]
    for t in (178, 179):
        for w in range(-g.r-21, g.r+22):
            src = w+20 if w <= -14 else w-20 if w >= 42 else w
            assert rows[t+60].get(w, 0) == rows[t].get(src, 0)
    for t in range(98, 239, 20):
        assert g.get(h[t], 16) == CODE[k] and g.get(h[t+1], 17) == GATE[k]
        assert g.get(h[t-1], 17) == g.get(h[t], 18) == 4


def count_exchanges():
    g = Grid(105)
    hs = [g.launch((a, b, 0), end=239) for a, b in BITS]
    for h in hs:
        assert g.get(h[97], 17) == 4 and g.get(h[98], 18) == 4
    for when, sites, whole in [
        (98, [16], False), (98, [16], True), (98, [15, 16], False),
        (98, [15, 16], True), (98, [15, 16, 19], True),
        (98, [15, 16, 20], True), (98, [16, 19, 20], True),
        (98, [15, 19, 20], True), (98, [15, 16, 19, 20], False),
        (98, [15, 16, 19, 20], True), (98, list(range(15, 23)), True),
        (118, [15, 16], True), (118, [15, 16, 19, 20], True)
    ]:
        full = sites == [15, 16, 19, 20] and when == 98 and whole
        tests = [0]*5
        for orig, (k, new) in product(hs, enumerate(hs)):
            h = put(g, orig, new, when, sites, whole, 239 if full else when+21)
            if full:
                forever(g, h, k)
            p, q = when, when+20
            joint = g.get(h[q], 16) == CODE[k]
            gate = g.get(h[q+1], 17) == GATE[k]
            for j, yes in enumerate([g.get(h[p], 16) == CODE[k],
                                     g.get(h[p+1], 17) == GATE[k], joint, gate, joint and gate]):
                tests[j] += yes
        print('swap', when, sites, 'stripe' if whole else 'site', 'M,L,late M,L,both /16', *tests)
    print('seams, extension identities and raw gates for 16 four-stripe transplants')


def isolated_core():
    g = Grid(105)
    hs = [g.launch((a, b, 0), end=239) for a, b in BITS]
    for k, h in enumerate(hs):
        e = defaultdict(list)
        for w in range(15, 19):
            p = 98-w % 2
            stripe(e, p, w, g.get(h[p], w)-3)
        y = g.run(e, 97, 239)
        assert y[97] == y[117] and y[98] == y[118]
        for t in range(97, 240):
            r = g.signed(y[t])
            assert all(x == (g.get(h[t], w)-3 if 15 <= w <= 18 else 0) for w, x in r.items())
        # Hold the two fixed reference stripes and exchange the two variable ones.
        for j, h2 in enumerate(hs):
            z = put(g, y, h2, 98, [15, 16], True, 119)
            assert z[97] == z[117] and z[98] == z[118]
            assert g.get(z[118], 16) == CODE[j] and g.get(z[119], 17) == GATE[j]
    print('clipped core, cycles and transfers 16/16')


def change_visits():
    g = Grid(85)
    for mode in ('point', 'stripe', 'both', 'earlier_stripe', 'earlier_both'):
        scores = [0, 0]
        for word, (u, v) in product(WORDS, BITS):
            s, a, b = ordered(word)
            h = g.launch(word, end=5)
            for t, d in ((4, b-v), (22, a-u)):
                e = defaultdict(list)
                if mode == 'point':
                    e[t].append((s*6, 0, 0, d))
                else:
                    for w in ((4, 6) if 'both' in mode else (6,)):
                        stripe(e, t, s*w, d)
                start = t-int(mode.startswith('earlier'))
                h = g.run(e, start, 23 if t == 4 else 99, (h[start], h[start+1]))
            k = 2*u+v
            scores[0] += g.get(h[98], 16*s) == CODE[k]
            scores[1] += g.get(h[99], 17*s) == GATE[k]
            if mode == 'both':
                new_word = (u, v, 0) if s == 1 else (v, u, 1)
                compare = g.launch(new_word, end=23)
                assert (h[22], h[23]) == (compare[22], compare[23])
        print('port changes', mode, 'late joint, gate of 32', *scores)


def use_beyond_one_step():
    g = Grid(90)
    hit = {None: 0, 99: 0, 101: 0}
    natural = mixed = 0
    for word in WORDS:
        s, a, b = ordered(word)
        h = g.launch(word, end=98)
        for k, m in enumerate(CODE):
            r = h[98].copy()
            g.add(r, 16*s, 0, 0, m-g.get(r, 16*s))
            y = g.advance(h[97], r)
            z = g.advance(r, y)
            assert g.get(y, 17*s) == GATE[k]
            assert g.get(z, 16*s) % 2 == 1-k//2
            for start in hit:
                x, current = r, y
                for t in range(100, 107):
                    old = g.advance(x, current)
                    if start is not None and t >= start:
                        g.add(old, 16*s, 0, 0, 3-g.get(old, 16*s))
                    x, current = current, old
                hit[start] += g.get(current, 18*s, 2, 2) == (2, 4, 4, 2)[k]
            # At odd 99 the clamped source is already blank.
            assert g.get(y, 16*s) == 3
            for digit in (2, 3):
                u = y.copy()
                g.add(u, 17*s, 0, 0, digit-g.get(u, 17*s))
                q = g.run({}, 98, 119, (r, u))
                ok = g.get(q[119], 17*s) == digit
                mixed += ok
                natural += ok and k == 2*a+b
    print('exchanged M, exact two-slice decoding 32/32. remote parity /32 by clamp onset', hit)
    print('exchanged L to 119, natural /16 and enlarged contexts /64', natural, mixed)


if __name__ == '__main__':
    use_beyond_one_step()
    change_visits()
    count_exchanges()
    isolated_core()
