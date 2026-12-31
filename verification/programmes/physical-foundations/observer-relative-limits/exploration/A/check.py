"""Finite exact controls. No simulation."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, prod


def bits(n):
    return list(product((0, 1), repeat=n))


# Every four-message decoder. Given it, the encoder picks the best row.
# Repeated rows can be replaced by unused rows without increasing loss.
words = bits(3)
weights = (F(1, 2), F(1, 2), F(1))
dist = [[sum(w for w, x, y in zip(weights, a, b) if x != y)
         for b in words] for a in words]
codes = list(combinations(range(8), 4))
loss = [sum(min(row[j] for j in code) for row in dist) / 8
        for code in codes]
assert min(loss) == F(1, 4)
for pair in combinations(range(3), 2):
    assert any(len({tuple(words[j][i] for i in pair) for j in code}) == 4
               for code in codes)
assert all(min(row) == 0 for row in dist)
print("register", len(codes), "codes, gap", min(loss), "all pairs exact, copy gap 0")

# One inaccessible tape with the first m cells copied. Include the
# infinite tail beyond the finite test window using the geometric sum.
for m in range(13):
    tail = sum(F(1, 2**j) for j in range(m + 1, 17)) + F(1, 2**16)
    assert tail / 2 == F(1, 2**(m + 1))
print("prefix", m, "one loss", tail / 2, "both", tail)

# Each z receives an integer count of opened rails in {0,1,2}.
def optimum_mass(prob):
    return sum(sorted(prob * 2, reverse=True)[:len(prob)])


def kernel(bias, q):
    return [prod((1 + (b if x == y else -b)) / 2
                 for x, y, b in zip(q, z, bias)) for z in bits(len(q))]


def average(bias, menu):
    return [sum(col) / len(menu)
            for col in zip(*(kernel(bias, q) for q in menu))]


for bias in product((F(0), F(1, 2), F(1)), repeat=2):
    prob = average(bias, bits(2))
    assert prob == [F(1, 4)] * 4
    gaps = [1 - sum(p * a for p, a in zip(prob, mask)) / 2
            for mask in product((0, 1, 2), repeat=4) if sum(mask) <= 4]
    assert min(gaps) == 1 - optimum_mass(prob) / 2 == F(1, 2)
    assert 1 - sum(prob) == 0  # doubled coating
print("routing 9 noise laws, gap", min(gaps), "doubled coating gap 0")

# All two-point menus at depth three. Open both rails on those words.
for menu in combinations(bits(3), 2):
    prob = average([F(1)] * 3, menu)
    assert 2 * len(menu) <= 8
    assert optimum_mass(prob) == 2
print("clean routing 28 two-point menus, gap 0")

# Pick one representative per (mode, noiseless class) and enumerate
# all nonempty submenus. The best mask opens the eight heaviest cells.
for d in range(3):
    bias = [F(1)] * d + [F(1, 2)] * (3 - d)
    classes = 2**d
    bound = F(4, 3)**(3 - d)
    laws = [kernel(bias, t + (0,) * (3 - d)) for t in bits(d)]
    tagged = [v + [0]*8 for v in laws] + [[0]*8 + v for v in laws]
    for r in range(1, 2 * classes + 1):
        for menu in combinations(tagged, r):
            weights = sorted(map(sum, zip(*menu)), reverse=True)
            error = (1 - sum(weights[:8]) / F(r)) / 2
            assert (error == 0) == (r <= classes)
            if r > classes:
                assert error >= (r - classes)**2 / (2 * bound * r**2)
    print("noiseless classes", classes, "minimum witness", classes + 1)

# At fixed depth compare a finite pilot against the second moment bound.
bias = [F(1, 2**k) for k in range(1, 7)]
for d in range(7):
    menu = [prefix + (0,) * (6 - d) for prefix in bits(d)]
    prob = average(bias, menu)
    tv = sum(abs(p - F(1, 64)) for p in prob) / 2
    second = prod(1 + b*b for b in bias[d:])
    assert 64 * sum(p*p for p in prob) == second
    assert 4 * tv*tv <= second - 1
    gap = 1 - optimum_mass(prob) / 2
    assert gap >= F(1, 2) - tv
    if d in (0, 2, 6):
        print("pilot depth", d, "TV", tv, "gap", gap)

# Constant flip probability 1/4. The union of the two correlation
# regions for constant streams is r <= 3n/8 or r >= 5n/8 mismatches.
for n in (64, 128):
    r = 3 * n // 8
    mass = 2 * sum(F(comb(n, j), 2**n) for j in range(r + 1))
    miss = sum(F(comb(n, j) * 3**(n-j), 4**n)
               for j in range(r + 1, n-r))
    assert 2 * mass <= 1
    assert mass <= F(32, n) and miss <= F(16, n)
    assert miss < F(1, 100 if n == 64 else 1000)
    print("noisy pair depth", n, "cost <= 1, sum loss <", F(1, 100 if n == 64 else 1000))

# The two logical demands on a shared pair of answers.
assert not any(x == y and x != y for x, y in bits(2))
print("mutual prediction control inconsistent")
