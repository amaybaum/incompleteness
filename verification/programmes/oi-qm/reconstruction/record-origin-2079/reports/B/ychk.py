from sympy import Matrix,eye,I,Rational as R,zeros
from sympy import kronecker_product as kp
E=eye(2);X=Matrix([[0,1],[1,0]]);Z=Matrix([[1,0],[0,-1]]);Y=Matrix([[0,-I],[I,0]])
def ax(c,s): return c*Z+s*X
def op(d): return kp(*[d.get(i,E) for i in(1,2,3)])
def C(i,j,s): return (eye(8)+op({i:s}))/2+(eye(8)-op({i:s}))/2*op({j:Y})
a=ax(R(3,5),R(4,5)); b=ax(R(5,13),R(12,13))
Cd=lambda i,j,s:C(i,j,s).H
W=(C(2,3,b)*Cd(1,2,a)*Cd(2,3,b)*C(1,2,a)*C(1,3,a)).expand()
print("D's word is the identity:",W==eye(8))
# principle 5 for results on cell 3: x1 (Ypart) : C23 then C12
s=ax(R(4,5),R(-3,5)) # perpendicular to a
bp=ax(R(12,13),R(-5,13))
rho=op({1:(E+s)/2,2:(E+bp)/2,3:(E+Z)/2})
r2=(C(2,3,b)*rho*Cd(2,3,b)).expand()
f=lambda r,o:(r*o).trace().expand()
print("Y2 s3 correlations (Z,X):",[f(r2,op({2:Y,3:t})) for t in(Z,X)],"Y2 alone",f(r2,op({2:Y})))
r3=(C(1,2,a)*r2*Cd(1,2,a)).expand()
print("then contact 1->2: <s1 t3> (Z,X)",[f(r3,op({1:s,3:t})) for t in(Z,X)])
# pair rule: cell 1 with a partner in the state cell 2 shows, cell 2 alone in the disc -> s1 must vanish
# real bits: B not trivial
J=Matrix([[0,1],[-1,0]]);Y0=Y;Y=J
W=(C(2,3,Z)*C(1,2,Z).T*C(2,3,Z).T*C(1,2,Z)*C(1,3,Z))
print("real bits: word = controlled Z:",W==(eye(8)+op({1:Z}))/2+(eye(8)-op({1:Z}))/2*op({2:Z}))
