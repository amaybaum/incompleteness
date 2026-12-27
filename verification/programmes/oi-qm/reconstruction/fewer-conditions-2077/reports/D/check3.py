# d=2 theorem D5: the exchange law g=SWAP.CZ on cells 1,2 (det +1), numbers as exact integer matrices
import numpy as np
I=np.eye(2,dtype=object).astype(int); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); e=np.array([[0,-1],[1,0]])
k=lambda a,b,c: np.kron(np.kron(a,b),c)
g2=np.array([[1,0,0,0],[0,0,1,0],[0,1,0,0],[0,0,0,-1]]); g=np.kron(g2,I)
print("det",round(np.linalg.det(g2)))
f=lambda m: g@m@g.T
print("Y13 z2 -> Y23:",(f(k(e,Z,e))==k(I,e,e)).all(),"; Y13 -> z1 Y23:",(f(k(e,I,e))==k(Z,e,e)).all())
c=lambda K,m: K@m-m@K
v=k(e,Z,e); Kz=k(e,Z,I); Kx=k(e,X,I); J2=k(I,e,I); J1=k(e,I,I); K1=k(X,e,I); K2=k(Z,e,I)
print("killed by y1z2, J1, x1y2, z1y2:",[not c(q,v).any() for q in(Kz,J1,K1,K2)])
print("y1x2 on it = +-2 Y23:",(c(Kx,v)==2*k(I,e,e)).all() or (c(Kx,v)==-2*k(I,e,e)).all())
print("Y23 killed by J1,J2,x1y2,z1y2:",[not c(q,k(I,e,e)).any() for q in(J1,J2,K1,K2)])
