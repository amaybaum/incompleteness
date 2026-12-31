# pair-level world: P, b, c, 1, joint local readings, but g wipes the recorder. Exact.
from sympy import *
from itertools import product
R=Rational
def g(T): # 4x4 table T[i,j], order 1,X,Y,Z; states have T[0,0]=1
    G=zeros(4); t=T
    G[0,0]=t[0,0]; G[3,3]=t[0,0]; G[3,0]=t[3,0]; G[0,3]=t[3,0]
    G[1,1]=t[1,1]-t[2,3]; G[1,2]=t[1,2]; G[2,1]=t[2,1]+t[1,3]; G[2,2]=t[2,2]
    return G
v=lambda x:Matrix([1,*x])
x=symbols('x1:4'); y=symbols('y1:4')
sph=lambda e:expand(expand(e).subs(x[2]**2,1-x[0]**2-x[1]**2).subs(y[2]**2,1-y[0]**2-y[1]**2))
G=g(v(x)*v(y).T)
rad=G[3,0]**2+sum(G[i,j]**2 for i in(1,2) for j in(1,2))
print('sharp product -> radius^2 =',simplify(sph(rad)))
assert G[3,0]==x[2] and G[0,3]==x[2]                                     # b, and agreement
Z,Zm,S=(0,0,1),(0,0,-1),y
assert g(v(Z)*v(y).T)==v(Z)*v(Z).T and g(v(Zm)*v(y).T)==v(Zm)*v(Zm).T   # recorder wiped, perfect record
T=zeros(4); T[0,0]=T[3,3]=1; q=symbols('q'); T[3,0]=T[0,3]=q
ks=symbols('k0:4'); T[1,1],T[1,2],T[2,1],T[2,2]=ks
assert g(T)==T; print('g is the identity on the linked ball A')
a,b=symbols('a b'); assert expand((1+a*b)**2-(a+b)**2-(1-a**2)*(1-b**2))==0
E=lambda i:Matrix(4,4,lambda r,c:1 if 4*r+c==i else 0)
print('rank',Matrix([list(g(E(i))) for i in range(16)]).rank(),'of 16')
