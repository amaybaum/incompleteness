#!/usr/bin/env python3
"""Independent rational calculations for controlled contacts."""
from fractions import Fraction as F
from itertools import product, combinations

if not __debug__:
    raise RuntimeError('Assertions required')


def mul(a, b):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*b)] for row in a]


def trans(a):
    return [list(col) for col in zip(*a)]


def comm(a, b):
    return mul(mul(a, b), mul(trans(a), trans(b)))


I = [[1, 0], [0, 1]]
X = [[0, 1], [1, 0]]
R = [[F(3, 5), -F(4, 5)], [F(4, 5), F(3, 5)]]
R2 = mul(R, R)
R4 = mul(R2, R2)
assert R4 != I
dims = (3, 2)
words = list(product(*map(range, dims)))
for selection in words:
    for word in words:
        V = R
        for a, b in zip(selection, word):
            V = comm(X if a == b else I, V)
        assert V == (R4 if word == selection else I)
print('Nested commutator tests', len(words)**2, 'selected block first row', *R4[0])

edges = []
for w in words:
    edges.append((w+(0,), w+(1,)))
    for s, d in enumerate(dims):
        for a in range(d):
            if w[s] == a:
                continue
            w2 = w[:s] + (a,) + w[s+1:]
            edges.append((w2+(0,), w+(1,)))
seen = {words[0]+(0,)}
while True:
    more = {v for e in edges for v in e if any(x in seen for x in e)}
    if more == seen:
        break
    seen |= more
assert len(seen) == 12
print('Connected slots', len(seen))

# Oriented edge phase as a linear form on five independent phase variables.
pairs = [(x, y) for x, y in combinations(words, 2) if x[0] == y[0] or x[1] == y[1]]


def phase(x):
    return tuple(int(k in (x[0], 3+x[1])) for k in range(5))


def consistent(signs):
    pot = {words[0]: (0,)*5}
    for _ in range(3):
        for (x, y), sign in zip(pairs, signs):
            if x not in pot:
                continue
            q = tuple(p+sign*(v-u) for p, u, v in zip(pot[x], phase(x), phase(y)))
            if pot.setdefault(y, q) != q:
                return False
    assert len(pot) == len(words)
    return True


choices = [s for s in product((-1, 1), repeat=len(pairs)) if consistent(s)]
assert len(choices) == 4
assert all(len({s[k] for k, (x, y) in enumerate(pairs) if x[i] != y[i]}) == 1
           for s in choices for i in range(2))
print('Orientation choices', len(choices), 'of', 2**len(pairs))

v = [1, 0, 0, 1, 0, 0]
w = [0, 1, -1, 0, 0, 0]
score = sum(F(w[2*i+k]*w[2*j+l]*v[2*i+l]*v[2*j+k], 4)
            for (i, k), (j, l) in product(words, repeat=2))
assert score == -F(1, 2)
print('Unequal partial transpose score', score)
print('PASS')
