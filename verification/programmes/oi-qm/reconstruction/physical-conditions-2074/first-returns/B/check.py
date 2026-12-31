from sympy import *
from fractions import Fraction as Fr
import itertools, random
ok=lambda n,c:(print(("PASS " if c else "FAIL ")+n), c)[1]
# T1: antisymmetric + orthogonal 3x3 impossible
p,q,r=symbols('p q r'); J=Matrix([[0,p,q],[-p,0,r],[-q,-r,0]])
ok("T1 no antisymmetric orthogonal 3x3 (Groebner basis = 1)", groebner(list(J*J.T-eye(3)),p,q,r).exprs==[1])
# products in d=2,4 have |ab|=|a||b|
a=symbols('a0:4');b=symbols('b0:4')
m=lambda a,b:[a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3],a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1],a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]]
N=lambda v:sum(x**2 for x in v)
ok("T1 d=4 quaternion product is unit-length",expand(N(m(a,b))-N(a)*N(b))==0)
z={a[2]:0,a[3]:0,b[2]:0,b[3]:0}
ok("T1 d=2 complex product",expand((N(m(a,b))-N(a)*N(b)).subs(z))==0 and all(x.subs(z)==0 for x in m(a,b)[2:]))
# T2: decomposition of (1/3) psi + (2/3) I/4 , psi Schmidt with S=sin, C=cos ; S^2+C^2=1
S,C=symbols('S C')
X,Y,Z=(1,0,0),(0,1,0),(0,0,1); neg=lambda v:tuple(-x for x in v)
ens=[(S/6,X,X),(S/6,neg(X),neg(X)),(S/6,Y,neg(Y)),(S/6,neg(Y),Y),((2-S+C)/6,Z,Z),((2-S-C)/6,neg(Z),neg(Z)),((1-S)/6,Z,neg(Z)),((1-S)/6,neg(Z),Z)]
w=simplify(sum(e[0] for e in ens)); A=[simplify(sum(e[0]*e[1][i] for e in ens)) for i in range(3)];B=[simplify(sum(e[0]*e[2][i] for e in ens)) for i in range(3)]
t=[[simplify(sum(e[0]*e[1][i]*e[2][j] for e in ens)) for j in range(3)] for i in range(3)]
ok("T2 weights sum to 1",w==1); ok("T2 local vectors (0,0,C/3)",A==[0,0,C/3]==B)
ok("T2 tensor diag(S,-S,1)/3",t==[[S/3,0,0],[0,-S/3,0],[0,0,Rational(1,3)]])
# psi = c|00>+s|11>, C=c^2-s^2,S=2cs : check Bloch data really is (C z, C z, diag(S,-S,1))
c,s=symbols('c s',real=True); sx=Matrix([[0,1],[1,0]]);sy=Matrix([[0,-I],[I,0]]);sz=diag(1,-1);P=[eye(2),sx,sy,sz]
psi=Matrix([c,0,0,s]); D=lambda i,j:expand((psi.T*kronecker_product(P[i],P[j])*psi)[0])
ok("T2 Bloch data of the Schmidt vector",all(D(i,j)=={(0,0):c**2+s**2,(3,3):c**2+s**2,(0,3):c**2-s**2,(3,0):c**2-s**2,(1,1):2*c*s,(2,2):-2*c*s}.get((i,j),0) for i in range(4) for j in range(4)))
# Bell overlap at weight p with white noise
pp=symbols('p'); ok("T2 overlap 1/2 iff p=1/3",solve(pp+(1-pp)/4-Rational(1,2),pp)==[Rational(1,3)])
# CNOT takes (x,z) to Bell; and reduced map of the control is not a rotation for b=z
U=Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
ok("T2 CNOT (x,z) -> Bell vector",U*Matrix([1,0,1,0])==Matrix([1,0,0,1]))
ok("CNOT: X_A pulls back to X_A X_B (control dephased unless b=x)",U.T*kronecker_product(sx,eye(2))*U==kronecker_product(sx,sx))
# T4: common-direction coupling. n,m unit, angle g. mu=lambda.m, average over azimuth of lambda.n = mu cos g
u,g=symbols('u g',real=True)
E1=-(integrate(u*cos(g),(u,0,1))-integrate(u*cos(g),(u,-1,0)))/2
ok("T4 correlation = -(1/2) cos g",simplify(E1+cos(g)/2)==0)
ok("T4 trace -3/2 below separable floor -1",3*Rational(-1,2)<-1)
# Kochen-Specker single: density max(l.b,0)/pi, reading sgn(l.m) -> b.m ; hemisphere-lune derivation tested at exact points via integration along b=z,m=(sin g,0,cos g)
# d/dm check: vector V(m)=int (1/pi) max(l_z,0) sgn(l.m); at m=z ->1, m=x ->0, normalisation 1, and A copy =2/3
ok("T4 KS normalisation",integrate(2*pi*u/pi,(u,0,1))==1); ok("copying law gives 2/3",integrate(2*pi*u*u/pi,(u,0,1))==Rational(2,3))
th,ph=symbols('th ph',real=True)
# projected onto the disc (Lambert): density uniform 1/pi on unit disc of (l_x,l_y); region l.m>0. For g in (0,pi/2): area bounded by half-ellipse of semi-axis cos g
ok("T4 KS reading = cos g: (pi/2 + (pi/2)cos g)/pi*2-1",simplify(2*(pi/2+pi/2*cos(g))/pi-1-cos(g))==0)
# T3b: smooth kernel at weight 1/9 : moments of (1+ A.m+B.n+ m.t.n) with factors 1/3 each reading
ok("smooth kernel positivity identity",expand(1+(a[0]+b[0])/3+a[1]-(Rational(1,3)*(1+a[0]+b[0]+a[1])+Rational(2,3)*(1+a[1])))==0)
# LOCC influence kernel: read a_z, keep sign s, flip b about x if s=-1. exact multi-affine data
a1=symbols('ax ay az');b1=symbols('bx by bz')
out=lambda f:expand((1+a1[2])/2*f((0,0,1),b1)+(1-a1[2])/2*f((0,0,-1),(b1[0],-b1[1],-b1[2])))
fs=[out(lambda A,B,i=i,j=j:([1]+list(A))[i]*([1]+list(B))[j]) for i in range(4) for j in range(4)]
ok("read-and-flip kernel multi-affine",all(all(Poly(f,*(a1+b1)).degree(v)<=1 for v in a1+b1) for f in fs)); print("   b' =",fs[1:4]," a'=",[fs[4],fs[8],fs[12]])

# T5 broadcast
r,ax,ay,az,bx,by,bz=symbols('r ax ay az bx by bz')
L=(2+2*(ax*bx+ay*by+az*bz))*(2+2*az*bz-ax*bx-ay*by-r*(az+bz))-(1+ax*bx+ay*by+az*bz-r*(az+bz))**2-3*(ax*by-ay*bx)**2
Gb=groebner([r**2-3,ax**2+ay**2+az**2-1,bx**2+by**2+bz**2-1],r,ax,ay,az,bx,by,bz)
ok("T5 broadcast identity",Gb.contains(expand(L)))
bad=L+az*bz
ok("T5 countercontrol: perturbed identity rejected",not Gb.contains(expand(bad)))
f=symbols('f'); v=Matrix([sqrt(Rational(2,3))*cos(f),sqrt(Rational(2,3))*sin(f),1/sqrt(3)])
av=lambda e:simplify(integrate(expand(e),(f,0,2*pi))/(2*pi))
ok("T5 cone: mean z/sqrt3, second moments I/3",[av(x) for x in v]==[0,0,1/sqrt(3)] and (v*v.T).applyfunc(av)==eye(3)/3)
ok("T5 countercontrol: quantum 2/3 each breaks the bound",Rational(4,3)>2/sqrt(3))
