# elements used in Theorem J, in M_4(H) = real 16x16 commuting with the right quaternions (integers)
import numpy as np
from functools import reduce
K=lambda *a:reduce(np.kron,a); I=np.eye(2,dtype=np.int64)
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);e=np.array([[0,1],[-1,0]]);O=np.eye(4,dtype=np.int64)
i=np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]]);j=np.array([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]])
w=K(I,I,i);v=K(I,I,j)
g=[K(X,I,O),K(Z,I,O)];g.append(w@g[0]@g[1]);d=[K(I,X,O),K(I,Z,O)];d.append(w@d[0]@d[1])
c=lambda A,B:A@B-B@A; z=lambda A:not A.any()
N16=np.eye(16,dtype=np.int64)
for F in(g,d):
  for a in range(3):
    for b in range(3): assert z(F[a]@F[b]+F[b]@F[a]-2*(a==b)*N16)
assert all(z(c(a,b)) for a in g for b in d) and z(w@v+v@w)
M=[a@b for a in[N16]+g for b in[N16]+d]
n=v@d[0]@d[1]@g[0]
print('d=3: N symmetric',z(n-n.T),'unmoved by all turns of cell 2',all(z(c(d[a]@d[b],n)) for a in range(3) for b in range(a)),
 'moved by cell 1',not z(c(g[0]@g[1],n)),'unseen',all(np.trace(m@n)==0 for m in M))
M2=[a@b for a in[N16]+g[:2] for b in[N16]+d[:2]]
n=w@g[0]@g[1]@d[0]
print('d=2: N symmetric',z(n-n.T),'unmoved by turn of cell 1',z(c(g[0]@g[1],n)) and z(c(w,n)),'moved by cell 2',not z(c(d[0]@d[1],n)),'unseen',all(np.trace(m@n)==0 for m in M2))
n=g[0]@g[1]@d[0]@d[1]
print('real: y x y symmetric',z(n-n.T),'fixed by both turns',z(c(g[0]@g[1],n)) and z(c(d[0]@d[1],n)),'unseen',all(np.trace(m@n)==0 for m in M2))
