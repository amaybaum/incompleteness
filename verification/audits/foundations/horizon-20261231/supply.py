"""Exact controls for Supply.md. Run python3 -I -B supply.py without -O."""
from itertools import product
from collections import Counter

settings = list(product(range(2), repeat=2))
labels = [(x, y) for x, y in settings]


def inspect(t):
    # Tables indexed by xy = 00, 01, 10, 11. Cells indexed by output bits.
    n = sum(t[0])
    assert all(sum(row) == n for row in t)
    left = [r[0] + r[1] for r in t]
    right = [r[0] + r[2] for r in t]
    assert left[0] == left[1] and left[2] == left[3]
    assert right[0] == right[2] and right[1] == right[3]
    loss = sum(r[1] + r[2] for r in t[:3]) + t[3][0] + t[3][3]
    assert all(n - loss <= 2*u <= n + loss for u in left + right)
    sizes = [sum(v > 0 for v in r) for r in t]
    if 0 < loss < n:
        assert min(sizes) >= 2 and max(sizes) >= 3
    return loss, sizes


def tables(n):
    for l0, l1, r0, r1 in product(range(n+1), repeat=4):
        def rows(i, j):
            return [(p, i-p, j-p, n-i-j+p)
                    for p in range(max(0, i+j-n), min(i, j)+1)]
        yield from product(rows(l0, r0), rows(l0, r1), rows(l1, r0), rows(l1, r1))


tested = interior = 0
for n in range(1, 8):
    for t in tables(n):
        loss, _ = inspect(t)
        tested += 1
        interior += int(0 < loss < n)
assert interior
print('Silent integer tables, masses 1..7:', tested, 'strict interior:', interior)


def example(j, p, r):
    # Local vertex loses at context j only. PR signs have weights p each.
    a0, a1, b0, b1 = next(
        v for v in product(range(2), repeat=4)
        if all((v[x] ^ v[y+2] ^ (x*y)) == (i == j)
               for i, (x, y) in enumerate(settings)))
    t = []
    for x, y in settings:
        w = Counter({(u, u ^ (x*y)): p for u in range(2)})
        w[((a0, a1)[x], (b0, b1)[y])] += r
        t.append(tuple(w[a] for a in labels))
    return inspect(t)


sizes = [example(j, 1, 3)[1] for j in range(4)]
for j, row in enumerate(sizes):
    assert row == [2 + (i == j) for i in range(4)]
    assert example(j, 1, 0) == (0, [2]*4)
    assert example(j, 0, 1) == (1, [1]*4)
counts = [1]
values = [1]
for _ in range(7):
    # One entry for each fixed settings word. Assign j = rank mod 4 locally.
    counts = [sum(sizes[k % 4][i] for k in range(c))
              for c in counts for i in range(4)]
    values.append(2*values[-1] + (values[-1]+3)//4)
    assert max(counts) == values[-1]
print('Largest fixed support:', values)
print('Feedback support:', [3**m for m in range(8)])
# Reuse one fair PR sign. Marginals are fair until the first outcome is known.
for y in range(2):
    assert sorted(u ^ y for u in range(2)) == [0, 1]
assert (0 ^ (0*1)) != (0 ^ (1*1))
print('Endpoints and reused-sign control passed')
