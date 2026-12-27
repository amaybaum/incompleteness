import sympy as sp
from sympy import Matrix, Rational as Q, sqrt, eye, kronecker_product as K, zeros
Z=Matrix([[1,0],[0,-1]]); X=Matrix([[0,1],[1,0]]); I=eye(2); Y2=K(X*Z,X*Z)
CN=Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
cz,cx=sp.symbols('cz cx',real=True)
r=(I+cz*Z+cx*X)/2; w=CN*K(r,(I+Z)/2)*CN.T
ev=lambda a,b:sp.simplify((w*K(a,b)).trace())
print("record of c=(cz,cx): ZZ,XX,Z1,1Z,X1,1X,ZX,XZ =",[ev(*p) for p in ((Z,Z),(X,X),(Z,I),(I,Z),(X,I),(I,X),(Z,X),(X,Z))])
# undoing as a map of local statistics: (z,x)out=(<Z1>,<XX>). Lands in the disc for every pair state iff the readings anticommute
U,W=K(Z,I),K(X,X); print("undo well defined, disc-valued (Z1,XX anticommute, square 1):",U*W+W*U==zeros(4),U*U==eye(4),W*W==eye(4))
print("undone CNOT^-1 = same: ",[sp.simplify((CN.T*w*CN*K(a,I)).trace()) for a in (Z,X)])
# YY invisible: two different real states with equal local statistics
print("YY of the record (not visible to disc x disc readings):",sp.simplify((w*Y2).trace()), " undoing uses no YY")
# steered device states: P(f|theta,+) with f=(1+u.n)/2 general real effect
t=sp.symbols('t',real=True); w1=w.subs({cz:0,cx:1}); A=(I+sp.cos(t)*Z+sp.sin(t)*X)/2
b=sp.simplify(2*Matrix(2,2,lambda i,j:sum((A*w1.extract([k,2+0*k] if False else [k*0+i, i+2],[j,j+2]))[a,a] for a in range(2) for k in [0])))
print("steered device state (z,x):",[sp.simplify((b*M).trace()) for M in (Z,X)])
V=Q(3,4); c,s=Q(4,5),Q(3,5); print("V=3/4: CHSH =",2*(c+s*V),"= 2sqrt(1+V^2) =",2*sqrt(1+V*V))
# error version
import math
for eps,dl,v in ((0,0,1),(.01,.005,.99),(.02,.02,.9),(.05,.05,.8)):
    print("eps,delta,V",eps,dl,v,"CHSH>=",round(2*math.hypot(1-2*eps,v-math.sqrt(2*dl)),4))
