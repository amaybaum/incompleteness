# reach of U^t against V = max_j h_j/j (d=1, exact integers, Laurent polynomials as dicts); no stability needed for this part
import random
from fractions import Fraction as F
from itertools import permutations
def add(a,b):
    r=dict(a)
    for k,v in b.items():
        r[k]=r.get(k,0)+v
        if r[k]==0: del r[k]
    return r
def mul(a,b,s=1):
    r={}
    for i,x in a.items():
        for j,y in b.items(): r[i+j]=r.get(i+j,0)+s*x*y
    return {k:v for k,v in r.items() if v}
def mm(A,B):
    n=len(A);R=[[{} for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(n):
            for k in range(n): R[i][j]=add(R[i][j],mul(A[i][k],B[k][j]))
    return R
def coeffs(U):  # 3x3: trace, sum of 2-minors, det
    p1={}; p2={}; p3={}
    for i in range(3): p1=add(p1,U[i][i])
    for i in range(3):
        for j in range(i): p2=add(p2,add(mul(U[i][i],U[j][j]),mul(U[i][j],U[j][i],-1)))
    for q in permutations(range(3)):
        s=1
        for a in range(3):
            for b in range(a): s*= -1 if q[b]>q[a] else 1
        p3=add(p3,mul(mul(U[0][q[0]],U[1][q[1]]),U[2][q[2]],s))
    return p1,p2,p3
random.seed(1); worst=0; low=0; strict=0; n=0
for _ in range(300):
    U=[[{r:random.choice((-1,1)) for r in range(-2,3) if random.random()<.25} for _ in range(3)] for _ in range(3)]
    ps=[(j+1,p) for j,p in enumerate(coeffs(U)) if p]
    if not ps: continue
    n+=1; V=max(F(max(p),j) for j,p in ps); R=max(max(e) for r in U for e in r if e); strict+= V<R
    A=U
    for t in range(2,13):
        A=mm(A,U); rho=max(max(e) for r in A for e in r if e)
        low+= rho<t*V; worst=max(worst,rho-t*V)
print("laws",n,"with V<R:",strict,"violations rho<tV:",low,"largest rho-tV up to t=12:",float(worst))
