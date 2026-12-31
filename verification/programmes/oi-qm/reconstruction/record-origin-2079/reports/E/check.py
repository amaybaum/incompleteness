from sympy import *
s,t,z=symbols('s t z',real=True)
# (|x|^{4/3}+|y|^{4/3})^3-(x^4+6x^2y^2+y^4) with x=s^3,y=t^3
print("norm bound:",factor((s**4+t**4)**3-(s**12+6*s**6*t**6+t**12)))
x,y=symbols('x y',real=True)
print("fourth powers:",expand((x+y)**4+(x-y)**4-2*(x**4+6*x**2*y**2+y**4)))
print("CHSH:",simplify(4*2**Rational(-1,4)-2**Rational(7,4)), (4*2**Rational(-1,4))**4, ">", (2*sqrt(2))**4)
q=x**4+y**4+z**4
print("Hessian:",factor(hessian(q,(x,y,z)).det()))
# half turns S_a v = 2 phi_a(v) a - v among the signed permutations: list
from itertools import permutations,product
axes=[]
for p in permutations(range(3)):
  for e in product([1,-1],repeat=3):
    M=zeros(3)
    for i in range(3): M[i,p[i]]=e[i]
    if M!=eye(3) and M*M==eye(3) and M.trace()==-1: axes.append(tuple((M-eye(3)).nullspace()[0]))
print("half turns:",len(axes),axes)
