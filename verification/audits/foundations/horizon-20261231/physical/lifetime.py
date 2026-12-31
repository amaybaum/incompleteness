"""Exact serial light budgets and finite acting devices. No external data."""
from fractions import Fraction
from itertools import product


def physical(start, route):
    # Independent elementary legs, all in remaining conformal distance units.
    left = Fraction(start)
    for distance, turnaround, local in route:
        left = (left - distance) / turnaround
        if left <= 0:
            return False
        left = (left - distance) / local
        if left <= 0:
            return False
    return True


def cost(route):
    total, scale = 0, 1
    for distance, turnaround, local in route:
        total += scale * (1+turnaround) * distance
        scale *= turnaround * local
    return total


def instrument(x, r, a, turn=True):
    # A three-phase reversible local gate sequencer. One gate per tick.
    state = (x, r, a, 0)
    for _ in range(3):
        x, r, a, phase = state
        if phase == 1:
            if turn:
                a ^= r
        else:
            r ^= x
        state = (x, r, a, (phase+1) % 3)
    return state


def check():
    cases = 0
    stages = list(product((1, 2), (1, 2), (1, 2)))
    for n in range(1, 5):
        for route in product(stages, repeat=n):
            total = cost(route)
            assert not physical(total-1, route)
            assert not physical(total, route)
            assert physical(total+1, route)
            cases += 1
    assert cost([(1,2,2)]*3) == 63
    assert physical(63, [(1,2,2)]*2)
    assert not physical(63, [(1,2,2)]*3)
    assert physical(63, [(1,1,1)]*3)  # omitting processing changes the result
    for b in (2, 3, 5):
        for n in range(1, 16):
            # Removing the minimum-distance condition. No free production of probes.
            route = [(Fraction(1,(2*b)**i), 1, b) for i in range(n)]
            assert physical(4, route) and cost(route) < 4
    for w,e,stock in product(range(1, 5), range(5), range(30)):
        remaining = stock
        for n in range(16):
            assert (remaining >= w) == (stock >= w + n*e)
            remaining -= e
    images = {instrument(*s) for s in product((0, 1), repeat=3)}
    assert len(images) == 8
    assert instrument(1, 0, 0, False) == (1, 0, 0, 0)
    assert instrument(1, 0, 0) == (1, 0, 1, 0)
    assert instrument(1, 1, 0) == (1, 1, 0, 0)  # an unprepared pointer fails
    words = 0
    for n in range(1, 11):
        counts = [0, 0]
        for xs in product((0, 1), repeat=n):
            r = a = 0
            for x in xs:
                _, r, a, phase = instrument(x, r, a)
                assert (r, phase) == (0, 0)
            assert a == sum(xs) % 2
            counts[a] += 1
            words += 1
        assert counts == [2**(n-1), 2**(n-1)]
    print(f"{cases} routes at three budgets, 45 shrinking routes, 9600 energy cases, {words} acted words")
    print("R=63, b_source=b_meter=2, distance 1: two replies, third at infinite time")


if __name__ == '__main__':
    check()
