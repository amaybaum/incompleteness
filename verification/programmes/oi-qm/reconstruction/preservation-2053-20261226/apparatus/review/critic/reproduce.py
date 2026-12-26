"""Exact reduced checks of the stated N1 claims. No random draws or pattern search."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product


def assignments(n):
    return product((0, 1), repeat=n)


def add(p, q):
    return tuple(i + j for i, j in zip(p, q))


O = (0, 0, 0)
I, J, K = axes = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
negative = tuple(tuple(-i for i in d) for d in axes)
steps = axes + negative


def near(p):
    return {add(p, d) for d in steps}


def new(previous, inputs):
    return ((sum(inputs) + 1) // 3 - previous) % 2


def step(p, before, now):
    return new(before[p], (now[q] for q in near(p)))


def start_inputs(p, t):
    if t in (-1, 0):
        return {(p, t)}
    result = start_inputs(p, t - 2)
    for q in near(p):
        result.update(start_inputs(q, t - 1))
    return result


# At tick 1, the site itself is the only input from tick -1.
# Carry all other values as arbitrary parameters, allowing too many masks safely.
omitted = {p for p in near(O) if p[0] <= 0}
assert len(omitted) == 5 and near(O) - omitted == {I}
hidden = {(p, -1) for p in omitted}
assert start_inputs(O, 2) & hidden == hidden
assert start_inputs(O, 3).isdisjoint(hidden)
cases = Counter()
for mask in assignments(5):
    for i1, o0, o3 in assignments(3):
        counts = Counter()
        for raw in assignments(5):
            h = tuple((m - r) % 2 for m, r in zip(mask, raw))
            counts[(new(o0, (i1,) + h) + o3) % 2] += 1
        cases[(counts[0], counts[1])] += 1
assert cases == {(7, 25): 128, (25, 7): 128}
print("Hidden start sites at -1:", sorted(omitted))
print("Counts of (even,odd) across parameter triples and masks:", sorted(cases.items()))


# Reparametrize the start using (0,1). Each specified tick-1 value
# uniquely fixes the corresponding -1 value with tick 0 held arbitrary.
box = set(product(range(-1, 3), repeat=3)) - {O} | {(3, 0, 0)}
assert len(box) == 64
controls = Counter()
for b, a in assignments(2):
    t0 = {p: 1 for p in negative}
    t0.update(zip(axes, (a, 1, 0)))
    t0[add(I, I)] = 1
    for p in near(I) - {O, add(I, I)}:
        t0[p] = 0
    t1 = {p: 0 for p in steps}
    for p in axes:
        t1[add(p, p)] = int(p == I)
    for p, q in combinations(steps, 2):
        if add(p, q) != O:
            t1[add(p, q)] = int(p in negative and q in negative)
    assert set(t0) | set(t1) | {I} <= box
    assert (len(t0), len(t1)) == (11, 21)
    # x_I(-1) = b is an extra visible constraint. Test both O0 choices.
    valid0 = [t0 | {O: o} for o in (0, 1) if step(I, {I: b}, t0 | {O: o}) == t1[I]]
    assert len(valid0) == 1 and valid0[0][O] == b
    free1 = set().union(*(near(q) for q in steps)) - set(t1)
    assert free1 == {O} | {add(p, p) for p in negative}
    for values in assignments(len(free1)):
        now = t1 | dict(zip(sorted(free1), values))
        then = {p: step(p, valid0[0], now) for p in (O,) + steps}
        outcome = (then[O], step(O, now, then))
        assert outcome == (b, a)
        controls[b, a] += 1
    mass = Fraction(len(valid0) * controls[b, a], 2 ** (len(t0) + 1 + len(t1) + len(free1)))
    assert mass == Fraction(1, 2**33)
    print("Visible (b,a) =", (b, a), "free completions =", controls[b, a], "mass =", mass)


# At either update, support of all previous-bit / current-neighbour values
# follows from independence of consecutive fair slices, not record selection.
for tick in (8, 9):
    flipped = Counter()
    for current_neighbours in assignments(6):
        row = [new(bit, current_neighbours) for bit in (0, 1)]
        assert row[0] != row[1]
        for bit in (0, 1):
            flipped[bit] += int(row[bit] != bit)
    assert flipped == {0: 50, 1: 50}
    print("R", tick, "complement counts per 64 neighbour tuples:", dict(flipped))


# External diagonal test on the ordered pair of independent wires.
diagonal = tuple(int(a == b) for a, b in assignments(2))
assert diagonal == (1, 0, 0, 1)
print("Analyst equality on 00,01,10,11:", diagonal)
