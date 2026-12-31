# exact checks for PROOFS2: signs, and "no part of T0 is kept by all g(turn)g^-1" for m = 3, 5 with a non-quantum choice of J, B
from itertools import product
from fractions import Fraction as F
for e1,e2,e12 in product((1,-1),repeat=3):
    if (e1,e2,e12) in ((-1,1,1),(1,-1,1),(1,1,-1),(-1,-1,-1)):
        print((e1,e2,e12), min(F(1+p*e1+q*e2+p*q*e12,4) for p in (1,-1) for q in (1,-1)))
import sympy as sp
def turn(m,i,j):
    t=sp.eye(m); c,s=sp.Rational(3,5),sp.Rational(4,5); t[i,i]=c;t[j,j]=c;t[i,j]=-s;t[j,i]=s; return t
for m in (3,5):
    J=sp.diag(*([1]*(m-1)+[-1])); Sa=sp.diag(*([1]+[-1]*(m-1))); t=turn(m,m-2,m-1); u=turn(m,0,1)
    print(m,'V2->V12 nonzero:',(t-J*t*J)!=sp.zeros(m),' V1->V12 nonzero:',(u-Sa*u*Sa)!=sp.zeros(m))
# pair-level world with contacts that can't be undone: k stores <ZZ> in h, k' shows h
Z=sp.diag(1,-1); ZZ=sp.kronecker_product(Z,Z); h=sp.Rational(1,4)
for s in (1,-1): print('k\' output eigenvalues at h=',s*h, sorted((sp.eye(4)/4+s*h*ZZ).eigenvals()))
