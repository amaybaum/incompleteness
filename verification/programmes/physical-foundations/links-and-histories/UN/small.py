# UN: exact small checks (numbers a + b*sqrt3 with fractions). No numpy.
from fractions import Fraction as F
import itertools
class R:
    def __init__(s,a=0,b=0): s.a=F(a); s.b=F(b)
    def __add__(s,o): o=r(o); return R(s.a+o.a,s.b+o.b)
    __radd__=__add__
    def __neg__(s): return R(-s.a,-s.b)
    def __sub__(s,o): return s+(-r(o))
    def __rsub__(s,o): return r(o)-s
    def __mul__(s,o): o=r(o); return R(s.a*o.a+3*s.b*o.b,s.a*o.b+s.b*o.a)
    __rmul__=__mul__
    def __eq__(s,o): o=r(o); return s.a==o.a and s.b==o.b
    def __repr__(s): return str(s.a) if s.b==0 else f"{s.a}+{s.b}r3"
def r(x): return x if isinstance(x,R) else R(x)
def mm(A,B): return [[sum((A[i][k]*B[k][j] for k in range(len(B))),R()) for j in range(len(B[0]))] for i in range(len(A))]
def kr(A,B): return [[r(a)*b for a in ra for b in rb] for ra in A for rb in B]
def add(A,B,s=1): return [[x+r(s)*y for x,y in zip(a,b)] for a,b in zip(A,B)]
def tr(A): return sum((A[i][i] for i in range(len(A))),R())
def M(*x): return [[r(v) for v in row] for row in x]
def T(A): return [list(x) for x in zip(*A)]
I=M([1,0],[0,1]); X=M([0,1],[1,0]); Z=M([1,0],[0,-1]); K=M([0,1],[-1,0]) # K = iY, real
YY=kr(K,K); YY=[[-v for v in row] for row in YY]   # Y(x)Y, a real symmetric matrix
h=F(1,2)
# directions by letters in the basis of the contact axis (60 deg): old question 0 deg is at -60 deg, 120 deg at +60 deg
q0=add([[r(h)*v for v in row] for row in Z],X,R(0,h)); q120=add([[r(h)*v for v in row] for row in Z],X,R(0,-h))
up=add(I,Z); up=[[r(h)*v for v in row] for row in up]; dn=add(I,up,-1)
C=add(kr(up,I),kr(dn,X))
P=lambda Q,s=1:[[r(h)*v for v in row] for row in add(I,Q,s)]
print("1. C*C = 1:",mm(C,C)==kr(I,I))
start=kr(P(q0),P(Z)); rho=mm(mm(C,start),C)
E=lambda a,b,rho=rho: tr(mm(rho,kr(a,b)))
Hr=add([[r(F(1,4))*v for v in row] for row in I],X,F(3,4))
S=E(q0,Z)+E(q120,Z)+E(q0,Hr)-E(q120,Hr)
back=mm(mm(C,rho),C); p=(1+E(q0,I,back))*r(h)
print("2. uncopied test S =",S,"; return p =",p)
# device asked crosswise (X) first, then the same contact again
looked=[[R()]*4 for _ in range(4)]
for s in (1,-1):
    L=kr(I,P(X,s)); g=mm(mm(L,rho),L); w=tr(g)
    print("   X says",{1:"yes",-1:"no "}[s],"share",w,"body along 0:",E(q0,I,g)*2," along 120:",E(q120,I,g)*2," H average of device:",E(I,Hr,g)*2)
    looked=add(looked,g)
b2=mm(mm(C,looked),C); p2=(1+E(q0,I,b2))*r(h)
print("3. return after the crosswise look p' =",p2,"; averages of H unchanged by the look:",E(q0,Hr,looked)==E(q0,Hr) and E(q120,Hr,looked)==E(q120,Hr),"; with the pointer after the look:",E(q0,Z,looked),E(q120,Z,looked))
lz=[[R()]*4 for _ in range(4)]
for s in (1,-1):
    L=kr(I,P(Z,s)); lz=add(lz,mm(mm(L,rho),L))
print("   return after a look at the pointer:",(1+E(q0,I,mm(mm(C,lz),C)))*r(h))
# 4. which later readings of a couple contain YY (what no look apart shows in real quantum theory)?
def comp(A,B): return tr(mm(mm(mm(C,kr(A,B)),C),YY))
one=[comp(A,I) for A in (X,Z)]+[comp(I,B) for B in (X,Z)]
two={(a,b):comp(A,B) for a,A in (("X",X),("Z",Z)) for b,B in (("X",X),("Z",Z))}
print("4. YY in 'meet once more, ask ONE body':",one,"; ask both:",two)
rp=[[r(F(1,4))*v for v in row] for row in add(kr(I,I),YY)]; rm=[[r(F(1,4))*v for v in row] for row in add(kr(I,I),YY,-1)]
ap=all(E(a,b,rp)==E(a,b,rm) for a in (I,X,Z) for b in (I,X,Z))
print("   the two halves YY = +1 and -1: alike apart",ap,"; after one meeting, both asked (X,Z):",E(X,Z,mm(mm(C,rp),C)),E(X,Z,mm(mm(C,rm),C)))
# 5. with a helper couple (a,b) whose YY is +1: left asks A and a together YY, right B and b
def perm4(rhoAB,rhoab): # order A B a b -> A a B b
    big=kr(rhoAB,rhoab); idx=[(A,a,B,b) for A in (0,1) for a in (0,1) for B in (0,1) for b in (0,1)]
    f=lambda t:t[0]*8+t[2]*4+t[1]*2+t[3]
    return [[big[f(i)][f(j)] for j in idx] for i in idx]
print("   helper couple, partners apart, product of the two YY answers:",tr(mm(perm4(rp,rp),kr(YY,YY))),tr(mm(perm4(rm,rp),kr(YY,YY))))
# 6. D1's class: all link/kick numbers, letters e z x and an unknown note j
import random
random.seed(1); ok=True
for _ in range(200):
    a,b,al,be,ga=[F(random.randint(-9,9),9) for _ in range(5)]
    m=a+b
    # after contact: body average along the axis 1/2, cross average +-(r3/2) m in the groups X=yes/no (note j dropped: found device is separate)
    xbody=sum(F(1,2)*(s*m)*(al*s) for s in (1,-1))       # second contact: letter xx -> al*xe ; xe -> nothing in the body alone
    p1=(1+F(1,4)+F(3,4)*xbody)/2; S1=1+F(9,8)*m*al
    ok&= S1==3*p1-F(7,8) and p1==F(5,8)+F(3,8)*m*al
print("6. D1's class: p' = 5/8 + 3/8 m.alpha and S = 3p' - 7/8:",ok)
# 7. partner against stranger in the uncopied test
bodyav=E(q0,I),E(q120,I); dz,dh=E(I,Z),E(I,Hr)
print("7. S with the partner",S,", with a stranger",bodyav[0]*dz+bodyav[1]*dz+bodyav[0]*dh-bodyav[1]*dh)
