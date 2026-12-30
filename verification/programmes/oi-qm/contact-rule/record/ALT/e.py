# cells whose x and p are yes/no operators at any angle: when can parity of x and parity of p be asked together?
import sympy as sp
t,u=sp.symbols('t u',real=True); K=sp.kronecker_product
Z=sp.diag(1,-1); X=sp.Matrix([[0,1],[1,0]])
p=lambda a:sp.cos(a)*Z+sp.sin(a)*X
C=K(Z,Z)*K(p(t),p(u))-K(p(t),p(u))*K(Z,Z)
print("size^2 of the disturbance =",sp.factor(sp.simplify(sum(c**2 for c in C))))
for a,b in ((0,0),(sp.pi/2,sp.pi/2),(sp.pi/3,sp.pi/3),(0,sp.pi/2),(sp.pi/4,sp.pi/2)):
    print("angles",a,b,"compatible:",sp.simplify(C.subs({t:a,u:b})).is_zero_matrix)
# quantum contacts without Z1: copy times any phases on (x1,x2)
f=sp.symbols('f0:4',real=True); V=sp.diag(*[sp.exp(sp.I*k) for k in f]); CN=sp.Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]); I=sp.eye(2)
U=CN*V; h=lambda M:sp.simplify(U.H*M*U)
print("phase family keeps x1, x2->x1x2:",h(K(Z,I))==K(Z,I),h(K(I,Z))==K(Z,Z))
q=h(K(I,X)); r=h(K(X,I))
sol=lambda A,B:[sp.simplify(e) for e in (A-B) if sp.simplify(e)!=0]
print("Z1 leaves over (must vanish):",sol(q,K(I,X)),sol(r,K(X,X)))
