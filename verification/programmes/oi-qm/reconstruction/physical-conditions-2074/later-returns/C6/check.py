import sympy as sp
from sympy import Matrix, eye, kronecker_product as K, cos, sin, Rational as Q
t,a,b=sp.symbols('t a b',real=True)
X=Matrix([[0,1],[1,0]]); Z=Matrix([[1,0],[0,-1]]); J=Matrix([[0,-1],[1,0]]); I=eye(2)
YY=-K(J,J); d=lambda u:cos(u)*Z+sin(u)*X
rho=lambda u,v:K((I+d(u))/2,(I+d(v))/2)
# contact exp(-i t s YY/2), s=z1z2=+-1 averaged: real part
def eff(u,v):
    out=sp.zeros(4)
    for s in (1,-1):
        U=cos(t/2)*eye(4)-sp.I*s*sin(t/2)*YY; out+=U*rho(u,v)*U.H/2
    return out.applyfunc(sp.simplify)
F=eff(a,b)
w=(eye(4)+Q(1,2)*(K(X,X)+K(Z,Z)))/4     # T = I/2, even mix of products
print("prob of every outcome in witness:",sp.simplify(4*(w*F).trace()),"/4 (min 1/8)")
mix=sum((rho(u,v) for u,v in ((0,0),(sp.pi,sp.pi),(sp.pi/2,sp.pi/2),(-sp.pi/2,-sp.pi/2))),sp.zeros(4))/4
print("witness is a mixture of four products:",(mix-w).applyfunc(sp.simplify)==sp.zeros(4))
print("pair correlations of any laws' product state (ZZ,XX,ZX,XZ):",[sp.simplify((F*K(p,q)).trace()) for p,q in ((Z,Z),(X,X),(Z,X),(X,Z))]," independent of t; Z1:",sp.simplify((F*K(Z,I)).trace()))
