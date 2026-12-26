"""Exact external arithmetic for the split classification, no Lean inputs."""
from collections import Counter
from fractions import Fraction
from itertools import permutations, product
from math import prod


# a + b omega in the Eisenstein integers, omega^2 + omega + 1 = 0.
def cmul(u, v):
    a, b = u
    c, d = v
    return (a*c - b*d, a*d + b*c - b*d)


def conjugate(u):
    a, b = u
    return (a-b, -b)


def total(values):
    a = b = 0
    for x, y in values:
        a += x
        b += y
    return a, b


def power(k):
    return ((1, 0), (0, 1), (-1, -1))[k % 3]


def norm(u):
    a, b = u
    return a*a - a*b + b*b


def integer(u):
    assert u[1] == 0
    return u[0]


Z = range(3)
points = list(product(Z, repeat=2))


def rho(w):
    return {(i, j): total(cmul((w[(2*(i+j)) % 3, y], 0), power((i-j)*y))
                          for y in Z) for i, j in points}


def from_ket(a):
    outer = {(i, j): cmul(a[i], conjugate(a[j])) for i, j in points}
    # Fourier inversion. Denominator 3 ||a||^2.
    w = {(x, y): integer(total(cmul(outer[(x+d) % 3, (x-d) % 3], power(-2*d*y))
                                 for d in Z)) for x, y in points}
    assert sum(w.values()) == 3 * sum(map(norm, a))
    assert rho(w) == {ij: cmul((3, 0), v) for ij, v in outer.items()}
    return w


def invariants(w):
    r = rho(w)
    mass = sum(w.values())
    assert all(r[j,i] == conjugate(r[i,j]) for i, j in points)
    assert sum(integer(r[i,i]) for i in Z) == mass
    assert sum(map(norm, r.values())) == 3 * sum(v*v for v in w.values())
    # Affine lines are exactly the unordered sets of three distinct points
    # summing to zero. Compute them without choosing slopes.
    lines = {frozenset((p, q, ((-p[0]-q[0]) % 3, (-p[1]-q[1]) % 3)))
             for p, q in product(points, repeat=2) if p != q}
    assert len(lines) == 12
    L = sum(prod(w[p] for p in line) for line in lines)
    def term(p):
        s = (-1)**sum(p[i] > p[j] for i, j in points if i < j)
        return cmul((s, 0), cmul(r[0,p[0]], cmul(r[1,p[1]], r[2,p[2]])))
    det = integer(total(map(term, permutations(Z))))
    assert det == 3*L - sum(v**3 for v in w.values())
    return Fraction(det, mass**3)


ket = ((1, 0), (2, 0), (0, 1))
shift = ((1, 0), (0, 0), (1, 1))
A, B = map(from_ket, (ket, shift))
assert min(A.values()) < 0 and B == {p: 1 - 3*(p == (1, 1)) for p in points}
P = {p: int(p == (0, 0)) for p in points}
line = {p: int(p[0] == 0) for p in points}
full = {p: 2*A[p] + 1 for p in points}
assert min(full.values()) < 0
assert list(map(invariants, (A, B, P, line, full))) == [0, 0, -1, 0, Fraction(13,3375)]
print("Numerators rowwise", list(A.values()), list(B.values()))
print("Determinants signed pure, shifted pure, point, line, signed full rank",
      *(invariants(w) for w in (A, B, P, line, full)))


def transform(G, x):
    a, b, c, d = G
    i, j = x
    return ((a*i+b*j) % 3, (c*i+d*j) % 3)


def mask_list(x, y):
    # 0..2 computational, 3..5 Fourier, 6 unobserved.
    return product(*((x[k], 3+y[k], 6) for k in range(2)))


def born(G, mask, sign):
    # Ket permutation and partial Fourier bras. Keep separate amplitudes for
    # every omitted output and trace those outputs after squaring.
    partial = {}
    for i, j in points:
        out = transform(G, (i,j))
        if any(m < 3 and m != u for m, u in zip(mask, out)):
            continue
        freq = sum((m-3)*u for m, u in zip(mask, out) if 3 <= m < 6)
        unobserved = tuple(u for m, u in zip(mask, out) if m == 6)
        val = cmul(power(sign*freq), cmul(ket[i], shift[j]))
        partial.setdefault(unobserved, []).append(val)
    return Fraction(sum(norm(total(group)) for group in partial.values()),
                    sum(map(norm, ket))*sum(map(norm, shift)) *
                    3**sum(3 <= m < 6 for m in mask))


n = zeros = bad_phase = bad_dual = 0
words = list(product(points, repeat=2))
illegal = {(x,y) for x,y in words if x[1] == x[0] and y[1] == 0}
masks = list(product(range(7), repeat=2))
den = sum(A.values()) * sum(B.values())
for G in product(Z, repeat=4):
    a, b, c, d = G
    det = (a*d-b*c) % 3
    if not det:
        continue
    H = tuple((det*s) % 3 for s in (d,-c,-b,a))  # det is its own inverse
    wrong = (H[0], H[2], H[1], H[3])
    exact, broken = Counter(), Counter()
    fibres = {m: set() for m in masks}
    for x, y in words:
        weight = A[x[0],y[0]] * B[x[1],y[1]]
        for m in mask_list(transform(G,x), transform(H,y)):
            exact[m] += weight
            fibres[m].add((x,y))
        for m in mask_list(transform(G,x), transform(wrong,y)):
            broken[m] += weight
    assert all(f != illegal for f in fibres.values())
    for m in masks:
        p = Fraction(exact[m], den)
        assert p == born(G,m,-1) and 0 <= p <= 1
        zeros += (p == 0)
        bad_phase += (p != born(G,m,1))
        bad_dual += (broken[m] != exact[m])
        n += 1
    for pattern in product(range(3), repeat=2):
        assert sum(exact[m] for m in masks if (m[0]//3, m[1]//3) == pattern) == den
assert n == 48*49 and zeros and bad_phase and bad_dual
print("Two-wire probability equalities, zeros, wrong phase disagreements,",
      "wrong dual disagreements", n, zeros, bad_phase, bad_dual)
print("Illegal dropped-wire reuse matches 0 of", n, "two-wire fibres")


def mixed(w, v):
    # n=m=1. Retain both earlier marks and both comparison marks.
    counts = Counter()
    for (a,b), (c,d), (e,f), (g,h) in product(points, repeat=4):
        marks = ((a+c+e) % 3, (b+d+f) % 3, (g-a+c) % 3, (h+d-b) % 3)
        counts[marks] += w[a,b]*w[c,d]*w[e,f]*v[g,h]
    den = sum(w.values())**3 * sum(v.values())
    assert len(counts) == 81 and sum(counts.values()) == den
    return {m: Fraction(n,den) for m,n in counts.items()}


forward, reverse = mixed(P,B), mixed(B,P)
assert all(forward[0,0,i,j] == Fraction(B[i,j],6) and reverse[0,0,i,j] == 0
           for i,j in points)
assert min(reverse.values()) == 0 and min(forward.values()) == Fraction(-1,3)
print("Mixed (0,0,1,1) forward and reverse", forward[0,0,1,1], reverse[0,0,1,1])
