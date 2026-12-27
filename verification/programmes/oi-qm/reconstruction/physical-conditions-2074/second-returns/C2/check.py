import sympy as sp
from sympy import Rational as Q, sqrt, Matrix, eye, zeros, diag
Z=diag(1,-1); X=Matrix([[0,1],[1,0]]); I2=eye(2)
def S(W0,W1,F0,F1): return sp.simplify((W0*(F0+F1)).trace()+(W1*(F0-F1)).trace())
# A. commuting readings, silent for F0,F1, S=4; order (F0,F1)=(++,+-,-+,--)
F0=diag(1,1,-1,-1); F1=diag(1,-1,1,-1); r0=diag(Q(1,2),0,0,Q(1,2)); r1=diag(0,Q(1,2),Q(1,2),0)
print("A silent for F0,F1:",[(r0*F).trace()==(r1*F).trace() for F in (F0,F1)],"S=",S(r0*F0,r1*F0,F0,F1),"signal in F0F1:",((r0-r1)*F0*F1).trace())
# B. tightness of 2 sqrt(2+delta), delta=1/4: two blocks t=+-1/8
def F1b(t): return t*Z+sqrt(1-t*t)*X
G0=diag(Z,Z); G1=diag(F1b(Q(1,8)),F1b(-Q(1,8))); R0=diag(I2/2,zeros(2)); R1=diag(zeros(2),I2/2)
A=G0+G1; D=G0-G1; W0=(R0*A/Q(3,2)).applyfunc(sp.simplify); W1=(R1*D/Q(3,2)).applyfunc(sp.simplify)
T=(G0*G1+G1*G0)/2
print("B delta=",sp.simplify(((R0-R1)*T).trace()),"S=",S(W0,W1,G0,G1),"=2sqrt(2+delta)=",2*sqrt(Q(9,4)),
 "W0^2=R0^2:",(W0*W0-R0*R0).applyfunc(sp.simplify)==zeros(4),"W1:",(W1*W1-R1*R1).applyfunc(sp.simplify)==zeros(4),"silent F:",[sp.simplify(((R0-R1)*F).trace()) for F in (G0,G1)])
# sequential (junction, then reversed junction) correlation = T
Pp=(I2+Z)/2; Pm=(I2-Z)/2; F=F1b(Q(1,8))
print("  sequential identity:",(Pp*F*Pp-Pm*F*Pm-(Z*F+F*Z)/2).applyfunc(sp.simplify)==zeros(2))
# C. classical wave: mean energies give 2sqrt2, energy-squared reading signals
A=Z+X; D=Z-X
print("C S=",S((A/sqrt(2))/2,(D/sqrt(2))/2,Z,X))
def ens(M): return [v/sp.sqrt((v.T*v)[0]) for _,_,vs in M.eigenvects() for v in vs]
H=A/sqrt(2)
print("  mean of <H> and <H>^2 for the two ensembles:",[(sp.simplify(sum((v.T*H*v)[0] for v in ens(M))/2),sp.simplify(sum((v.T*H*v)[0]**2 for v in ens(M))/2)) for M in (A,D)])
# D. per-click normalisation with setting-dependent loss
s=0; tot=set()
for x in (0,1):
  for y in (0,1):
    ev=[((-1)**r,(-1)**(r^(x&g))) for r in (0,1) for g in (0,1) if g==y]; tot.add(Q(len(ev),4)); s+=(-1)**(x&y)*Q(sum(a*b for a,b in ev),len(ev))
print("D click fraction",tot,"S per click =",s)
# E. integer fields
def v(a,b):
    N=a*a+b*b; return Matrix([Q(2*a*b,N),Q(a*a-b*b,N),Q((a+b)%2,N),Q(a%2,N),Q(b%2,N)])
def test(e0,e1,k):
    m0=sum((w*v(*f)[:k,0] for w,f in e0),zeros(k,1)); m1=sum((w*v(*f)[:k,0] for w,f in e1),zeros(k,1))
    f0=lambda f:v(*f)[0]+v(*f)[2]; f1=lambda f:v(*f)[1]
    return list(m0),m0==m1,sum(w*abs(f0(f)+f1(f)) for w,f in e0)+sum(w*abs(f0(f)-f1(f)) for w,f in e1)
print("E1",test([(Q(4,9),(1,0)),(Q(5,9),(1,-3))],[(Q(4,9),(0,1)),(Q(5,9),(3,-1))],3))
print("E2",test([(Q(1,11),(1,0)),(Q(5,11),(2,1)),(Q(5,11),(1,-3))],[(Q(1,11),(0,1)),(Q(5,11),(1,2)),(Q(5,11),(3,-1))],5))
c=(21-4*sqrt(11))/5; mu=(5-3*c)/2; nu=2-c-mu
bad=0
for a in range(-6,7):
  for b in range(-6,7):
    if (a,b)==(0,0): continue
    q=v(a,b); L=c+mu*q[1]+nu*(q[3]-q[4]); f=q[0]+q[2]+q[1]
    for d in (L-f,L+f):
      if float(d)<-1e-12: bad+=1
print("E3 dual bound 2c=",2*c,float(2*c),"violations |a|,|b|<=6 (numeric; proof in PROOFS):",bad,"circle tight:",sp.simplify(1+(1+mu)**2-c**2)==0)
# F. entropy
p=(2+sqrt(2))/4; print("F bits per round",sp.N(1-p*sp.log(p,2)-(1-p)*sp.log(1-p,2),6),"loss bound at eta=0.001,0.01:",[round(2*(2+16*e/3)**.5+32*e/3,4) for e in (.001,.01)])
