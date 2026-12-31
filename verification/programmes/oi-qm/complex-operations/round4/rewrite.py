"""Reproduce the rewrite study. Run in round4 with python3 -I -B rewrite.py."""
from collections import Counter
from itertools import product
from pathlib import Path
from random import Random
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "round3"))
from memory import M, O, LOW, TOP, BOTTOM, step, cut, substitute

BITS = (0, 1)
FACES = (TOP, BOTTOM)


def line(t, u, z, width):
    return {(x, t-u-x, z) for x in range(-width, width+1)}


def segment(k, z):
    return {(x, k-x, z) for x in range(min(0, k), max(0, k)+1)}


def fuel(t, u):
    return segment(t-u+1, 0) | segment(t-u+2, -1)


def plan(a, b, v, c, w, d, wait):
    # Entries give the type, physical sources, and expected post-slot marker.
    slots = {}
    if a*b:
        slots[8] = ("hit", FACES, 1)
    else:
        slots[8 if a else 20] = ("hit", (TOP,), 0)
        slots[8 if b else 32] = ("hit", (BOTTOM,), 0)
    reads = {}
    for base, value, query in ((44, v, c), (80+wait, w, d)):
        slots[base] = ("hit", (TOP,), 0)
        slots[base+12] = ("refill", FACES, value)
        reads[base+24] = (value, query)
        slots[base+25-query] = ("query", FACES, value)
    return dict(sorted(slots.items())), reads


def source_lines(t, slots, width):
    return set().union(*(line(t, u + int(kind == "refill" and z == BOTTOM and v), z, width)
                         for u, (kind, faces, v) in slots.items() for z in faces))


def start(t, slots, width, stocked):
    q = source_lines(t, slots, width)
    if t == 0:
        q.add(M)
    for u, (kind, _, _) in slots.items():
        if kind == "refill" and stocked:
            q.update(fuel(t, u))
    return q


def prediction(t, slots, width):
    # Geometric solution, never used to advance a state.
    q = source_lines(t, slots, width)
    alive = 1
    for u, (kind, faces, value) in slots.items():
        r = t-u
        if kind == "refill":
            if r <= -2:
                q.update(fuel(t, u))
                continue
            if r == -1:
                q.add(O)
                continue
            # Top incident focus has completed. Only a lower hit can remain.
            alive = 1
            faces = () if value else (BOTTOM,)
        if r < 0 or u % 2 or not alive or not faces:
            continue
        if r >= 1:
            for z in faces:
                q.update(segment(r-1, (z-1)//2))
        if r >= 3:
            q.update(segment(r-2, -1))
        if (len(faces) == 1 and r >= 3) or (len(faces) == 2 and r == 2):
            alive = 0
    if alive and t % 2 == 0:
        q.add(M)
    return q


def inner(q, width):
    return {(x,y,z) for x,y,z in q if abs(x)+abs(y) <= width}


def run(bits, wait, counts, views, full=False, stocked=True):
    a, b, v, c, w, d = bits
    slots, reads = plan(*bits, wait)
    horizon = max(reads)+6
    width = horizon+6
    p, q = initial = tuple(start(t, slots, width, stocked) for t in (-1,0))
    counts["histories"] += 1
    for t in range(horizon+1):
        radius = width-t
        if stocked:
            assert inner(q,radius) == inner(prediction(t,slots,width),radius), (bits,t)
            counts["compared_slices"] += 1
        if t == 38:
            assert (M in q) == a*b and M not in p
        if t in (50,86+wait):
            assert M not in p|q
        if t+4 in reads:
            value, query = reads[t+4]
            assert M not in p and int(M in q) == value*stocked
            view = (cut(p,5)-{M}, cut(q,5)-{M})
            assert views.setdefault(query,view) == view
            for bit in BITS:
                assert substitute(p,q,bit) == bit*query
                counts["substitutions"] += 1
        if t-1 in reads:
            value, query = reads[t-1]
            assert int(O in q) == int(LOW in q) == value*query*stocked
            counts["replies"] += 1
        if t-6 in reads:
            assert M not in p and int(M in q) == reads[t-6][0]*stocked
            counts["restorations"] += 1
        if t < horizon:
            new = step(p,q)
            p, q = q, new if full else inner(new,radius-1)
    if full:
        for _ in range(horizon):
            p,q = step(q,p),p
        assert (p,q) == initial
        counts["full_reversals"] += 1


def challenge():
    # After an actual single hit, change arbitrary patches on the two source
    # planes. Even new injections at each tick respect the three-level gap.
    rng = Random(2116)
    cases = 24
    for i in range(cases):
        z = FACES[i % 2]
        p = line(-1,0,z,42)
        q = line(0,0,z,42) | {M}
        for _ in range(8):
            p,q = q,step(p,q)
        for t in range(8,33):
            if t == 8:
                p ^= {(x,y,h) for h in FACES for x in range(-6,7) for y in range(-6,7)
                      if x+y <= t-4 and rng.randrange(2)}
            q ^= {(x,y,h) for h in FACES for x in range(-6,7) for y in range(-6,7)
                  if x+y <= t-3 and rng.randrange(2)}
            actual = {u for u in q if u[2] not in FACES}
            expected = segment(t-1,(z-1)//2) | segment(t-2,-1)
            assert cut(actual,40-t) == cut(expected,40-t)
            p,q = q,step(p,q)
    print("source-only challenges", cases, "slices", cases*25)


def main():
    if not __debug__:
        raise RuntimeError("enable assertions")
    views = {}
    for stocked in (True,False):
        counts = Counter()
        for bits in product(BITS, repeat=6):
            a,b,v,c,w,d = bits
            if not stocked and (a != b or not c or not d):
                continue
            full = stocked and a == b and v != w and c == d == 1
            run(bits, 0, counts, views, full, stocked)
        print("stocked" if stocked else "supplies omitted", dict(sorted(counts.items())))
    counts = Counter()
    for v,w in product(BITS, repeat=2):
        run((1,0,v,1,w,1), 32, counts, views)
    print("extended wait", dict(sorted(counts.items())))
    assert views[0] != views[1]
    challenge()
    print("PASS")


if __name__ == "__main__":
    main()
