#!/usr/bin/env python3
"""Pauli diagnostic lower bound checks, integral Gaussian pairs only."""
from fractions import Fraction as F
from itertools import product


def mul(x,y):
    a,b = x
    c,d = y
    return a*c-b*d, a*d+b*c


def conj(x):
    return x[0],-x[1]


def plus(xs):
    a,b = 0,0
    for u,v in xs:
        a += u
        b += v
    return a,b


def tensor(A,B):
    return [[mul(x,y) for x in row_a for y in row_b]
            for row_a in A for row_b in B]


one, zero, imag = (1,0), (0,0), (0,1)
U = [[(1,1),(1,1)],[(-1,1),(1,-1)]]   # Twice U in the note
P = [[[one,zero],[zero,one]], [[zero,one],[one,zero]],
     [[zero,conj(imag)],[imag,zero]], [[one,zero],[zero,(-1,0)]]]
assert [[plus(mul(conj(x),y) for x,y in zip(r,s)) for s in U] for r in U] == [
    [(4,0),zero],[zero,(4,0)]]
M = [[one]]
for n in range(1,5):
    M = tensor(M,U)
    d = 2**n
    # H below is scaled by 2d. Identity coefficient removed.
    H = [[plus((M[i][j],conj(M[j][i]),(-2*int(i==j),0))) for j in range(d)]
         for i in range(d)]
    assert plus(H[i][i] for i in range(d)) == zero
    count = 0
    for word in product(range(4),repeat=n):
        A = [[one]]
        for symbol in word:
            A = tensor(A,P[symbol])
        tr = plus(mul(A[i][j],H[j][i]) for i in range(d) for j in range(d))
        weight = sum(k != 0 for k in word)
        expected = 0 if weight == 0 or weight%2 else (-1)**(weight//2)
        assert tr == (expected*2*d,0)
        count += int(tr!=zero)
    assert count == (4**n+(-2)**n)//2-1
    hs = F(sum(a*a+b*b for row in H for a,b in row),4*d**3)
    assert hs == F(count,d*d)
    if n>=2:
        assert hs >= F(3,8)
    print("qubits",n,"nonzero",count,"normalized HS squared",hs)
