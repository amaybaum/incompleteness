"""Exact binary cubic experiments. Python 3.10+, no packages."""
from collections import Counter
from functools import cache
from itertools import product
import json

FOUR = list(product((0, 1), repeat=4))
TWO = list(product((0, 1), repeat=2))
DATA = [(-2, 0, 0), (2, 0, 0), (-2, 1, 1), (2, 1, 1)]
PORTS = [(-1, 0, 0), (1, 0, 0), (-1, 1, 1), (1, 1, 1)]
SWITCH = [(0, -1, 0), (0, 1, 2)]
BIAS = {(-2, 2, 0), (2, -1, 1)}
CONTACT = {(-2, 2, 1), (-2, -1, 0), (-2, 0, -1),
           (2, -1, 0), (2, 2, 1), (2, 1, 2)}
READER = {(0, 1, 0), (-1, 2, 2), (-1, -1, -1), (-1, -1, 1),
          (-1, 2, 0), (-1, 0, 2), (1, -2, 0), (1, -1, 1),
          (1, 0, 2), (1, 1, -1)}
EXTRA = {(-1, -2, 0), (1, 2, 0)}


@cache
def neighbours(q):
    x, y, z = q
    return ((x-1, y, z), (x+1, y, z), (x, y-1, z),
            (x, y+1, z), (x, y, z-1), (x, y, z+1))


def step(old, now, rounded=True):
    counts = Counter(q for v in now for q in neighbours(v))
    return old ^ {q for q, n in counts.items()
                  if (n in (2, 3, 4) if rounded else n % 2)}


def read(cells, sites):
    return tuple(int(q in cells) for q in sites)


def setup(bits, choices, toggle):
    old = CONTACT | READER | {v for v, b in zip(SWITCH, choices) if b}
    now = BIAS | {v for v, b in zip(DATA, bits) if b}
    return {-1: old ^ toggle, 0: now}


def run(bits, choices, toggle, end):
    h = setup(bits, choices, toggle)
    for t in range(1, end+1):
        h[t] = step(h[t-2], h[t-1])
    return h


def backward_check(h, end):
    # Second calculation by recursive evaluation of the past cone.
    @cache
    def value(t, x, y, z):
        if t <= 0:
            return int((x, y, z) in h[t])
        n = sum(value(t-1, x+a, y+b, z+c)
                for a, b, c in product(range(-1, 2), repeat=3)
                if abs(a)+abs(b)+abs(c) == 1)
        return ((n+1)//3 - value(t-2, x, y, z)) % 2

    for t in range(1, end+1):
        for q in PORTS + DATA:
            assert value(t, *q) == int(q in h[t])
    value.cache_clear()
    u, v = h[end], h[end-1]
    for t in range(end, 0, -1):
        u, v = v, step(u, v)
        assert v == h[t-2]
    assert (u, v) == (h[0], h[-1])


def physical(bits):
    x, p, u, v = bits
    return 1-x, p ^ v, x ^ u, 1-v


def signature(h, t):
    return tuple(read(h[j], PORTS) for j in range(1, t+1))


def rounded_test():
    histories = {}
    for a, b in TWO:
        rows = []
        for bits in FOUR:
            h = run(bits, (a, b), set(), 7)
            backward_check(h, 7)
            assert read(h[2], DATA) == physical(bits)
            assert read(h[1], PORTS) == read(h[2], PORTS) == (0,)*4
            assert read(h[2], [(0, 0, 0), (0, 1, 1)]) == (a, b)
            assert [sum(q in h[2] for q in neighbours(k) if q[0] == k[0])
                    for k in PORTS] == [4, 3, 4, 3]
            x, p, u, v = bits
            r = read(h[3], PORTS)
            assert r == (x if not a else 0, 1-(p ^ v) if a else 1,
                         1-(x ^ u) if not b else 0, v if b else 1)
            if (a, b) == (1, 0):
                assert (1 ^ r[2] ^ u, 1 ^ r[1] ^ v) == (x, p)
            rows.append(h)
        counts = [len({signature(h, t) for h in rows}) for t in (3, 5, 7)]
        assert counts[0] == 4
        histories[str(a)+str(b)] = counts
    assert histories == {'00': [4, 4, 7], '01': [4, 12, 16],
                         '10': [4, 12, 16], '11': [4, 8, 12]}
    for bits in FOUR:
        h = run(bits, (1, 0), EXTRA, 3)
        backward_check(h, 3)
        assert read(h[2], DATA) == physical(bits)
        assert read(h[3], PORTS) == tuple(1-i for i in physical(bits))
    return histories


def single_changes():
    # All old-slice sites that can affect a tick-three port.
    sites = {q for k in PORTS for m in neighbours(k) for q in neighbours(m)}
    kept = full = 0
    for ab, s in product(TWO, sorted(sites)):
        runs = [run(bits, ab, {s}, 3) for bits in FOUR]
        if all(read(h[2], DATA) == physical(bits) for h, bits in zip(runs, FOUR)):
            kept += 1
            full += int(len({signature(h, 3) for h in runs}) == 16)
    assert len(sites) == 46 and full == 0
    return dict(sites=len(sites), trials=len(sites)*4, retained=kept, injective=full)


def selected_test():
    a, b = (0, 0, 0), (1, 0, 0)
    outer = [(-1, 0, 0), (2, 0, 0)]
    for x, p, u, v in FOUR:
        old = {k for k, d in ((a, p), (b, u)) if d}
        now = {k for k, d in ((a, x), (b, v)) if d}
        one = step(old, now, False)
        two = step(now, one, False)
        assert read(now, [a]) + read(one, [a, b]) + read(now, [b]) == (x, p^v, u^x, v)
        assert read(one, outer) == (x, v)
        assert read(two, outer) == (p ^ v, u ^ x)


def exterior_test():
    # One pair in isolation. Other exterior settings enter only as known offsets.
    for s, left, right in product(range(2), repeat=3):
        rows = set()
        for x, p in TWO:
            now = {(-1, 1, 0)}
            now |= {q for q, bit in zip([DATA[0], DATA[1], (0, 0, 0)], (x, p, s)) if bit}
            old = {q for q, bit in zip(PORTS[:2], (left, right)) if bit}
            r = read(step(old, now), PORTS[:2])
            assert r == (left ^ (x if not s else 1), right ^ (p if s else 0))
            rows.add(r)
        assert len(rows) == 2


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without optimization')
    selected_test()
    exterior_test()
    print(json.dumps(dict(selected=16, exterior=32, port_histories_3_5_7=rounded_test(),
                          single_changes=single_changes(), known_partner=16,
                          two_changes=16, reversed_and_recomputed=80), sort_keys=True))
