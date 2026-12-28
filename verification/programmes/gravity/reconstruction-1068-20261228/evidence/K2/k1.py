# (i) GR: hole m inside a shell (rest mass mu, radius L held); G=1. (ii) curvature energy on spheres. (iii) incommensurable steps
from sympy import *
import numpy as np
m,L,mu=symbols('m L mu',positive=True)
fi=1-2*m/L; so=sqrt(fi)-mu/L; M=L*(1-so**2)/2
kin=1/(4*m); kinf=kin*so/sqrt(fi); A=16*pi*m**2
print("GR shell: dM/(kappa_inf dA) =",simplify(diff(M,m)/(kinf*diff(A,m))))
v={m:1,L:20}
print(" same hole m=1,L=20, shell 0 / 3: kappa",[N(kinf.subs(v).subs(mu,x),6) for x in(0,3)],"dM/dm",[N(diff(M,m).subs(v).subs(mu,x),6) for x in(0,3)])
print(" control (inner clock kappa): ",N((diff(M,m)/(kin*diff(A,m))).subs(v).subs(mu,3)*8*pi,6),"should not be 1")
R,c=symbols('R c',positive=True)
E=c*8*pi*R; Ar=4*pi*R**2
print("E=c*int H dS on spheres: price",simplify(diff(E,R)/diff(Ar,R)),"; E/(price*A)=",simplify(E/(diff(E,R)/diff(Ar,R)*Ar)))
# (iii) one bump dA=4 costing 12 (world 1) + label flips costing +-1,+-sqrt2,+-sqrt3 with dA=0
for RR in (10**2,10**3,10**4,10**5):
    t=4/RR; best=None
    B=int(6*np.sqrt(RR))+20
    q,s=np.meshgrid(np.arange(-B,B+1),np.arange(-B,B+1)); w=q*np.sqrt(2)+s*np.sqrt(3)
    p=np.round(t-12-w); err=abs(12+p+w-t)/t; n=abs(p)+abs(q)+abs(s)
    ok=err<0.05; i=np.argmin(np.where(ok,n,10**9)); 
    print("R",RR,"flips needed",int(n.flat[i]),"flips/sqrt(R) %.2f"%(n.flat[i]/np.sqrt(RR)),"net dA 4, rel.err %.3f"%err.flat[i],"; claim (c) wants dA >=",RR)
