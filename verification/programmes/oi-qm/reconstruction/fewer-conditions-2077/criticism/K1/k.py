# independent exact checks (sympy-free integer matrices)
import numpy as np
from itertools import product, combinations
I=np.eye(2,dtype=int);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);J=np.array([[0,-1],[1,0]]);k=np.kron
def rk(A,P=1000003):
    A=[[int(x)%P for x in r] for r in A];r=0
    for c in range(len(A[0])):
        p=next((i for i in range(r,len(A)) if A[i][c]),None)
        if p is None: continue
        A[r],A[p]=A[p],A[r];iv=pow(A[r][c],P-2,P);A[r]=[x*iv%P for x in A[r]]
        for i in range(len(A)):
            if i!=r and A[i][c]: f=A[i][c];A[i]=[(x-f*y)%P for x,y in zip(A[i],A[r])]
        r+=1
        if r==len(A): break
    return r
# 1.3
g=k(X,J)@k(I,J); assert (g==-k(X,I)).all()
assert (k(X,I)@k(J,J)@k(X,I)==-k(J,J)).all()
# other one-sided coupling gives the reflection of cell 2
assert (k(J,X)@k(J,I)==-k(I,X)).all()
# faithfulness of the real pair on M: commutant of {I,X,Z}x{I,X,Z} = scalars; so only the REFLECTION clause of NC hits it
rows=[]
for a,b in product((I,X,Z),repeat=2):
    m=k(a,b); rows+= list(k(m,np.eye(4,dtype=int))-k(np.eye(4,dtype=int),m.T))
print("real pair: dim of commutant of M =",16-rk(rows))
# 1.1 wording: CZ conj leaves turns about Z local, X not
CZ=np.diag([1,1,1,-1]); assert (CZ@k(Z,I)@CZ==k(Z,I)).all() and (CZ@k(X,I)@CZ==k(X,Z)).all()
print("CZ: Z-turn stays local, X-turn becomes XZ")
# 1.7 : gammas as real symmetric 8x8? use left quaternion mult L on R^4: H^2=R^8; pair=R^16 built as real form; independent count by Casimir weights
# so(16) vector restricted to sp(2)+sp(2) = (4,4). Sym^2: weights of 4: +-e1,+-e2. count weights of Sym^2(16) against (1+5)(1+5)+10*10
from collections import Counter
w4=[(1,0),(-1,0),(0,1),(0,-1)]; w16=[a+b for a in w4 for b in w4]
S=Counter(tuple(x+y for x,y in zip(w16[i],w16[j])) for i in range(16) for j in range(i,16))
S4=Counter(tuple(x+y for x,y in zip(w4[i],w4[j])) for i in range(4) for j in range(i,4)); L4=Counter(tuple(x+y for x,y in zip(w4[i],w4[j])) for i in range(4) for j in range(i+1,4))
T=Counter()
for A in (S4,L4):
    for a,m in A.items():
        for b,n in A.items(): T[a+b]+=m*n
assert S==T; print("Sym2(16)=6x6+10x10:",sum(L4.values())**2,sum(S4.values())**2,"turn-invariant numbers inside 10x10: none (irreducible adj x adj)")
# 1.5 constant for d=3
from math import sqrt
d=3;c=(4*sqrt(2)+2)*sqrt(d-1)+4; print("1/eps bound d=3:",d*d*(8+c*c))
