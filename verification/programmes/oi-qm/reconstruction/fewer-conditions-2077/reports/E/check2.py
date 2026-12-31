# exact check of the d=3 formulas in REPORT2 (first-order map as in E2.lean, turns removed, kappa=(1,1,1), one further number)
from fractions import Fraction as F
from itertools import product
import random
R3=range(3)
def eps(i,j,k): return (i-j)*(j-k)*(k-i)//2
def act(Z,u):
    Q,R,P,h=Z; n,x,y,M,e=u
    return (0,[sum(Q[j][a][m]*M[a][m] for a in R3 for m in R3) for j in R3],
     [sum(R[m][l][b]*M[m][b] for m in R3 for b in R3) for l in R3],
     [[sum(Q[j][a][l]*x[a] for a in R3)+sum(R[j][l][b]*y[b] for b in R3)+sum(P[j][a][l][b]*M[a][b] for a in R3 for b in R3)-h[j][l]*e for l in R3] for j in R3],
     sum(h[j][l]*M[j][l] for j in R3 for l in R3))
def prod(i,k): 
    d=lambda a,b:int(a==b)
    return (1,[d(j,i) for j in R3],[d(j,k) for j in R3],[[d(j,i)*d(l,k) for l in R3] for j in R3],0)
rd=lambda u,i,k,a,b:F(u[0]+a*u[1][i]+b*u[2][k]+a*b*u[3][i][k],4)
random.seed(1);ok=0
for p,m in product(R3,R3):
    for _ in range(5):
        al,be,ga,et=[random.randint(-5,5) for _ in range(4)]
        Q=[[[al*eps(i,j,p)*(q==m) for q in R3] for j in R3] for i in R3]
        R=[[[be*eps(k,l,m)*(q==p) for l in R3] for k in R3] for q in R3]
        P=[[[[ga*eps(i,j,p)*eps(k,l,m) for l in R3] for k in R3] for j in R3] for i in R3]
        h=[[et*(a==p and b==m) for b in R3] for a in R3]; Z=(Q,R,P,h)
        i=(p+1)%3;k=(m+1)%3
        u=act(Z,act(Z,prod(i,k))); v=act(Z,act(Z,prod(p,m)))
        assert 4*rd(u,i,k,1,-1)==-al**2+be**2-ga**2 and 4*rd(u,i,k,-1,1)==al**2-be**2-ga**2
        assert 4*rd(v,p,m,-1,-1)==-et**2; ok+=1
print("d=3 component formulas exact in",ok,"cases")
