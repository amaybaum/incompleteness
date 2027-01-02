# RN holes, G=c=1: S=f(A) obeys the first law and slow-work clause for ANY f; temperature depends on kappa alone iff f''=0.
from sympy import *
r,Q,a,b=symbols('r Q a b',positive=True)   # r = outer radius
M=(r+Q**2/r)/2; A=4*pi*r**2; k=(r**2-Q**2)/(2*r**3); Phi=Q/r
print("first law residues:",simplify(diff(M,r)-k*diff(A,r)/(8*pi)),simplify(diff(M,Q)-k*diff(A,Q)/(8*pi)-Phi))
J=simplify(diff(A,r)*diff(k,Q)-diff(A,Q)*diff(k,r)); print("dA^dkappa =",J,"(zero only at Q=0)")
for name,f in(("aA",lambda x:a*x),("aA+bA^2 (control)",lambda x:a*x+b*x**2)):
    x=symbols('x'); beta=diff(f(x),x).subs(x,A)*k**-1/(8*pi)**-1
    S=f(A); print(name,": dS-beta(dM-Phi dQ) =",simplify(diff(S,r)-beta*diff(M,r)),simplify(diff(S,Q)-beta*(diff(M,Q)-Phi)),
     "; change of beta along fixed kappa =",factor(simplify(diff(beta,r)*diff(k,Q)-diff(beta,Q)*diff(k,r))))
