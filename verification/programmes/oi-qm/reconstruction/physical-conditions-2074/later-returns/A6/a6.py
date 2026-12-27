from fractions import Fraction as F
import random
random.seed(1)
def J3(u): return [[0,0,0,0],[0,0,-u[2],u[1]],[0,u[2],0,-u[0]],[0,-u[1],u[0],0]]
def B(w): d=len(w); return [[0]+list(w)]+[[w[i]]+[0]*d for i in range(d)]
def kr(A,C,W): n=len(A); return [[sum(A[i][k]*W[k][l]*C[j][l] for k in range(n) for l in range(n)) for j in range(n)] for i in range(n)]
def E(W,a,b): p=[1]+a;q=[1]+b; return sum(p[i]*W[i][j]*q[j] for i in range(len(p)) for j in range(len(q)))
neg=lambda a:[-t for t in a]
bad=0
for _ in range(50):
    al,be,ga=[F(random.randint(-5,5),random.randint(1,4)) for _ in range(3)]
    u=[0,0,1];w=[0,0,1];t=F(random.randint(1,9),7);a=[(1-t*t)/(1+t*t),2*t/(1+t*t),0];b=[F(3,5),F(4,5),0]
    Z=lambda W:[[al*x+be*y+ga*z for x,y,z in zip(*r)] for r in zip(kr(J3(u),B(w),W),kr(B(u),J3(w),W),kr(J3(u),J3(w),W))]
    W=[[p*q for q in [1]+b] for p in [1]+a]; Q=Z(Z(W))
    bad+=E(Q,neg(a),b)!=al**2-be**2-ga**2; bad+=E(Q,a,neg(b))!=be**2-al**2-ga**2
print("d=3 second-order identities, failures:",bad)
for d in (4,5,6):
    A=[[0]*(d+1) for _ in range(d+1)]
    for i in range(1,d+1):
        for j in range(1,i): A[i][j]=random.randint(-3,3);A[j][i]=-A[i][j]
    a=[1]+[0]*(d-1);b=[0,1]+[0]*(d-2);w=[1]+[0]*(d-1); W=[[p*q for q in [1]+b] for p in [1]+a]
    Q=kr(A,B(w),kr(A,B(w),W)); print("d",d,": J_A x B_w at e_a x e_-b:",E(Q,a,neg(b)),"= -|Aa|^2 =",-sum(A[i][1]**2 for i in range(d+1)))
