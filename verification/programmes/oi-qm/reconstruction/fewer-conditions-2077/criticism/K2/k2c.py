from sympy import *
G=zeros(8);
for i in(0,7):
    for j in(0,7): G[i,j]=Rational(1,2)
W=(eye(8)/2-G)/3
C23=zeros(8)
for a in range(2):
    for b in range(2):
        for c in range(2): C23[4*a+2*b+(c^b),4*a+2*b+c]=1
def cond(M,v):   # pair 12 given pure v on 3 (unnormalised)
    v=Matrix(v);P=kronecker_product(eye(4),v);return (P.T*M*P)
W2=C23*W*C23.T
for n,M in(('before',W),('after CNOT23',W2)):
    for v in([1,0],[1,1],[1,-1]):
        r=cond(M,v);print(n,v,'eigenvalues of pair 12 (unnormalised)',sorted(r.eigenvals().items()))
