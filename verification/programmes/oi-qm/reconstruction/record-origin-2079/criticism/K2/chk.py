from sympy import *
# (1) 2-dim identity behind 3.10: P-1 is a square over a positive factor
g,f,k=symbols('g f k',real=True)
# recorder boundary q=f(g), slope k; tangent reading e=(-k,1)/(f-g k)
D=f-g*k; P=f**2/((1-g**2)*(D**2-k**2))
print('P-1 =',factor(P-1))
# (2) T_3: g exchanges A and C (A->R C, C->R^T A), exact, D=3, many triples
import random
random.seed(1)
def q():
    a,b,c,d=[Rational(random.randint(-3,3)) for _ in range(3)]+[Rational(random.randint(1,4))]
    n=a*a+b*b+c*c+d*d
    return Matrix([[a*a+b*b-c*c-d*d,2*(b*c-a*d),2*(b*d+a*c)],[2*(b*c+a*d),a*a-b*b+c*c-d*d,2*(c*d-a*b)],[2*(b*d-a*c),2*(c*d+a*b),a*a-b*b-c*c+d*d]])/n
z=Matrix([0,0,1]); ok=True
for _ in range(15):
    R=q(); a=R*z; A,B,C=[q()*z for _ in range(3)]
    A2,C2=R*C,R.T*A
    M1,M2,M3=A*C.T,B*C.T,A*B.T
    N1,N2,N3=A2*C2.T,B*C2.T,A2*B.T
    ok&= N1==R*M1.T*R and N2==M3.T*R and N3==R*M2.T          # linear on the numbers
    ok&= (a.T*N1*z)==(a.T*M1*z)                              # b
    for s in (1,-1):                                         # c, no blank: recorder B -> s B
        A,C=s*a,z; A2,C2=R*C,R.T*A
        ok&= B*(C2.T*z)==s*B and A2*(C2.T*z)==s*a
print('T_3:',ok)
# (3) 3.3 numbers: K=l4 disc, a=(1,0), r=(1,0): g^3=g, rank 4
c=Matrix([1,0,0]);l=Matrix([[0,1,0]]);u=Matrix([[1,0,0]]);r=Matrix([0,1,0])
KP=lambda X,Y:kronecker_product(X,Y)
def side(s): return (u+s*l)/2,(c+s*r)
g_=sum((KP(side(s)[1]*side(s)[0], c*u+s*r*l) for s in (1,-1)),zeros(9))
print('3.3 rank',g_.rank(),'g^3=g',g_**3==g_,'g^2=1 on image')
# (4) D's Lean-free identity P4
J=Matrix([[0,1],[-1,0]]);I2=eye(2);p0=diag(1,0);p1=diag(0,1);k3=lambda a,b,c:kronecker_product(a,b,c)
C12=k3(p0,I2,I2)+k3(p1,J,I2);C23=k3(I2,p0,I2)+k3(I2,p1,J);C13=k3(p0,I2,I2)+k3(p1,I2,J)
Z=diag(1,-1)
print('P4',C23*C12.T*C23.T*C12*C13==k3(p0,I2,I2)+k3(p1,Z,I2))
