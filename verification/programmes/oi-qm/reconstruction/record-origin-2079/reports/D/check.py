import sympy as sp, itertools
from sympy import Matrix, eye, zeros, Rational as Q
I2=eye(2);X=Matrix([[0,1],[1,0]]);Z=Matrix([[1,0],[0,-1]]);J=Matrix([[0,1],[-1,0]])
P0=Matrix([[1,0],[0,0]]);P1=Matrix([[0,0],[0,1]])
def k(*m):
    r=m[0]
    for x in m[1:]: r=sp.Matrix(sp.kronecker_product(r,x))
    return r
def C(i,j,V,n):  # control i target j
    a=[I2]*n;b=[I2]*n;a[i]=P0;b[i]=P1;b[j]=V
    return k(*a)+k(*b)
C2=C(0,1,J,2)
print("det CJ, CNOT, CZ on 2 cells",C2.det(),C(0,1,X,2).det(),C(0,1,Z,2).det())
print("CJ^2 = Z x 1:",C2*C2==k(Z,I2))
c13=C(0,2,J,3);c23=C(1,2,J,3);c12=C(0,1,J,3)
W=c23*c12.T*c23.T*c12*c13
CZ=k(C(0,1,Z,2),I2)
print("five contacts = CZ12 x 1:",W==CZ,"  = -:",W==-CZ)
if W!=CZ: print((W*CZ).tolist())
W2=c23.T*c12.T*c23*c12*c13; print("variant = CZ x 1:",W2==CZ)
# classical bits: same word with X instead of J is trivial
def w(V):
    a=C(0,2,V,3);b=C(1,2,V,3);c=C(0,1,V,3); return b*c.T*b.T*c*a
print("classical word trivial:",w(X)==eye(8))
# CZ as contact: blank |0>, record |+>->|->
plus=Matrix([1,1]);minus=Matrix([1,-1])
g=C(0,1,Z,2)
e0=Matrix([1,0]);e1=Matrix([0,1])
print("record:",g*k(e0,plus)==k(e0,plus),g*k(e1,plus)==k(e1,minus),"blank:",g*k(e0,e0)==k(e0,e0),g*k(e1,e0)==k(e1,e0))
# recorder of CJ: every real start r -> orthogonal
x,y=sp.symbols('x y',real=True); r=Matrix([x,y]); print("CJ: <r|J r> =",sp.expand((r.T*J*r)[0]))
# info of t x 1 becomes hidden: CJ (X x 1) CJ^T
h=C2*k(X,I2)*C2.T; print("X x 1 ->",[(n) for n,m in (("JxJ",k(J,J)),("-JxJ",-k(J,J))) if h==m])
# f-world: m = min over cells of smallest eigenvalue of cell state; CNOT of Bell x centre
v=Matrix([1,0,0,1]); bell=v*v.T/2; rho=k(bell,I2/2)
G=k(C(0,1,X,2),I2); rho2=G*rho*G.T
def marg(R,i,n=3):
    M=zeros(2,2)
    for a in range(2):
        for b in range(2):
            E=zeros(2,2);E[b,a]=1;l=[I2]*n;l[i]=E;M[a,b]=(R*k(*l)).trace()
    return M
for R in (rho,rho2): print("smallest eigenvalues of cells",[min(marg(R,i).eigenvals()) for i in range(3)])
