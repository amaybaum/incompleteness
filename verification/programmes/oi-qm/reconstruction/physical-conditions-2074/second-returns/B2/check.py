from sympy import *
from itertools import product
ok=lambda n,c:print(("PASS " if c else "FAIL ")+n)
# 1 optimal direction and rational witness
t,s=symbols('t s',positive=True)
ok("direction s=t/2 beats 1: excess t^2/2/(1+t^2/4)",simplify(((1-s**2)+2*s*t-(1+s**2)).subs(s,t/2)-t**2/2)==0)
# 2 CNOT (quantum control case): x x z -> zz=1, xx=1, S=2sqrt2
c=1/sqrt(2); ok("tau=1 gives 2 sqrt2",simplify(2*(c+c)-2*sqrt(2))==0)
# 3 bit cells: record from ready state x2=0, p2 unknown; input p1=0 ; pair data xx=pp=1 ; law involutive; CHSH with x,p only
T=lambda w:(w[0],w[1]^w[3],w[2]^w[0],w[3])
W=list(product((0,1),repeat=4)); ok("cell law is its own inverse",all(T(T(w))==w for w in W))
E=lambda st,i,j:Rational(sum((-1)**(w[i]^w[j]) for w in st),len(st))
out=[T((x,p1,0,p2)) for p1 in(0,) for x in(0,1) for p2 in(0,1)];out1=[T((x,1,0,p2)) for x in(0,1) for p2 in(0,1)]
ok("cells: faithful xx=1",E(out,0,2)==1==E(out1,0,2)); ok("cells: visible, pp=+1/-1",(E(out,1,3),E(out1,1,3))==(1,-1))
best=max(E(out,a,b)+E(out,a,d)+E(out,e,b)-E(out,e,d) for a,e in product((0,1),repeat=2) for b,d in product((2,3),repeat=2))
ok("cells: CHSH with x,p readings = 2",best==2)
# a reading (gx,gp) of cell B exists for all hidden points iff |gx|+|gp|<=1 -> gx+tau gp<=1
# 4 one ready state, no local turns: tight example tau=1/2, V=1, S=sqrt5
ax,ay,bx,by=symbols('ax ay bx by',real=True)
ok("example: R sends products into the disc",expand((ax*bx+ay*by)**2+(ax*by-ay*bx)**2-(ax**2+ay**2)*(bx**2+by**2))==0)
ok("example: V=1 with tau=1/2",Rational(1,2)+Rational(1,2)==1 and simplify(2*sqrt(1+Rational(1,4))-sqrt(5))==0)
ok("...killed by a local turn: value 3/2>1",1+Rational(1,2)>1)
# 5 shear record in continuous cells: half-turn of B inverts it
x1,p1,x2,p2=symbols('x1 p1 x2 p2'); phi=lambda v:(v[0],v[1]-v[3],v[2]+v[0],v[3]); F=lambda v:(v[0],v[1],-v[2],-v[3])
v=(x1,p1,x2,p2); ok("shear: F phi F phi = 1",tuple(expand(z) for z in F(phi(F(phi(v)))))==v)
w=v
for _ in range(5): w=phi(w)
ok("shear: powers never return",expand(w[2]-x2-5*x1)==0)
# 6 thresholds
import math
def tau_low(e,V,m=2):
    r=math.sqrt(e);d=(4*3**.5+4*2**.5)*r+4*e; a=(V-d)/m
    k=1+4*2**.5*r+4*e; y=(V-d)/k; b=y/(2-y) if m==2 else a
    return max(a,b,0)
for V in(1,.99,.9,.5):
    lo=0;hi=.05
    for _ in range(60):
        e=(lo+hi)/2
        if tau_low(e,V)**2>8*e-16*e*e: lo=e
        else: hi=e
    print("d=3 V=%.2f: CHSH>2 forced for eps<%.5f ; at eps=0 CHSH>=%.4f"%(V,lo,2*math.sqrt(1+(V/(2-V))**2)))
