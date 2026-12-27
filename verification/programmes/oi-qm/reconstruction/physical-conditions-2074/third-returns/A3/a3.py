from fractions import Fraction as F
from itertools import product
import random
random.seed(3); q=1000003
# ---- 1. first-order condition on the 9x9 block: rank mod prime gives an upper bound on the solution space over Q
def pt(m,n): d=m*m+n*n; return (F(1),F(m*m-n*n,d),F(2*m*n,d))
P=[pt(m,n) for m,n in((1,0),(0,1),(1,1),(1,-1),(2,1),(1,2),(3,1),(1,3),(3,2))]
md=lambda f:f.numerator*pow(f.denominator,-1,q)%q
P=[tuple(md(t) for t in p) for p in P]; neg=lambda p:(p[0],-p[1]%q,-p[2]%q); T=lambda a,b:[x*y%q for x in a for y in b]
piv={}
def add(r):
    for c in range(81):
        if r[c]:
            if c in piv: k=r[c]; pr=piv[c]; r=[(u-k*v)%q for u,v in zip(r,pr)]
            else: i=pow(r[c],-1,q); piv[c]=[u*i%q for u in r]; return
def row(e,w): return [x*y%q for x in e for y in w]
trip=list(product(P,P,P)); random.shuffle(trip)
for a,b,c in trip[:260]:
    add(row(T(neg(a),c),T(a,b))); add(row(T(c,neg(b)),T(a,b)))
print("solution space, first order: dim <=",81-len(piv))
for k in range(9): add([1 if (i//9==0 and i%9==k) else 0 for i in range(81)])
print("with normalisation kept: dim <=",81-len(piv))
# explicit solutions
I=((1,0,0),(0,1,0),(0,0,1));J=((0,0,0),(0,0,-1),(0,1,0));Bx=((0,1,0),(1,0,0),(0,0,0));Bp=((0,0,1),(0,0,0),(1,0,0))
def kr(A,B): return [[A[i//3][j//3]*B[i%3][j%3] for j in range(9)] for i in range(9)]
ok=all(sum(x*y for x,y in zip([M[i][j]%q for i in range(9) for j in range(9)],r))%q==0 for M in [kr(A,B) for A in(I,J,Bx,Bp) for B in(I,J,Bx,Bp)] for r in
       [row(T(neg(a),c),T(a,b)) for a,b,c in trip[:60]]+[row(T(c,neg(b)),T(a,b)) for a,b,c in trip[:60]])
print("the 16 products of {1,J,Bx,Bp} solve it:",ok)
# ---- 2. real quantum generators in the coordinates (1,x,p)x(1,x,p),Y
def mm(A,B): return [[sum(a*b for a,b in zip(r,c)) for c in zip(*B)] for r in A]
def K(A,B): n=len(B); return [[A[i//n][j//n]*B[i%n][j%n] for j in range(len(A)*n)] for i in range(len(A)*n)]
o=[[1,0],[0,1]];x=[[0,1],[1,0]];p=[[1,0],[0,-1]];e=[[0,1],[-1,0]]
ee=K(e,e); YY=[[-t for t in r] for r in ee]           # sigma_y x sigma_y = -(e x e)
B=[K(a,b) for a in(o,x,p) for b in(o,x,p)]+[YY]
tr=lambda A:sum(A[i][i] for i in range(4))
def gen(G):
    M=[]
    for b in B:
        g1=mm(G,b);g2=mm(b,G); c=[[F(u-v,2) for u,v in zip(r,s)] for r,s in zip(g1,g2)]
        M.append([F(tr(mm(c,b2)),4) for b2 in B])
    return [list(r) for r in zip(*M)]
nm=['1','x2','p2','x1','x1x2','x1p2','p1','p1x2','p1p2','Y']
for n,G in(("e.x",K(e,x)),("x.e",K(x,e))):
    M=gen(G); print("generator",n,":",", ".join(f"{nm[j]}->{'+' if M[i][j]>0 else '-'}{nm[i]}" for j in range(10) for i in range(10) if M[i][j]))
