# units c=G=1; eta = entropy per area; kappa>0 = |f'|/2 at the horizon
from sympy import *
r,M,L,R,eta,m,x,p,r0,k=symbols('r M Lambda R eta m x p r_0 k',positive=True)
ok=True
def T(name,expr,expect_zero=True):
    global ok
    z=simplify(expr)==0; good=(z==expect_zero); ok&=good
    print(('PASS ' if good else 'FAIL ')+name+('' if expect_zero else '   [control: must be nonzero]'), '' if z else ' residual=%s'%simplify(expr))
f=1-2*M/r-L*r**2/3
fr=diff(f,r); A=4*pi*r**2; V=4*pi*r**3/3
kc=-fr/2; kb=fr/2
drM=-diff(f,M)/fr; drL=-diff(f,L)/fr
dA_M=diff(A,r)*drM; dA_L=diff(A,r)*drL
print("== first law, exact in M and Lambda (on f=0; not even needed)")
T("F cosm: kc dA/dM/8pi = -1", kc*dA_M/(8*pi)+1)
T("F bh  : kb dA/dM/8pi = +1", kb*dA_M/(8*pi)-1)
T("L cosm: kc dA/dL/8pi = -V/8pi", kc*dA_L/(8*pi)+V/(8*pi))
T("L bh  : kb dA/dL/8pi = +V/8pi", kb*dA_L/(8*pi)-V/(8*pi))
T("WRONG sign: kc dA/dM/8pi = +1", kc*dA_M/(8*pi)-1, False)
print("== limits")
T("dS: kappa at M=0 is 1/R", kc.subs(M,0).subs(L,3/R**2).subs(r,R)-1/R)
T("Schw: kappa=1/4M", kb.subs(L,0).subs(r,2*M)-1/(4*M))
T("Schw: A=16 pi M^2, dA/dM", dA_M.subs(L,0).subs(r,2*M)-32*pi*M)
print("== E=R at M=0, along L")
rho=3/(8*pi*R**2); P=-rho; VR=4*pi*R**3/3; AR=4*pi*R**2
T("dE=dR = kappa dA/8pi", 1-diff(AR,R)/R/(8*pi))
T("dR = -V d rho = V dP", 1+VR*diff(rho,R))
T("rho V = R/2 = TS", rho*VR-R/2); T("kappa A/8pi=R/2", AR/R/(8*pi)-R/2)
T("dR = -(dU+P dV)", 1+diff(rho*VR,R)+P*diff(VR,R))
T("E = U - PV", rho*VR-P*VR-R); T("enthalpy U+PV = 0 = M", rho*VR+P*VR)
T("WRONG: dR = dU", 1-diff(rho*VR,R), False)
print("== second derivatives at M=0")
Mr=r/2*(1-r**2/R**2)           # M as function of horizon radius at fixed Lambda=3/R^2
S=eta*A
dS=diff(S,r)/diff(Mr,r); d2S=diff(dS,r)/diff(Mr,r)
b=8*pi*eta*R
T("F: dS/dM=-beta", dS.subs(r,R)+b)
T("F: d2S/dM2=-2 beta/R", d2S.subs(r,R)+2*b/R)
T("L: S''=+beta/R", diff(eta*4*pi*R**2,R,2)-b/R)
T("WRONG: F curvature = +beta/R", d2S.subs(r,R)-b/R, False)
s0=eta*4*pi*R**2
T("beta E = 2 s_H", b*R-2*s0)
print("  e=1/beta: GR correction +", simplify((b/R/2)/b**2*4*s0),"/(4s);  F correction ", simplify((-2*b/R/2)/b**2*4*s0),"/(4s)")
print("  d2S/dM2 (x=r/R) =",factor(simplify(d2S.subs(r,x*R))))
EH=R-Mr
T("E_H=R-M: slope 1 at r=R", diff(EH,r).subs(r,R)-1); print("  E_H''(r) at R:",simplify(diff(EH,r,2).subs(r,R)),"(family: 0)")
xN=1/sqrt(3); print("  Nariai: M/R=",simplify(Mr.subs(r,xN*R)/R)," A/A0=",simplify(xN**2), " E_H/E0=",N(1-1/(3*sqrt(3))))
print("== O: clock N=(R/k)^p along the family")
NN=(R/k)**p; bN=diff(S.subs(r,R),R)/NN; cN=diff(bN,R)/NN
T("slope beta/N", bN-b/NN); T("curvature (1-p) beta/(R N^2)", cN-(1-p)*b/(R*NN**2))
rg=(3*M/L)**Rational(1,3)
T("static geodesic radius", diff(f,r).subs(r,rg)); T("f there=1-(9M^2L)^(1/3)", f.subs(r,rg)-1+(9*M**2*L)**Rational(1,3))
print("== probe = thin shell, proper mass m at r0 (Israel: sqrt f_in - sqrt f_out = m/r0)")
fi=1-r0**2/R**2; Ms=symbols('Ms'); fo=(sqrt(fi)-m/r0)**2
T("M = m sqrt f - m^2/(2 r0)", (fi-fo)*r0/2-(m*sqrt(fi)-m**2/(2*r0)))
c2=(-b*(-1/(2*r0))) + (-b/R)*fi     # coefficient of m^2 in s at second order
sm=c2.subs(r0,x*R)*R/b
print("  coefficient of m^2 in units beta/R:",simplify(sm)," equals 1/2 at x=",solve(Eq(sm,Rational(1,2)),x))
# check c2 by direct series of S(M(m))
d=symbols('d'); 
Mm=m*sqrt(fi)-m**2/(2*r0); ser=-b*Mm-b/R*Mm**2
T("series coefficient", ser.expand().coeff(m,2)-c2)
print("== redshift / frame")
h,pr,mm=symbols('h p_r mm',real=True)
# PG metric g_tt=-(1-h^2), h=r/R, g_tr=-h, g_rr=1 ; u=(1,h), xi=(1,0)
g=Matrix([[-(1-h**2),-h],[-h,1]]); u=Matrix([1,h]); xi=Matrix([1,0])
E=symbols('E'); 
T("u unit", (u.T*g*u)[0]+1); T("static-observer norm = -f", (xi.T*g*xi)[0]+1-h**2)
q=mm*u; T("comoving body: Killing energy = m at every r", -(q.T*g*xi)[0]-mm)
print("== nested: fixed Lambda, mass dm moves from bh out through cosm horizon")
print("  dA_b=-8pi dm/kb, dA_c=+8pi dm/kc ; dA_total>0 iff kb>kc")
rb,rc=symbols('r_b r_c',positive=True)
LL=3/(rb**2+rb*rc+rc**2); MM=rb*rc*(rb+rc)/(2*(rb**2+rb*rc+rc**2))
F=1-2*MM/r-LL*r**2/3
T("roots rb",F.subs(r,rb)); T("roots rc",F.subs(r,rc))
KB=diff(F,r).subs(r,rb)/2; KC=-diff(F,r).subs(r,rc)/2
print("  kb-kc =",factor(simplify(KB-KC)))
print("ALL",ok)
