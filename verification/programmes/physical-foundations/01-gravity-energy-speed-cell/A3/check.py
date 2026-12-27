# numerical checks of T2 and of the side finding on the second derivative (G=c=1, eps=sigma=1)
import math
def s(m,L):            # entropy of the cosmological horizon of a mass m at fixed Lambda=3/L^2
    r=L
    for _ in range(80): r-= (r**3-L*L*r+2*m*L*L)/(3*r*r-L*L)
    return 4*math.pi*r*r
L=7.;h=1e-3
d1=(s(-h,L)-s(h,L))/(2*h)       # derivative with respect to hidden energy E_H=-m
d2=(s(h,L)-2*s(0,L)+s(-h,L))/h/h
beta=8*math.pi*L; E=L
print("first derivative / beta:",d1/beta,"  second derivative*E/beta: fixed Lambda",d2*E/beta," (paper's family E=R/G gives +1)")
# T2: the loop G->hbar->G is the identity
import random
random.seed(1)
for _ in range(3):
    G,eps,sg=[10**random.uniform(-3,3) for _ in range(3)]
    hb=eps**2/(4*G*sg); print("G in",G,"G out",1/(4*(sg/eps**2)*hb))
# control: wrong factor must break it
print("control, factor 1/2 instead of 1/4: G out/G in =",1/(2*(sg/eps**2)*hb)/G)
