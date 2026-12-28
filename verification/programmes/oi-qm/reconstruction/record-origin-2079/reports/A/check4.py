# Tagged real bits. cell = real bit + tag f in {1,2}; tags are seen only through the hidden number YY. Exact.
from sympy import *
from itertools import product
k=kronecker_product; E=eye(2);X=Matrix([[0,1],[1,0]]);Z=diag(1,-1);J=Matrix([[0,1],[-1,0]]) # Y=iJ up to sign, YY=-J(x)J
L=[E,X,Z]; CZ=diag(1,1,1,-1); YY=-k(J,J); T=list(product([1,2],repeat=2))
def q(psi,f):  # 9 local numbers + 4 slots
    n=(psi.T*psi)[0]; ex=lambda O:simplify((psi.T*O*psi)[0]/n)
    return [ex(k(a,b)) for a in L for b in L]+[ex(YY) if t==f else 0 for t in T]
psi=Matrix(symbols('p0:4',real=True))
# contact of type t as a linear map on the 13 numbers: build it, then test it on a general state
def M(t):
    B=[k(a,b) for a in L for b in L]; R=zeros(13)
    for i,b in enumerate(B):
        O=CZ*b*CZ
        for j,c in enumerate(B): R[i,j]=(O*c).trace()/4
        for s in range(4): R[i,9+s]=(O*YY).trace()/4        # every slot is used alike
    for j,c in enumerate(B): R[9+T.index(t),j]=(CZ*YY*CZ*c).trace()/4
    for s in range(4): R[9+T.index(t),9+s]=(CZ*YY*CZ*YY).trace()/4
    return R
for t in T:
    for f in T:
        d=M(t)*Matrix(q(psi,f))-Matrix(q(CZ*psi,t)); assert all(simplify(e)==0 for e in d)
print('contact type t: (psi,f) -> (CZ psi,t) for every real psi, every tag; linear; rank',M((1,1)).rank(),'of 13')
u=Matrix(symbols('u0:2',real=True));v=Matrix(symbols('v0:2',real=True))
assert all(simplify(e)==0 for e in q(k(u,v),(1,1))[9:]); print('products carry no tag')
r=Matrix([1,1]); t0=CZ*k(r,r)
a,b=q(t0,(1,1)),q(t0,(2,2)); assert a!=b and a[:9]==b[:9] and M((1,1))*Matrix(a)==M((1,1))*Matrix(b)
print('made from r x r by type 11 / 22:',a[9:],b[9:],' equal after one more contact; product again:',list(M((1,1))*Matrix(a))==q(k(r,r),(1,1)))
print('YY of pure psi = ',factor(simplify((psi.T*YY*psi)[0])))
# LT failure noticed by a law: mixtures (1+-YY)/4 look alike locally, the contact turns YY into XX
print('YY -> XX under the contact:',CZ*YY*CZ==k(X,X), ' (1+-YY)>=0:',sorted((eye(4)+YY).eigenvals()),sorted((eye(4)-YY).eigenvals()))
