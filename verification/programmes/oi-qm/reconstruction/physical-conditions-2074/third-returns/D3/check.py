import sympy as sp
from itertools import combinations_with_replacement as cwr
v=sp.symbols('v',real=True)
def P(k,l,f,g,v):
    if k==l: return (1+v)*f[k]*sp.conjugate(f[k])*g[k]*sp.conjugate(g[k])
    A=f[k]*g[l]; B=f[l]*g[k]
    return A*sp.conjugate(A)+B*sp.conjugate(B)+v*(A*sp.conjugate(B)+B*sp.conjugate(A))
# 1 total = |f|^2|g|^2+v|<f,g>|^2, d=3, symbolic complex
x=sp.symbols('x0:12',real=True); f=[x[2*i]+sp.I*x[2*i+1] for i in range(3)]; g=[x[6+2*i]+sp.I*x[7+2*i] for i in range(3)]
tot=sum(P(k,l,f,g,v) for k,l in cwr(range(3),2)); n=lambda f:sum(a*sp.conjugate(a) for a in f)
ov=sum(sp.conjugate(a)*b for a,b in zip(f,g))
print("1 conservation identity:",sp.expand(tot-n(f)*n(g)-v*ov*sp.conjugate(ov))==0)
# 2 Bell set-up: places A1,A2,B1,B2; source f->(A1+B1), g->(A2+B2)
s=1/sp.sqrt(2); F=sp.Matrix([s,0,s,0]); G=sp.Matrix([0,s,0,s])
def rot(c,t): return sp.Matrix([[c,t],[-t,c]])
def run(ca,cb,v):
    U=sp.diag(rot(*ca),rot(*cb)); f=list(U*F); g=list(U*G)
    p={(k,l):sp.nsimplify(sp.simplify(P(k,l,f,g,v))) for k,l in cwr(range(4),2)}
    one=sum(p[k,l] for k in(0,1) for l in(2,3)); E=sum((-1)**(k+l)*p[k,l] for k in(0,1) for l in(2,3))
    nA2=p[0,0]+p[0,1]+p[1,1]
    return sp.simplify(one),sp.simplify(E),sp.simplify(nA2),sp.simplify(sum(p.values()))
def chsh(v,b0,b1):
    a0=(sp.Integer(1),sp.Integer(0)); a1=(s,s)
    R=[[run(a,b,v) for b in(b0,b1)] for a in(a0,a1)]
    S=-(R[0][0][1]+R[0][1][1])+(R[1][0][1]-R[1][1][1])
    return sp.simplify(S),{r[0] for q in R for r in q},{r[2] for q in R for r in q},{r[3] for q in R for r in q}
q=1/sp.sqrt(10); c8,s8=sp.cos(sp.pi/8),sp.sin(sp.pi/8)
for vv,b in((sp.Rational(3,4),(3*q,q)),(sp.Rational(-3,4),(3*q,-q)),(sp.Integer(1),(c8,s8)),(sp.Integer(0),(sp.Integer(1),sp.Integer(0)))):
    S,o,n2,t=chsh(vv,b,(b[0],-b[1])); S=abs(S)
    print("2 v=",vv,"P(one each)",o,"P(two at A)",n2,"total",t,"CHSH per one-each run",sp.simplify(2*S),"=",sp.N(2*S,5),"| all runs",sp.simplify(S+1),"=",sp.N(S+1,5))
# 3 v=0: filtered (1,1) states of different origin differ at next 50/50 junction (labelled carriers)
B=sp.Matrix([[s,s],[s,-s]]); BB=sp.kronecker_product(B,B)
co=lambda psi:(lambda w: sp.simplify(w[1]**2+w[2]**2))(BB*psi)
print("3 coincidence after 50/50: symmetric",co(sp.Matrix([0,s,s,0])),"antisymmetric",co(sp.Matrix([0,s,-s,0])),"from k,l",co(sp.Matrix([0,1,0,0])))
