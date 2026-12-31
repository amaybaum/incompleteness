# (1) links crossing a slightly deformed sphere r = R(1+d*K4): first-order change of count and of area.
# (2) de Sitter at fixed Lambda: horizon area against mass, second order. Exact algebra.
import sympy as s
th,ph,d=s.symbols('theta phi d',real=True)
n=(s.sin(th)*s.cos(ph),s.sin(th)*s.sin(ph),s.cos(th))
def K(l): 
    q=sum(x**4 for x in n)-s.Rational(3,5); return {0:s.Integer(1),2:n[2]**2-s.Rational(1,3),4:q}[l]
for l in (0,2,4):
    dA=s.integrate(s.integrate(2*K(l)*s.sin(th),(ph,0,2*s.pi)),(th,0,s.pi))/(4*s.pi)          # dA/A per d
    p=s.symbols('p'); tot=0
    for ax in range(3):
        e=[0,0,0]; e[(ax+1)%3]=s.cos(p); e[(ax+2)%3]=s.sin(p)
        k={0:s.Integer(1),2:e[2]**2-s.Rational(1,3),4:sum(x**4 for x in e)-s.Rational(3,5)}[l]
        tot+=s.integrate(k,(p,0,2*s.pi))     # d(projected area)/R^2 = closed line integral on the equator
    print('l =',l,' dA/A =',s.simplify(dA),' dN/N =',s.simplify(tot/(3*s.pi)))
m,E=s.symbols('m E',positive=True)   # f=1-2m'/r-r^2/R^2, units R=1, m = Gm'/c^2R ; r=1-m+...
a1,a2=s.symbols('a1 a2'); r=1+a1*m+a2*m**2
eq=s.series(s.expand(r-2*m-r**3),m,0,3).removeO()
sol=s.solve([eq.coeff(m,1),eq.coeff(m,2)],[a1,a2],dict=True)[0]
A=s.series(s.expand(r.subs(sol)**2),m,0,3).removeO(); print('A/A0 =',A,' ratio second/first =',s.nsimplify(A.coeff(m,2)/A.coeff(m,1)))
