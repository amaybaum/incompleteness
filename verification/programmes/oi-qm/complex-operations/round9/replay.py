"""Binary cubic lattice. Exact starts and checks for the physical reader."""
from collections import Counter
from functools import lru_cache
from itertools import product
import json

C, D = (0, 0, 0), (0, 0, -1)
A, B = (-1, -1, 0), (1, 1, 0)
Y, G, E = (0, 0, 1), (0, 0, 2), (0, 0, 3)
BITS = list(product(range(2), repeat=2))
COMMANDS = {
    'X': (38, -1, -1), 'P': (38, 1, 1),
    'AND': (40, -1, 1), 'XOR': (36, -1, 1)
}
MEM = list(product(range(-1, 2), range(-1, 2), (-1, 0)))


@lru_cache(None)
def near(q):
    i, j, k = q
    return ((i-1, j, k), (i+1, j, k), (i, j-1, k),
            (i, j+1, k), (i, j, k-1), (i, j, k+1))


def step(old, now, additive=False):
    counts = Counter(w for q in now for w in near(q))
    return old ^ {w for w, n in counts.items()
                  if (n % 2 if additive else n in (2, 3, 4))}


def gather(old, now):
    # Recalculate from the six neighbours at each candidate destination.
    sites = {(i+a, j+b, k+c) for i, j, k in now
             for a, b, c in OFF}
    out = set()
    for i, j, k in sites | old:
        n = sum((i-a, j-b, k-c) in now for a, b, c in OFF)
        if ((n+1)//3 - int((i, j, k) in old)) % 2:
            out.add((i, j, k))
    return out


OFF = [v for v in product(range(-1, 2), repeat=3) if sum(map(abs, v)) == 1]


def core(x, p):
    return {D}, {C} | ({A} if x else set()) | ({B} if p else set())


def core_check(x, p):
    old, now = core(x, p)
    hist = {-1: old, 0: now}
    period = None
    for t in range(1, 49):
        nxt = step(old, now)
        assert nxt == gather(old, now) and nxt <= set(MEM)
        old, now = now, nxt
        hist[t] = now
        if (old, now) == core(x, p) and period is None:
            period = t
    assert (old, now) == core(x, p)
    assert not ({A, B} & (hist[1] | hist[2]))
    for i, j, value in [(-1, 0, x), (0, -1, x), (1, 0, p), (0, 1, p)]:
        assert ((i, j, 0) in hist[1]) == value
        assert ((i, j, -1) in hist[2]) == value
    assert (C in hist[2]) == (x == p)
    return period, hist


def line(z, a, b, t, arrival, radius):
    return {(i, b*(t-arrival-a*i), z) for i in range(-radius, radius+1)}


def waves(name, enable, t, r, adverse=False):
    arrival, a, b = COMMANDS[name]
    z = 2
    direction = -1
    if adverse:
        arrival = 19 if name == 'XOR' else 17
        z = -3
        direction = 1
    w = line(z, a, b, t, arrival, r)
    if enable:
        w |= line(3 if not adverse else -4, direction*a, direction*b, t,
                  43 if not adverse else 22, r)
    return w


def expected(x, p, name):
    return {'X': x, 'P': p, 'AND': x*p, 'XOR': x ^ p}[name]


def final_check(h, answer, enable):
    assert (Y in h[43]) == answer and (E in h[43]) == enable
    assert G not in h[42] and not ((set(near(G)) - {Y, E}) & h[43])
    assert (G in h[44]) == answer*enable
    # One-tick counterfactuals. None enters a normal run.
    for y, e in BITS:
        now = (h[43] - {Y, E}) | ({Y} if y else set()) | ({E} if e else set())
        assert (G in step(h[42], now)) == y*e


def full_run(x, p, name, enable, delay, hist):
    # Shift time labels so that the final action is always indexed by 44.
    r = 46 + delay
    old, now = core(x, p)
    old |= waves(name, enable, -1-delay, r)
    now |= waves(name, enable, -delay, r)
    initial = old, now
    h = {}
    for t in range(1-delay, 45):
        old, now = now, step(old, now)
        if t <= 33:
            assert now & set(MEM) == hist[t % 48]
        if t >= 42:
            h[t] = now
    final_check(h, expected(x, p, name), enable)
    for _ in range(44+delay):
        old, now = step(now, old), old
    assert (old, now) == initial
    return h


def tail(hist, name, enable):
    # Infinite-line proof needs only the last 13 steps in a finite cone.
    h = {t: hist[t] | waves(name, enable, t, 16) for t in (30, 31)}
    for t in range(32, 45):
        h[t] = gather(h[t-2], h[t-1])
    return h


def joint(x, p):
    old, now = core(x, p)
    for t, s in [(-1, old), (0, now)]:
        s.update(line(-3, 1, -1, t, 3, 8))
    for _ in range(3):
        old, now = now, step(old, now)
    assert ((-1, 0, -2) in now) == x and ((0, 1, -2) in now) == p
    for u, v in BITS:
        alt = (old - {(-1, 0, -1), (0, 1, -1)})
        if u:
            alt.add((-1, 0, -1))
        if v:
            alt.add((0, 1, -1))
        # At tick two these are the two input neighbours of the tick-three outputs.
        prior = step(now, old)
        reply = step(prior, alt)
        assert ((-1, 0, -2) in reply) == u and ((0, 1, -2) in reply) == v


def negative_control(x, p):
    old, now = core(x, p)
    old |= waves('XOR', 1, -1, 25, True)
    now |= waves('XOR', 1, 0, 25, True)
    for _ in range(22):
        old, now = now, step(old, now)
    assert ((0, 0, -2) in now) == x ^ p
    return int((0, 0, -3) in step(old, now))


def faults(hist, x, p):
    failures = []
    for q in MEM:
        t = 2 if sum(q) % 2 == 0 else 1
        a, b = hist[1], hist[2]
        if t == 1:
            a = a ^ {q}
        else:
            b = b ^ {q}
        for _ in range(28):
            a, b = b, step(a, b)
        a |= waves('XOR', 1, 29, 18)
        b |= waves('XOR', 1, 30, 18)
        for _ in range(14):
            a, b = b, step(a, b)
        failures.append(int((G in b) != (x ^ p)))
    return sum(failures)


def main():
    assert __debug__
    periods, failure_counts, rejected = [], [], []
    for x, p in BITS:
        period, hist = core_check(x, p)
        periods.append(period)
        joint(x, p)
        failure_counts.append(faults(hist, x, p))
        rejected.append(negative_control(x, p))
        a, b = set(), core(x, p)[1] - {C}
        first = step(a, b, True)
        third = step(first, step(b, first, True), True)
        assert ((-1, 0, 0) in first) == x and ((1, 0, 0) in first) == p
        assert ((1, 0, 0) in third) == x ^ p
        for name, enable in product(COMMANDS, range(2)):
            ref = tail(hist, name, enable)
            final_check(ref, expected(x, p, name), enable)
            for delay in (0, 48):
                h = full_run(x, p, name, enable, delay, hist)
                for t in range(42, 45):
                    for q in near(G) + (G,):
                        assert (q in h[t]) == (q in ref[t])
    assert periods == [2, 12, 12, 16] and rejected == [0, 1, 1, 1]
    best = max(sum((f[2*x+p] ^ g[s]) == (x, p)[s] for x, p in BITS for s in range(2))
               for f in product(range(2), repeat=4) for g in BITS)
    assert best == 6
    print(json.dumps(dict(periods=periods, joint=4, joint_edits=16, tail_checks=32,
                          full_reversals=64, gate_edits=256, additive_best_of_8=best,
                          bad_gate=rejected, wrong_xor_after_one_flip=failure_counts),
                     sort_keys=True))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    main()
