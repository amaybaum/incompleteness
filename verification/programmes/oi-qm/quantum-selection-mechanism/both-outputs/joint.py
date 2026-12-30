"""Exact finite regressions for LAW.md. Run with python3 -IB joint.py."""
from fractions import Fraction as F
from itertools import product

O, X, Y, Z = (0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1)
half = F(1, 2)
def add(*vs): return tuple(map(sum, zip(*vs)))
def mul(t, v): return tuple(t*x for x in v)
def sub(a, b): return add(a, mul(-1, b))
def dot(a, b): return sum(x*y for x, y in zip(a, b))
def sq(a): return dot(a, a)
def cross(a, b):
    return tuple(a[i-2]*b[i-1]-a[i-1]*b[i-2] for i in range(3))
def contact(h, k, a, q=half, t=half):
    r = 1-q
    u = add(mul(q, h), mul(r, k), mul(t, cross(k, h)))
    v = sub(add(mul(r, h), mul(q, k)), mul(t, cross(k, h)))
    Ta = add(mul(q*dot(a, h), k), mul(r*dot(a, k), h), mul(t, cross(sub(h, k), a)))
    return dot(a, u), v, Ta
def corr(h, k, a, b): return dot(contact(h, k, a)[2], b)

B = (F(3, 5), F(4, 5), 0)
C = (0, F(4, 5), -F(3, 5))
D = (0, -F(4, 5), -F(3, 5))
count = 0
for h, k, a in product([X, Y, Z, B, C, D, mul(-1, Z)], repeat=3):
    for q, t in [(half, half), (F(9, 25), -F(12, 25))]:
        mean, v, w = contact(h, k, a, q, t)
        for x in (-1, 1):
            assert 1+x*mean >= 0 and (1+x*mean)**2 == sq(add(v, mul(x, w)))
            count += 1
print("pure conditional norm equalities", count)
# k=Z, a=X. x=+ on Y,-X and x=- on X,-Y. Trial change of m_+.
err = energy = 0
for x, j, h in [(1, 1, Y), (1, -1, mul(-1, X)), (-1, 1, X), (-1, -1, mul(-1, Y))]:
    mean, v, w = contact(h, Z, X)
    p = half*(1+x*mean)
    m = mul(half, add(v, mul(x, w)))
    assert p == F(1, 4) and m == mul(j*p, X)
    delta = mul(F(1, 7), (h[0]+2*h[1], h[2]-1, 3*h[0]-h[1]))
    err += sq(add(m, mul(x, delta)))-p*p
    energy += sq(delta)
assert energy == err > 0
print("four-branch squared excess = perturbation energy", err)

def slope(k, a, b):
    m = mul(half, sub(a, cross(k, a)))
    n = mul(half, add(b, cross(k, b)))
    ell = mul(half, add(mul(dot(k, b), a), mul(dot(k, a), b), cross(a, b)))
    g = cross(m, n)
    return mul(-dot(ell, g), g)
shift = dot(Z, slope(Z, X, B))
assert corr(Z, Z, X, B) == 0 and shift == F(-9, 250)
assert slope(Z, B, B) == O
print("slope alternative shift", shift, "triple squared excess", (shift*half)**2)
A1, A2 = mul(half, sub(X, Y)), mul(half, add(Y, cross(Z, Y)))
L, d, lam = sq(A1)+sq(A2), 2*dot(A1, A2), F(1, 32)
alt = corr(mul(-1, Z), Z, X, Y)-4*lam*d*L
assert alt == F(-7, 8)
print("parallelogram alternative", alt)
bench = corr(Z, O, X, Y)
assert bench == half
leak = contact(Z, O, Z)[0]**2-contact(X, O, Z)[0]**2
assert leak == F(1, 4)
print("k=0 target / route, independent product leak", bench, 0, leak)
bell = sum(s*corr(Z, mul(-1, Z), a, b) for a, b, s in
           [(Z, C, 1), (Z, D, 1), (X, C, 1), (X, D, -1)])
old = dot(Z, contact(Z, mul(-1, Z), Z, t=0)[2])
new = old + (1-dot(Z, mul(-1, Z)))*F(1, 4)
assert bell == F(14, 5) and old == -1 and new == -half
print("CHSH", bell, "interior old / reset", old, new)

# Linear support constraints on 16 real coefficients, theta=pi/4.
def rows(n, e, swap=False):
    f = cross(n, e)
    def jet(U, V, degree):
        def parts(A):
            return ((1, *mul(-1, n)), (0, *mul(2, A)), mul(sq(A), (1, *n)))
        R, S = parts(U), parts(V)
        if swap: R, S = S, R
        return tuple(sum(R[i][j]*S[degree-i][l] for i in range(3)
                         if 0 <= degree-i < 3) for j, l in product(range(4), repeat=2))
    yield jet(O, O, 0)
    for E in (e, f):
        yield jet(E, O, 1)
        yield jet(O, E, 1)
        yield jet(E, cross(n, E), 3)
    base = jet(e, O, 2)
    yield sub(jet(O, e, 2), base)
    for U, V in product((e, f), repeat=2):
        yield sub(jet(U, V, 2), mul(sq(add(U, cross(n, V))), base))
def rank(matrix):
    pivots = {}
    for row in matrix:
        for i in sorted(pivots):
            row = sub(row, mul(row[i], pivots[i]))
        if any(row):
            i = next(i for i, val in enumerate(row) if val)
            pivots[i] = mul(F(1, row[i]), row)
    return len(pivots)
def coeff(n, b):
    def prob(h, k):
        mean, v, w = contact(h, k, n)
        return F(1, 4)*(1+mean+dot(add(v, w), b))
    return tuple(prob(i, j)-(prob(O, j) if i != O else 0)-
                 (prob(i, O) if j != O else 0)+(prob(O, O) if i != O and j != O else 0)
                 for i, j in product((O, X, Y, Z), repeat=2))
E = list(rows(Z, X))
for b, e in ((Z, X), (mul(-1, Z), X), (B, Z), (C, X)):
    G = list(rows(b, e, True))
    assert (rank(E), rank(G), rank(E+G)) == (12, 12, 15)
    p = coeff(Z, b)
    assert p[0] == F(1, 4) and all(dot(row, p) == 0 for row in E+G)
print("four support checks, individual / joint constraint ranks", rank(E), rank(E+G))

def segmented(basis):
    return half*sum(corr(Z, k, X, B)+dot(Z, slope(k, X, B))
                    for k in (basis, mul(-1, basis)))
assert segmented(Z)-segmented(X) == shift
for h in [X, Y, Z, B, C, D, mul(-1, Z)]:
    mx, v, w = contact(h, O, Z)
    assert F(1, 4)*(1+mx-dot(v, Z)-dot(w, Z)) == F(1, 4)
for h in (X, mul(-1, X)):
    mx, v, w = contact(h, Z, Z)
    assert sub(v, w) == mul(half, Z) and 1-mx == half
rows_T = [Y, mul(-1, X), Z]
w = sub((rows_T[1][2], rows_T[2][0], rows_T[0][1]),
        (rows_T[2][1], rows_T[0][2], rows_T[1][0]))
impossible = F(1, 4)*(1-dot(w, Z)-rows_T[2][2])
assert impossible == -half
print("second segment gap, refinement and axial checks, closure", shift, "ok", impossible)
