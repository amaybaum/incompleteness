"""Ordinary packet translation, delayed collection, repeated stop and release."""
from collections import defaultdict
from itertools import product
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from checks import WORDS, CODE, GATE, STORE, Grid, station, stripe, install, ordered


def phase(x, t, z):
    j = 3*z-t+1+2*x
    return (1 if (t+1+x) % 2 == 0 else -1)*{0: 1, 2: -2, 4: 2, 6: -1}.get(j, 0)


def profile(word, t, w):
    s, a, b = ordered(word)
    return phase(a, t, s*w+3)+phase(b, t, s*w-3)


def stop(e, s, T):
    for d in (10, 16):
        stripe(e, T+41, s*(d+1), 2)
        stripe(e, T+42, s*d, -1)
        stripe(e, T+45, s*(d+1), -2)
        stripe(e, T+46, s*d, 1)


def repeated():
    g = Grid(72)
    scripts = {}
    for word, delay in product(WORDS, (0, 4)):
        s, a, b = ordered(word)
        e = defaultdict(list)
        station(e, 0, word)
        if delay:
            stop(e, s, 0)
        h = g.run(e, -6, 101)
        scripts[(word, delay)] = h
        for t in range(-6, 102):
            r = g.signed(h[t])
            assert all(-20 <= 3*abs(w)-t <= 16 for w, v in r.items() if v)
            if t >= -1 and (t <= 40 or t >= 45):
                tau = t-delay if t >= 45 else t
                assert all(v == profile(word, tau, w) for w, v in r.items())
        if delay:
            assert h[41] == h[43] == g.blank
            assert g.get(h[42], 12*s) == 2+a and g.get(h[42], 16*s) == 3+b
            assert h[44] == [6*g.unit-y for y in h[42]]
        else:
            for t in range(1, 7):
                for w in range(-12, 13):
                    y = profile(word, t-1, w-1)+profile(word, t-1, w+1)
                    assert (1+y)//3-profile(word, t-2, w) == profile(word, t, w)
    count = 0
    for (word, d), (nxt, f) in product(scripts, repeat=2):
        h1 = scripts[(word, d)]
        h2 = scripts[(nxt, f)]
        e = defaultdict(list)
        station(e, 48, nxt)
        if d:
            stop(e, ordered(word)[0], 0)
            del e[41]
            del e[42]
        if f:
            stop(e, ordered(nxt)[0], 48)
        h = g.run(e, 42, 101, (h1[42], h1[43]))
        for t in range(42, 102):
            assert h[t] == [x+y-3*g.unit for x, y in zip(h1[t], h2[t-48])]
        count += 1
    print('all ordinary / delay-four adjacent launch combinations, full superpositions', count)


def shifted():
    g = Grid(256)
    R = 100
    D = 3*R
    for i, word in enumerate(WORDS):
        s, a, b = ordered(word)
        k = 2*a+b
        for mode in (0, 1):
            e = defaultdict(list)
            # Five prior opposite launches, selected to realign the twenty-tick phase.
            install(e, -246, [(R+z, d) for z, d in STORE], [s])
            stream = {}
            for j in range(-5, 9):
                if not j:
                    item = word
                else:
                    x, y, q = WORDS[(i+j) % 8]
                    if j < 6:
                        q = 1-word[2]
                    item = (x, y, q)
                if mode == 1 and j == 1:
                    item = (*item[:2], word[2])
                station(e, 48*j, item)
                stream[j] = item
            h = g.run(e, -246, D+99)
            assert all(g.get(h[48*j+4], 0) == 4-ordered(w)[1] for j, w in stream.items())
            assert all(g.get(h[48*j+4], 6*ordered(w)[0]) == 4-ordered(w)[2] for j, w in stream.items())
            pair = (g.get(h[D+98], s*(R+16)), g.get(h[D+99], s*(R+17)))
            if mode == 0:
                assert pair == (CODE[k], GATE[k])
            print('shifted trial', word, 'same-way second', mode, 'record gate', *pair,
                  'success', int(pair == (CODE[k], GATE[k])))


if __name__ == '__main__':
    repeated()
    shifted()
