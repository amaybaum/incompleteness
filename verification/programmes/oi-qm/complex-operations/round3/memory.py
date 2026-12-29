"""Exact finite-support replay of the binary rounded cubic rule. Python 3.9+."""
from collections import Counter
from itertools import product

M = (0, 0, -1)
O = (0, 0, 0)
LOW = (0, 0, -2)
TOP, BOTTOM = 1, -3


def step(previous, current):
    # No walls, modular coordinates, stimulated sites or removed debris.
    counts = Counter()
    for x, y, z in current:
        counts.update(((x+1,y,z), (x-1,y,z), (x,y+1,z),
                       (x,y-1,z), (x,y,z+1), (x,y,z-1)))
    return previous ^ {p for p, s in counts.items() if ((s+1)//3) % 2}


def initial(events, width, t):
    points = {M} if t == 0 else set()
    for time, plane, sign in events:
        points.update((x, sign*(t-time)-x, plane) for x in range(-width, width+1))
    return points


def flight(events, horizon, reverse=False):
    width = horizon + 4
    p, q = (initial(events, width, t) for t in (-1, 0))
    for t in range(horizon+1):
        yield t, p, q
        if t < horizon:
            p, q = q, step(p, q)
    if reverse:
        for _ in range(horizon):
            p, q = step(q, p), p
        assert (p, q) == tuple(initial(events, width, t) for t in (-1, 0))


def cut(state, radius):
    return {(x,y,z) for x,y,z in state if abs(x)+abs(y)+abs(z) <= radius}


def expected(events, width, t):
    # Independent layer formula in the central cone of the forward construction.
    pts = initial(events, width, t) - {M}
    alive = True
    for u in sorted(set(u for u, _, _ in events)):
        r = t-u
        if r < 0 or u % 2 or not alive:
            continue
        faces = [z for time,z,_ in events if time == u]
        if r >= 1:
            for z in faces:
                pts.update((x, r-1-x, (z-1)//2) for x in range(r))
        if r >= 3:
            pts.update((x, r-2-x, -1) for x in range(r-1))
        if len(faces) == 1 and r >= 3:
            alive = False
        if len(faces) == 2 and r == 2:
            alive = False
    if alive and t % 2 == 0:
        pts.add(M)
    return cut(pts, width-t)


def substitute(p, q, value):
    # Untrimmed histories. The previous marker is already zero at this cut.
    assert M not in p
    q = (q - {M}) | ({M} if value else set())
    for _ in range(5):
        p, q = q, step(p, q)
    return int(O in q)


def replay(delay):
    first = 32 + delay
    horizon = first + 18
    views, totals = {}, Counter()
    for a, b, c, d in product((0,1), repeat=4):
        events = [(8 if a else 20, TOP, 1), (8 if b else 32, BOTTOM, 1)]
        slots = {first:c, first+12:d}
        events += [(u+1-bit,z,1) for u,bit in slots.items() for z in (TOP,BOTTOM)]
        m = a*b
        for t, p, q in flight(events, horizon, reverse=True):
            assert cut(q, horizon+4-t) == expected(events, horizon+4, t)
            totals["slices"] += 1
            if t == 38:
                assert int(M in q) == m and M not in p
            if t+4 in slots:
                bit = slots[t+4]
                assert int(M in q) == m and M not in p
                # Superset of the backward cone for O five updates later.
                view = (cut(p,5) - {M}, cut(q,5) - {M})
                assert view == views.setdefault(bit,view)
                for v in (0,1):
                    assert substitute(p,q,v) == v*bit
                    totals["substitutions"] += 1
            if t-1 in slots:
                assert int(O in q) == int(LOW in q) == m*slots[t-1]
                totals["answers"] += 1
            if t-6 in slots:
                assert int(M in q) == m and M not in p
                totals["restorations"] += 1
        totals["reversals"] += 1
    assert views[0] != views[1]
    print("delay", delay, dict(sorted(totals.items())))


def failures():
    # Positive write. Lose or delay the lower half of the first positive query.
    for lower in (None,45,44):
        events = [(8,TOP,1),(8,BOTTOM,1),(44,TOP,1),(56,TOP,1),(56,BOTTOM,1)]
        if lower is not None:
            events.append((lower,BOTTOM,1))
        results = []
        for t, p, q in flight(events, 58):
            if t in (45,57):
                results.append(int(O in q))
            if t == 50:
                results.append(int(M in q))
        assert results == [1, int(lower==44), int(lower==44)]
        print("lower arrival", lower, "answer, memory, next answer", results)

    # Opposing write on the top plane. One even front and one odd.
    # In both cases the marker clears, yet the lower probe can yield one.
    for direction in (1,-1):
        events = [(8,TOP,direction),(9,TOP,-direction),(24,BOTTOM,1)]
        for t, p, q in flight(events, 25):
            if t == 20:
                assert M not in q|p
            if t == 25:
                assert int(LOW in q) == int(direction == -1)
                print("head-on, even direction", direction, "memory 0, reply", int(LOW in q))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    for gap in (12, 26, 48):
        replay(gap)
    failures()
    print("PASS")
