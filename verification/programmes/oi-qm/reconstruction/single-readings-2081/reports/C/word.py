# real bits: contact a=|0>: a*y->a*y, a'*y->a'*JyJ^T (every start records). Word W of B2-helper T2, exact integers.
import itertools
I=[[1,0],[0,1]];J=[[0,-1],[1,0]];X=[[0,1],[1,0]];Z=[[1,0],[0,-1]];P0=[[1,0],[0,0]];P1=[[0,0],[0,1]]
def k(*L):
    o=[[1]]
    for m in L: o=[[a*b for a in r for b in s] for r in o for s in m]
    return o
def mul(*L):
    o=L[0]
    for m in L[1:]: o=[[sum(a*b for a,b in zip(r,c)) for c in zip(*m)] for r in o]
    return o
add=lambda A,B:[[a+b for a,b in zip(r,s)] for r,s in zip(A,B)]
T=lambda A:[list(r) for r in zip(*A)]
C12=add(k(P0,I,I),k(P1,J,I));C13=add(k(P0,I,I),k(P1,I,J));C23=add(k(I,P0,I),k(I,P1,J))
W=mul(C23,T(C12),T(C23),C12,C13)
conj=lambda U,S:mul(U,S,T(U))
S2={'1':I,'X':X,'Z':Z}
print("orthogonal",mul(W,T(W))==k(I,I,I))
for c,s in ((P0,1),(P1,-1)):
    ok=all(conj(W,k(c,S2[p],S2[q]))==[[ (s if p=='X' else 1)*v for v in r] for r in k(c,S2[p],S2[q])] for p in S2 for q in S2)
    print("cell 1 in","a" if s==1 else "a'","-> cell 2: Z kept, X times",s,"; cell 3 returned:",ok)
C=add(k(P0,I),k(P1,J)); loc=lambda S:[sum(mul(S,k(S2[p],S2[q]))[i][i] for i in range(4)) for p in S2 for q in S2]
A=conj(C,k(add(I,X),add(I,Z)));B=conj(C,k(add(I,[[-v for v in r] for r in X]),add(I,Z)))
print("g(x*y), g(x'*y) differ locally in real bits (as PD demands):",loc(A)!=loc(B))
