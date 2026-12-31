"""Kerr horizon embedded in flat space, spin along a lattice axis: mean link density k(x), x=a/M,
and the response ds/dA at fixed J for s=k(x)A. Prints a_*/a_sphere from the mean density and from the response."""
import numpy as np
from numpy.polynomial.legendre import leggauss
u,w=leggauss(400)                                  # u=cos(theta)
ph=(np.arange(2000)+.5)*np.pi/4000; c1=(np.abs(np.cos(ph))+np.abs(np.sin(ph))).mean()  # mean |cos|+|sin|
def k(x):
    rp=1+np.sqrt(1-x*x); S=rp*rp+x*x*u*u; s2=1-u*u  # M=1
    rho=2*rp*np.sqrt(s2/S)                          # g_phiphi=(2 r+)^2 s2/S
    # d rho/d theta
    st=np.sqrt(s2); drho=2*rp*(u/np.sqrt(S)+st*x*x*u*st/S**1.5)
    gth=S; dz=np.sqrt(np.maximum(gth-drho**2,0))    # proper length^2 = S dtheta^2
    # normal: radial comp dz/sqrt(gth), axial comp |drho|/sqrt(gth); area element rho*sqrt(gth) dtheta 2pi
    n=(dz*c1+np.abs(drho))/np.sqrt(gth); dA=rho*np.sqrt(gth)/st
    return (w*n*dA).sum()/(w*dA).sum(), (w*dA).sum()*2*np.pi, 8*np.pi*rp
for x in (0.001,.5,.8):
    K,A,Ae=k(x); h=1e-4
    # fixed J: J=x M^2, A=M^2 f(x), f=8pi(1+sqrt(1-x^2)) -> A=J f/x
    f=lambda y:8*np.pi*(1+np.sqrt(1-y*y))/y
    dk=(k(x+h)[0]-k(x-h)[0])/(2*h) if x>.01 else 0; dlnA=(np.log(f(x+h))-np.log(f(x-h)))/(2*h) if x>.01 else -1e3
    print(x,'area check %.6f'%(A/Ae),'mean %.4f'%(1.5/K),'response %.4f'%(1.5/(K+dk/dlnA)))
