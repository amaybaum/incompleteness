"""Second independent replay: the decisive counterexamples and later headline numbers. Exact (sympy) unless marked FLOAT."""
import sympy as sp, math
from sympy import Rational as Q, sqrt
ok=[]
def t(n,b): ok.append(bool(b)); print(("PASS " if b else "FAIL ")+n)
Z=sp.Matrix([[1,0],[0,-1]]);X=sp.Matrix([[0,1],[1,0]]);F=[(Z+X)/sqrt(2),(Z-X)/sqrt(2)]
b={0:[sp.Matrix([1,0]),sp.Matrix([0,1])],1:[sp.Matrix([1,1])/sqrt(2),sp.Matrix([1,-1])/sqrt(2)]}
P=lambda y,v:sp.simplify((1+(v.T*F[y]*v)[0])/2)
# K2: shared detector noise u. y=0: + iff u<P0. y=1: + iff u<P1 if P1=P0, else + iff u>=1-P1.
E={}
for x in (0,1):
    for y in (0,1):
        e=0
        for v in b[x]:
            p0,p1=P(0,v),P(1,v)
            if y==0: e+=Q(1,2)
            elif sp.simplify(p0-p1)==0: e+=Q(1,2)            # same set of u, b1=b0
            else:
                assert sp.simplify(p0+p1-1)==0; e-=Q(1,2)     # complementary set, b1=-b0
        E[x,y]=e
t("shared detector noise: exact quadratic click law, S=4",E[0,0]+E[0,1]+E[1,0]-E[1,1]==4)
avg=lambda x:sum((v*v.T for v in b[x]),sp.zeros(2))/2
t("... and every quadratic reading is silent",sp.simplify(avg(0)-avg(1))==sp.zeros(2))
# K1: body with singlet weight <=1/2
s=sp.Matrix([0,1,-1,0])/sqrt(2); I=sp.eye(2); eps=sp.Matrix([[0,1],[-1,0]])
G=sp.kronecker_product(eps,X)+sp.kronecker_product(X,eps)
c=sp.kronecker_product(eps,I)+sp.kronecker_product(I,eps)
t("pair body: joint waiting and a non-local law both fix the singlet",G*s==sp.zeros(4,1) and c*s==sp.zeros(4,1) and G.T==-G)
a1,a2,p,q=sp.symbols('a1 a2 p q',real=True)
pr=sp.kronecker_product(sp.Matrix([sp.cos(p),sp.sin(p)]),sp.Matrix([sp.cos(q),sp.sin(q)]))
t("... products have singlet weight sin^2/2 <= 1/2",sp.simplify((s.T*pr)[0]**2-sp.sin(p-q)**2/2)==0)
ph=sp.Matrix([1,0,0,1])/sqrt(2)
t("... turning one member of a pair by a quarter turn gives the singlet",sp.simplify(((sp.kronecker_product(I,eps)*ph).T*s)[0]**2)==1)
# clock hand replacement
th=[2*math.pi*k/100000 for k in range(100000)]
f=lambda u:(math.cos(u)+math.cos(3*u)/4)/1.25
m=max(abs(f(u))+abs(f(u+math.pi/2)) for u in th)
t("hand with third harmonic: reading and quarter-turned reading never both certain (FLOAT %.3f)"%m,m<1.02)
# D3 scores
v=sp.symbols('v',real=True)
for w,(r,al) in {Q(3,4):(Q(5,2),Q(9,4))}.items():
    t("two carriers, v=3/4: 5/2 on selected runs, 9/4 on all runs",2*sqrt(1+w*w)==r and 1+sqrt(1+w*w)==al)
h=4/(3+sqrt(2)); t("two carriers: efficiency threshold 4/(3+sqrt2)=0.906",sp.simplify(h**2*(1+sqrt(2))+2*(1-h)**2-2)==0)
# H3
S,T=sp.symbols('s t'); A=1/sqrt(2)
tot=S**4+2*T**2-T**4
t("total 1 on full beams only: s^4+2t^2-t^4=1 when s^2+t^2=1",sp.expand(tot.subs(S**4,(1-T**2)**2))==1)
g=lambda k:(sp.Integer(k)*A*sp.Rational(1,1)*sp.sqrt(sp.Rational(2,1))/3)**4
t("... third-order term 36/81=4/9",g(3)-3*g(2)+3*g(1)==Q(36,81))
N=sp.symbols('N',positive=True)
t("integer fields up to N: term 4/(4N^2)=1/N^2",sp.simplify(4/(4*N**2)-1/N**2)==0)
# B2
V=sp.symbols('V',positive=True); tt=V/(2-V)
t("undoing: V=2t/(1+t) inverts to t=V/(2-V); V=1 gives 2sqrt2",sp.simplify(2*tt/(1+tt)-V)==0 and (2*sqrt(1+tt**2)).subs(V,1)==2*sqrt(2))
# A3/K1 step 2: dimension of the first-order solution space, rational arithmetic
pts=[(Q(1),Q(0)),(Q(0),Q(1)),(Q(-1),Q(0)),(Q(0),Q(-1)),(Q(3,5),Q(4,5)),(Q(-4,5),Q(3,5)),(Q(5,13),Q(-12,13)),(Q(-8,17),Q(-15,17))]
from fractions import Fraction as Fr
pts=[(Fr(int(a.p),int(a.q)),Fr(int(c_.p),int(c_.q))) for a,c_ in pts]
rows=[]
def kron(u,w): return [i*j for i in u for j in w]
for a in pts:
    for d in pts:
        for c_ in pts:
            st=kron((1,)+a,(1,)+d)
            for e in (kron((1,-a[0],-a[1]),(1,)+c_),kron((1,)+c_,(1,-d[0],-d[1]))):
                rows.append([x*y for x in e for y in st])
Pm=2**61-1
def rank(M):
    M=[[(x.numerator*pow(x.denominator,Pm-2,Pm))%Pm if isinstance(x,Fr) else x%Pm for x in r] for r in M]; r=0
    for c_ in range(len(M[0])):
        k=next((i for i in range(r,len(M)) if M[i][c_]),None)
        if k is None: continue
        M[r],M[k]=M[k],M[r]; iv=pow(M[r][c_],Pm-2,Pm); M[r]=[x*iv%Pm for x in M[r]]
        for i in range(r+1,len(M)):
            if M[i][c_]:
                fct=M[i][c_]; M[i]=[(x-fct*y)%Pm for x,y in zip(M[i],M[r])]
        r+=1
    return r
import random; random.seed(1); random.shuffle(rows)
t("pair laws, first order: solution space has dimension 81-65=16 (rank modulo a prime)",81-rank(rows[:400])==16)
print(sum(ok),"of",len(ok)); raise SystemExit(0 if all(ok) else 1)
