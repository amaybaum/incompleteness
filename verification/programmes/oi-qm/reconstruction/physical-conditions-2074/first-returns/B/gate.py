# CNOT weight p=17/50 > 1/3 when B's hidden states are not preparable (Kochen-Specker), exact inequalities
from sympy import *
ok=lambda n,c:print(("PASS " if c else "FAIL ")+n)
p=Rational(17,50);k=Rational(4,5);c=symbols('c')
c=solve(2*(Rational(1,2)+2*p)*c*k**3/3+(1+p)*(1-k**2)-2*p,c)[0]
h=(p-c*k**3/3)/(1-k**2); a=(p-2*p*2*c*k**3/3)/(1-k**2)
print("c,h,a =",c,h,a)
ok("0<c<1",0<c<1); ok("cap probabilities >=0",all(x>=0 for x in [1+h+a+p,1-h-a+p,1+h-a-p,1-h+a-p])); ok("on the edge h+a=1+p",h+a==1+p)
# I0,I2,I4 = int_0^k u^j sqrt(1-u^2)
A=asin(k);r=sqrt(1-k**2)
I0=(k*r+A)/2;I2=(A-k*r*(1-2*k**2))/8;I4=(3*I2-k**3*r**3)/6
u=symbols('u')
ok("antiderivatives",all(simplify(diff(e,u)-u**j*sqrt(1-u**2))==0 for j,e in [(0,(u*sqrt(1-u**2)+asin(u))/2),(2,(asin(u)-u*sqrt(1-u**2)*(1-2*u**2))/8),(4,(3*(asin(u)-u*sqrt(1-u**2)*(1-2*u**2))/8-u**3*(1-u**2)*sqrt(1-u**2))/6)]))
lo=(I0-c**2*I2/2-c**4*I4/2)/2   # sqrt(1-x)>=1-x/2-x^2/2 on [0,1]
# asin(4/5) lower bound by its positive Taylor series, rational
al=sum(binomial(2*n,n)*k**(2*n+1)/Integer(4**n*(2*n+1)) for n in range(25))
lin=expand(lo); slope=lin.coeff(asin(k)); ok("lower bound increasing in asin",slope>0)
val=lin.subs(asin(k),al); print("Bell part >=",N(val,8)," p =",N(p,8)); ok("Bell part >= p (rational inequality)",val>=p)
