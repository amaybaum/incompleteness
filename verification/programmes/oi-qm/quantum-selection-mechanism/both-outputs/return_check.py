"""Exact controls of the conservative recontact proof and its loopholes."""
from itertools import product, permutations
from fractions import Fraction as F

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def times(q,a):
    return tuple(q*x for x in a)

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))

def cross(a,b):
    return tuple(a[i-2]*b[i-1]-a[i-1]*b[i-2] for i in range(3))

def sq(a):
    return dot(a,a)

def axial(i):
    return tuple(F(int(i==j)) for j in range(3))

X,Y,Z=map(axial,range(3))
O=times(0,X)
neg=lambda a:times(-1,a)

# Unit and interior preparations, including orthogonal and oblique cases.
S=sorted(set(tuple(F(x*s,5) for x,s in zip(perm,sgn))
             for v in [(3,4,0),(5,0,0)] for perm in permutations(v)
             for sgn in product([-1,1],repeat=3)))+[O,times(F(1,2),X)]
assert all(sq(x)<=1 for x in S)

def returning(a,b,l,m,r):
    d=times(F(1,2),sub(a,b))
    u=times(F(1,2),add(a,b))
    z=add(times(m,cross(a,b)), times(1-dot(a,b),r))
    f=add(times(l,d),z)
    assert sq(add(u,f))<=1 and sq(sub(u,f))<=1
    assert 4*sq(z)<=1
    return f

# Exhaust grid with two families and convex mixtures of whole maps.
test=[(F(3,5),F(2,5),O),(F(0),F(1,2),O),(F(0),F(0),times(F(1,4),Z)),
      (F(-1),F(0),O),(F(0),F(-1,4),times(F(1,8),X))]
n=0
for a,b,(l,m,r) in product(S,S,test):
    assert l*l+4*m*m+4*max(map(abs,r))<=1
    assert sq(cross(a,b))+dot(a,b)**2==sq(a)*sq(b)
    f=returning(a,b,l,m,r)
    assert add(f,returning(neg(a),neg(b),l,m,r))==times(2,sub(f,times(l/2,sub(a,b))))
    n+=1
print('Conservative map and product tests',n)
for e in [1,-1]:
    # Two sign branches with zero local means. Same return, opposite targets.
    for s in [1,-1]:
        f=returning(times(s,X),times(-e*s,Y),0,F(-1,2),O)
        assert dot(f,Z)==F(e,2)
print('Transverse shared sign attains contrast',F(1,2))
assert dot(returning(X,neg(X),0,0,times(F(1,4),Z)),Z)==F(1,2)

# If two opposite inputs start with d/2=e, w/2=0, each half
# contact rotates (d/2,w/2) by a quarter turn, up to this sign convention.
for e in [1,-1]:
    d,w=e,0
    d,w=-w,d
    assert d==0 and w==e
    d,w=-w,d
    assert d==-e and w==0
print('Two coherent halves return unit contrast')

# General scalar budget used in Lean. Scan all sign choices and include
# test scalars on the exposed boundary.
n=0
for i,j in product(range(-12,13),range(-30,31)):
    m=F(i,24)
    r=F(1,4)-m*m
    t=F(j,15)
    z,p=2*t/(1+t*t),(1-t*t)/(1+t*t)
    a=1-2*r
    for z,p in ((z,p),(-z,-p)):
        assert (a*z-2*m)**2+(a*p+2*r)**2==2*a*(1-2*(m*z+r*(1-p)))
        assert 2*(m*z+r*(1-p))<=1
        n+=1
print('Scalar certificates',n)
