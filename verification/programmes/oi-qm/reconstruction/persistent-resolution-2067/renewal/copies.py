"""Independent exact controls for mixtures, phase counts and dyadic tiling."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
import json


def check(p, name):
    if not p:
        raise AssertionError(name)


def mixtures(m):
    # 2m cells per unit. Compare m squares shifted by a single cell.
    a = Counter()
    b = Counter()
    for i in range(m):
        a.update(product(range(2*i, 2*i+2*m), repeat=2))
        b.update(product(range(2*i+1, 2*i+2*m+1), repeat=2))
    check(F((a-b).total(), a.total()) == F(3, 4*m), "target mixtures")
    s = Counter(range(2*m))
    t = Counter(range(1, 2*m+1))
    check(F((s-t).total(), s.total()) == F(1, 2*m), "short mixtures")
    # Exact coefficient at the positive event used for the three-point test.
    hits = sum(1 for x, y in product(range(2*m), repeat=2) if min(x, y) == 0
               and max(x, y) == 2*m-1)
    check(F(hits, 4*m*m) == F(1, 2*m*m), "opposite corners")


def phases(m):
    # Exact phase counts on every open triangle in the continuum output
    # square [0,2]^2 in units 1/m. The only ordering needed inside a cell
    # is the order of the two fractions. Use both possible orders.
    total = count = 0
    for i, j in product(range(2*m), repeat=2):
        for u in (1, 3):
            a, b = sorted((4*i+u, 4*j+4-u))
            low, high = max(0, b-4*m), min(4*m, a)
            actual = min(sum(int(low <= t < high) for t in range(q, 4*m, 4))
                         for q in range(4))
            check(actual == max(0, (high-low)//4), "phase floor")
            total += actual
            count += 1
    check(F(total, 2*m*m) == (m-1)*(1-F(1, 2*m)), "finite-domain integral")
    return count


def discrete(k, n):
    # For W-point discrete uniforms enumerate *ordered* offsets from their
    # minimum, including ties. A zero range uses the leading units bit.
    W = 1 << k
    by_level = Counter()
    images = Counter()
    for shape in product(range(W), repeat=n):
        if min(shape):
            continue
        width = W-max(shape)
        base = 0
        for j in range(k+1):
            count = W >> j
            if width & count:
                by_level[j] += count
                for t in range(count):
                    images[tuple(s+base+t for s in shape)] += 1
                base += count
        check(base == width, "tile length")
    check(len(images) == W**n and set(images.values()) == {1}, "exact joint outputs")
    check(by_level.total() == W**n, "level distribution")
    if n == 2:
        check(by_level[0] == W, "tie probability")
        for j in range(1, k+1):
            check(by_level[j] == W*W >> j, "geometric probabilities")
    return len(images)


def masses(n, k):
    # Integrate w_n on each dyadic cell by its polynomial primitive.
    w = 1 << k
    mass = [n*(F(w-i, w)**(n-1)-F(w-i-1, w)**(n-1)) for i in range(w)]
    budget = sum((u*F(i, w) for i, u in enumerate(mass)), F(0))
    partial = F(0)
    for j in range(1, k+1):
        h = F(1, 1 << j)
        q = h*sum(u for i, u in enumerate(mass) if (i >> (k-j)) & 1)
        check(q > 0 and q <= n*h, "depth mass")
        if n == 2:
            check(q == h, "continuum geometric law")
        partial += q
    check(partial == budget < 1, "digit tails")
    return k


if __name__ == "__main__":
    totals = Counter()
    for k in range(1, 6):
        m = 1 << k
        mixtures(m)
        totals.update(mixtures=1, triangles=phases(m))
        for n in (2, 3):
            totals.update(outputs=discrete(k, n))
    for n, k in product(range(2, 9), range(1, 9)):
        totals.update(digit_masses=masses(n, k))
    print(json.dumps(totals, sort_keys=True))
