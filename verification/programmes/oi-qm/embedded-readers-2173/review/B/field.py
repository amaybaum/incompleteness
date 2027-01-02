"""#2175 B. Direct recurrence from report tables, no author imports."""
from itertools import product
from fractions import Fraction as Q

import numpy as np


R = 76
K = (1, 3, -3)
M = (1, 3, -4)
N = (1, 3, -2)
L = (1, 3, -1)
T = (29, 33, 41)
x, y = np.array(list(product((0, 1), repeat=2))).T
answers = {29: y, 33: x ^ y, 41: x}

# Initial displacements, late releases, and the alternative first-report pulses.
seed = {
    0: (((-20, -1), (-18, -1), (-16, -1), (-14, 1)), ((-19, -1), (-17, 1))),
    29: (((-20, -2), (-16, -1)), ((-19, -2), (-17, 2), (-15, 1))),
    33: (((-20, -2), (-18, -2), (-16, 1), (-14, 2), (-12, -2)),
         ((-21, 1), (-19, -1), (-17, 1), (-15, 1), (-13, -2))),
    41: (((-20, -1), (-18, -1), (-16, 1), (-14, 1)), ((-19, -2), (-15, -1)))
}
release = {29: ((-15, -2),), 33: ((-19, -2), (-17, -1), (-15, 2)),
           41: ((-19, 1), (-17, 1), (-15, 1))}
first = {29: ((-16, 1), (-14, -2)), 33: ((-22, -2), (-20, 2), (-18, -2), (-16, -1)),
         41: ((-22, 1), (-20, -2))}
commands = {
    29: {26: [(0, 1, -3, 1)],
         29: [(*K, 4)],
         30: [(*N, 4), (0, 3, -1, 4), (1, 0, -1, 4), (1, 3, 0, 4)]},
    33: {30: [(1, 2, -1, -3)],
         31: [(*L, 1)],
         32: [(0, 3, -3, -1)],
         33: [(*K, 4)],
         34: [(*N, 4), (0, 3, -1, -3), (1, 0, -1, -2), (1, 3, 0, -1)]},
    41: {39: [(0, 3, -2, -1), (1, 2, -2, 3)],
         40: [(0, 3, -3, 3), (1, 0, -3, -3), (1, 2, -3, -3), (*M, -2),
              (2, 3, -3, 3), (*N, -1)],
         41: [(*K, 4), (2, 3, -2, -1), (1, 2, -2, 2)],
         42: [(*N, 3), (1, 2, -1, 3), (1, 3, 0, -2)]}
}
expected = {29: ("3434", "6727", "6322", "0717", "0706", "7160", "1275"),
            33: ("4334", "3045", "1044", "3335", "6006", "4325", "7455"),
            41: ("4433", "1125", "4225", "1116", "6701", "4432", "2333")}


def idx(p):
    i, j, w = p
    return (Ellipsis, R + w, i, j)


def text(digits):
    return "".join(str(v) for v in digits)


def step(a, b):
    # Open axial direction, fixed quiet end planes. Periodic transverse directions.
    c = np.full_like(b, 3)
    h = b[:, 1:-1]
    total = 1 + b[:, :-2] + b[:, 2:]
    for axis in (2, 3):
        lateral = h.swapaxes(axis, -1)
        z = total.swapaxes(axis, -1)
        z[..., 1:] += lateral[..., :-1]
        z[..., :-1] += lateral[..., 1:]
        z[..., 0] += lateral[..., -1]
        z[..., -1] += lateral[..., 0]
    c[:, 1:-1] = (total // 3 - a[:, 1:-1]) % 8
    assert np.all(c[:, [1, -2]] == 3)
    return c


def add(c, p, v, repeat=False):
    i, j, w = p
    a = c[:, w + R, i::4, j::4] if repeat else c[:, w + R, i:i + 1, j:j + 1]
    a[:] = (a + np.array(v).reshape(-1, 1, 1)) % 8


def stripe(c, pairs, plane=0):
    for w, v in pairs:
        for j in range(4):
            add(c, ((plane - j) % 4, j, w), (-1)**j * v, True)


def station(c, t, a, b, steer=1, center=0, plane=0):
    if t in (-4, 0):
        for w in (-4, -2, 2, 4):
            stripe(c, [(center + w, 1 if t == -4 else (1 if w in (-4, 2) else -1) * steer)], plane)
    if t == -3:
        stripe(c, [(center - 3, 1 - a), (center + 3, 1 - b)], plane)


def apply(c, q, t, repeat=False):
    for i, j, w, d in commands.get(q, {}).get(t, []):
        add(c, (i, j, w), d, repeat)


def run(pre=None, post=None, one=None, detect=None, delay=0, upcoming=None,
        n=4, tile=True, repeat=True, end=48, pulse_delay=0):
    h = {u: np.full((4, 2 * R + 1, n, n), 3, dtype=np.int16) for u in (-8, -7)}
    if pre is not None:
        for t in (-8, -7):
            stripe(h[t], seed[pre][t + 8])
    for t in range(-6, end + 1):
        c = step(h[t-2], h[t-1])
        if t == -6:
            add(c, (2, 2, 0), -1, tile)
        station(c, t, x, y)
        if t == 1 and post:
            stripe(c, release[post])
        if t == 2 + pulse_delay and one:
            stripe(c, first[one])
        apply(c, detect, t - delay, repeat)
        if upcoming:
            station(c, t - 48, *upcoming)
        h[t] = c
    return h


def terminal(trace, t, clamp=None):
    rows = []
    for z in (3, 4):
        a, b = trace[t-1], trace[t].copy()
        b[idx(K)] = z
        for u in range(t + 1, 49):
            a, b = b, step(a, b)
            if clamp is not None and u >= clamp:
                b[idx(K)] = 3
        rows.append(text(b[idx(M)]))
    return tuple(rows)


def exchange(h, q):
    assert all(text(h[t][idx(N)]) == "3333" for t in (q - 1, q))
    assert text((h[q][idx(K)] + 4) % 8) == expected[q][0]
    assert text(h[q+1][idx(N)]) == expected[q][4]
    assert text(h[q+2][idx(L)]) == expected[q][5]
    for z in (3, 4):
        current = h[q].copy()
        current[idx(K)] = (z + 4) % 8
        written = step(h[q-1], current)
        apply(written, q, q+1)
        assert set(written[idx(N)]) <= ({0, 1} if z == 3 else {6, 7})
        assert np.all((step(current, written)[idx(L)] < 4) == ((z == 4) == (q == 29)))
        current[idx(K)] = written[idx(K)] = 3
        for value in (0, 1, 6, 7):
            written[idx(N)] = value
            assert np.all((step(current, written)[idx(L)] < 4) == ((value >= 6) == (q == 29)))


def actuator(top, p, q, deadline):
    # Each pair of distinct hypotheses must be separated by at least one observation.
    # Its minimum radius is the distance of the nearest differing observation.
    ix = np.indices((2 * R + 1, 4, 4))
    i, j, w = p
    distance = abs(ix[0] - R - w)
    for axis, center in ((1, i), (2, j)):
        d = abs(ix[axis] - center)
        distance += np.minimum(d, 4-d)
    out = []
    for causal in (False, True):
        best = np.full((2, 4, 4), 999)
        single = 999
        for t in range(deadline):
            d = distance.copy()
            if causal:
                d[(d > deadline-t) | ((deadline-t-d) % 2 != 0)] = 999
            own = top[q][t]
            alt = np.array([top[v][t] for v in T if v != q])
            diff = own[None, :, None] != alt[:, None, :]
            best = np.minimum(best, np.where(diff, d, 999).min(axis=(3, 4, 5)))
            single = min(single, np.where(diff.all(axis=(0, 1, 2)), d, 999).min())
        if q == 29:
            assert np.all(np.diagonal(best, axis1=1, axis2=2) >= 3)
        out.extend(map(int, [best.max(), single]))
    print("actuator", p, deadline, "min pooled, min single, then within backward cone", *out)
    return out[0]


def clock(h, t):
    out = []
    for delay in (-1, 1):
        slip = run(detect=t, delay=delay, end=t+3)
        out.append(text(slip[t+2][idx(L)]))
    assert out[0] == out[1]
    bits = answers[t]
    natural = h[t+2][idx(L)] < 4
    slipped = np.array([int(v) < 4 for v in out[0]])
    assert np.array_equal(bits, natural)
    # Score on labels when the slip happens exactly for flipped loads.
    return Q(17, 20) + Q(3 * int(np.sum(slipped[::-1] == bits)), 80)


def nearby(p):
    i, j, w = p
    return [((i+s) % 4, j, w) for s in (1, -1)] + [
            (i, (j+s) % 4, w) for s in (1, -1)] + [(i, j, w+s) for s in (1, -1)]


def limits(h):
    # Can one neighbor take a constant digit at 32 given only additions at 31,32?
    plain = run()
    rows = []
    for p in nearby(K):
        offset = 1 + sum(plain[31][idx(u)] for u in nearby(p)) - 3 * plain[30][idx(p)]
        rows.append(text(offset % 8))
        assert any((a - b) % 8 == 4 for a, b in product(offset, repeat=2))
    print("blank obstruction, residues", *rows)

    # Can one neighbor at 49 distinguish all the parity symbols at M?
    differences = []
    for z in (3, 4):
        a, b = h[32], h[33].copy()
        b[idx(K)] = z
        for _ in range(34, 49):
            a, b = b, step(a, b)
        offsets = []
        for p in nearby(M):
            v = sum(b[idx(u)] for u in nearby(p) if u != M)
            offsets.append((1 + v - 3 * a[idx(p)]) % 2)
        differences.append(offsets)
    for row in np.concatenate(differences, axis=1):
        assert set(row) == {0, 1}
    # Attempt all opposite-parity residue pairs, a relaxation of fixed offsets.
    cases = 0
    for shift, even, odd in product(range(8), range(0, 24, 2), range(1, 24, 2)):
        def outputs(symbols):
            return {((v + (m + shift) % 8) // 3) % 8 for v in (even, odd) for m in symbols}
        assert outputs((0, 1, 4)) & outputs((3, 5))
        cases += 1
    print("parity transfer collisions in every pair, count", cases)


def recombine(h, t):
    # Change a single current parent of L between two loads, keeping N fixed.
    a, b = h[t].copy(), h[t+1].copy()
    a[idx(K)] = b[idx(K)] = 3
    b[idx(N)] = 0
    before = int(step(a, b)[idx(L)][0])
    z = b[idx((0, 3, -1))]
    old = int(z[0])
    z[0] = z[1]
    after = int(step(a, b)[idx(L)][0])
    assert (before < 4) == (t != 29)
    assert (after < 4) == (t == 29)
    print("load 00, N=0. Parent", old, "to", int(z[0]), "L", before, "to", after)


def weak():
    for p, s in product((0, 1), repeat=2):
        h = {-52: np.full((4, 2 * R + 1, 4, 4), 3, np.int16)}
        h[-51] = h[-52]
        O = (0, 0, 0)
        for t in range(-50, 12):
            b = step(h[t-2], h[t-1])
            station(b, t+46, p, 0, 1, -20, 2)
            station(b, t+46, 1, s, -1, 20, 2)
            if t == -8:
                add(b, (1, 3, 0), 1)
            if t == -7:
                add(b, (1, 2, 0), -1)
            station(b, t, x, y, 0)
            h[t] = b
        assert [text(h[t][idx(O)]) for t in (4, 6, 10)] == ["4433", "3232", "4232"]
        c = h[4].copy()
        add(c, (0, 3, -1), -1)
        for z in (3, 4):
            c[idx(O)] = z
            assert np.all(step(h[3], c)[idx((0, 3, 0))] == z)
    print("W passive and translated copy at 5 pass all spares")


def first_clock():
    for t in T:
        for delay in (-1, 0, 1):
            history = run(one=t, pulse_delay=delay, end=49)
            for off in (-1, 0, 1):
                observed = history[48+off][idx(M)]
                predicted = np.array([(str(v) in expected[t][2]) == (t != 29) for v in observed])
                good = sum(17 * int(a == b) + 3 * int(a == c)
                           for a, b, c in zip(answers[t], predicted, predicted[::-1]))
                target = {29: 68, 33: 80, 41: 68}[t] if not delay else (12 if t == 41 else 40)
                assert good == (40 if off else target)
    print("first-report command and observation offsets pass all 27 cases")


def check():
    plain = run()
    common = run(pre=0)
    pulse = {q: run(pre=q) for q in T}
    weak()
    first_clock()
    limits(pulse[33])
    for q, times in zip(T, [(4,), (9,), (5, 6)]):
        h = pulse[q]
        late = run(pre=0, post=q)
        assert all(np.array_equal(common[t], late[t]) for t in range(-8, 1))
        assert all(np.array_equal(late[t], h[t]) for t in range(49))
        assert np.array_equal(h[-1][:, R-14:R+15], common[-1][:, R-14:R+15])
        marker = (0, 0, -15)
        print("setting", q, "old, current, marker", *[text(h[t][idx(marker)]) for t in (-1, 0, 1)])
        for baseline in (h, run(one=q)):
            assert all(np.array_equal(baseline[t][idx(K)], plain[t][idx(K)])
                       for t in range(-8, q+1))
            assert text(baseline[q][idx(K)]) == expected[q][0]
            assert text(baseline[48][idx(M)]) == expected[q][1]
            assert terminal(baseline, q) == expected[q][2:4]
        good = []
        for u in range(q+1, 49):
            a, b = terminal(h, q, u)
            code = set(expected[q][2])
            if set(a) <= code and not set(b) & code:
                good.append(u)
        print("pulse-only M with K forced to 3, successful starts", *good)
        start = min(commands[q])
        actual = tuple(actuator(pulse, (i, j, w), q, start) for i, j, w, _ in commands[q][start])
        assert actual == times
        assert sum(map(len, commands[q].values())) == {29: 6, 33: 8, 41: 14}[q]
        isolated = run(detect=q)
        matched = run(pre=q, detect=q)
        exchange(isolated, q)
        exchange(matched, q)
        recombine(matched, q)
        assert text(matched[48][idx(M)]) == expected[q][6]
        slip = clock(isolated, q)
        assert slip == {29: Q(77, 80), 33: Q(37, 40), 41: Q(17, 20)}[q]
        print("exchanges 32/32 isolated and matched. M after detector", expected[q][6], "slip on flip", slip)
        widths = []
        for a, b in ((True, True), (True, False), (False, False)):
            d = run(detect=q, n=8, tile=a, repeat=b, end=q+2)
            widths.append(int(np.sum((d[q+2][idx(L)] < 4) == answers[q])))
        reuse = 0
        for a, b, side in product((0, 1), (0, 1), (1, -1)):
            d = run(detect=q, upcoming=(a, b, side), end=52)
            reuse += int(np.sum(d[52][idx((0, 0, 0))] == 4-(a if side > 0 else b)))
        print("8x8 natural, periodic, one detector, one detector and defect", *widths, "next good", reuse)
        assert widths == {29: [4, 2, 3], 33: [4, 3, 3], 41: [4, 2, 1]}[q]
        assert reuse == {29: 13, 33: 2, 41: 9}[q]


if __name__ == "__main__":
    assert __debug__
    check()
