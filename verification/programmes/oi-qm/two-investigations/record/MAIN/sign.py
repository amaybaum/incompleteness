"""Which of the two contact rules of #2122 does a world of definite digits follow? Combined question y. Signs (-1)^digit."""
import itertools, numpy as np
s=lambda d:(-1)**(d%2)
rows={}
for x,p,u,v in itertools.product((0,1),repeat=4):
    x2,p2,u2,v2=x,p+v,u+x,v                       # reciprocal contact, both investigations
    y1,y2=x+p,u+v; Y1,Y2=x2+p2,u2+v2              # the combined question reads the sum of the digits
    for name,l,r in(('x1->x1',s(x2),s(x)),('p1->p1 p2',s(p2),s(p)*s(v)),('x2->x1 x2',s(u2),s(x)*s(u)),('p2->p2',s(v2),s(v)),('y1->y1 p2',s(Y1),s(y1)*s(v)),('y1 y2 -> p1 x2',s(Y1)*s(Y2),s(p)*s(u))):
        rows.setdefault(name,set()).add(l*r)
print('definite digits:',rows)
I=np.eye(2);Z=np.diag([1,-1]);X=np.array([[0,1],[1,0]]);Y=1j*X @ Z; k=np.kron
C=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])   # control 1, target 2; x-question = Z, p-question = X, y-question = Y
h=lambda A:C.T @ A@C
for name,l,r in(('x1->x1',k(Z,I),k(Z,I)),('p1->p1 p2',k(X,I),k(X,X)),('x2->x1 x2',k(I,Z),k(Z,Z)),('p2->p2',k(I,X),k(I,X)),('y1->y1 p2',k(Y,I),k(Y,X)),('y1 y2 -> p1 x2',k(Y,Y),k(X,Z))):
    print('qubits',name,'sign',next((t for t in(1,-1) if np.allclose(h(l),t*r)),None))
