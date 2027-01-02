"""Independent, small exact controls for the spatial cut and prediction count."""
from itertools import product
from math import comb


def check_diamond(n):
    ins, outs, mid = set(), set(), set()
    for i, y, z in product(range(n), repeat=3):
        x = -2 * (n + i)
        path = []
        for t in range(6*n + 1):
            if max(abs(x), y, z) <= min(t, 6*n-t):
                path.append((t, x, y, z))
            if t == 3*n:
                mid.add((x, y, z))
            x += 1
        assert path[0] == (n+i, -n-i, y, z)
        assert path[-1] == (4*n+i, 2*n-i, y, z)
        assert len(path) == 3*n + 1
        ins.add(path[0])
        outs.add(path[-1])
    assert len(ins) == len(outs) == len(mid) == n**3
    assert (6*n+1)**3 - (6*n-1)**3 == 216*n*n + 2


def check_prediction(c, k):
    # c columns and k transitions. Free locations versus one fixed mask.
    counts = [0] * (c*k+1)
    masks = set()
    for bits in product(range(2), repeat=c*(k+1)):
        errors = tuple(bits[j] ^ bits[j-c] for j in range(c, len(bits)))
        counts[sum(errors)] += 1
        if not any(errors[c:]):
            masks.add(bits)
    assert counts == [2**c * comb(c*k, j) for j in range(c*k+1)]
    assert len(masks) == 2**(2*c)
    if k > 1:
        assert sum(counts[:c+1]) > len(masks)


if __name__ == '__main__':
    for n in range(1, 13):
        check_diamond(n)
    for c, k in [(1, 3), (2, 5), (4, 3)]:
        check_prediction(c, k)
    print("12 diamonds and 3 exhaustive prediction counts passed")
