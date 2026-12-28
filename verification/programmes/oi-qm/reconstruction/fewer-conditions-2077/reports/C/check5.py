from fractions import Fraction as F
import sympy as sp, random
random.seed(1)
J=sp.Matrix([[0,-1],[1,0]]);I=sp.eye(2);Z=sp.diag(1,-1);X=sp.Matrix([[0,1],[1,0]]);P0=sp.diag(1,0);P1=sp.diag(0,1)
k=sp.kronecker_product
def pure():
    a,b=random.randint(-5,5),random.randint(1,5); n=sp.Integer(a*a+b*b); return sp.Matrix([sp.Rational(b*b-a*a,n),sp.Rational(2*a*b,n)])
rho=lambda v:v*v.T
def tr2(R): return sp.Matrix(2,2,lambda i,j:R[2*i,2*j]+R[2*i+1,2*j+1])
def tr1(R): return R[:2,:2]+R[2:,2:]
g=k(P0,I)+k(P1,J)
assert g.T*g==sp.eye(4) and g*g==k(Z,I)
for _ in range(20):
    v,y=pure(),pure(); R=g*k(rho(v),rho(y))*g.T
    assert tr2(R)==sp.diag(v[0]**2,v[1]**2)                       # cell fully dephased for EVERY partner state
    assert (y.T*J*y)[0]==0                                         # partner tells a from a' for EVERY sharp start
    assert tr1(R)==v[0]**2*rho(y)+v[1]**2*rho(J*y)
print("quarter-turn contact: orthogonal, det",g.det(),"; square = Z x 1 (half turn of the cell); records for every sharp start; neutral for none")
h=k(P0,I)+k(P1,X); print("contact with a neutral state (CNOT): det",h.det())
def lie(gs):
    B=[]
    def add(m):
        if sp.Matrix([list(x) for x in B+[m]]).rank()>len(B): B.append(m)
    for m in gs: add(m)
    i=0
    while i<len(B):
        for j in range(i): add(B[i]*B[j]-B[j]*B[i])
        i+=1
    return len(B)
print("turns + quarter-turn coupling 1->2:",lie([k(J,I),k(I,J),k(Z,J)]),"; both ways:",lie([k(J,I),k(I,J),k(Z,J),k(J,Z)]))
