# SdS, c=G=1, L=1. Fixed Lambda, mass M visible.
from decimal import Decimal as D, getcontext
import math
getcontext().prec=50
def rc(M):
    r=D(1)
    for _ in range(200):
        f=r-r**3-2*M; r-=f/(1-3*r*r)
    return r
pi=D('3.14159265358979323846264338327950288419716939937510')
A=lambda M:4*pi*rc(M)**2
K=lambda M:rc(M)-M/rc(M)**2      # surface gravity (Killing norm d_t)
print("dS limit r,K",rc(D(0)),K(D(0)))
for M in (D('1e-6'),D('0.05'),D('0.15')):
    h=D('1e-12'); dA=(A(M+h)-A(M-h))/(2*h); g=K(M)/(8*pi)*dA
    print("M",M,"K dA/8pi / dM =",f"{g:.12f}", "wrong sign passes?",abs(g-1)<D('1e-6'))
# Schwarzschild hole horizon: r=2M, L->inf : +1
print("Schw", 1/(4.0*1.0)*(8*math.pi*2.0*2.0)/(8*math.pi))
# curvature of S=A/4 as function of hidden energy E_H=-M, at M=0 ; b = dS/dE_H
S=lambda e:A(-e)/4
h=D('1e-10')
b=(S(h)-S(-h))/(2*h); s2=(S(h)-2*S(0)+S(-h))/h**2
print("F: beta/2pi",f"{b/(2*pi):.10f}"," s''/beta (E_R=1)",f"{s2/b:.6f}","  L family S=pi R^2, E=R: +1")
# work term L: E=c^4R/G, rhoV=R/2
print("L: rho dV - d(rho V) = 3/2-1/2 = 1 ; TdS=dE_R")
# lattice count noise: crossing links 6*N2(R^2)
def N2(n): return sum(2*math.isqrt(n-x*x)+1 for x in range(-math.isqrt(n),math.isqrt(n)+1))
for n in (10000,10001,10002,10003,10004,10005): print(n,6*N2(n), "smooth",round(6*math.pi*n,1))
# toy: q^n vs exp: ratio
for q,n in ((2,3),(3,4)): print("toy ratio up/down",(q**(n-1)/q**n)/1.0, math.exp(-math.log(q)))
