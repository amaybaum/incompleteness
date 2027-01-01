"""Independent finite opposition controls for WP-2. No file access."""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb


def parity(x):
    return x.bit_count() & 1


def words(n):
    return tuple(product((0, 1), repeat=n))


def disturbed_copy():
    # Drop preservation of the pairing alone. Include every blank value
    # when checking invertibility. Test delivery on the specified starts.
    def gate(x, y, q, h):
        return (1 ^ x, y ^ h, q ^ y, h)
    assert len({gate(*row) for row in words(4)}) == 16
    for x, y, h in words(3):
        a, b, c, _ = gate(x, y, 0, h)
        assert (a, b) != (x, y)
        assert (a ^ 1, c) == (x, y)
        assert gate(x, y, 0, 1-h)[1] != b
        assert gate(x, 1-y, 0, h)[2] != c
    print("Disturbed affine copy, invertible starts and supported deliveries", 16, 8)


def late_switch():
    # The committed exterior pair meets a physical request controlling an
    # exchange of its slots. Two ordinary reciprocal copies follow.
    images = set()
    count = 0
    for x, y, r, left, u, right, v in words(7):
        ready = left == right == 0
        change = r & (x ^ y)
        q, p = x ^ change, y ^ change
        left, p = left ^ q, p ^ u
        right, p = right ^ q, p ^ v
        images.add((q, p, r, left, u, right, v))
        if ready:
            assert left == right == (y if r else x)
            count += 1
    assert len(images) == 128 and count == 32
    print("Late controlled exchange, distinct outputs and two-port hits",
          len(images), count)


def six():
    # Every mixed six-set in the last possible six-digit obstruction.
    hist = Counter()
    for a, b, c, d, e in combinations(range(32), 5):
        f = a ^ b ^ c ^ d ^ e
        if f <= e:
            continue
        rows = [0] * 5
        for x in (a, b, c, d, e, f):
            for i in range(5):
                if x >> i & 1:
                    rows[i] ^= x
        assert all(not (row >> i & 1) for i, row in enumerate(rows))
        null = sum(all(not parity(row & u) for row in rows) for u in range(32))
        hist[6 - null.bit_length()] += 1
    assert set(hist) == {4}
    print("Six mixed points of zero binary sum, polar ranks", sorted(hist.items()))


def fixed(weights):
    def cost(step):
        return sum(min(w, weights[x ^ step]) for x, w in enumerate(weights)) // 2
    return min((cost(d), d) for d in range(1, len(weights)))


def seven():
    # Transcribed programme only, indexed from 1 as in StockSurvey.rows.
    commands = (
        0, 65, 1, 9, 6, 8, 6, 3, 8, 2, 2, 18, 17, 2, 16, 1,
        16, 16, 24, 24, 20, 16, 4, 2, 2, 1, 16, 16, 5, 4, 4, 20,
        2, 32, 32, 2, 32, 8, 32, 8, 32, 4, 4, 32, 2, 32, 4, 32,
        32, 1, 32, 2, 32, 1, 32, 1, 32, 1, 32, 1, 16, 16, 32, 4)
    support = set()
    for a, b in product(range(8), repeat=2):
        i, j = sorted((a.bit_count(), b.bit_count()))
        base = a + 8 * b
        if (i, j) in {(1, 2), (2, 2)}:
            support.update((base, base + 64))
        if (i, j) in {(0, 0), (0, 3), (1, 3), (3, 3)}:
            support.add(base)
    assert len(support) == 64
    hist = Counter(sum(parity(x & h) for x in support) for h in range(1, 128))
    assert min(abs(k - 32) for k in hist) == 1
    print("Seven digits, counts on the high side of all first tests", sorted(hist.items()))

    # Maintain pivots for retired reports. Reduce each requested row by
    # the actual exposed linear forms. Every pivot correction is public.
    def machine(z):
        live = 127
        pivot_log = []
        node = 1
        while node < 64:
            row = commands[node]
            offset = 0
            for pivot, form, value in pivot_log:
                if row & pivot:
                    row ^= form
                    offset ^= value
            assert row and (live & row) == row
            pivot = row & -row
            # p_pivot receives each other indicated p. Every live q is 0.
            bit = int(bool(z & pivot))
            for i in range(7):
                if (row ^ pivot) >> i & 1:
                    bit ^= (z >> i) & 1
            pivot_log.append((pivot, row, bit))
            live ^= pivot
            assert bit ^ offset == parity(z & commands[node])
            node = 2 * node + (bit ^ offset)
        assert live.bit_count() == 1
        return node, int(bool(live & z))

    records = {z: machine(z) for z in range(128)}
    assert len(set(records.values())) == 128
    bad = sorted(z for z in support
                 if sum(records[a][0] == records[z][0] for a in support) == 2)
    assert bad == [78, 110]
    for fair in (False, True):
        w = [int(z in support) for z in range(128)]
        if fair:
            w[0] += 8
            for z in support:
                if z >= 64 and z.bit_count() == 4:
                    w[z] += 1
            assert sum(w) == 90
            assert all(sum(w[z] for z in support if z >> j & 1) == 45
                       for j in range(7))
        # Decode from the actual leaf, X and masked Y for every old pair.
        posterior = defaultdict(Counter)
        for z, (leaf, p) in records.items():
            for x, y in words(2):
                posterior[leaf, x, y ^ p][y] += w[z]
        misses = sum(min(c[0], c[1]) for c in posterior.values())
        assert misses == 4
        count, step = fixed(w)
        assert count == 15 and sum(sorted(w)[:64]) == 0
        print("Seven digits, total, fixed units, first best shift, adaptive loss, bad line",
              sum(w), count, step, Q(misses, 4 * sum(w)), bad)


def markov():
    for n in range(2, 9):
        weights = []
        for history in words(n):
            repeats = sum(a == b for a, b in zip(history, history[1:]))
            weights.append(3 ** repeats)
        size = len(weights) // 2
        risk = Q(sum(map(min, weights[:size], weights[size:])), sum(weights))
        assert risk == Q(1, 4)
        units = fixed(weights)[0]
        assert units == sum(sorted(weights)[:size])
        expected = sum(comb(n - 1, i) * 3 ** (n - 1 - i) *
                       (int(2 * i >= n - 1) + int(2 * i > n - 1)) for i in range(n))
        assert units == expected
        if n % 2 == 0:
            print("Markov size, fixed paired loss and first disturbance loss",
                  n, Q(units, sum(weights)), risk)


def votes():
    full = 255
    target = 0
    columns = [0, 0, 0]
    for j, (x, y, r) in enumerate(words(3)):
        target |= (y if r else x) << j
        for k, a in enumerate((x, y, r)):
            columns[k] |= a << j
    x, y, r = columns
    affine = {0}
    for c in columns + [full]:
        affine |= {a ^ c for a in affine}

    def serves(effects, want, wins):
        for i in range(8):
            bit = 1 << i
            if wins & bit:
                forbidden = wins & (~want if want & bit else want)
                if not any(e & bit and not e & forbidden for e in effects):
                    return False
        return True

    perfect = [f for f in range(256) if serves(affine, f, full)]
    assert set(perfect) == affine
    larger = affine | {a ^ (x & y) for a in affine}
    for effects in (affine, larger):
        best = max(w.bit_count() for w in range(256) if serves(effects, target, w))
        assert best == 6
        print("Available effects, best exclusive wins of eight", len(effects), best)
    lamps = (x, x ^ r, y, full ^ y ^ r)
    for j in range(8):
        assert sum((m ^ target) >> j & 1 for m in lamps) == 1
    assert not serves(affine, target, full)
    majority = (lamps[0] & lamps[1]) | (lamps[0] & lamps[2]) | (lamps[1] & lamps[2])
    assert majority == target
    print("Perfect tables", len(perfect), "whole pattern majority wins",
          (full ^ majority ^ target).bit_count())


def waves():
    # Use all first-arrival paths in the cubic scalar field.
    def reaches(p, end, t):
        x, y, z = (abs(i - j) for i, j in zip(p, end))
        assert x + y + z >= t
        return int(x + y + z == t and (comb(t, x) * comb(t - x, y)) % 2 == 1)

    T = 32
    L = T + 6
    data = [(0, 0, 0), (0, 8, 0), (0, 4, 8)]
    for mask, (x, y, z) in enumerate(((L+1, 0, 0), (L, 0, 0), (L, 8, 0),
                                      (L-4, 4, 0), (L, 4, 8), (T, 0, 6),
                                      (T, 8, 6), (T, 4, 2))):
        for b, side, delay in product((0, 1), (-1, 1), (0, 1)):
            end = (side * (x + delay), y, z)
            got = sum(reaches(start, end, L + delay) << i for i, start in enumerate(data))
            bias = reaches(((2 * b - 1) * x, y, z + L), end, L + delay)
            assert got == mask and bias == (b ^ (side < 0))
            if delay:
                pulse = ((2 * b - 1) * x, y, z + L)
                for axis, sign in product(range(3), (-1, 1)):
                    previous = list(end)
                    previous[axis] += sign
                    if tuple(previous) != (side * x, y, z):
                        assert not any(reaches(p, previous, L) for p in data + [pulse])
    print("Affine action and relay, T", T, "all 16 signed tables")


def first_contact():
    # Extend the switch check to four slots and five latch observations.
    # Compute actual record fibres of a concrete timetable with no abstentions.
    for shared, announce, renew in words(3):
        records = defaultdict(Counter)
        for kicks, flags in product(words(4), repeat=2):
            if shared and len(set(kicks)) != 1:
                continue
            t = 0
            if announce and not shared:
                while t < 2 and not flags[t]:
                    t += 1
            marks = tuple(kicks[j] if flags[j] else None for j in range(t, 4))
            for noisy in words(5 if renew else 1):
                latch = tuple(kicks[t] ^ e for e in noisy) * (1 if renew else 5)
                for x, y in words(2):
                    state = [x, y]
                    receipt = []
                    for j in range(t, 4):
                        axis = (j - t) % 2
                        receipt.append(state[axis])
                        state[axis] ^= 1
                        state[axis ^ 1] ^= kicks[j]
                    record = (flags if announce else (), marks, latch, tuple(receipt))
                    records[record][y] += 3 ** noisy.count(0)
                    assert receipt[0] == x
        loss = Q(sum(min(v[0], v[1]) for v in records.values()),
                 sum(sum(v.values()) for v in records.values()))
        predicted = Q(53, 512) if renew else Q(1, 4)
        predicted *= Q(1, 8) if announce else Q(1, 2)
        assert loss == (0 if shared else predicted)
        print("Four slots and five latch reads", shared, announce, renew, loss)


def timed_cues():
    # Stationary mixture. In one third of starts all cues vanish, otherwise
    # a uniformly phased 3-cycle announces one usable return each period.
    # Mark j gives masked R_j, and key j-1 only on a flagged prior slot.
    for n in (2, 3, 4):
        costs = [defaultdict(Counter) for _ in range(n - 1)]
        total = 0
        for phase in range(4):
            flags = tuple(int(i % 3 == phase) for i in range(n + 1))
            weight = 3 if phase == 3 else 2
            for r, pad in product(words(n), words(n + 1)):
                total += weight
                marks = tuple((r[i] ^ pad[i+1], pad[i] if flags[i] else None)
                              for i in range(n))
                for t in range(n - 1):
                    view = (flags[1:], r[t+1:-1], marks[t:])
                    costs[t][view][r[t]] += weight

        def best(prefix):
            i = len(prefix)
            s = 0
            for next_bit in (0, 1):
                past = prefix + (next_bit,)
                stop = sum(min(v[0], v[1]) for view, v in costs[i].items()
                           if view[0][:i+1] == past)
                s += min(stop, best(past)) if i < n - 2 else stop
            return s

        score = Q(best(()), total)
        assert score == Q(9 - 2 * (n - 1), 18)
        print("Stationary mixed return, opportunities and optimal loss", n, score)


def delayed_receipts():
    # Two contiguous blocks, the same decoder and different delivery ticks.
    # At the commitment tick replace site zero in all possible ways.
    def step(cells):
        return tuple((cells[i-1][0] ^ cells[(i+1) % 12][0] ^ p, q)
                     for i, (q, p) in enumerate(cells))

    def decode(cells, middle):
        return tuple(cells[i][0] ^ cells[i-1][1] for i in (middle, middle+1))

    count = simultaneous = 0
    for x, y, *h in words(13):
        start = ((x, y),) + tuple((0, a) for a in h[:-1]) + ((h[-1], 0),)
        saved = step(step(start))[1:]
        for change in words(2):
            early = step((change,) + saved)
            late = step(step(step(early)))
            assert decode(early, 9) == decode(late, 6) == (x, y)
            count += 1
            if decode(early, 6) == (x, y):
                simultaneous += 1
    assert count == 32768 and simultaneous == count // 4
    print("Twelve sites, both addresses on schedule, same-time control", count, simultaneous)


if __name__ == "__main__":
    delayed_receipts()
    disturbed_copy()
    late_switch()
    six()
    seven()
    markov()
    votes()
    waves()
    first_contact()
    timed_cues()
