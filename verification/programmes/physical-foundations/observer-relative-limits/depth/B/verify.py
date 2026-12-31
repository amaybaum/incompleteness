"""Finite checks of the relay, receipt lines, detectors and prior information."""
from collections import Counter
from fractions import Fraction
from itertools import product

BITS = (0, 1)
PAIRS = tuple(product(BITS, repeat=2))


def ceiling(a, b):
    return (a + b - 1) // b


def simulate(d, c, v, x, y, horizon):
    """Run the relay in finite space, with sealed slots and inward receipts."""
    wave = {-d: x}
    pulse = {d: y}
    writes, records, flight = {}, {}, []
    last = d + v * horizon
    for t in range(last + horizon + 1):
        if t <= horizon:
            right = d + v * t
            for side, site, value in ((0, -right, x), (1, right, y)):
                if side in writes:
                    continue
                if side == 1 and site not in wave:
                    continue
                action = (wave[site] & pulse[site]) if side == 1 else 0
                writes[side] = t
                flight.append((side, site, value, action))
            # Finite line of relay cells. The leftmost cell retains X.
            wave = {i: wave[max(-d, i-c)] for i in range(-d, last+1)
                    if max(-d, i-c) in wave}
            pulse = {i+v: bit for i, bit in pulse.items() if i+v <= last}
        remaining = []
        for side, site, value, action in flight:
            if site:
                remaining.append((side, site + (1 if site < 0 else -1), value, action))
            else:
                assert side not in records
                records[side] = t, value, action
        flight = remaining
    assert not flight
    assert records[0] == (d, x, 0)
    if 1 in writes:
        arrived, seen_y, b = records[1]
        assert arrived == d + (1 + v) * writes[1]
        assert seen_y == y and records[0][2] ^ b == x * y
    return writes.get(1)


def detector_route(d, c, v, horizon):
    """Every candidate detector has to learn X before it can forward X."""
    last = d + c * horizon
    detectors = [(i, ceiling(abs(i + d), c)) for i in range(-last, last+1)]
    for t in range(horizon+1):
        if any(abs(i - (d + v*t)) <= c*(t - available) for i, available in detectors):
            return t
    return None


trials = 0
for d in range(1, 8):
    for c in range(1, 5):
        for v in range(c+1):
            horizon = 2*d + 1
            first = ceiling(2*d, c-v) if c > v else None
            assert detector_route(d, c, v, horizon) == first
            for x, y in PAIRS:
                assert simulate(d, c, v, x, y, horizon) == first
                trials += 1
print("Relay and receipt runs", trials, "detector scans", trials // 4)
for c, v in ((1, 1), (2, 1), (1, 0), (4, 1)):
    t = simulate(3, c, v, 1, 1, 7)
    print("d=3 c=%d v=%d" % (c, v), "right write", t, "receipt",
          3 + (1+v)*t if t is not None else None, "through write tick 7")


def errors(a, b):
    return tuple(int(a[x] ^ b[y] != x*y) for x, y in PAIRS)


def chosen_gates(w):
    u, v = PAIRS[w.index(min(w))]

    def table(x, y):
        return (x*y) ^ int((x, y) == (u, v))

    return ([table(x, 0) ^ table(0, 0) for x in BITS],
            [table(0, y) for y in BITS])


def charge(w, loss):
    return sum(k * m for k, m in zip(w, loss))


# P(L=0 | x,y) has independent values in {0,1/3,2/3,1} across settings.
# The label is delivered at both launches. Enumerate both local answers.
maps = [errors(a, b) for a, b in product(PAIRS, repeat=2)]
counts = Counter()
for row in product(range(4), repeat=4):
    total = 0
    for w in (row, tuple(3-k for k in row)):
        best = min(charge(w, m) for m in maps)
        assert best == min(w) == charge(w, errors(*chosen_gates(w)))
        total += best
    counts[Fraction(total, 6)] += 1
for loss in sorted(counts):
    print("Shared label minimum loss sum", loss, "tables", counts[loss])

# Binding control with Y of known bias. Empty return has action index 2.
policies = tuple(product((0, 1, None), repeat=3))
for numerator in range(9):
    q = Fraction(numerator, 8)
    costs = []
    for mask, guess in product(range(4), policies):
        cost = 0
        for y, prob in enumerate((1-q, q)):
            hit = bool(mask & (1 << y))
            answer = guess[y if hit else 2]
            cost += prob * ((answer != y) + (hit or answer is None))
        costs.append(cost)
    assert min(costs) == min(q, 1-q)
print("Binding control checked at nine priors including both extremes")

# All-success probability for the fixed launch gates under fresh inputs.
endpoint = errors((0, 0), (0, 0))
p = Fraction(4 - sum(endpoint), 4)
assert p**25 < Fraction(1, 1000) < p**24
print("Perfect run of 25 trials at the endpoint", p**25)
