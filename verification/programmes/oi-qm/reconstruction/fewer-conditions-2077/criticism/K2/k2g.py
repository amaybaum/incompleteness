import numpy as np
I=np.eye(2,dtype=int);J=np.array([[0,-1],[1,0]]);P=np.diag([1,0]);Q=np.diag([0,1]);Z=P-Q
V=np.kron(P,I)+np.kron(Q,J)
print('kept partner: V real orthogonal',(V@V.T==np.eye(4)).all(),' V^2 = Z x 1:',(V@V==np.kron(Z,I)).all(),' det',round(np.linalg.det(V)))
