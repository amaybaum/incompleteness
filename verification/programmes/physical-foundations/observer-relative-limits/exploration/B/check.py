"""Finite controls. Coordinates, seeds and local maps are explicit."""
from fractions import Fraction as F
from itertools import combinations, product

bits = (0, 1)
choices = (0, 1, None)
pairs = tuple(product(bits, repeat=2))


def score(left, right):
    valid = left is not None and right is not None
    return (int(valid), left ^ right if valid else None)


# Left input x, right input y. The audit receives two designated bits.
rows = []
simultaneous = []
for a0, a1, b0, b1 in product(choices, repeat=4):
    delivered, win = [], []
    right_copy = agree = 0
    for x, y in pairs:
        both, parity = score((a0, a1)[x], (b0, b1)[y])
        delivered.append(both)
        win.append(int(parity == x * y))
        right_copy += both and (b0, b1)[y] == y
        agree += parity == 0
    rows.append((tuple(win), sum(delivered)))
    simultaneous.append((right_copy, agree, sum(delivered)))
full = [w for w, n in rows if n == 4]
assert len(full) == 16 and all(sum(w) in (1, 3) for w in full)
assert all(sum(w) <= 3 for w, n in rows)
assert [sum(sum(w) == 3 and not w[i] for w in full) for i in range(4)] == [2] * 4
assert max(n for w, n in rows if sum(w) == n) == 2
assert {(sum(w[:2]), sum(w[2:])) for w in full if sum(w) == 3} == {
    (1, 2), (2, 1)
}
assert all(score(0, x * y) == (1, x * y) for x, y in pairs)
print("Local maps", len(rows), "total,", len(full), "complete,",
      sum(sum(w) == 3 for w in full), "optimal")
print("Minimum sum of conditional losses 1/2, perfect local selection yield 1/2")

assert max(r + a for r, a, n in simultaneous) == 6
assert max(n for r, a, n in simultaneous if r == a == n) == 2
assert {(4, 2, 4), (2, 4, 4)} <= set(simultaneous)
print("Simultaneous copy and agreement minimum sum of losses 1/2")

# A common preloaded observation s of y is wrong with probability e.
for e in [F(0), F(1, 8), F(1, 3), F(1, 2)]:
    loss = 0
    for s in bits:
        weight = [1 - e if s == y else e for x, y in pairs]
        best = min(sum(p * (1 - ok) for p, ok in zip(weight, w))
                   for w, n in rows)
        assert best == min(weight)
        loss += best / 2
    assert loss == e
    print("Shared observation error", e, "minimum sum of losses", loss)

# Initial data at -d and +d. Compute future influence cones in both directions.
for d in range(1, 8):
    for speed in (1, 2):
        for sign in (-1, 1):
            forward = {sign * d}
            for t in range(4 * d + 1):
                assert (-sign * (d + t) in forward) == ((speed - 1) * t >= 2 * d)
                forward = {i + j for i in forward for j in range(-speed, speed + 1)}
print("Cones checked for separations 2 through 14 in steps of 2")

# Probe a subset, then decide by the empty return or a hit on either side.
profiles = set()
for mask in range(4):
    for policy in product(choices, repeat=3):
        answers = right = clean = 0
        for y in bits:
            hit = bool(mask & (1 << y))
            guess = policy[y if hit else 2]
            answers += guess is not None
            right += guess == y
            clean += guess is not None and not hit
        profiles.add((right, clean, answers))
assert max(r + c for r, c, n in profiles) == 3
assert {(2, 1, 2), (1, 2, 2), (1, 1, 1)} <= profiles
assert max(n for r, c, n in profiles if r == c == n) == 1
print("Binding probe minimum sum of losses 1/2, perfect selection yield 1/2")

# A length-n source with weights 2**(-j). Raw loss scaled by 2**n
# is integer XOR. Exhaust the reconstructions for uniform source strings.
for n in range(1, 5):
    size = 2**n
    for m in range(min(2, n) + 1):
        k = 2**m
        words = range(size)
        total = min(sum(min(x ^ z for z in book) for x in words)
                    for book in combinations(words, k))
        assert 2 * total == size * (size // k - 1)
        prefix = sum(x ^ ((x >> (n - m)) << (n - m)) for x in words)
        assert total == prefix
print("Finite codebooks checked through n=4, K=1,2,4 where K <= 2**n")

# For perfect accepted answers a decoder word may abstain on any digits.
# For each source string the encoder selects its best compatible word.
for n in range(1, 4):
    size = 2**n
    values = []
    for row in product(choices, repeat=n):
        mask = sum(1 << i for i, a in enumerate(row) if a is not None)
        required = sum(1 << i for i, a in enumerate(row) if a == 1)
        values.append([mask if x & mask == required else None for x in range(size)])
    for m in range(min(2, n) + 1):
        k = 2**m
        best = 0
        for book in combinations(values, k):
            total = 0
            for options in zip(*book):
                valid = [v for v in options if v is not None]
                if not valid:
                    break
                total += max(valid)
            else:
                best = max(best, total)
        assert best == size * (size - size // k)
print("Perfect accepted answers checked through n=3 with the same K range")

for m in (0, 1, 2, 8, 16):
    tail = F(1) - sum(F(1, 2**j) for j in range(1, m + 1))
    assert tail / 2 == F(1, 2 * 2**m)
    print("Infinite tape prefix", m, "loss", tail / 2)

for x, y in pairs:
    value, blank, audit = x, 0, x
    blank ^= value
    assert blank == value == audit
    blank ^= value
    assert blank == 0
    store = (x, y)
    assert store[0] == x and store[1] == y
    assert not (x == y and y == 1 - x)
print("Copy and reset checked, zero consistent equal-and-opposite assignments")
