#!/usr/bin/env python3
"""Finite exact controls for the two packets. Arithmetic stays rational except labeled displays."""
from fractions import Fraction as F
from itertools import product
from math import ceil, sqrt

assert __debug__


def root_interval(x, digits=12):
    """Outward interval by integer squares."""
    from math import isqrt
    x = F(x)
    m = 10**digits
    s = isqrt(x.numerator*m*m//x.denominator)
    return F(s, m), F(s+1, m)


def log_reduced(x, terms=23):
    assert 1 <= x <= 2
    z = F(x-1, x+1)
    lower = 2 * sum(z**(2*j+1) / (2*j+1) for j in range(terms))
    return lower, lower + 2*z**(2*terms+1)/((2*terms+1)*(1-z*z))


def log_interval(x):
    x = F(x)
    k = 0
    while x >= 2:
        x /= 2
        k += 1
    return tuple(a+k*b for a, b in zip(log_reduced(x), log_reduced(F(2))))


def trial_ceiling(x, coeff):
    pairs = tuple(ceil(coeff*t) for t in log_interval(x))
    assert pairs[0] == pairs[1]
    return pairs[0]


def all_pass(bound):
    n = 0
    while (1-bound)**n > F(1, 100):
        n += 1
    assert (1-bound)**(n-1) > F(1, 100)
    return n


eps = F(1, 20)
upper = root_interval(eps)[1] + root_interval(2*eps)[1] + F(3, 2)*eps
lower = 2*(1-2*eps)**2 - 1
assert upper < F(615, 1000) < lower == F(62, 100)
assert 10*root_interval(2)[1]/300 < eps
print('RETURN upper enclosure and lower', float(upper), lower)
n = trial_ceiling(3600, F(1200**2, 2))
print('RETURN Hoeffding per entry, 18 entries', n, 18*n)

eps = F(1, 500)
other = 55*eps+10*root_interval(3*eps)[1]
assert other < F(89, 100)
print('REAL_GAP upper enclosure', float(other))
for K, radius, target in [(36, F(1,144), 450217), (30, F(1,25), 13115)]:
    n = trial_ceiling(40*K*K, 2/radius**2)
    assert n == target
    print('Critic shots K, each, total', K, n, n*K*K)
for r, approx in [(12, 18529), (20, 11607), (24, 8496)]:
    L, U = root_interval(F(r*29, 30-r))
    a, b = 1/(1+U), 1/(1+L)
    assert round(100000*a) == round(100000*b) == approx
    assert F(8,100) < a
    print('Targeted rank threshold r, interval', r, float(a), float(b))

# Exact arithmetic for the post-packet finite bounds.
def moment(eta):
    return 2*(1-eta)**2-1

eta = F(3,50)
assert 2*root_interval(eta*(1-eta))[1]+eta < moment(2*eta)
print('Two observables upper, lower at .06', float(2*root_interval(eta*(1-eta))[1]+eta), moment(2*eta))

eta = F(1,35)
eta2 = (3+2*root_interval(2)[1])*eta
assert eta2 < F(1,6)
assert 2*root_interval(eta)[1]+eta < F(7,18) == moment(F(1,6))
print('Four tests upper, lower at 1/70', float(2*root_interval(eta)[1]+eta), moment(F(1,6)))
print('All-pass test N for one, mixed depths', all_pass(F(1,70)), all_pass(F(1,24)))
assert moment(F(1,8)) == 2*root_interval(F(1,16))[0] + F(1,32) == F(17,32)

# Eight-test contradiction on a rational grid for the numerical inequality only.
for i in range(151):
    s = F(i,1800)
    t = F(1,12)-s
    assert moment(2*t) > 2*root_interval(2*s)[1]+2*s
print('Numerical eight-test boundary grid', 151)

# Bell-diagonal unital qubit channels after the Y component is dropped.
grid = [F(i,20) for i in range(-20,21)]
passed = []
for a, b in product(grid, repeat=2):
    spectrum = [(1+c*a+d*b)/4 for c,d in product([-1,1], repeat=2)]
    assert (min(spectrum) >= 0) == (abs(a)+abs(b) <= 1)
    if min(spectrum) >= 0:
        passed.append((max(abs(1-a),abs(1-b)), a,b))
assert min(passed) == (F(1,2), F(1,2), F(1,2))
assert len(passed) == 841
print('Unital rebit grid total, passing, minimum return error', len(grid)**2, len(passed), min(passed)[0])
for r in range(2,41):
    t = F(2,r+2)
    for x in (0, t/2, t, (1+t)/2, F(1)):
        x = F(x)
        eig = (1-x)/r-x/2
        score = (1-x)/(2*r)-x/4
        assert eig == 2*score and (score >= 0) == (x <= t)
    assert 2*(1-t)*(1-F(1,r)) == F(2*(r-1),r+2)
print('Real reset family sizes and scalar checks', 39, 195)

# The critic's 8-slot example restricted to matrix units.
def unit_image(i,j):
    if max(i,j) < 3:
        return {(i,j): F(1)}
    if min(i,j) >= 3 and max(i,j) < 6:
        values = {(k,k): F(2,5) for k in range(3)} if i == j else {}
        p = (i-3,j-3)
        values[p] = values.get(p,F(0))-F(1,5)
        return values
    if i == j and i >= 6:
        return {(0,0): F(1)}
    return {}

for i,j in product(range(8), repeat=2):
    out = unit_image(i,j)
    assert sum(v for (k,l),v in out.items() if k==l) == int(i==j)
    again = {}
    for (a,b),s in out.items():
        for k,v in unit_image(a,b).items():
            again[k] = again.get(k,F(0))+s*v
    assert again == out
for k in (1,2,3):
    bell = sum(unit_image(3+i,3+j).get((i,j),0)
               for i,j in product(range(k),repeat=2))/(k*k)
    assert bell == (F(2,k)-1)/5
    print('Critic second block reference rank, score', k, bell)

# Grouped faces and a balanced cost comparison.
for d in range(1,513):
    c = {1: 1}
    m = 1
    while m < d:
        assert m <= d
        c[2*m] = 4*c[m]
        m *= 2
    assert d <= m <= 2*d and c[m] == m*m
    for k in range(1,m+1):
        visible = k+2*(k*(k-1)//2)
        assert visible == k*k
        c[k] = visible
    assert 4*c[d] == (2*d)**2
print('Face recurrence integer controls d=1..512')
cost = {1:12}
for s in range(2,257):
    cost[s] = 2*cost[s//2]+2*cost[s-s//2]
    assert cost[s] <= 12*4**((s-1).bit_length()) <= 48*s*s
print('Balanced upper counts at 4, 8, 16, 32 controls', *(cost[x] for x in (4,8,16,32)))
print('PASS')
