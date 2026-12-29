#!/usr/bin/env python3
"""Exact controls of the independent argument and a balanced gate variant."""
from fractions import Fraction as F
from itertools import product

assert __debug__


def eye(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]


def tr(A):
    return sum(row[i] for i,row in enumerate(A))


def transpose(A):
    return [list(x) for x in zip(*A)]


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def outer(x,y):
    return [[a*b for b in y] for a in x]


def mul(a,b):
    assert len(a[0]) == len(b)
    return [[dot(x,y) for y in zip(*b)] for x in a]


def scale(c,A):
    return [[c*x for x in row] for row in A]


def add(*As):
    return [[sum(el) for el in zip(*rows)] for rows in zip(*As)]


def sub(A,B):
    return add(A,scale(-1,B))


def tensor(A,B):
    return [[u*v for u in x for v in y] for x in A for y in B]


def proj(v):
    return scale(F(1,dot(v,v)),outer(v,v))


def blocks(A,B,C,D):
    return [a+b for a,b in zip(A,B)]+[c+d for c,d in zip(C,D)]


def comm(A,B):
    return mul(mul(A,B),mul(transpose(A),transpose(B)))


def expect(A,B):
    return tr(mul(A,B))


# Real matrices for iY are antisymmetric. Two iY factors recover the sign in Bell.
I = eye(2)
X = [[0,1],[1,0]]
iY = [[0,1],[-1,0]]
Z = [[1,0],[0,-1]]
omega = proj([1,0,0,1])
assert omega == scale(F(1,4),add(tensor(I,I),tensor(X,X),tensor(iY,iY),tensor(Z,Z)))
part = scale(F(1,4),add(tensor(I,I), tensor(X,X),tensor(Z,Z)))
anti = proj([0,1,-1,0])
assert expect(anti,part) == -F(1,4)
print('Bell completion, incomplete projection score',expect(anti,part))

# Verify the dual block decomposition and its pairing with the incomplete projection.
cnt = 0
for a,b in product([F(-3,5),F(1,2),F(2),F(-1)], repeat=2):
    for H in ([[2,1],[1,3]], [[2,0],[0,2]], [[1,0],[0,3]]):
        S = mul(H,H)
        r = [F(3,5),F(4,5)]
        s = [-F(4,5),F(3,5)]
        p1,p2 = proj(r),proj(s)
        U = mul(H,mul(add(scale(a,p1),scale(b,p2)),H))
        W = proj([1,2])
        V = add(W, mul(H,mul(add(scale(a*a,p1),scale(b*b,p2)),H)))
        factors = [(1,a,mul(H,mul(p1,H))), (1,b,mul(H,mul(p2,H))), (0,1,W)]
        test = blocks(S,U,U,V)
        assert test == add(*(tensor(outer([x,y],[x,y]),B) for x,y,B in factors))
        assert expect(test,part) == expect(test,omega) >= 0
        cnt += 1
print('Dual positive Schur decomposition examples',cnt)

# Positive E by real inclusion and D by a genuine three-basis measurement.
# For a complex qubit input represented by I,X,Y,Z coefficients choose X,Z
# eigenstate re-preparations in the same plane. Y outcomes prepare u,v in R^3.
Q = [[1,0,0],[0,1,0],[0,0,0]]
R = sub(eye(3),Q)
x = [[0,1,0],[1,0,0],[0,0,0]]
z = [[1,0,0],[0,-1,0],[0,0,0]]
u = proj([3,0,4])
v = proj([0,3,-4])
G = scale(F(1,6),add(Q,Q,u,v))
Gy = scale(F(1,6),sub(u,v))
Gp = add(G,Gy)
Gm = sub(G,Gy)
assert Gp == scale(F(1,3),add(Q,u))
assert Gm == scale(F(1,3),add(Q,v))
assert tr(Gp) == tr(Gm) == 1
q = expect(R,G)
assert q == F(16,75) and Gy[2][0] != 0
assert tr(mul(Gy,Gy))*2 == (1-F(16,25)**2)/9
print('Real output example leakage, crossed term, trace-norm squared',
      q,Gy[2][0],tr(mul(Gy,Gy))*2)


def T(B):
    return add(scale(expect(B,Q),G),scale(expect(B,x)*F(1,6),x),
               scale(expect(B,z)*F(1,6),z), scale(expect(B,R),R))


for A in [x,z]:
    assert expect(A,T(A))/2 == F(1,3)
    assert expect(A,T(T(A)))/2 == F(1,9)
    assert tr(T(Q)) == tr(Q)
for a,b in [(1,0),(0,1),(F(3,5),F(4,5)),(F(5,13),F(-12,13))]:
    U,V = proj([a,b,0]), proj([-b,a,0])
    A = sub(U,V)
    b1,b2 = expect(U,T(V)),expect(V,T(U))
    assert b1+b2 == 1-q-expect(A,T(A))/2
    assert expect(U,Gy)**2 <= 2*expect(U,G)*b1
    assert expect(V,Gy)**2 <= 2*expect(V,G)*b2
    for h1,h2 in product((F(-1),F(0),F(3,5),F(1)),repeat=2):
        off = add(outer([a,b,0],[0,0,1]),outer([0,0,1],[a,b,0]))
        # Contraction by convexly mixing two symmetric contractions.
        H = scale(F(1,2),add(scale(h1,U),scale(h2,V),off))
        k1,k2 = expect(H,U),expect(H,V)
        W = expect(G,U)*k1*k1+expect(G,V)*k2*k2
        C = mul(R,mul(H,Q))
        assert expect(C,Gy)**2 <= q*(1-q-W)
        assert expect(mul(Q,mul(H,Q)),Gy)**2 <= 2*(b1+b2)*W
print('Conditional imaginary entries and crossed Cauchy bounds',64)

# Word semantics of a balanced controlled commutator on 2m factors.
# For a fixed word and a subtree, an inactive condition gives I.
# Active child gates used here are a rational rotation and reflection.
# An exact SU(2) lift of the latter differs by a global phase.
W = [[F(3,5),-F(4,5)],[F(4,5),F(3,5)]]
desired = mul(W,W)
assert comm(W,X) == desired != I
words = list(product([False,True], repeat=6))
for word in words:
    lhs = W if all(word[:3]) else I
    rhs = X if all(word[3:]) else I
    assert comm(lhs,rhs) == (desired if all(word) else I)
print('Balanced join truth table count',len(words))

# A one-use noisy flag is tomographically visible yet not perfectly readable.
read = [[F(3,4),F(1,4)],[F(1,4),F(3,4)]]
assert read[0][0]*read[1][1]-read[0][1]*read[1][0] != 0
for yes in product((F(0),F(1,3),F(1)),repeat=2):
    p = [dot(t,yes) for t in read]
    assert (p[0] == 0) == (p[1] == 0)
    assert (p[0] == 1) == (p[1] == 1)
print('Noisy flag scalar response pairs',9)
print('PASS')
