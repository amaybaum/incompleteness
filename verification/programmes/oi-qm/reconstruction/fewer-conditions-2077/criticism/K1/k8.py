import numpy as np
J=np.array([[0,-1],[1,0]]);I=np.eye(2,dtype=int);P=np.diag([1,0]);Q=np.diag([0,1])
g=np.kron(P,I)+np.kron(Q,J)
print("det",round(np.linalg.det(g)),"orth",(g@g.T==np.eye(4)).all(),"g^2=Zx1",(g@g==np.kron(P-Q,I)).all())
print("partner Bloch change by J:",[(J@s@J.T).tolist() for s in (np.array([[0,1],[1,0]]),P-Q)])
