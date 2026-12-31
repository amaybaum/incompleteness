from fractions import Fraction as F
import random, numpy as np
random.seed(11)
J=[[0,0,0],[0,0,-1],[0,1,0]];I=[[1,0,0],[0,1,0],[0,0,1]]
def B(w): return [[0,w[0],w[1]],[w[0],0,0],[w[1],0,0]]
def app(M,W,N): return [[sum(M[i][k]*W[k][l]*N[j][l] for k in range(3) for l in range(3)) for j in range(3)] for i in range(3)]
add=lambda *A:[[sum(a[i][j] for a in A) for j in range(3)] for i in range(3)]
sc=lambda c,A:[[c*x for x in r] for r in A]
def pt(): m,n=random.randint(-6,6),random.randint(1,6); d=m*m+n*n; return (F(m*m-n*n,d),F(2*m*n,d))
def e(s,a,t,b,Q): p=(1,s*a[0],s*a[1]);q=(1,t*b[0],t*b[1]); return sum(Q[i][j]*p[i]*q[j] for i in range(3) for j in range(3))
bad=0
for _ in range(60):
    a,b=pt(),pt(); r=lambda:F(random.randint(-9,9),random.randint(1,5)); w,v,al,be,g=(r(),r()),(r(),r()),r(),r(),r()
    X=lambda W:add(sc(al,app(J,W,I)),sc(be,app(I,W,J)),sc(g,app(J,W,J)),app(J,W,B(w)),app(B(v),W,J))
    P=[[x*y for y in (1,)+b] for x in (1,)+a]
    n=w[0]*-b[1]+w[1]*b[0]; m=v[0]*-a[1]+v[1]*a[0]; k=g+n+m
    # moving frame: subtract local generator with alpha'=al+w.b, beta'=be+v.a at this point
    ra=al+w[0]*b[0]+w[1]*b[1]; rb=be+v[0]*a[0]+v[1]*a[1]
    Y=lambda W:add(X(W),sc(-ra,app(J,W,I)),sc(-rb,app(I,W,J))); Q=Y(Y(P))
    bad+= e(-1,a,1,b,Q)!=n*n-(m+g)**2 or e(1,a,-1,b,Q)!=m*m-(n+g)**2 or e(-1,a,-1,b,Q)!=k*k
    bad+= e(-1,a,1,b,X(P))!=0 or e(-1,a,-1,b,X(P))!=0
print("second-order identities, failures:",bad)
# K1.32
s0=np.eye(2);x=np.array([[0,1],[1,0.]]);z=np.diag([1.,-1])
def V(r,t):
    q=np.exp(-t/2); D=np.diag([1,1,1,q]); out=D@r@D; out[0,0]+=(1-q*q)*r[3,3]; return out
st=lambda a:(s0+np.cos(a)*z+np.sin(a)*x)/2
print("K1.32 a.|0> fixed:",max(np.abs(V(np.kron(st(a),st(0)),2)-np.kron(st(a),st(0))).max() for a in np.linspace(0,6,20)))
w=V(np.kron(st(1.5708),st(1.5708)),2); ex=lambda A,B_:np.trace(w@np.kron(A,B_)); print("  |++>: <xx>-<x><x>=",round(ex(x,x)-ex(x,s0)*ex(s0,x),4)," e1.e1 max prob over states:",round(np.exp(-2),3))
