"""Exact checks for FIRST.md. Run python3 -B check.py. Standard library only."""
from collections import Counter
from fractions import Fraction as Q
from itertools import permutations, product
from math import factorial

bits = (0, 1)
def w(x, y):
    a, h = x
    b, k = y
    return x, (a ^ b, k)

def j(x, y):
    a, h = x
    b, k = y
    return (a, 1 ^ k), (b ^ h ^ k, 1 ^ h)

def homogeneous(x, y):
    a, h = x
    b, k = y
    d = h ^ k
    return ((d, h), (d, a ^ h)) if a == b else (x, y)

def bad(x, y):
    a, h = x
    b, k = y
    return x, (b, k ^ h)

def complement(x):
    return x[0], 1 ^ x[1]

letters = tuple(product(bits, repeat=2))
pairs = tuple(product(letters, repeat=2))
for gate in (w, j, homogeneous, bad):
    assert {gate(*p) for p in pairs} == set(pairs)
    for x, y in pairs:
        u, v = gate(x, y)
        assert gate(u, v) == (x, y)
        if gate in (w, j):
            assert u[0] == x[0]
        if gate != bad:
            assert gate(complement(x), complement(y)) == (complement(u), complement(v))
        if gate == j:
            assert v[0] ^ y[0] == x[1] ^ y[1]

def signed(i, k):
    return [(j, i, k), (j, k, i), (w, i, k), (j, k, i), (w, i, k)]

exchange = signed(0,2) + signed(2,1) + signed(0,2) + [(w,0,1),(w,1,0),(w,0,1)]
for t in product(letters, repeat=3):
    z = list(t)
    for gate, i, k in exchange:
        z[i], z[k] = gate(z[i], z[k])
    assert z == [t[1], t[0], t[2]]
print('4 gates, 16 inputs each. Exchange', len(exchange), 'contacts on 64 triples.')

# Mixed relation via a homogeneous split. The two preliminary parity probes
# are followed by their exact inverses. The auxiliary pair changes 00 -> 11.
hits = 0
for m,n,u,v in product(bits, repeat=4):
    x,y,c,d = (0,m), (1,n), (0,u), (0,v)
    old = homogeneous(x,c)[0][0]
    a,b = homogeneous(c,d)
    if a[0] == 1:
        new = homogeneous(y,a)[0][0]
        assert old ^ new == m ^ n == bad(x,y)[1][1]
        hits += 1
assert hits == 8
print('Homogeneous bridge and attack', hits, 'of 16.')

# Source visible bit fixed. Number the row by 4*b+2*h+k.
# For every noncommuting row test exposure given an independent parity probe.
counts = Counter()
for g in permutations(range(8)):
    autonomous = all(len({q//4 for q in g[r:r+4]}) == 1 for r in (0,4))
    equivariant = all(g[t^3] == (g[t]^3) for t in range(8))
    counts[autonomous, equivariant] += 1
    if equivariant: continue
    t = next(r for r in range(8) if g[r^3] != (g[r]^3))
    a, b = g[t], g[t^3]
    assert (a//4 != b//4 or a%2 == b%2 or (a//2)%2 == (b//2)%2)
assert counts == {(True,True):128,(True,False):1024,(False,True):256,(False,False):38912}
print('40320 rows, (autonomous,equivariant)', sorted(counts.items()))
for label,t,a,e,i in [
    ('arbitrary',factorial(16),24**5,factorial(8)*256,24*8**4),
    ('first visible fixed',factorial(8)**2,1152**2,384**2,128**2)]:
    print(label, 'all, dead, active protected, vulnerable', t*t, a*a, e*e-i*i, t*t-a*a-e*e+i*i)

# Enumerate all calibrated orientation pairs on an eight-carrier prefix.
for start in (0,1):
    n=8
    odds = [(1+Q(1,2**k))/(1+Q(1,2**(k+1))) for k in range(start,n)]
    def ratio(mask):
        r = Q(1)
        for h, p in zip(mask,odds):
            r *= 1/p if h else p
        return r
    best = max(ratio(m) for m in product(bits,repeat=len(odds)))
    assert best == (1+Q(1,2**start))/(1+Q(1,2**n))
    print('prefix',start,'through',n-1,'best odds',best)
assert Q(3,5)*Q(4,7)+Q(2,5)*Q(3,7) == Q(18,35)
# Best mean guesses after complete relative calibration.
previous = Q(1,2)
for n in range(1,11):
    odds = [(1+Q(1,2**k))/(1+Q(1,2**(k+1))) for k in range(n)]
    def mass(m):
        ans = Q(1)
        for h,o in zip(m,odds):
            ans *= (1 if h else o)/(1+o)
        return ans
    best = sum(max(mass((0,)+rest),mass((1,)+tuple(1-h for h in rest)))
               for rest in product(bits,repeat=n-1))
    assert previous <= best < Q(2,3)
    previous = best
    if n in (1,4,10):
        print('mean', n, best)
print('All exact checks passed.')
