# own check of S = 2.5: two full pairs (cells 1,2 per side), decision trees of simple questions, exact matrices
import numpy as np
X=np.array([[0,1],[1,0].copy()]).astype(float); Z=np.diag([1.,-1]); I=np.eye(2); XZ=X @ Z   # question x -> Z, p -> X, y -> i X Z (real part handled below)
k=np.kron; P=lambda M,s:(np.eye(4)+s*M)/2
x1,p1,x2,p2=k(Z,I),k(X,I),k(I,Z),k(I,X)
def tree(first,yes,no,sy=1,sn=1): return P(first,1) @ (sy*yes) @ P(first,1)+P(first,-1) @ (sn*no) @ P(first,-1)
A0=tree(x2,x1,p1); A1=tree(p2,x1,p1); B0=A0
yy=-(k(XZ,XZ))*-1  # (iXZ)x(iXZ) = -(XZ x XZ)
yy=-k(XZ,XZ)
xp,xx=k(Z,X),k(Z,Z)
B1=tree(yy,-xp,xx)
E=lambda A,B: np.trace(A @ B.T)/4       # pairs with xx = pp = +1 (yy = -1): B's operator is transposed
v=[E(A0,B0),E(A0,B1),E(A1,B0),E(A1,B1)]
for M in (A0,A1,B0,B1): assert np.allclose(M @ M,np.eye(4))
print(v); print(max(abs(sum(s*w for s,w in zip(S,v))) for S in ((1,1,1,-1),(1,1,-1,1),(1,-1,1,1),(-1,1,1,1))))
# commuting parts: first question commutes with both follow-ups, or follow-up is asked afterwards on the changed state (tree above keeps the order)
print([np.allclose(yy @ M,M @ yy) for M in (xp,xx)])
