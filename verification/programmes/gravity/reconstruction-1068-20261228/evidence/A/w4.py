# numerical: I(y)=int_S H/|x-y| dS over r=1+eps*P_l(cos th), y on axis; formula 8pi + eps*4pi/(2l+1)*l(l-1)*y^l
import numpy as np
from numpy.polynomial import legendre as Lg
x,w=Lg.leggauss(400)
def I(l,eps,y):
    P=Lg.Legendre.basis(l); th=np.arccos(x); s=np.sin(th)
    f=1+eps*P(x); f1=eps*P.deriv()(x)*(-s); f2=eps*(P.deriv(2)(x)*s*s-P.deriv()(x)*x)
    q=f*f+f1*f1
    k1=(f*f+2*f1*f1-f*f2)/q**1.5
    k2=(1/f)*(f*s-f1*x)/s/np.sqrt(q)   # n_rho/rho
    dS=2*np.pi*f*np.sqrt(q)      # times s dth = dx
    d=np.sqrt(f*f+y*y-2*f*y*x)
    return float(np.sum(w*dS*(k1+k2)/d))
print("sphere",I(2,0,0.0)/(8*np.pi),I(2,0,0.5)/(8*np.pi))
for l in (1,2,3,4):
    for y in (0.0,0.5):
        e=1e-4; num=(I(l,e,y)-I(l,-e,y))/(2*e); print(l,y,"num %.6f formula %.6f"%(num,4*np.pi/(2*l+1)*l*(l-1)*y**l))
for l,e in ((2,0.1),(2,0.3)): print("finite",l,e,"centre: K_true/K =",8*np.pi/I(l,e,0.0))
