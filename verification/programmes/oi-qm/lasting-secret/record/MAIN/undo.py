# Own check: a turn that depends on a deciding cell, alternating with an addition back onto that cell (un-deciding). Exact numbers in Q(sqrt2).
from fractions import Fraction as F
# numbers a+b*sqrt2 as pairs; states of two cells |c q>; controlled turn: turn q if c=1; addition c += q
def ad(u,v): return (u[0]+v[0],u[1]+v[1])
def sb(u,v): return (u[0]-v[0],u[1]-v[1])
def hf(u): return (u[1],u[0]/2)         # u/sqrt2
def sq(u): return (u[0]*u[0]+2*u[1]*u[1],2*u[0]*u[1])
O=(F(0),F(0)); s=[O,O,(F(1),F(0)),O]    # c=1, q=0; index 2c+q
for t in range(1,13):
    s[2],s[3]=hf(ad(s[2],s[3])),hf(sb(s[2],s[3])); s[1],s[3]=s[3],s[1]
    p=ad(sq(s[2]),sq(s[3])); print(t,'chance c=1:',p[0],'+',p[1],'*sqrt2 =',round(float(p[0])+2**.5*float(p[1]),4))
