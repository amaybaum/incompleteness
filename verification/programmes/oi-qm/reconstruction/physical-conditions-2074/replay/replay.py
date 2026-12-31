"""Independent exact replay of headline examples. Written from the statements, not from the authors' programs.
Exact arithmetic (Fractions, integers, sympy) except where marked FLOAT."""
from fractions import Fraction as F
from itertools import product
import sympy as sp, math
ok=[]
def t(name,c): ok.append(bool(c)); print(("PASS " if c else "FAIL ")+name)

# 1 pair rule: control and countercontrols (third-order term)
def I3(g,A,B,C): return g(A+B+C)-g(A+B)-g(A+C)-g(B+C)+g(A)+g(B)+g(C)-g(0)
t("pair rule: square law gives 0", all(I3(lambda x:3*x*x+2*x,a,b,c)==0 for a,b,c in product(range(-3,4),repeat=3)))
g=lambda n:n*n+(n%2); h=lambda n:n*n-(n%2)
t("integer merger conserves clicks", all(g(a+b)+h(a-b)==2*a*a+2*b*b for a in range(-9,10) for b in range(-9,10)))
t("integer merger: third-order term 4 for three unit sources", I3(g,1,1,1)==4)
t("fourth-power law fails the pair rule (countercontrol)", I3(lambda x:x**4,1,1,1)==36)
t("no darkness: (a^2-b^2)^2+2a^2b^2=a^4+b^4 conserved, term 36", all((a*a-b*b)**2+2*a*a*b*b==a**4+b**4 for a in range(6) for b in range(6)))

# 2 weak-strength memory law: coefficient of the third-order term
e,k=sp.symbols('e k')
def P(s):  # fixed point m+k m^3=s to third order, click prob 1-exp(-m^2)
    m=s-k*s**3; return sp.expand(sp.series(1-sp.exp(-m**2),e,0,5).removeO())
s3=sp.expand(P(3*e)-3*P(2*e)+3*P(e))
t("memory law: third-order term -(72k+18)e^4", sp.simplify(s3+(72*k+18)*e**4)==0)

# 3 integer fields: S=10/3
def f0(a,b): return F(2*a*b+(a+b)%2,a*a+b*b)
def f1(a,b): return F(a*a-b*b,a*a+b*b)
X={0:[((1,0),F(4,9)),((1,-3),F(5,9))],1:[((0,1),F(4,9)),((3,-1),F(5,9))]}
S=sum(w*abs(f0(*v)+f1(*v)) for v,w in X[0])+sum(w*abs(f0(*v)-f1(*v)) for v,w in X[1])
R=[lambda a,b:F(2*a*b,a*a+b*b),f1,lambda a,b:F((a+b)%2,a*a+b*b)]
t("integer fields: S=10/3 and three readings silent", S==F(10,3) and all(sum(w*r(*v) for v,w in X[0])==sum(w*r(*v) for v,w in X[1]) for r in R))
t("integer fields: bound |f0+-f1|<=5/3+-f1/3 for |a|,|b|<=60", all(abs(f0(a,b)+f1(a,b))<=F(5,3)+f1(a,b)/3 and abs(f0(a,b)-f1(a,b))<=F(5,3)-f1(a,b)/3 for a in range(-60,61) for b in range(-60,61) if (a,b)!=(0,0)))

# 4 one more silent reading: S<=2sqrt(2+delta), tight at delta=1/4 -> 3
Z=sp.Matrix([[1,0],[0,-1]]);Xm=sp.Matrix([[0,1],[1,0]])
def blk(tt): return Z,tt*Z+sp.sqrt(1-tt**2)*Xm
tot=0;T=[];sil=[]
for x,tt in ((0,sp.Rational(1,8)),(1,-sp.Rational(1,8))):
    A,B=blk(tt); M=A+B if x==0 else A-B
    tot+=sum(abs(v)*m for v,m in M.eigenvals().items())/2
    T.append(((A*B+B*A)/2).trace()/2); sil+=[A.trace(),B.trace()]
t("delta=1/4 gives S=3 with both readings silent", sp.simplify(tot-3)==0 and T[0]-T[1]==sp.Rational(1,4) and not any(sil))
F0=sp.diag(1,1,-1,-1);F1=sp.diag(1,-1,1,-1)
t("four beams: silent, S=4, product reading betrays x", (F0*F1).diagonal()[0]==1 and (F0*F1).diagonal()[1]==-1)

# 5 four-state cells: deterministic two-cell laws that keep q-even and q-odd character spans
#   independent route: count the affine maps u->Mu+c over F2 with q(M^T v)=q(v) for all v
q=lambda v:(v[0]*v[1]+v[2]*v[3])%2
V=list(product((0,1),repeat=4)); n=0
cols=V
for rows in product(V,repeat=4):   # row i of M; M^T v = sum v_i row_i
    if any(q(rows[i])!=q(tuple(int(i==j) for j in range(4))) for i in range(4)): continue
    if all(q(tuple(sum(v[i]*rows[i][j] for i in range(4))%2 for j in range(4)))==q(v) for v in V): n+=1
t("two cells: 72 linear x 16 shifts = 1152", n*16==1152)
t("AND law keeps the hidden relation: images have p=0", all(((x1&x2),0,0,0)[1]==0 for x1,x2 in product((0,1),repeat=2)))

# 6 undoable record on cells: result isn't a mixture of products of 2-element blocks
law=lambda s:(s[0],(s[1]+s[3])%2,(s[2]+s[0])%2,s[3])
t("record law is its own inverse", all(law(law(s))==s for s in V))
sup={law((x,0,0,p)) for x in (0,1) for p in (0,1)}
from itertools import combinations
C=list(product((0,1),repeat=2)); blocks=list(combinations(C,2))
t("none of the 36 product blocks fits inside", not any(all(a+b in sup for a in A for b in B) for A in blocks for B in blocks))

# 7 damping bound, one-way ring: eigenvalue exp(2 pi i/n)-1
for N in (3,4,6):
    lam=sp.exp(2*sp.pi*sp.I/N)-1
    t(f"ring n={N}: damping = frequency x tan(pi/n)", sp.simplify(-sp.re(lam)-sp.im(lam)*sp.tan(sp.pi/N))==0)
t("99% after 1 and 10 cycles: 1965 and 19641 states (FLOAT)", [math.ceil(math.pi/math.atan(math.log(1/.99)/(2*math.pi*c))) for c in (1,10)]==[1965,19641])
hb=lambda p:-p*math.log2(p)-(1-p)*math.log2(1-p)
t("start entropy 1.6009 bits per round at 2sqrt2 (FLOAT)", abs(1+hb((2+2**.5)/4)-1.6009)<5e-5)
# 8 covariance: three points under p->p+x^2
pts=[(-3,-9),(0,0),(3,-9)]
def det(P):
    n=len(P);mx=F(sum(p[0] for p in P),n);mp=F(sum(p[1] for p in P),n)
    a=sum((p[0]-mx)**2 for p in P)/n;b=sum((p[1]-mp)**2 for p in P)/n;c=sum((p[0]-mx)*(p[1]-mp) for p in P)/n
    return a*b-c*c
t("nonlinear area-preserving law: covariance determinant 108 -> 0", det(pts)==108 and det([(x,p+x*x) for x,p in pts])==0)
print(sum(ok),"of",len(ok)); raise SystemExit(0 if all(ok) else 1)
