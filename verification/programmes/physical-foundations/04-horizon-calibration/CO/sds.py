import sympy as s
M,L,r=s.symbols('M Lambda r',positive=True)
f=1-2*M/r-L*r**2/3
R=s.symbols('R',positive=True)
Mof=s.solve(f.subs(r,R),M)[0]          # M(R) at fixed L
k=-s.diff(f,r).subs(r,R).subs(M,Mof)/2 # kappa>0 at cosmological horizon
A=4*s.pi*R**2
print('fixed L: dM + kappa dA/8pi =',s.simplify(s.diff(Mof,R)+k*s.diff(A,R)/(8*s.pi)))
print('control wrong sign:',s.simplify(s.diff(Mof,R)-k*s.diff(A,R)/(8*s.pi)))
Lof=s.solve(f.subs(r,R).subs(M,0),L)[0]
P=-Lof/(8*s.pi); V=s.Rational(4,3)*s.pi*R**3
print('family: dE,VdP,kappa dA/8pi =',1,s.simplify(V*s.diff(P,R)),s.simplify((k.subs(L,Lof))*s.diff(A,R)/(8*s.pi)))
# curvature of S=sig*A at fixed L wrt E_H=-M, at M=0
S=A/4; dS=s.diff(S,R)/(-s.diff(Mof,R)); d2=s.diff(dS,R)/(-s.diff(Mof,R))
R0=s.symbols('R0',positive=True); sub={L:3/R0**2,R:R0}
print('beta',s.simplify(dS.subs(sub)),"s''",s.simplify(d2.subs(sub)),' beta/E =',s.simplify((dS.subs(sub))/R0))
# off-centre static probe: Killing energy e = m sqrt(f(r0)) conserved label; Misner total M is its asymptotic-like mass
