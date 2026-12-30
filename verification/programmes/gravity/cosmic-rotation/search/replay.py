"""Run with python3 -I -B replay.py. Only sibling modules and NumPy are needed."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product, combinations
from functools import lru_cache
from importlib.util import spec_from_file_location, module_from_spec
import json


def sibling(name):
    spec = spec_from_file_location(name, Path(__file__).with_name(name+'.py'))
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def timing(scanner):
    def bit(s, i, t):
        return int(scanner.base(48+i+t, 0, s, 0) < 24)

    states = list(product([0, 2, 1, 4], range(8)))
    for s, i, t in product(range(6), range(8), range(48)):
        assert bit(s, i, t+24) == 1-bit(s, i, t)
        assert bit(s, i, t+48) == bit(s, i, t)
        assert (bit(s, i, 0) == bit(s, i, 13) and
                bit(s, i, 3) == bit(s, i, 16)) == (s in [1, 4])

    masks = [sum(bit(s, i, t) << k for k, (s, i) in enumerate(states))
             for t in range(24)]

    @lru_cache(None)
    def cost(left, remaining, first):
        if not (left & 65535) or not (left >> 16):
            return 0
        loss = min(2*(left & 65535).bit_count(),
                   3*((left >> 16) & 255).bit_count() + (left >> 24).bit_count())
        if remaining:
            for t in range(max(0, first), 24):
                nxt = t+1 if first >= 0 else -1
                mask = masks[t]
                loss = min(loss, cost(left & mask, remaining-1, nxt)
                           + cost(left & ~mask, remaining-1, nxt))
        return loss

    losses = [cost((1 << 32)-1, k, -1) for k in range(5)]
    ordered = [cost((1 << 32)-1, k, 0) for k in range(5)]
    assert losses == [32, 30, 10, 3, 0]
    sizes = [len({tuple(bit(s, i, t) for t in range(n))
                  for s, i in product(range(6), range(8))}) for n in range(1, 13)]
    assert sizes[-2:] == [46, 48]
    return dict(errors_of_64=losses, chronological_first_24=ordered, distinct=sizes)


def stream(scanner):
    # Direct layer evolution over all 6^3 source words. Two separate trains.
    import numpy as np
    words = np.asarray(list(product(range(6), repeat=3)), dtype=np.int32)
    x = np.arange(-180, 180, dtype=np.int32)[None, :]
    def seed(t):
        u, v = t-x, t+x
        s = words[:, (u[0]//48) % 3]
        src = -(u+8*s)*((u >= 0) & (u < 144))
        ref = (2*v-v%4+8*scanner.SW[v%4])*((v >= 0) & (v < 144))
        return (src+ref) % 48
    a, b = seed(-2), seed(-1)
    bits = []
    for _ in range(144):
        a, b = b, ((np.roll(b, 1, axis=1)+np.roll(b, -1, axis=1))-a) % 48
        bits.append(b[:, 180] < 24)
    for j, r in product(range(3), range(8)):
        w, x1, y, z = (bits[48*j+r+t] for t in [0,3,13,16])
        assert np.array_equal((w == y) & (x1 == z), words[:, j] % 3 == 1)
    return dict(words=len(words), windows=len(words)*3*8)


def corners():
    # Intersect every triple of supporting planes, with variables a,d,e.
    inequalities = [(1,0,0,0), (0,1,0,0), (0,0,1,0), (8,8,4,1),
                    (6,6,8,1), (24,12,40,3), (12,24,40,3)]
    def det(m):
        (a,b,c),(d,e,f),(g,h,i) = m
        return a*(e*i-f*h)+b*(f*g-d*i)+c*(d*h-e*g)

    found = set()
    for rows in combinations(inequalities, 3):
        cols = list(zip(*rows))
        den = det(cols[:3])
        if den:
            v = tuple(F(det([cols[3 if i == j else i] for i in range(3)]), den)
                      for j in range(3))
            if all(sum(a*b for a,b in zip(row,v)) >= row[3] for row in inequalities):
                found.add(v)
    expected = {(0,0,90),(0,36,18),(36,0,18),(0,40,15),(40,0,15),
                (0,90,0),(90,0,0),(30,30,0)}
    assert {tuple(360*t for t in v) for v in found} == expected
    return sorted(expected)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    scanner = sibling('measurement')
    print(json.dumps(dict(timing=timing(scanner), vertices_over_360=corners(),
                          stream=stream(scanner), measurement=scanner.run(), renewal=sibling('renewal').run(),
                          propagation=sibling('propagation').run()), indent=2, sort_keys=True))
