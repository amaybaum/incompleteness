import numpy as np
from functools import reduce
K=lambda *a:reduce(np.kron,a); I=np.eye(2,dtype=np.int64); O=np.eye(4,dtype=np.int64)
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);e=np.array([[0,1],[-1,0]])
i=np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]]);j=np.array([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]]);k=i@j
s=[K(X,O),K(-e,i),K(Z,O)]                         # sigma matrices of one cell, entries quaternions (left)
q=lambda A,B:np.einsum
def two(a,cell):   # sigma_a on cell 1 or 2 of H^4
    m={0:(X,O),1:(-e,i),2:(Z,O)}[a]
    return K(m[0],I,m[1]) if cell==1 else K(I,m[0],m[1])
def el(a,b): m=np.zeros((4,4),dtype=np.int64);m[a,b]=1;return m
E=[K(el(a,b)-el(b,a),u) for a in range(4) for b in range(a) for u in(j,k)]
S=lambda a,c,x:two(a,c)@x@two(a,c).T
z=lambda m:not m.any()
print('quaternionic pair: (1+S_a)(1+S_b)=0 on all 12:',all(z(y+S(b,2,y)) for x in E for a in range(3) for b in range(3) for y in[x+S(a,1,x)]))
print(' S_a=-1 on all (CU)?',all(z(x+S(a,1,x)) for x in E for a in range(3)),' S_xS_yS_z=-1 on all:',all(z(x+S(0,1,S(1,1,S(2,1,x)))) for x in E))
# d=2 complex pair in discs: y-numbers
Y=np.array([[0,-1j],[1j,0]]); V=[np.eye(2),X,Z]
H=[np.kron(Y,v) for v in V]+[np.kron(v,Y) for v in V]+[np.kron(Y,Y)]
def T(a,c,x): u=np.kron(a,I) if c==1 else np.kron(I,a); return u@x@u
D=[X,Z]
print('discs: (1+S_a)(1+S_b)=0:',all(z(y+T(b,2,y)) for x in H for a in D for b in D for y in[x+T(a,1,x)]),' CU:',all(z(x+T(a,1,x)) for x in H for a in D))
# d=5
import itertools
g=[K(X,I,O),K(Z,I,O)]+[K(e,I,u) for u in(i,j,k)]
Ri=np.array([[0,-1,0,0],[1,0,0,0],[0,0,0,1],[0,0,-1,0]]);Rj=np.array([[0,0,-1,0],[0,0,0,-1],[1,0,0,0],[0,1,0,0]])
h=[K(I,X,O),K(I,Z,O)]+[K(I,e,u) for u in(Ri,Rj,Ri@Rj)]
x=g[0]@g[1]@h[0]@h[1]; y=x+g[2]@x@g[2]; print('d=5: survives both natural records:',not z(y+h[2]@y@h[2]))
P=(np.eye(2,dtype=np.int64)+Z)//2;Q=np.eye(2,dtype=np.int64)-P
print('real record contact: det',round(np.linalg.det(np.kron(P,I)+np.kron(Q,X))),' beside a third real bit',round(np.linalg.det(K(np.kron(P,I)+np.kron(Q,X),I))))
