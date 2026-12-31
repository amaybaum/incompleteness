# de Sitter, c=1, flat slices ds^2=-dt^2+(dr-Hr dt)^2. Energy for d/dt at fixed r: E=-g(p,xi).
import numpy as np
from math import *
print("one unit of comoving-frame energy placed one cell (eps=1) inside the horizon; E for three states of motion, times R^0, R^.5, R")
for R in (10.,1e2,1e4,1e6):
    H=1/R; r=R-1
    g=np.array([[-(1-(H*r)**2),-H*r],[-H*r,1.]])
    n=np.array([1.,H*r]); er=np.array([0.,1.]); xi=np.array([1.,0.])
    E=lambda v:-(n+v*er)@g@xi          # energy 1, momentum v along r, in comoving frame
    hov=-(n-H*r*er)@g@xi
    print(int(R),"at rest %.6f"%E(0), "| held at fixed r %.6f"%(sqrt(1-(H*r)**2)*sqrt(R)), "| inward at light speed %.6f"%(E(-1)*R), "| outward %.4f"%E(1))
# first law, sign and curvature at fixed Lambda (G=1,L=1): 2m=r(1-r^2)
def r_of(m):
    r=1.0
    for _ in range(60): r-= (r*(1-r*r)-2*m)/(1-3*r*r)
    return r
h=1e-4; A=lambda m:4*pi*r_of(m)**2
print("dA/dm at 0: %.5f (-8 pi=%.5f); d2A/dm2 %.4f (-16 pi=%.4f)"%((A(h)-A(-h))/2/h,-8*pi,(A(h)-2*A(0)+A(-h))/h/h,-16*pi))
V=lambda m:4*pi/3*r_of(m)**3
print("dV/dm %.5f; dV/dA %.5f = R/2"%((V(h)-V(-h))/2/h,(V(h)-V(-h))/(A(h)-A(-h))))
