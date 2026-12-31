"""Independent geometry test by enumerating kicks and single-edge flights.
Use a 3x3 patch and then a square with variable corner gaps.
"""
from itertools import product
from collections import Counter

def exit_bits(inputs,gaps,address=0,velocity=0):
    for k in range(4):
        velocity ^= (inputs >> k) & 1
        if k != 3 and (gaps >> k) & 1:
            address ^= velocity
    return address,velocity


def grid():
    edges = [(v,v+d,k) for v in range(9)
             for d,k in [(1,0),(3,1)] if v+d < 9 and (d == 3 or v % 3 != 2)]
    assert len(edges) == 12
    masks = range(1 << len(edges))
    incid = [0] * 9
    for i,(v,w,k) in enumerate(edges):
        incid[v] |= 1 << i
        incid[w] |= 1 << i
    # Direct kick sets from independent stock. The protected annihilator
    # comprises binary strings whose pairing with every possible kick is zero.
    kicks = {sum((((s>>v) ^ (s>>w)) & 1) << i for i,(v,w,_) in enumerate(edges))
             for s in range(512)}
    invisible = [d for d in masks if all((d & e).bit_count()%2 == 0 for e in kicks)]
    assert len(kicks) * len(invisible) == 4096
    counts = []
    for g in range(8):
        track = [0]*9
        for i,(v,w,k) in enumerate(edges):
            for u,direction in ((v,k),(w,k+2)):
                address,r = exit_bits(1<<direction,g)
                assert r == 1
                track[u] |= address << i
        labelled = [d for d in invisible if any((d & t).bit_count()%2 for t in track + incid)]
        failures = 0
        for m in masks:
            projected = {m & e for e in kicks}
            passes = all(m & row in projected for row in track + incid)
            assert passes == (not any(m & d == d for d in labelled))
            failures += not passes
        counts.append(failures)
    print('open patch sizes, kick image and annihilator',len(kicks),len(invisible))
    print('failure counts by gap parity mask',counts)
    assert counts == [0]+[994]*7


def square():
    # In cyclic order, toggling every side toggles EN, NW, WS, SE at the corners.
    bad = Counter()
    for local_gaps in product(range(8),repeat=4):
        receivers = 0
        for bits,g in zip((3,6,12,9),local_gaps):
            l0,r0 = exit_bits(0,g)
            l1,r1 = exit_bits(bits,g)
            assert r0 == r1
            # Test the actual receiver signal for all possible entrance settings.
            different = False
            for a,r in product(range(2),repeat=2):
                x0,v0 = exit_bits(0,g,a,r)
                x1,v1 = exit_bits(bits,g,a,r)
                different |= (x0 & v0) != (x1 & v1)
            assert different == (l0 != l1)
            if different:
                receivers += 1
                a,_ = exit_bits(0,g,0,1)
                for h in range(2):
                    x,v = exit_bits(bits*h,g,a,1)
                    assert x & v == h
        bad[receivers] += 1
    print('square fields by count of usable receivers',sorted(bad.items()))
    assert bad[0] == 256 and sum(bad.values()) == 4096


if __name__ == '__main__':
    grid()
    square()
