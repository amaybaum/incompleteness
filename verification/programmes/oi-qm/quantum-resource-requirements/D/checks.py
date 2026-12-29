#!/usr/bin/env python3
"""Exact finite consistency checks. No numerical linear algebra."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
import resource

if not __debug__:
    raise RuntimeError('Use Python without -O to retain assertions.')


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def outer(a, b):
    return [[x*y for y in b] for x in a]


def tr(a):
    return sum(r[i] for i, r in enumerate(a))


def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def scale(c, a):
    return [[c*x for x in row] for row in a]


def add(a, b):
    return [[x+y for x, y in zip(r, s)] for r, s in zip(a, b)]


def sub(a, b):
    return add(a, scale(-1, b))


def mm(a, b):
    bt = list(zip(*b))
    assert len(a[0]) == len(b)
    return [[dot(row, col) for col in bt] for row in a]


def anti(a, b):
    return add(mm(a, b), mm(b, a))


def tensor(a, b):
    return [[x*y for x in r for y in s] for r in a for s in b]


def det(a):
    if len(a) == 1:
        return a[0][0]
    return sum((-1)**i*x*det([r[:i]+r[i+1:] for r in a[1:]])
               for i, x in enumerate(a[0]))


def partial_transpose(a, m, n):
    return [[a[i*n + l][j*n + k] for j, l in product(range(m), range(n))]
            for i, k in product(range(m), range(n))]


def proj(a):
    return scale(F(1, dot(a, a)), outer(a, a))


axes = [(1, 0, 0), (-F(3, 5), F(4, 5), 0), (-F(3, 5), -F(4, 5), 0)]
assert all(dot(a, a) == 1 for a in axes)
totals = [sum(x*y for x, y in combinations(t, 2)) for t in product((-1, 1), repeat=3)]
score = sum(dot(x, y) for x, y in combinations(axes, 2))
assert min(totals) == -1 > score == F(-37, 25)
basis = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, 0, 1)]


def signed(r):
    x, y, z = r
    return (F(1-y-z+x, 2), F(1-y-z-x, 2), y, z)


for r in axes:
    for v in axes:
        assert dot(signed(r), [dot(a, v) for a in basis]) == dot(r, v)
coeffs = signed((0, -F(1, 2), 0))
weights = [1]
for n in range(1, 6):
    weights = [a*b for a, b in product(weights, coeffs)]
    assert sum(weights) == 1 and sum(map(abs, weights)) == 2**n
print('Signs', min(totals), score, 'signed norm N=5', sum(map(abs, weights)))

h = sub(scale(2, eye(3)), [[1]*3 for _ in range(3)])
assert det(h) == -4
assert all(det([[h[i][j] for j in ix] for i in ix]) == 0
           for ix in combinations(range(3), 2))
a, b = F(3, 5), F(4, 5)
rot = [[a, b, 0], [-b, a, 0], [0, 0, 1]]
r = mm(mm(rot, h), list(zip(*rot)))
bad = r[0][0]*r[2][2]-r[0][2]*r[2][0]
assert bad == -F(48, 25)
print('Triple determinant', det(h), 'rotated minor', bad)
rho = scale(F(1, 3), eye(3))
flag = []
for s in [-1, 1]:
    sectors = [scale(F(1, 2), add(rho, scale(F(t*s, 3), eye(3)))) for t in [1, -1]]
    assert add(*sectors) == rho
    assert all(min(m[i][i] for i in range(3)) >= 0 for m in sectors)
    flag.append(tr(sectors[0]))
assert flag == [0, 1]
print('Extra flag', *flag)


def realify(x):
    a, b = x
    return [r+[-v for v in s] for r, s in zip(a, b)] + [s+r for r, s in zip(a, b)]


def cmul(x, y):
    a, b = x
    c, d = y
    return sub(mm(a, c), mm(b, d)), add(mm(a, d), mm(b, c))


def cproj(u):
    x, y = u
    w = F(1, dot(x, x)+dot(y, y))
    return scale(w, add(outer(x, x), outer(y, y))), scale(w, sub(outer(y, x), outer(x, y)))


for n in (2, 3):
    E = eye(n)
    zero = scale(0, E)
    mats = [(outer(x, x), zero) for x in E]
    rays = [(x, [0]*n) for x in E]
    rays.append((list(range(1, n+1)), [(-1)**k for k in range(n)]))
    for x, y in combinations(E, 2):
        mats.extend([(add(outer(x, y), outer(y, x)), zero),
                     (zero, sub(outer(x, y), outer(y, x)))])
        rays.extend([([a+b for a, b in zip(x, y)], [0]*n), (x, y)])
    assert len(mats) == n*n
    for x, y in product(mats, repeat=2):
        sym = tuple(add(r, s) for r, s in zip(cmul(x, y), cmul(y, x)))
        assert realify(sym) == anti(realify(x), realify(y))
    for u, v in product(rays, repeat=2):
        x, y = u
        z, w = v
        p, q = realify(cproj(u)), realify(cproj(v))
        overlap = F((dot(x, z)+dot(y, w))**2 + (dot(x, w)-dot(y, z))**2,
                    (dot(x, x)+dot(y, y))*(dot(z, z)+dot(w, w)))
        assert tr(p) == 2 and mm(p, p) == p
        assert tr(mm(p, q)) == 2*overlap
        assert mm(mm(p, q), p) == scale(overlap, p)
    print('Realification n', n, 'ray pairs', len(rays)**2, 'generator pairs', len(mats)**2)

bell = proj([1, 0, 0, 1])
singlet = proj([0, 1, -1, 0])
pt = partial_transpose(bell, 2, 2)
neg = tr(mm(singlet, pt))
avg = tr(mm(singlet, scale(F(1, 2), add(pt, bell))))
assert (neg, avg) == (-F(1, 2), -F(1, 4))
print('Bell scores', neg, avg)


def reset_kraus(groups):
    b = eye(4)
    ops = [[[int(i == j and i in group) for j in range(4)]
            for i in range(4)] for group in groups]
    ops.append(outer(b[0], b[3]))
    return ops


def apply(ops, a):
    out = scale(0, a)
    for k in ops:
        out = add(out, mm(mm(k, a), list(zip(*k))))
    return out


units = [outer(x, y) for x, y in product(eye(4), repeat=2)]
images = []
for groups, dimension in [([[0, 1, 2]], 9), ([[0, 1], [2]], 5)]:
    ops = reset_kraus(groups)
    ys = [apply(ops, x) for x in units]
    for x, y in zip(units, ys):
        assert tr(x) == tr(y) and apply(ops, y) == y
        assert y in units or y == scale(0, x)
    unique = {str(y) for y in ys if any(map(any, y))}
    assert len(unique) == dimension
    images.append(ys)
mixed = {str(tensor(y, z)) for y, z in product(*images) if any(map(any, y)) and any(map(any, z))}
assert len(mixed) == 45
print('Fixed matrix units', 9, 5, 'heterogeneous product', len(mixed))

a = [[1, 0, 0], [1, -1, 0], [0, 0, 1], [0, 1, -1], [1, 1, 1]]
b = [a[1], a[2], a[3], a[0], a[4]]
assert all(det(list(t)) for side in [a, b] for t in combinations(side, 3))
v = [[i*j for i in u for j in w] for u, w in zip(a, b)]
assert all(dot(x, y) == 0 for x, y in combinations(v, 2))
remainder = eye(9)
for x in v:
    remainder = sub(remainder, proj(x))
assert mm(remainder, remainder) == remainder
assert partial_transpose(remainder, 3, 3) == remainder
assert tr(remainder) == 4
padded = [row+[0]*3 for row in remainder] + [[0]*12 for _ in range(3)]
assert mm(padded, padded) == padded and tr(padded) == 4
assert partial_transpose(padded, 4, 3) == padded
print('Unextendible product directions 5, local nonsingular triples 20, complement rank', tr(padded))

p, q = F(1, 3), F(3, 5)
accept = p*q + (1-p)*(1-q)
post = p*q/accept
assert accept == F(7, 15) and post == F(3, 7) != p
print('Herald probability', accept, 'conditional first success', post, 'prior', p)
print('PASS')
t = resource.getrusage(resource.RUSAGE_SELF)
print('Process CPU seconds rounded up to millisecond', int(1000*(t.ru_utime+t.ru_stime)+1)/1000)
