"""Is '+' forced for definite digits? Cell = (x,p) and a third definite answer y = x+p+w (w: fixed digit of the cell, the same whatever else is asked)."""
import itertools, numpy as np
from fractions import Fraction as F
def signs(w1,w2):
    R={}
    for x,p,u,v in itertools.product((0,1),repeat=4):
        X,P,U,V=x,p^v,u^x,v; y=lambda a,b,w:a^b^w
        for n,l,r in (('x1',X,x),('p1',P,p^v),('x2',U,x^u),('p2',V,v),('y1>y1p2',y(X,P,w1),y(x,p,w1)^v),('y2>x1y2',y(U,V,w2),x^y(u,v,w2)),('y1y2>p1x2',y(X,P,w1)^y(U,V,w2),p^u)): R.setdefault(n,set()).add('+-'[l^r])
    return {k:''.join(v) for k,v in R.items()}
for w in ((0,0),(0,1)): print('w',w,signs(*w))
Z=np.diag([1,-1]);X=np.array([[0,1],[1,0]]);Y=1j*X @ Z;I=np.eye(2);k=np.kron;C=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
print('qubit y2>x1y2 +:',np.allclose(C @ k(I,Y) @ C,k(Z,Y)),' y1y2>-p1x2:',np.allclose(C @ k(Y,Y) @ C,-k(X,Z)))
print('three cells, every pair in contact, all minus possible:',any(a^b==b^c==a^c==1 for a,b,c in itertools.product((0,1),repeat=3)))
L=4; S=list(itertools.product(range(L),repeat=3)); w=lambda s:sum(s)%2
print('cubic lattice, w = chessboard colour, every link minus:',all(w(s)^w(tuple((a+(i==j))%L for j,a in enumerate(s)))==1 for s in S for i in range(3)))
# q=3: sum question y ~ W(1,1); does the quantum contact give any extra phase against digit arithmetic?
q=3; o=np.exp(2j*np.pi/q); XX=np.roll(np.eye(q),1,0); ZZ=np.diag([o**i for i in range(q)]); mp=np.linalg.matrix_power
W=lambda a,b:o**(2*a*b%q)*mp(XX,a%q) @ mp(ZZ,b%q)          # 1/2 = 2 mod 3
C3=np.zeros((9,9))
for i in range(3):
    for j in range(3): C3[3*i+(i+j)%3,3*i+j]=1
print('q=3, all 81 joint questions follow digit arithmetic without extra phase:',all(np.allclose(C3 @ k(W(a,b),W(c,d)) @ C3.T,k(W(a,b-d),W(c+a,d))) for a,b,c,d in itertools.product(range(3),repeat=4)))
# meaning of "1 percent bias": digit is 0 with chance 1/2+d/2 ; scores d^6 and d^12 in MAIN/star.py's device
for d in (F(1,100),F(1,10),F(1,2),F(9,10),F(92,100),F(93,100),F(98,100)): print('digit right with chance',float((1+d)/2),'-> sum',float(d**6+d**12))
