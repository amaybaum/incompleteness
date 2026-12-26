import math, numpy as np
from fractions import Fraction as F
import importlib.util,io,contextlib
src=open('k.py').read().split('print("xi^2')[0]; exec(src)
def dZ(xi2,m2=0.):
    t=np.linspace(-14,30,6000); u=np.exp(t); h=t[1]-t[0]
    a,b=ive01(2*u); A,B=ive01(2*xi2*u); G=a**3*A*np.exp(-m2*u); r=b/a; R=B/A
    return math.sqrt(xi2)/3*(u*G*r*(r-R)*u*h).sum()
print("xi2, Z_B-Z_E (scalar loop), kappa_carrier=2pi dZ, ratio kappa_S/kappa_carrier")
for x in (1/3,1.,3.,16.):
    z=dZ(x); ks=kappa(x)[0]; print("%.3f %.6f %.6f %s"%(x,z,2*math.pi*z, "%.4f"%(ks/(2*math.pi*z)) if x!=1 else "-"))
C={'Q':(F(4,3),F(3,4),F(1,36)),'u':(F(4,3),0,F(4,9)),'d':(F(4,3),0,F(1,9)),'L':(0,F(3,4),F(1,4)),'e':(0,0,F(1))}
a3,a2,a1=1/52.40,1/49.44,1/33.27; aY=.6*a1
print("aY",aY,"1/aY",1/aY,"3/2/aY",1.5/aY)
X={s:a3*c[0]+a2*c[1]+aY*c[2] for s,c in C.items()}
print("X (recorded couplings)",{s:round(float(x),6) for s,x in X.items()})
n2=a3**2+a2**2+aY**2
L=list(C)
for i in range(5):
  for j in range(i):
    d=float(X[L[j]]-X[L[i]]); print(L[j],L[i],"dX=%+.5f  fermion .80: %.1e  scalar .2895: %.1e  2nd-order constant needed to cancel (|dX|*.8/sum a^2): %.1f"%(d,.8*abs(d),.2895*abs(d),.8*abs(d)/n2))
print("equal couplings, GUT norm (3/5 Y^2):",{s:str(c[0]+c[1]+F(3,5)*c[2]) for s,c in C.items()})
print("equal couplings, plain Y^2:",{s:str(c[0]+c[1]+c[2]) for s,c in C.items()})
# matched couplings: allowed relative mismatch
a=1/50
for lim in (5e-15,1e-15,1e-21): print("limit",lim,"allowed |da|/a for dC=1:",lim/(.8*a),"; allowed |kappa| for u-d:",lim/(aY/3),"for Q-e:",lim/float(X['Q']-X['e']))
print("loop order n with a^n<lim, a=.02:",[ (l,math.log(l)/math.log(.02)) for l in (5e-15,1e-21)])
print("recorded coupling mismatch a2-a3 rel:",(a2-a3)/a2)
