from sympy import *
R,L,p,g,ga,mu,K,e,q,r=symbols('R L phi0 g gamma mu K e q r',positive=True)
E=2*pi*p**2/(1/R-1/L); kap=ga*p/(R**2*(1/R-1/L)); A=4*pi*R**2
print("World2 K_eff:",simplify(diff(E,R)/(kap*diff(A,R))), " L->oo:",limit(diff(E,R)/(kap*diff(A,R)),L,oo))
# World 4: c=1-e G(r)-q b(r)
G=Function('G');b=Function('b')
c=1-e*G(r)-q*b(r); kap=diff(c,r); dRde=G(r)/kap; dRdq=b(r)/kap
print("World4 dE/(kappa dA) at fixed q:",simplify(1/(kap*8*pi*r*dRde)))
Keff=1/(8*pi*r*(mu/r)); print("G=mu/r:",simplify(Keff),"  Phi=",simplify(-(Keff*kap*8*pi*r*dRdq)))
