import sympy as sp
from sympy import Matrix, Rational as Q, sqrt, eye, zeros, kronecker_product as K, cos, sin
t,s,e=sp.symbols('t s e',real=True)
c=Q(3,4)*cos(t)+Q(1,4)*cos(3*t); print("4-ball hand: c(t)-cos^3 t =",sp.simplify(sp.expand_trig(c)-cos(t)**3))
X=Matrix([[0,1],[1,0]]); Z=Matrix([[1,0],[0,-1]]); J=Matrix([[0,-1],[1,0]]); I=eye(2); Y=sp.I*J
G=[K(X,I),K(Y,I),K(Z,X),K(Z,Y)]
print("four anticommuting +-1 readings:",all(G[i]*G[j]+G[j]*G[i]==(2*eye(4) if i==j else zeros(4)) for i in range(4) for j in range(4)))
v=lambda t:[sqrt(3)/2*cos(t),sqrt(3)/2*sin(t),cos(3*t)/2,sin(3*t)/2]
Xt=lambda t:sum((a*g for a,g in zip(v(t),G)),zeros(4))
H=(sp.I/2)*(G[0]*G[1])*(-1)+(sp.I/2)*3*(G[2]*G[3])*(-1)
D=(Xt(t).diff(t)-sp.I*(H*Xt(t)-Xt(t)*H)).applyfunc(sp.simplify); D2=(Xt(t).diff(t)+sp.I*(H*Xt(t)-Xt(t)*H)).applyfunc(sp.simplify)
print("one unchanging quantum law moves X_t:",D==zeros(4) or D2==zeros(4),"  X_t^2=1:",(Xt(t)**2).applyfunc(sp.simplify)==eye(4))
P=(eye(4)+G[0])/2; M=(eye(4)-G[0])/2
print("repeatable record of G0 wipes the other three:",[P*g*P+M*g*M==zeros(4) for g in G[1:]])
print("state in second plane: max_t x_t = 1/2, boundary but nothing certain (C2 fails)")
f=lambda t:cos(t+e*sin(4*t)); print("quarter-turn world f^2+f(+pi/2)^2-1 =",sp.simplify(sp.expand_trig(f(t)**2+cos(t+sp.pi/2+e*sin(4*t))**2)-1))
x=sp.symbols('x'); g=Q(7,5)*x-Q(2,5)*x**3; print("C1 world c=1.4x-0.4x^3: g(1)=",g.subs(x,1)," min slope on [-1,1]:",min(g.diff(x).subs(x,k) for k in (-1,0,1))," harmonics 1.1,-0.1:",sp.simplify(sp.expand_trig(Q(11,10)*cos(t)-Q(1,10)*cos(3*t))-g.subs(x,cos(t))))
