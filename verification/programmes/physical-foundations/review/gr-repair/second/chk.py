import sympy as s
b,E,e,ei,ej,B=s.symbols('beta E e e_i e_j b',positive=True)
S=lambda m:-b*m-b*m**2/E
print(s.series(S(e+B*e**2),e,0,3))
print('delta',S(1/b).subs(e,1), '=> beta/E*(1/beta)^2 =1/(beta E)=1/(2 s_H), s_H=beta E/2')
D=s.symbols('D')
r=s.expand(S(ei+D)-S(ei)); print('log ratio, linear part in Delta E:',s.factor(r.coeff(D,1)),' quadratic:',r.coeff(D,2))
d=s.symbols('d'); print('d-dim', [(k,s.Rational(k-1,k-2),s.Rational(2,k-2)) for k in (3,4,5)])
