import sympy as s
e,b=s.symbols('e b')
d=s.symbols('d1:5')
def ser(m,N=3):
    r=1+sum(d[i]*e**(i+1) for i in range(N))
    eq=s.expand(r-2*m-r**3); sol={}
    for k in range(1,N+1):
        c=s.expand(eq).coeff(e,k).subs(sol); sol[d[k-1]]=s.simplify(s.solve(c,d[k-1])[0])
    return s.series(s.expand(r.subs(sol)**2),e,0,N+1)
print('A/4pi l^2, m=e:',ser(e)); print('m=e+b e^2:',ser(e+b*e**2))
# exact root and S', S'' at m: r - 2m - r^3=0 => r'=2/(1-3r^2), A=r^2
r=s.symbols('r'); rp=2/(1-3*r**2); A1=s.simplify(2*r*rp); A2=s.simplify(s.diff(A1,r)*rp)
print('dA/dm',A1,A1.subs(r,1),' d2A/dm2',s.factor(A2),A2.subs(r,1))
x=s.symbols('x'); 
rc=lambda m: 2/s.sqrt(3)*s.cos(s.acos(-3*s.sqrt(3)*m)/3)
print('root check',[s.N(rc(v)-2*v-rc(v)**3) for v in (0.01,0.1,0.19)])
