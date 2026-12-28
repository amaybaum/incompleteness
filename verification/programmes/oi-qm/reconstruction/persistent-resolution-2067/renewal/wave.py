"""Exact finite cones of the binary cubic update and the correlated preparation.
Standard Python. Bit vectors carry coefficients of every initial basis bit.
"""
from collections import Counter
from itertools import product
from math import comb
from operator import xor
from functools import reduce
import json

H = 9
o = (0, 0, 0)


def require(condition, name):
    if not condition:
        raise AssertionError(name)


def radius(v):
    return sum(map(abs, v))


def near(v):
    for axis, sign in product(range(3), [-1, 1]):
        yield tuple(x + (sign if i == axis else 0) for i, x in enumerate(v))


def parity(items):
    return reduce(xor, items, 0)


def forms():
    cells = [v for v in product(range(-H, H+1), repeat=3) if radius(v) <= H]
    ray = [(i, 0, 0) for i in range(H+1)]
    ordered = ray + sorted(set(cells) - set(ray))
    dim = len(cells)
    initial = {v: (1 << (j+dim), 1 << j) for j, v in enumerate(ordered)}
    # Activation by distance, then advance every two microticks.
    # Retain only sites whose dependency cones fit in the input box.
    pairs = {}
    inside = {}
    views = {}
    ticks = Counter()
    for micro in range(2*H+1):
        changes = {}
        for v in cells:
            age = micro-radius(v)
            if age < 0 or age % 2 or radius(v)+age//2 > H:
                continue
            if age == 0:
                inside[v] = {u for u in near(v) if u in pairs}
                changes[v] = initial[v]
            else:
                t = age//2
                for u in near(v):
                    require(ticks[u] == (t if u in inside[v] else t-1), "clock")
                p, c = pairs[v]
                new = p ^ parity(pairs[u][0 if u in inside[v] else 1] for u in near(v))
                changes[v] = c, new
        for v, pair in changes.items():
            if v in pairs:
                ticks[v] += 1
            pairs[v] = pair
            views[v, ticks[v]] = pair[1]
    # Independent closed formula. Collect paths of adjacency^j at the
    # origin modulo two. Polynomial coefficients follow the binomial rule.
    powers = [{o}]
    for t in range(H):
        power = set()
        for v in powers[t]:
            power.symmetric_difference_update(near(v))
        powers.append(power)

    def polynomial(t, slot):
        return parity(initial[v][slot] for j in range(t//2 + 1)
                      if comb(t-j, j) % 2 for v in powers[t-2*j])

    outputs = [views[o, t] for t in range(H+1)]
    for t, f in enumerate(outputs):
        require(f == polynomial(t, 1) ^ polynomial(t-1, 0), "polynomial")
        for i in range(H+1):
            if i >= t or (i-t) % 2:
                require((f >> i) & 1 == int(i == t), "ray front or phase")
        require((f & 1) == int(t % 2 == 0), "self return")
    for m in [1, 2, 4]:
        shell = [(m*a, m*b, m*c) for a, b, c in near(o)]
        require(outputs[0] ^ outputs[2*m] == parity(views[v, m] for v in shell), "echo")
    return outputs, 2*dim, len(views)


def bit(w, t):
    return (w >> t) & 1


def output(w, f):
    return sum(((w & mask).bit_count() % 2) << t for t, mask in enumerate(f))


def force(w, f, t, wanted):
    if (w & f[t]).bit_count() % 2 != wanted:
        w ^= 1 << t
    return w


def gap(a, b):
    require(sum(a.values()) == sum(b.values()), "common mass")
    return sum((a-b).values())


def quotas(f, fixed):
    events = pairs = 0
    size = 1 << (H+1)
    states = [fixed | w for w in range(size)]
    initial = [output(w, f) for w in states]
    require(len(set(initial)) == size, "triangular bijection")
    # Y1 selects the quota in mixed mode. Deal the four remaining
    # odd outputs to two independent 2-bit thresholds.
    for mode in [1, 2, 3]:
        world, read = [], []
        for x in range(5):
            law, sample = Counter(), Counter()
            for w, y in zip(states, initial):
                k = mode if mode < 3 else 1+bit(y, 1)
                v = [2*bit(y, 3+2*i)+bit(y, 7+2*i) for i in range(k)]
                changed = w
                for i in range(k):
                    changed = force(changed, f, 2*i, int(v[i] < x))
                z = output(changed, f)
                require((w ^ changed).bit_count() <= k, "edit quota")
                require(all(bit(y, j) == bit(z, j) for j in range(1, H+1, 2)), "odd")
                draws = tuple(4*bit(z, 2*i)+v[i] for i in range(k))
                require(all(x <= u < x+4 for u in draws), "uniform support")
                law[changed] += 1
                sample[k, draws] += 1
                events += 1
            for (k, draws), count in sample.items():
                require(count * 4**k * (2 if mode == 3 else 1) == size, "draw weights")
            for w, count in law.items():
                k = mode if mode < 3 else 1+bit(output(w, f), 1)
                require(count == 2**k, "density")
            for a in range(x):
                d = x-a
                common = [size*(4-d)**j//4**j for j in [1, 2]]
                ideal = size-(common[mode-1] if mode < 3 else sum(common)//2)
                require(gap(world[a], law) == ideal == gap(read[a], sample), "tv")
                pairs += 1
            world.append(law)
            read.append(sample)
    return events, pairs


def loader(f, fixed):
    # R beyond 5 produces a visible tie of the first five odd digits.
    # For the tested dyadic settings, tag zero on this tie except at one.
    cases = 0
    for x in range(5):
        direct, mixture = Counter(), Counter()
        for seed in range(1 << (H+1)):
            w = fixed | seed
            y = output(w, f)
            v = 2*bit(y, 1)+bit(y, 3)
            direct[force(w, f, 0, int(v < x))] += 32
            for r in range(1, 7):
                digits = [bit(x, 1), bit(x, 0), 0, 0, 0] if x < 4 else [1]*5
                tag = digits[r-1] if r <= 5 else int(x == 4)
                target = force(w, f, 0, tag)
                for j in range(1, min(r, 5)+1):
                    target = force(target, f, 2*j-1, digits[j-1] ^ int(j == r))
                mixture[target] += 2**(5-min(5, r))
                cases += 1
        require(direct == mixture, "whole ready field")
    return cases


if __name__ == "__main__":
    f, dimensions, updates = forms()
    data = Counter()
    for fixed in [0, sum(1 << i for i in range(H+1, dimensions) if i % 7 in (0, 1, 4))]:
        runs, pairs = quotas(f, fixed)
        data.update(quota=runs, pairs=pairs, loader=loader(f, fixed))
    require(data == dict(quota=30720, pairs=60, loader=61440), "coverage")
    data.update(basis=dimensions, sites_times=updates, echoes=3)
    print(json.dumps(data, sort_keys=True))
