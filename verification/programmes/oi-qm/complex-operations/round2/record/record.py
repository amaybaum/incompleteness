"""Exact Pauli expectations. Run python3 -I -B record.py (assertions on)."""
from fractions import Fraction as F
from itertools import product

assert __debug__
a, b = F(3, 5), F(4, 5)
I = (0, 0, 0)
X, Y, Z = (1, 0, 0), (0, 1, 0), (0, 0, 1)
axes = "IXYZ"


def scale(k, v):
    return tuple(k * t for t in v)


def A(v):
    x, y, z = v
    return y, -x, z


def B(v):
    x, y, z = v
    w = -b*x + a*z
    return -a*y - b*w, a*x + b*z, -b*y + a*w


def prep(*vs):
    s = {"": F(1)}
    for v in vs:
        s = {k+p: r*q for k, r in s.items()
             for p, q in zip(axes, (1,) + v) if r*q}
    return s


def mean(states):
    states = list(states)
    keys = set().union(*states)
    return {k: v for k in keys
            if (v := sum(s.get(k, 0) for s in states) / len(states))}


def flip(s, indices):
    return {k: (-1)**sum(k[i] == "Y" for i in indices) * v
            for k, v in s.items()}


def contact(s, i, j, twist=0):
    # P(x,z) = i^(x.z) X^x Z^z. CNOT sends x_j ^= x_i and z_i ^= z_j.
    if twist:
        s = flip(s, (j,))
    out = {}
    for k, v in s.items():
        x, z = [p in "XY" for p in k], [p in "ZY" for p in k]
        x[j] ^= x[i]
        z[i] ^= z[j]
        t = "".join("IXZY"[u + 2*w] for u, w in zip(x, z))
        phase = (k.count("Y") - t.count("Y")) % 4
        assert phase in (0, 2) and t not in out
        out[t] = -v if phase else v
    return flip(out, (j,)) if twist else out


def probability(s, directions):
    return sum(r*s.get(k, 0) for k, r in prep(*directions).items()) / 2**len(directions)


for v in (X, Y, Z):
    for f in (A, B):
        assert f(f(f(f(v)))) == v
blank = B(scale(-1, Y))
probe = B(Z)
assert blank == (a, 0, b) and probe == (-a*b, b, a*a)
for t in (0, 1):
    for k in map("".join, product(axes, repeat=2)):
        s = {k: F(1)}
        assert contact(contact(s, 0, 1, t), 0, 1, t) == s
    assert contact(prep(probe, Z), 0, 1, t)["XY"] == (-1)**t * b

for v in (Z, blank, X):
    def gap(direction, reading):
        def read(sign):
            s = contact(prep(scale(sign, direction), v), 0, 1)
            return s.get(reading, 0)
        return F(read(1)-read(-1), 2)
    c, d = gap(X, "XI"), gap(Z, "IZ")
    assert (c, d) == (v[0], v[2]) and c*c + d*d == 1
    print(f"record c={c} d={d} X-error={(1-c)/2}")

start = prep(probe, Z, Z)
written = contact(start, 0, 1)
copied = contact(written, 1, 2)
cleared = contact(copied, 0, 1)
assert cleared == contact(start, 0, 2)
assert cleared["IZI"] == cleared["ZIZ"] == 1
assert cleared.get("YII", 0) == cleared.get("XII", 0) == 0
assert contact(cleared, 0, 2) == start
print(f"Y before / B cleared with C live / all undone = {probe[1]} / 0 / {probe[1]}")

for bits in product((0, 1), repeat=3):
    s = start
    for (i, j), t in zip(((0, 1), (1, 2), (0, 2)), bits):
        s = contact(s, i, j, t)
    p = probability(s, (scale(-1, Y), X, scale(-1, Z)))
    odd = sum(bits) % 2
    assert p == -odd*b/4
    assert s["IIZ"] == 1
    if not odd:
        assert s == flip(written, (1,) if bits[0] else ())
    print(f"triangle {''.join(map(str, bits))} p={p}")

mixed = prep(I, I)
seed = mean(prep(scale(j, X), scale(j, Z)) for j in (1, -1))
assert seed == {"II": 1, "XZ": 1}
# Each fixed hidden sign assignment is conjugated back into displayed axes.
edges = [i ^ j for i, j in product((0, 1), repeat=2)]
sectors = [contact(seed, 0, 1, t) for t in edges]
assert mean(sectors) == mixed
assert all(contact(mixed, 0, 1, t) == mixed for t in edges)
again = mean(contact(s, 0, 1, t) for s, t in zip(sectors, edges))
assert again == seed
print("hidden sectors: all product data identical, XZ after contact = 1 vs 0")
