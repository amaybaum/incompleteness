# slope of s_H(E)=ln sum_k C(n,k) exp(s_B(E-(k-n/2)w)) ; boundary s_B(E)=a E^2 (family curve) or concave s0+b x-(b/R)x^2 (fixed Lambda)
import numpy as np
from math import lgamma
def lse(v): m=v.max(); return m+np.log(np.exp(v-m).sum())
def slope(sB,n,w,E,off):
    k=np.arange(n+1); lg=np.array([lgamma(n+1)]) 
    from numpy import vectorize
    lc=lg-np.array([lgamma(i+1)+lgamma(n-i+1) for i in k])
    f=lambda E: lse(lc+sB(E-(k-off*n)*w))
    h=1e-3; return (f(E+h)-f(E-h))/(2*h)
a=1.0
print("rel. change of slope. R, n=R^3, w=c R^-p")
for p,c in ((2,0.5),(1.5,0.5),(1.2,0.5)):
  for R in (8,16,32,48):
    n=R**3; w=c*R**-p; b=2*a*R; x=a*n*w*w/2
    fam=slope(lambda E:a*np.where(E>0,E,0)**2,n,w,R,0.5)/b-1
    lam=slope(lambda x:b*x-(b/R)*x*x,n,w,0.0,0.5)/b-1
    unc=slope(lambda E:a*np.where(E>0,E,0)**2,n,w,R,0.0)/b-1
    print(f"p={p} R={R} x={x:.4f} family {fam:+.4f} (pred {x/(1-x) if x<1 else float('nan'):+.4f}) | fixed Lambda {lam:+.4f} (pred {-2*x/(1+2*x):+.4f}) | family, energy offset not removed {unc:+.4f} (small-x pred -n w/2R = {-n*w/2/R:+.4f})")
