"""Independent exact checks on the h2 packet and on the proposed reader lemma."""
from collections import Counter

from itertools import product
import json

letters = range(4)
origin = (0, 0)
unit = ((-1, 0), (1, 0), (0, -1), (0, 1))
roots = (1, 1j, -1, -1j)


def forward(p, w, e, s, n):
    return (w + e + s + n - p + 2 * (p + w) * (n + e)) % 4


def backward(u, w, e, s, n):
    [p] = [a for a in letters if forward(a, w, e, s, n) == u]
    return p


def local_spectra(rule):
    # DFT with integral Gaussian coordinates, divided only after exact sums.
    tab = {x: rule(*x) for x in product(letters, repeat=5)}
    assert (tab[(1, 0, 0, 0, 1)] - tab[(1, 0, 0, 0, 0)]
            - tab[(0, 0, 0, 0, 1)] + tab[(0, 0, 0, 0, 0)]) % 4
    for i in range(5):
        for x in product(letters, repeat=4):
            assert {tab[x[:i] + (j,) + x[i:]] for j in letters} == set(letters)
    out = {}
    for a in (1, 2, 3):
        freq = {x: roots[(a * y) % 4] for x, y in tab.items()}
        for i in range(5):
            def component(x):
                return sum(freq[x[:i] + (j,) + x[i+1:]] * roots[-x[i]*j % 4]
                           for j in letters)
            freq = {h: component(h) for h in tab}
        out[a] = [(h, int(v.real) // 512) for h, v in freq.items() if v]
        assert all(v.imag == 0 and v.real % 512 == 0 for v in freq.values())
        # Every index in a surviving local coefficient is compulsory.
        assert all(0 not in h for h, _ in out[a])
        assert sum(c*c for _, c in out[a]) == 4
    return out


def add(a, b):
    return a[0]+b[0], a[1]+b[1]


def branches(current, lag, spectrum):
    centers = tuple(current)
    for choice in product(*(spectrum[current[x]] for x in centers)):
        cn, ln, weight = lag.copy(), {}, 1
        for x, (h, w) in zip(centers, choice):
            ln[x] = h[0]
            weight *= w
            for offset, value in zip(unit, h[1:]):
                y = add(x, offset)
                cn[y] = (cn.get(y, 0) + value) % 4
        yield {x: b for x, b in cn.items() if b}, ln, weight


def nonlinear(rule):
    spectrum = local_spectra(rule)
    n1 = n2 = retained = 0
    for a, b in product(letters, repeat=2):
        if a == b == 0:
            continue
        c = {origin: a} if a else {}
        l = {origin: b} if b else {}
        terms = Counter()
        for c1, l1, w1 in branches(c, l, spectrum):
            n1 += 1
            assert c1 and set(l1) == set(c)
            forced = set()
            for direction in unit:
                score = lambda x: x[0]*direction[0] + x[1]*direction[1]
                m = max(map(score, c1))
                if m >= 0:
                    forced.update(add(x, direction) for x in c1 if score(x) == m)
            assert len(forced) >= 2
            for c2, l2, w2 in branches(c1, l1, spectrum):
                n2 += 1
                assert set(l2) == set(c1) and forced <= c2.keys()
                assert len(set(c2) | set(l2)) > 1
                v = tuple(sorted(c2.items())), tuple(sorted(l2.items()))
                terms[v] += (w1*w2) << (6 - len(c) - len(c1))
        assert sum(w*w for w in terms.values()) == 64**2
        retained += sum(1 for w in terms.values() if w)
    return dict(local_counts=[len(spectrum[k]) for k in (1, 2, 3)],
                paired_characters=15, first_branches=n1, second_branches=n2,
                retained_terms=retained)


def geometric_envelope():
    # All current/lag supports in B_1. Allow arbitrary cancellations where
    # inputs collide and arbitrary optional central dependencies.
    ball = unit + (origin,)
    sets = [set(x for x, on in zip(ball, mask) if on)
            for mask in product((0, 1), repeat=5)]
    rays = [(a, b) for a, b in product(range(-2, 3), repeat=2)
            if sorted((abs(a), abs(b)))[1] == 2 and abs(a) != abs(b)]
    n = 0
    for c, l in product(sets, repeat=2):
        if not c:
            continue
        hits = Counter(l)
        hits.update(add(x, d) for x in c for d in unit)
        can = set(hits) | c
        must = {x for x, count in hits.items() if count == 1} - c
        for a, b in rays:
            f = lambda x: a*x[0]+b*x[1]
            m = max(map(f, c))
            if m + 2 <= max(map(f, l), default=-99):
                continue
            e = max(unit, key=f)
            assert max(map(f, can)) == m + 2
            assert all(add(x, e) in must for x in c if f(x) == m)
            n += 1
    return n


def controls():
    # 1D period five, q=5, one impulse on the current slice and zero lag.
    initial = [1, 0, 0, 0, 0]
    differences = {}
    for a in (1, 2):
        new = [(a*(initial[i-1]+initial[(i+1) % 5])-initial[(i+1) % 5]) % 5
               for i in range(5)]
        differences[a] = new
        assert sum(bool(x) for x in new) == a
    periods = {}
    for q in (2, 3, 4):
        seen = set()
        for x in product(range(q), repeat=2):
            y = x
            for k in range(1, 5):
                y = (-y[1] % q, y[0])
                if x == y:
                    seen.add(k)
                    break
            assert y == x
        periods[q] = sorted(seen)
    assert periods == {2: [1, 2], 3: [1, 4], 4: [1, 2, 4]}
    # Uniform closed ring. Toggle an unknown input, then evolve six steps.
    def evolve(pair):
        x, y = pair
        return tuple(x[j-1] ^ x[(j+1) % 5] ^ y[j] for j in range(5)), x
    counts = [Counter(), Counter()]
    for bits in product((0, 1), repeat=10):
        for flip in range(2):
            start = ((bits[0]^flip,) + bits[1:5], bits[5:])
            state = start
            for _ in range(6):
                state = evolve(state)
            counts[flip][state] += 1
            for _ in range(6):
                state = evolve(state[::-1])[::-1]
            assert state == start
    assert counts[0] == counts[1] and len(counts[0]) == 1024
    return dict(difference_vectors=differences, zero_coupling_periods=periods,
                equal_flip_laws=len(counts[0]))


if __name__ == '__main__':
    print(json.dumps(dict(forward=nonlinear(forward), backward=nonlinear(backward),
                          exposed_steps=geometric_envelope(), controls=controls()),
                     sort_keys=True, indent=2))
