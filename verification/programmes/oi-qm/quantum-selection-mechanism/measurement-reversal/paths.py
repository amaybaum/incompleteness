"""Exact finite audit using only rational numbers and complete record laws."""
from fractions import Fraction as Q
from itertools import combinations, product

P, L = Q(3, 5), Q(4, 5)
U, V = (Q(1), Q(0)), (Q(0), Q(1))
SIGNS = (1, -1)
BITS = tuple(product(SIGNS, repeat=2))


def neg(h):
    return -h[0], -h[1]


def area(a, b):
    return a[0]*b[1] - a[1]*b[0]


sphere = [U, neg(U), V, neg(V)]
sphere += [(x*s, y*t) for x, y in [(P, L), (L, P)] for s, t in BITS]
pairs = [[(a, Q(1, 2)), (b, Q(1, 2))]
         for a, b in combinations(sphere, 2) if a == neg(b)]
triangles = []
for a, b, c in combinations(sphere, 3):
    w = area(b, c), area(c, a), area(a, b)
    if min(w) > 0 or max(w) < 0:
        triangles.append(list(zip((a, b, c), [q/sum(w) for q in w])))


assert len(pairs) == 6 and len(triangles) == 40
for path in pairs+triangles:
    assert sum(w for h, w in path) == 1
    assert all(sum(h[i]*w for h, w in path) == 0 for i in range(2))


def law(A, B, C):
    p = tuple((1+a*A+b*B+a*b*C)/4 for a, b in BITS)
    assert min(p) >= 0 and sum(p) == 1
    assert p[0]+p[1] == (1+A)/2 and p[0]+p[2] == (1+B)/2
    return p


def diameter(rows, paths):
    laws = [tuple(sum(w*rows[h][i] for h, w in path) for i in range(4))
            for path in paths]
    # Maximize over all nonempty events up to complementation.
    largest = Q(0)
    for mask in range(1, 8):
        masses = [sum(p[i] for i in range(3) if (1 << i) & mask) for p in laws]
        largest = max(largest, max(masses)-min(masses))
    return largest


def clip(z, lo, hi):
    assert lo <= hi
    return min(hi, max(lo, z))


def audit(g, e, d):
    R, S = 1+e+d, 1+2*e
    error = leak = Q(0)
    for c, n in sphere:
        rows = {}
        for x, y in sphere:
            A, target = g*x, c*x+n*y
            W, k = S*c*x/R+(2-R)*n*y, g*c/R
            B = clip(target, max(-1, W-e, abs(A+k)-1-e),
                     min(1, W+e, 1+e-abs(A-k)))
            C = clip(k, abs(A+B)-1, 1-abs(A-B))
            assert abs(C-k) <= e and abs(B-W) <= e
            rows[x, y] = law(A, B, C)
            error = max(error, abs(B-target))
        leak = max(leak, diameter(rows, pairs+triangles))
        if (c, n) == V:
            def contrast(s, t):
                p = rows[s*P, t*L]
                return s*t*(p[0]-p[1]-p[2]+p[3])/4
            parity = sum(contrast(s, t) for s, t in BITS)
            assert parity == e
            if g == Q(153, 250):
                assert L*(1-d) - (1-g*P+parity) == (1+L)*e
                assert diameter(rows, triangles) == e
            elif g == Q(3, 4):
                assert L-d == 1-g*P+parity
    assert (error, leak) == (d, e)
    print(f'g={g} TV={leak} worst mean error={error}')


print(f'directions={len(sphere)} pairs={len(pairs)} triangles={len(triangles)}')
for values in [('153/250', '1/100', '87/500'), ('3/4', '1/20', '1/5'),
               ('3/4', '1/4', '0'), ('1', '0', '1')]:
    audit(*map(Q, values))

fake = {(x, y): law(x, clip(y, abs(x)-1, 1-abs(x)), 0) for x, y in sphere}
assert diameter(fake, pairs) == 0
targets = [[((s*P, t*L), 1/(2+2*L)) for s in SIGNS] +
           [((0, -t), L/(1+L))] for t in SIGNS]
gap = diameter(fake, targets)
assert gap == Q(2, 9)
print(f'false return TV on all pairs=0 on selected triangles={gap}')

independent = {(x, y): law(x, y, x*y) for x, y in sphere}
axes = [path for path in pairs if 0 in path[0][0]]
assert len(axes) == 2 and diameter(independent, axes) == 0
assert diameter(independent, pairs) == P*L
print(f'independent TV on axes=0 on all pairs={P*L}')

# Recover the squared length on every occupied branch, including
# the formerly failing x=0, a=-1, g=3/5 case and sharp endpoints.
branches=0
for x in [Q(i,20) for i in range(-20,21)]:
    for g in [Q(j,20) for j in range(21)]:
        for a in SIGNS:
            denom=1+a*g*x
            numerator=(x+a*g)**2 + (1-g*g)*(1-x*x)
            assert numerator==denom**2
            if denom>0:
                assert numerator/denom**2==1
                branches+=1
assert (P**2+L**2)/(1-P)**2==Q(25,4)  # historical counterexample
print("Normalized occupied branches",branches)
