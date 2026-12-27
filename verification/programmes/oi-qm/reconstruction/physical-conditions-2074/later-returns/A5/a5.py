from fractions import Fraction as F
from itertools import product
# ---- 1. bracket of two one-sided interactions with invariant further numbers eta, zeta (|eta|^2=1, |zeta|^2=s) and eta' at angle c
def Z(kind,k,s,c):
    # coordinates 0..8 = (1,x,p)x(1,x,p); 9,10,11 = orthonormal further numbers; eta=e9, zeta=e10*r with r*r=s given via r
    r=s; J={(2,1):1,(1,2):-1}; B={(k,0):1,(0,k):1}; M=[[F(0)]*12 for _ in range(12)]
    A,D=(J,B) if kind==2 else (B,J)
    for (i,j),u in A.items():
        for (m,n),v in D.items(): M[3*i+m][3*j+n]+=u*v
    n={1:0,2:0}; n[2 if k==1 else 1]= 1 if k==1 else -1     # n = J w
    pos=(lambda m:m) if kind==2 else (lambda m:3*m)
    et={9:F(1)} if kind==2 else {9:c[0],11:c[1]}
    for m in (1,2):
        for e,u in et.items():
            M[e][pos(m)]+=u*n[m]; M[pos(m)][e]-=u*n[m]
    M[10][pos(k)]+=r; M[pos(k)][10]-=r
    return M
mul=lambda A,B:[[sum(A[i][k]*B[k][j] for k in range(12)) for j in range(12)] for i in range(12)]
br=lambda A,B:[[x-y for x,y in zip(p,q)] for p,q in zip(mul(A,B),mul(B,A))]
for r in (F(0),F(1,2),F(1)):
    K=br(Z(2,1,r,None),Z(2,2,r,None)); print("s =",r*r,": rotation rate of cell 2 on its own numbers",abs(K[2][1]),", on correlations",abs(K[5][4]))
for c in ((F(1),F(0)),(F(3,5),F(4,5)),(F(0),F(1)),(F(-1),F(0))):
    K=br(Z(2,1,F(0),None),Z(1,1,F(0),c)); print("eta.eta' =",c[0],": largest forbidden entry V1<->V2:",max(abs(K[3*i][j]) for i in(1,2) for j in(1,2)))
# ---- 2. label world: letters per cell: Pauli in 1xpy times label Z^b ; contact Y_i Y_j with Y=y*Z
P={('1',c):(0,c) for c in '1xpy'};P.update({(c,'1'):(0,c) for c in '1xpy'});P.update({(c,c):(0,'1') for c in 'xpy'})
for a,b,c in(('x','y','p'),('y','p','x'),('p','x','y')):P[(a,b)]=(1,c);P[(b,a)]=(3,c)
def act(g,s):
    k=0;o=[]
    for (a,u),(b,v) in zip(g,s): e,c=P[(a,b)];k+=e;o.append((c,u^v))
    k%=4; return None if k%2==0 else ((1 if k==1 else -1),tuple(o))
def con(i,j,n): return tuple(('y',1) if t in(i,j) else ('1',0) for t in range(n))
def turn(i,n): return tuple(('y',0) if t==i else ('1',0) for t in range(n))
for n in (2,3,4):
    start=[tuple((c,0) for c in t) for t in product('1xp',repeat=n)]
    G=[con(i,j,n) for i in range(n) for j in range(i)]+[turn(i,n) for i in range(n)]
    S=set(start);st=list(start)
    while st:
        s=st.pop()
        for g in G:
            a=act(g,s)
            if a and a[1] not in S:S.add(a[1]);st.append(a[1])
    plain=lambda l:l in(('1',0),('x',0),('p',0))
    # C: every number in which all cells but one are read/ignored must be a plain local reading of the last one as well
    viol=[s for s in S if sum(not plain(l) for l in s)==1]
    print("label world, cells",n,": numbers",len(S),"further",len(S)-3**n,"violations of C:",len(viol))
# ---- 3. local statistics = random joint half-turns, all sets S of 4 cells, exact
import random; random.seed(2); n=4
ed=[(i,j) for i in range(n) for j in range(i)]; pr={e:F(random.randint(0,9),9) for e in ed}; ok=True
for S in range(1<<n):
    lhs=F(1)
    for i,j in ed:
        if ((S>>i)^(S>>j))&1: lhs*=1-2*pr[(i,j)]
    rhs=F(0)
    for fl in product((0,1),repeat=len(ed)):
        w=F(1);sg=1
        for f,(i,j) in zip(fl,ed):
            w*=pr[(i,j)] if f else 1-pr[(i,j)]
            if f and ((S>>i)^(S>>j))&1: sg=-sg
        rhs+=w*sg
    ok&=lhs==rhs
print("divided model reproduces all joint local statistics:",ok)
