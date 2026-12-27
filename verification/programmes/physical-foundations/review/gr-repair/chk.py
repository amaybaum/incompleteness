import sympy as sp
m,e,b,E,B,R,r0,d=sp.symbols('m e b E B R r0 d',positive=True)
S=lambda M:-B*M-B*M**2/E
s=sp.expand(S(e+b*e**2)); print(sp.factor(s.coeff(e,1)),sp.factor(s.coeff(e,2)))
# exact cubic check of A(m)  (E=R, G=c=1)
r=R-m-3*m**2/(2*R); print(sp.series(sp.expand(r*(1-r**2/R**2)-2*m),m,0,3))
# regular centre: shell at r0, central clock instead of exterior Killing clock
fi=1-r0**2/R**2; fo=fi-2*m/r0
N=sp.sqrt(fo/fi)   # dt_centre = N dt_ext ; energy on centre clock = int dM / N
mc=sp.integrate(sp.series(1/N,m,0,2).removeO(),m); print('m on centre clock:',sp.simplify(mc))
# general d
G=sp.symbols('G',positive=True); D=sp.symbols('D',positive=True)
A=R**(D-1); ST=A/(8*sp.pi*G*R); dE=sp.diff(A,R)/R/(8*sp.pi*G)
print('E/ST',sp.simplify(sp.diff((D-1)/(D-2)*ST,R)/dE), 'mean/crit',sp.simplify((D-1)/(D-2)*2/(D-1)))
