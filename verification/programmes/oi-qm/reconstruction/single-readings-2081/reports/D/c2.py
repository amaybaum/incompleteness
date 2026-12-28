from sympy import *
I2=eye(2);X=Matrix([[0,1],[1,0]]);Y=Matrix([[0,-I],[I,0]]);ZZ=diag(1,-1)
K=lambda a,b:Matrix(kronecker_product(a,b))
P0=(I2+ZZ)/2;P1=(I2-ZZ)/2
# score "stays = a, reversed = a'" over six starts, contact with V = half turn about X
s=0
for S in(X,Y,ZZ):
  for e in(1,-1):
    rho=(I2+e*S)/2; s+=(rho*rho).trace()/2+(X*rho*X*(I2-e*S)/2).trace()/2
print("score",simplify(s/6))
# V' = half turn of a plane: blank axes; n*c -> n*(blank axis), in quantum bits exactly one axis
g=K(P0,I2)+K(P1,X); r=g*K(X,I2)*g.H; print("X*1 ->",[ (n1+n2) for n1,a in zip("1XYZ",(I2,X,Y,ZZ)) for n2,b in zip("1XYZ",(I2,X,Y,ZZ)) if simplify((r*K(a,b)).trace())!=0])
# strong link from perfect start: |+>|0>, CHSH^2/4 = sum of two largest eigenvalues of T^tT
v=g*K(Matrix([1,1])/sqrt(2),Matrix([1,0])); R=v*v.H
T=Matrix(3,3,lambda i,j:simplify((R*K((X,Y,ZZ)[i],(X,Y,ZZ)[j])).trace())); print(T)
# real three-state cells: W = 2x2 blocks of antisymmetric 3x3 can't be orthogonal: column block gives |w1|^2+|w2|^2 - w1w1^t - w2w2^t = 1
a=symbols('a0:3',real=True);b=symbols('b0:3',real=True)
M=(sum(x*x for x in a+b))*eye(3)-Matrix(a)*Matrix(a).T-Matrix(b)*Matrix(b).T-eye(3)
print("real 3-state universal recorder:",groebner([M[i,j] for i in range(3) for j in range(i,3)],*a,*b).exprs)
