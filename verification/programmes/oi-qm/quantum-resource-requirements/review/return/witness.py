#!/usr/bin/env python3
"""Exact Bell-basis control of the additional extension witness."""
from fractions import Fraction as F
from itertools import product

assert __debug__
lam = F(9,10)
assert (F(3,4)-lam**2)/(1+lam)**2 == -F(6,361)
for step in range(101):
    t = F(step,100)
    # X tensor X and Z tensor Z on each Bell eigenvector have signs a,b.
    # For D contracting the two real components by t and erasing Y,
    # U,V have eigenvalues ta,tb and the hypothetical output has signed
    # eigenvalues (1+t(a+b))/4.
    score = F(0)
    for a,b in product([-1,1], repeat=2):
        B = t*F(a+b,2)
        C = t*t*a*b
        effect = ((1+C)/2 - 2*lam*B + lam**2)/(1+lam)**2
        assert 0 <= effect <= 1
        assert effect == ((B-lam)**2 + (1-t*t)/2)/(1+lam)**2
        score += ((1+t*(a+b))/4)*effect
    assert score == (F(1,2)-2*lam*t*t+lam**2)/(1+lam)**2
    if t >= F(19,20):
        assert score < -F(6,361)
    if t <= F(1,2):
        assert score >= 0
    if t in (F(1,2),F(19,20),F(1)):
        print('t, formal witness score', t, score)
assert score == -F(49,361)
print('PASS 101 maps and 404 effect eigenvalues')
