import sympy as sp
A,B,C,D,E,c=sp.symbols('A B C D E c',positive=False)
for d in (2,3):
    b=sp.symbols('b'); l=sp.symbols('l0:%d'%d); m=sp.symbols('m0:%d'%d)
    if d==2:
        u,v=sp.symbols('u v'); P=lambda u:((1-u*u)/(1+u*u),2*u/(1+u*u)); M=P(u);Mp=P(v)
    else:
        u,v,x,y=sp.symbols('u v x y'); P=lambda u,x:(2*u/(1+u*u+x*x),2*x/(1+u*u+x*x),(1-u*u-x*x)/(1+u*u+x*x)); M=P(u,x);Mp=P(v,y)
    L2=sum(t*t for t in l)
    P3=A*b**3+B*b*L2
    phi=sum(m[i]*(C*b**2*l[i]+D*l[i]*L2+E*l[i]**3) for i in range(d))
    f=phi-c*P3
    g=c*sp.diff(f,b)+sum(m[i]*sp.diff(f,l[i]) for i in range(d))
    g=g.subs(b,c).subs(dict(zip(l,Mp))).subs(dict(zip(m,M)))
    num=sp.Poly(sp.numer(sp.together(g)),*( (u,v) if d==2 else (u,v,x,y)))
    print(d,sp.solve([q for q in num.coeffs()],[A,B,C,D,E],dict=True))
from fractions import Fraction as Fr
def cum(w):
    Z=sum(w.values()); mo=lambda j:Fr(sum(k**j*x for k,x in w.items()),Z)
    a,b_,c_=mo(2),mo(4),mo(6); return a,b_-3*a*a,c_-15*b_*a+30*a**3
print('1,4,1',cum({-1:1,0:4,1:1}))
# values -2..2, symmetric weights w1,w2 (prob each), variance s rational: 2(w1+4w2)=s, 2(w1+16w2)=3s^2, 2(w1+64w2)=15 s^3; add value 3
w1,w2,w3,s=sp.symbols('w1 w2 w3 s')
sol=sp.solve([2*(w1+4*w2+9*w3)-s,2*(w1+16*w2+81*w3)-3*s**2,2*(w1+64*w2+729*w3)-15*s**3],[w1,w2,w3],dict=True)[0]
s0=sp.Integer(1); W=[sp.nsimplify(sol[z].subs(s,s0)) for z in (w1,w2,w3)]; W0=1-2*sum(W); print('probs',W0,W)
q=sp.ilcm(*[z.q for z in W+[W0]]); w={0:int(W0*q)}
for i,z in enumerate(W): w[i+1]=w[-i-1]=int(z*q)
print(w,cum(w))
