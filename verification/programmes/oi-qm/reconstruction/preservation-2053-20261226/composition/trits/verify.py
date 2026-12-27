"""Exact small controls for the signed split proof, using the Python standard library.

Tables here are integer numerators. Each full input table has denominator
the sum of its entries. All tests use integer arithmetic, including the
orders of magnitude. The only powers scanned at large arity belong to
one stated sequence of records.
"""
from fractions import Fraction
from itertools import product
from math import prod

R = range(3)
PAIRS = tuple(product(R, repeat=2))
POINT = ((1, 0, 0), (0, 0, 0), (0, 0, 0))
LINE = ((1, 1, 1), (0, 0, 0), (0, 0, 0))
VS = ((-2, 1, 1), (1, 1, 1), (1, 1, 1))
W50 = ((16, -2, -2), (-3, 8, 14), (-3, 14, 8))
W12 = ((2, 1, 1), (-1, 2, 3), (-1, 3, 2))
EDGE3 = ((-1460, 2917, 2917), (1458,) * 3, (1458,) * 3)
AXES = ((17, 8, 8), (8, -1, -1), (8, -1, -1))
BOUNDARY = ((119, 112, 112), (5, -2, -2), (5, -2, -2))
COMPLEX = ((5, 0, 0), (1, 1, -1), (1, -1, 1))
TWO_NEGATIVE = ((1730, -742, -742), (1215, -21, -21), (2039, 1421, 1421))
TABLES = {"point": POINT, "line": LINE, "Vs": VS, "W50": W50, "W12": W12,
          "edge3": EDGE3, "axes": AXES, "boundary": BOUNDARY, "complex": COMPLEX,
          "two-negative": TWO_NEGATIVE}


def mass(w):
    return sum(map(sum, w))


def table(fn):
    return tuple(tuple(fn(x, y) for y in R) for x in R)


def entry(w, x, y):
    return w[x % 3][y % 3]


def polynomials(w):
    s2, s3 = (sum(w[x][y] ** k for x, y in PAIRS) for k in (2, 3))
    lines = sum(prod(row) for row in w)
    lines += sum(prod(w[x][(a*x+b) % 3] for x in R) for a, b in PAIRS)
    return mass(w)**2 - 3*s2, 3*lines - s3


def dot(u, v):
    return sum(a*b for a, b in zip(u, v)) % 3


def split_bases(n):
    """All subspaces in dimensions 1, 2, 3, one basis each with a dual complement."""
    assert 1 <= n <= 3
    eye = tuple(tuple(int(i == j) for j in range(n)) for i in range(n))
    yield eye, ()
    yield (), eye
    if n == 1:
        return
    # Every proper nonzero subspace is a line or orthogonal to a line.
    for v in product(R, repeat=n):
        i = next((j for j in range(n) if v[j]), None)
        if i is None or v[i] != 1:
            continue
        other = tuple(tuple((eye[j][k]-v[j]*eye[i][k]) % 3 for k in range(n))
                      for j in range(n) if j != i)
        assert all(dot(v, u) == 0 for u in other)
        yield (v,), other
        if n == 3:
            yield other, (v,)


def small_controls():
    print("Split maximal tests at widths 1, 2, 3. Entries below are numerators.")
    minima = {name: [] for name in TABLES}
    for n in (1, 2, 3):
        subspaces = list(split_bases(n))
        assert len(subspaces) == (2, 6, 28)[n-1]
        words = list(product(R, repeat=n))
        raw = {name: [prod(w[x][y] for x, y in zip(xs, ys))
                      for xs in words for ys in words] for name, w in TABLES.items()}
        running = {name: [] for name in TABLES}
        for xb, yb in subspaces:
            fibres = {k: [] for k in words}
            for i, (xs, ys) in enumerate(product(words, repeat=2)):
                outcome = tuple(dot(row, xs) for row in xb)+tuple(dot(row, ys) for row in yb)
                fibres[outcome].append(i)
            assert all(len(fibre) == 3**n for fibre in fibres.values())
            for name, values in raw.items():
                records = [sum(values[i] for i in fibre) for fibre in fibres.values()]
                assert sum(records) == mass(TABLES[name])**n
                running[name].append(min(records))
        for name in TABLES:
            minima[name].append(min(running[name]))
        print("n", n, "subspaces", len(subspaces), "outcomes", len(subspaces)*3**n)
    print("table, denominator, in O, in Q, minima")
    for name, w in TABLES.items():
        e, d = polynomials(w)
        print(name, mass(w), min(map(min, w)) >= 0, min(e, d) >= 0, minima[name])
    for name in ("point", "line", "Vs", "W50", "edge3", "axes", "boundary"):
        assert min(minima[name]) >= 0
    assert min(minima["edge3"]) > 0
    assert polynomials(TWO_NEGATIVE)[0] < 0 < polynomials(TWO_NEGATIVE)[1]
    assert mass(EDGE3) == 3*2*3*9**3
    y_three = sum(prod(W12[x][y] for x, y in zip(xs, ys))
                  for xs in product(R, repeat=3) if sum(xs) % 3 == 1
                  for ys in product(R, repeat=3)
                  if (ys[1]-ys[0]) % 3 == 1 and (ys[2]-ys[0]) % 3 == 2)
    assert y_three == minima["W12"][2] == -9
    mixed = sum(POINT[i][j]*VS[i][-j] for i, j in PAIRS)
    assert 3*mixed == -mass(VS)
    print("mixed point and Vs", mixed, "/", mass(VS))


def exact_seeds(w):
    # Pull back the two specified contacts literally. Compare with correlation formulas.
    d = [[0]*3 for _ in R]
    t = [[0]*3 for _ in R]
    for (x, y), (u, v) in product(PAIRS, repeat=2):
        d[(x-u) % 3][(v-y) % 3] += w[x][y]*w[u][v]
        for r, s in PAIRS:
            if (x+u+r) % 3 == (y+v+s) % 3 == 0:
                t[(x-u) % 3][(v-y) % 3] += w[x][y]*w[u][v]*w[r][s]
    d, t = (tuple(map(tuple, rows)) for rows in (d, t))
    assert d == table(lambda i, j: sum(w[x][y]*entry(w, x+i, y-j) for x, y in PAIRS))
    assert t == table(lambda i, j: sum(w[x][y]*entry(w, x+i, y-j)*entry(w, x-i, y+j)
                                      for x, y in PAIRS))
    e, determinant = polynomials(w)
    assert mass(d) - 3*d[0][0] == e
    assert mass(t) - 3*t[0][0] == 2*determinant
    return d, t


def convolve(u, v):
    return tuple(sum(u[i]*v[(j-i) % 3] for i in R) for j in R)


def x_power(w, n):
    result = ((1, 0, 0),)*3
    for _ in range(n):
        result = tuple(convolve(r, s) for r, s in zip(result, w))
    return result


def y_double(w):
    return tuple(zip(*x_power(tuple(zip(*w)), 2)))


def balanced(w):
    return sum(convolve(convolve(w[i], w[(i+1) % 3]), w[(i-1) % 3])[1] for i in R)


def additive_parameters(w):
    h, a, c = map(sum, w)
    b = w[0][0]-w[0][1]
    assert a == c and all(u-v == b and v == s for u, v, s in w)
    assert balanced(w) == h*a*a-b**3
    return h, a, b


def additive_check(w, n, k):
    # Literal row and column convolution, with unscaled numerators.
    h, a, b = additive_parameters(w)
    out = x_power(w, n)
    assert additive_parameters(out) == (h**n, a**n, b**n)
    for _ in range(k):
        h, a, b = additive_parameters(out)
        out = y_double(out)
        assert tuple(3*c for c in additive_parameters(out)) == (
            h*h+2*a*a+6*b*b, 2*h*a+a*a+6*b*b, (2*h+4*a)*b+3*b*b)
    num = balanced(out)
    assert num < 0
    return num


def axes_checks():
    print("Additive tables, balanced records")
    assert additive_parameters(BOUNDARY) == (343, 1, 7)
    assert balanced(BOUNDARY) == 0
    # Direct enumeration of the 6-cell fibre. Each row of the x constraints is
    # orthogonal to each y constraint, as also follows by composing agreements.
    words = list(product(R, repeat=6))
    xs = [x for x in words if (x[2]+x[3]-x[0]-x[1]) % 3 == 1
          and (x[4]+x[5]-x[0]-x[1]) % 3 == 2]
    ys = [y for y in words if y[0] == y[1] and y[2] == y[3] and y[4] == y[5]
          and (y[0]+y[2]+y[4]) % 3 == 1]
    assert (len(xs), len(ys)) == (81, 9)
    raw = sum(prod(BOUNDARY[i][j] for i, j in zip(x, y)) for x in xs for y in ys)
    assert raw == additive_check(BOUNDARY, 1, 1) == -362120544
    print("boundary", raw, "/ 345^6", "fibre", len(xs)*len(ys))
    num = additive_check(AXES, 6, 6)
    print("axes, 1152 copies, X_6 then six Y_2 then balanced,",
          "negative, decimal exponent", exponent(-num, mass(AXES)**1152))
    inputs = tuple(zip(*x_power(AXES, 6)))
    out = tuple(zip(*x_power(inputs, 47)))
    short = balanced(out)
    assert short < 0
    print("axes, 846 copies, X_6 then Y_47 then balanced,",
          "negative, decimal exponent", exponent(-short, mass(AXES)**846))


def filter_check():
    # 1 + omega - omega^2 = 1+i sqrt(3). P(X)=X^2-2X+4.
    # Terms here use the integer table, so each transcript numerator separately
    # has denominator 7^(n+1) when read as a probability in the original inputs.
    terms = ((1, 0, 4), (2, 1, 2), (2, -1, 2), (3, 0, 1))
    w = COMPLEX
    shifted = [(x_power(w, n), shift, coeff) for n, shift, coeff in terms]
    filtered = table(lambda x, y: sum(c*u[x][(y-s) % 3] for u, s, c in shifted))
    assert filtered == ((145, 50, 50), (3, 3, 3), (3, 3, 3))
    value = sum(filtered[x][y]*entry(w, 1+x, 2-y) for x, y in PAIRS)
    nums = []
    for n, shift, _ in terms:
        nums.append(sum(prod(w[x][y] for y in ys)*entry(w, x+1, 2-shift-sum(ys))
                        for x in R for ys in product(R, repeat=n)))
    assert value == sum(c*z for (_, _, c), z in zip(terms, nums)) == -27
    print("complex filter, different arities, numerators", nums, "weighted sum", value)


def exponent(num, den):
    """Floor of the decimal logarithm of a positive ratio, using exact comparisons."""
    assert 0 < num < den
    lo, hi = 0, den.bit_length()
    while hi-lo > 1:
        m = (hi+lo)//2
        if num*10**m >= den:
            hi = m
        else:
            lo = m
    return -hi


def triple_sequence(name, target):
    # Single test per n. T on n triples, then X_n on the n outputs and read y=1.
    # Direct row convolution without complex arithmetic or large arrays of records.
    w = TABLES[name]
    _, t = exact_seeds(w)
    current = ((1, 0, 0),)*3
    for n in range(1, target+1):
        current = tuple(convolve(u, v) for u, v in zip(current, t))
        num = sum(row[1] for row in current)
        if num < 0:
            break
    assert n == target and num < 0
    den = mass(w)**(3*n)
    print(name, "first n in this sequence", n, "copies", 3*n,
          "negative, decimal exponent", exponent(-num, den),
          "numerator" if num.bit_length() < 64 else "numerator bits",
          num if num.bit_length() < 64 else num.bit_length())


def shorter_checks():
    print("Odd agreements and comparison with a fresh original input")
    # Every odd width through the displayed first failure, using literal rows.
    out = EDGE3
    step = x_power(EDGE3, 2)
    for n in range(1, 594, 2):
        val = sum(row[0] for row in out)
        assert 3*val == 3*4374**n-2*4377**n
        if val < 0:
            break
        out = tuple(convolve(u, v) for u, v in zip(out, step))
    assert n == 593 and val < 0
    print("edge3 odd X_n, n", n, "negative, decimal exponent",
          exponent(-val, mass(EDGE3)**n))
    for name, target, offset in (("edge3", 4, 0), ("W50", 630, 1)):
        w = TABLES[name]
        _, t = exact_seeds(w)
        out = ((1, 0, 0),)*3
        for n in range(1, target+1):
            out = tuple(convolve(u, v) for u, v in zip(out, t))
            num = sum(out[x][y]*entry(w, x+offset, -y) for x, y in PAIRS)
            if num < 0:
                break
        assert n == target and num < 0
        den = mass(w)**(3*n+1)
        if name == "edge3":
            lam = 1+Fraction(3, 2*3*9**3)
            h = 1-2*lam**3/3
            assert Fraction(num, den) == (h**n+2-2*lam**(2*n+1))/3**(3*n+2)
            print("edge3 reduced weight", Fraction(num, den))
        else:
            assert num == sum(out[x][y]*entry(w, x+2, -y) for x, y in PAIRS)
            assert sum(out[x][y]*entry(w, x, -y) for x, y in PAIRS) >= 0
        print(name, "X_n(T) comparison, offset", (offset, 0), "n", n, "copies", 3*n+1,
              "negative, decimal exponent", exponent(-num, den))


if __name__ == "__main__":
    small_controls()
    for w in TABLES.values():
        exact_seeds(w)
    print("D and T checked against literal fibres and both polynomial excesses")
    axes_checks()
    filter_check()
    for test_name, width in (("W12", 4), ("W50", 4284), ("edge3", 506)):
        triple_sequence(test_name, width)
    shorter_checks()
    print("All checks passed.")
