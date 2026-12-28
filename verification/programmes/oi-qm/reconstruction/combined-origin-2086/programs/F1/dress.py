# real quantum cells with a shared reference cell each = complex quantum bits with complete tables (exact)
import itertools as it, random
from fractions import Fraction as Fr
class G:
    __slots__='a','b'
    def __init__(s,a,b=0): s.a,s.b=Fr(a),Fr(b)
    def __add__(s,o): return G(s.a+o.a,s.b+o.b)
    def __mul__(s,o): return G(s.a*o.a-s.b*o.b,s.a*o.b+s.b*o.a)
    def c(s): return G(s.a,-s.b)
    def __eq__(s,o): return s.a==o.a and s.b==o.b
def kron(A,B): return [[a*b for a in r for b in t] for r in A for t in B]
def mul(A,B):
    Bt=list(zip(*B)); 
    return [[sum((x*y for x,y in zip(r,c) if (x.a or x.b) and (y.a or y.b)),G(0)) for c in Bt] for r in A]
def tr(A,B): return sum((A[i][j]*B[j][i] for i in range(len(A)) for j in range(len(A)) if (A[i][j].a or A[i][j].b)),G(0))
add=lambda A,B:[[x+y for x,y in zip(r,s)] for r,s in zip(A,B)]
sc=lambda k,A:[[G(k)*x for x in r] for r in A]
conj=lambda A:[[x.c() for x in r] for r in A]
dag=lambda A:[[A[j][i].c() for j in range(len(A))] for i in range(len(A))]
M=lambda *r:[[x if isinstance(x,G) else G(x) for x in t] for t in r]
I=M([1,0],[0,1]);X=M([0,1],[1,0]);Z=M([1,0],[0,-1]);Y=M([0,G(0,-1)],[G(0,1),0])
h=Fr(1,2); Pp=sc(h,add(I,Y)); Pm=sc(h,add(I,sc(-1,Y)))
real=lambda A:all(x.b==0 for r in A for x in r)
random.seed(1)
v=[G(random.randint(-3,3),random.randint(-3,3)) for _ in range(4)]; n=sum((x*x.c()).a for x in v)
rho=[[x*y.c()*G(Fr(1)/n) for y in v] for x in v]
def dress(r,shared=True):            # order: cell1 cell2 ref1 ref2
    if shared: return sc(h,add(kron(r,kron(Pp,Pp)),kron(conj(r),kron(Pm,Pm))))
    return sc(h,add(kron(r,sc(h,add(kron(Pp,Pp),kron(Pp,Pm)))),kron(conj(r),sc(h,add(kron(Pm,Pp),kron(Pm,Pm))))))
def local(A,B): # reading of cell j with own reference: A x P+ + A* x P-
    out=None
    for (a,pa) in ((A,Pp),(conj(A),Pm)):
        for (b,pb) in ((B,Pp),(conj(B),Pm)):
            t=kron(kron(a,b),kron(pa,pb)); out=t if out is None else add(out,t)
    return out
U=M([1,0,0,0],[0,1,0,0],[0,0,0,G(0,1)],[0,0,G(0,1),0])  # a complex law of the pair
P2=[(a,b) for a in (Pp,Pm) for b in (Pp,Pm)]
def dU():
    o=add(kron(U,kron(Pp,Pp)),kron(conj(U),kron(Pm,Pm)))
    E=kron(I,I)
    return add(o,kron(E,add(kron(Pp,Pm),kron(Pm,Pp))))
W=dU(); R=dress(rho); R2=mul(mul(W,R),dag(W)); r2=mul(mul(U,rho),dag(U))
print('dressed state real',real(R),' law real',real(W),' law orthogonal',mul(W,dag(W))==kron(kron(I,I),kron(I,I)))
print('law acts as the complex law:',R2==dress(r2))
P=dict(I=I,X=X,Y=Y,Z=Z)
print('all 16 table entries equal, before and after:',all(tr(R,local(P[a],P[b]))==tr(rho,kron(P[a],P[b])) and tr(R2,local(P[a],P[b]))==tr(r2,kron(P[a],P[b])) for a in P for b in P), 'local readings real:',all(real(local(P[a],P[b])) for a in P for b in P))
N=dress(rho,False)
print('control, references without a common origin; wrong entries:',[a+b for a in P for b in P if not tr(N,local(P[a],P[b]))==tr(rho,kron(P[a],P[b]))])
