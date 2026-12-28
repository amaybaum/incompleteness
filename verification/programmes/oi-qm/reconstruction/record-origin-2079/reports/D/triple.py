# two-cell world T_D: vectors A,B (cells), C (hidden, shared); numbers M1=A C^T, M2=B C^T, M3=A B^T.
# visible: cell1 = M1 z, cell2 = M2 z, correlations M3.  D=3 shown, identities are symbolic.
from sympy import *
D=3
A=Matrix(symbols('A0:3'));B=Matrix(symbols('B0:3'));Cc=Matrix(symbols('C0:3'))
z=Matrix([0,0,1]); a=Matrix([Rational(2,3),Rational(-1,3),Rational(2,3)])
# rotation R with R z = a : product of two reflections, exact
def refl(n): return eye(3)-2*n*n.T/(n.T*n)[0]
R=refl(z-a)*diag(-1,1,1); assert R*z==a and R*R.T==eye(3) and R.det()==1
def nums(A,B,C): return (A*C.T,B*C.T,A*B.T)
def g(M): M1,M2,M3=M; return (R*M1.T*R, M3.T*R, R*M2.T)
E=lambda t:tuple(m.expand() for m in t)
print("g = exchange of A and C (linear on numbers):",E(g(nums(A,B,Cc)))==E(nums(R*Cc,B,R.T*A)))
print("undone by itself:",E(g(g(nums(A,B,Cc))))==E(nums(A,B,Cc)))
M=nums(A,B,Cc); print("b:",expand((a.T*g(M)[0]*z)[0]-(a.T*M[0]*z)[0])==0)
prod=lambda x,y:(x*z.T,y*z.T,x*y.T)
print("a x y -> a x y:",E(g(prod(a,B)))==E(prod(a,B)),"; a' x y -> a' x (-y):",E(g(prod(-a,B)))==E(prod(-a,-B)))
t=Matrix([1,2,0]); assert (t.T*a)[0]==0
G=g(prod(t,zeros(3,1))); print("t x 1 -> visible cell1, cell2, corr:",(G[0]*z).T,(G[1]*z).T,G[2]==zeros(3,3)," hidden M1 nonzero:",G[0]!=zeros(3,3))
