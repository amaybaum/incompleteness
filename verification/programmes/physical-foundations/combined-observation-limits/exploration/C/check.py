"""Exact small checks. No randomness and no stationarity test by sampling.

The dynamic programme uses only trial starts, legal contacts, delays,
observations and coordinate decisions. Compare it to a separate formula
computed from the disturbance supply. These finite checks do not prove the
unbounded, physical implementation or entropy claims in FIRST.md.
"""

from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product
from math import prod


def words(n):
    return product((0, 1), repeat=n)


def contact(pair, packet, r):
    active, address, payload, flag = packet
    if not active:
        return pair, packet, r
    u, v = pair[::-1] if address else pair
    changed = (u ^ 1, v ^ r ^ payload)
    reply = (active, address, payload ^ u, flag ^ 1)
    return (changed[::-1] if address else changed), reply, r


def collector(replies):
    if all(flag for _, _, _, flag in replies):
        return (1, replies[0][2], 1 ^ replies[-1][2])
    return (0, 0, 0)


def act(mark, request, enabled=True):
    valid = int(enabled and mark[0])
    return valid, valid * mark[1 + request]


def installed():
    images = set()
    for pair, packet, r in product(words(2), words(4), range(2)):
        after, reply, spent = contact(pair, packet, r)
        images.add((after, reply, spent))
        assert (after != pair) == bool(packet[0])
        assert (reply != packet) == bool(packet[0])
        assert spent == r
        if not packet[0]:
            assert reply == packet
        else:
            assert reply[2] == packet[2] ^ pair[packet[1]]
            reversal = (*packet[:2], 1 ^ packet[2], packet[3])
            changed = contact(pair, reversal, r)[0]
            assert changed[packet[1]] == after[packet[1]]
            assert changed[1 - packet[1]] != after[1 - packet[1]]
    assert len(images) == 128
    nominal, disabled = 0, 0
    for pair, r, hidden, missed in product(words(2), range(2), range(2), range(5)):
        state = pair
        incoming = {}
        stages = [(0,) * 4] * 3
        hold = (0, 0, 0)
        inert = hidden
        for tick in range(1, 10):
            if tick <= 4:
                packet = (int(missed != tick), (tick - 1) % 2, 0, 0)
                state, reply, _ = contact(state, packet, r)
                incoming[tick + 1] = reply
            frame = stages + [incoming.get(tick, (0,) * 4)]
            if tick == 5:
                hold = collector(frame)
            stages = frame[1:]
            inert ^= 1
            if tick >= 5:
                assert hold == ((0, 0, 0) if missed else (1, *pair))
        assert inert == 1 ^ hidden
        for request in range(2):
            assert act(hold, request, False) == (0, 0)
            assert act((0, *hold[1:]), request) == (0, 0)
            if missed:
                assert act(hold, request) == (0, 0)
                disabled += 1
            else:
                assert state == pair
                assert act(hold, request) == (1, pair[request])
                replacement = list(hold)
                replacement[1 + request] ^= 1
                assert act(replacement, request) == (1, 1 ^ pair[request])
                nominal += 1
    print(f"Contact images {len(images)}. Installed requests {nominal} correct, "
          f"{disabled} quiet under a single suppression.")


def leaf(rows):
    return sum(min(sum(w for label, _, _, w in rows if label[i] == b)
                   for b in range(2)) for i in range(2))


def dynamic(weights):
    # A tape of length N-1 suffices. The last kick cannot alter any reading.
    horizon = len(next(iter(weights))) + 1
    initial = tuple((pair, pair, tape + (0,), w) for pair in words(2)
                    for tape, w in weights.items() if w)
    # A known incoming flag changes only the known validation bit.
    actions = [(0, 0, 0, 0)] + [(1, i, m, 0) for i, m in words(2)]

    @lru_cache(maxsize=None)
    def solve(tick, rows):
        best = leaf(rows)
        if tick < horizon and best:
            for packet in actions:
                children = defaultdict(list)
                for label, pair, tape, w in rows:
                    new, seen, _ = contact(pair, packet, tape[tick])
                    children[seen].append((label, new, tape, w))
                cost = sum(solve(tick + 1, tuple(group))
                           for group in children.values())
                best = min(best, cost)
                if not best:
                    break
        return best

    result = Q(solve(0, initial), 4 * sum(weights.values()))
    solve.cache_clear()
    return result


def minority(weights, first):
    counts = defaultdict(lambda: [0, 0])
    for tape, w in weights.items():
        counts[tape[first + 1:]][tape[first]] += w
    return Q(sum(min(pair) for pair in counts.values()), sum(weights.values()))


def alternating(weights, start=0):
    # Decode only from the actual meter replies.
    counts = defaultdict(lambda: [0, 0])
    for pair, (tape, w) in product(words(2), weights.items()):
        readings = []
        state = pair
        for i, r in enumerate(tape[start:] + (0,)):
            state, reply, _ = contact(state, (1, i % 2, 0, 0), r)
            readings.append(reply[2])
        later = tuple(1 ^ a ^ b for a, b in zip(readings, readings[2:]))
        assert later == tape[start + 1:]
        assert readings[0] == pair[0]
        counts[later][pair[1] ^ readings[1]] += w
    return Q(sum(min(pair) for pair in counts.values()), 4 * sum(weights.values()))


def adaptive():
    support = list(words(3))
    wins = 0
    for subset in range(1, 2 ** len(support)):
        weights = {w: 1 for i, w in enumerate(support) if subset & (1 << i)}
        predictions = [minority(weights, s) for s in range(3)]
        best = min(predictions)
        assert dynamic(weights) == best == alternating(weights, predictions.index(best))
        wins += best < predictions[0]
    assert wins
    print(f"Four ticks, all 255 nonempty uniform supports. "
          f"Delaying the first contact improves {wins} optima.")
    for n in range(2, 7):
        span = list(words(n - 1))
        iid = dict.fromkeys(span, 1)
        shared = {w: 1 for w in span if len(set(w)) == 1}
        ring = {w: 1 for w in span if w[3:] == w[:max(0, len(w) - 3)]}
        sticky = {w: prod(3 if a == b else 1 for a, b in zip(w, w[1:]))
                  for w in span}
        expected = [Q(1, 2), Q(n == 2, 2), Q(n <= 4, 2),
                    Q(1, 2) if n == 2 else Q(1, 4)]
        for weights, loss in zip((iid, shared, ring, sticky), expected):
            assert dynamic(weights) == minority(weights, 0) == alternating(weights) == loss
        print(f"{n} ticks. G for iid, shared, period 3 and sticky = "
              + ", ".join(map(str, expected)))


def certify():
    # Under the stationary 0 -> fair, 1 -> 0 chain, 00, 01 and 10 have equal mass.
    weights = {(0, 0): 1, (0, 1): 1, (1, 0): 1}
    assert dynamic(weights) == minority(weights, 0) == Q(1, 3)
    flags = 0
    for pair, tape in product(words(2), weights):
        state = pair
        data = []
        for i, r in enumerate(tape + (0,)):
            state, packet, _ = contact(state, (1, i % 2, 0, 0), r)
            data.append(packet[2])
        if 1 ^ data[0] ^ data[2]:
            flags += 1
            assert tuple(data[:2]) == pair
    assert Q(flags, 12) == Q(1, 3)
    print(f"Stationary three-tick certainty flag. {flags} of 12 accepted, all correct.")


def waste():
    # A delayed outlet for the first spent kick, seen with 1/4 crossover.
    for n in (1, 3, 5, 7):
        risks = []
        for fresh in (True, False):
            group = defaultdict(lambda: [0, 0])
            for pair, r, errs in product(words(2), range(2), words(n if fresh else 1)):
                weight = 3 ** errs.count(0)
                observed = tuple(r ^ e for e in (errs if fresh else errs * n))
                group[pair[0], pair[1] ^ r, observed][pair[1]] += weight
            risks.append(Q(sum(min(c) for c in group.values()),
                           sum(sum(c) for c in group.values())))
        assert risks[1] == Q(1, 4)
        assert risks[0] == Q(sum(3 ** e.count(0) for e in words(n)
                                 if sum(e) > n // 2), 4 ** n)
        print(f"{n} waste readings. Independent noise {risks[0]}, "
              f"replayed noise {risks[1]}.")


def finite_controls():
    best = [min(sum(min((x ^ y).bit_count() for y in dec) for x in range(4))
                for dec in combinations(range(4), k)) for k in range(1, 5)]
    assert best == [4, 2, 1, 0]
    print("One to four messages. Optimal losses = "
          + ", ".join(str(Q(x, 4)) for x in best))
    # Four tape cells, unconditional 2^-j weights, plus the independent tail.
    # Numeric XOR is the weighted distance numerator with cell 1 most significant.
    tested = 0
    for k in range(1, 17):
        cost = 256
        for dec in combinations(range(16), k):
            tested += 1
            cost = min(cost, sum(min(x ^ y for y in dec) for x in range(16)))
        m = 1 << (k.bit_length() - 1)
        assert Q(cost, 256) + Q(1, 32) == Q(3 * m - k, 4 * m * m)
    assert tested == 65535
    print(f"Four visible tape cells. {tested} codebooks match the prefix "
          "optimum at every K from 1 to 16.")


if __name__ == "__main__":
    installed()
    adaptive()
    certify()
    waste()
    finite_controls()
