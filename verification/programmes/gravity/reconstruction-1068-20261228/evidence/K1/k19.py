# own check: SU(1,1) with Gaussian fractions; a rotation about a boosted time axis = B R B^-1
from fractions import Fraction as Q
import math
class C:
    def __init__(s,a,b=0):s.a=Q(a);s.b=Q(b)
    def __add__(s,o):return C(s.a+o.a,s.b+o.b)
    def __sub__(s,o):return C(s.a-o.a,s.b-o.b)
    def __mul__(s,o):return C(s.a*o.a-s.b*o.b,s.a*o.b+s.b*o.a)
def mm(A,B):return [[A[i][0]*B[0][j]+A[i][1]*B[1][j] for j in(0,1)] for i in(0,1)]
# use GL form to avoid roots: rotation half-angle a with tan a=t: diag(1+it,1-it), det 1+t^2 ; boost with tanh(eta/2)=s: [[1,s],[s,1]], det 1-s^2
R=lambda t:([[C(1,t),C(0)],[C(0),C(1,-t)]],1+t*t)
B=lambda s:([[C(1),C(s)],[C(s),C(1)]],1-s*s)
def kink(t,s):
    r,d=R(t);b,e=B(s);bi,_=B(-s);return mm(mm(b,r),bi),d*e*e
def angle(parts):
    M=[[C(1),C(0)],[C(0),C(1)]];D=Q(1)
    for m,d in parts:M=mm(M,m);D*=d
    T=M[0][0]+M[1][1];assert T.b==0;c2=T.a*T.a/D/4;return c2,2*math.degrees(math.acos(math.copysign(math.sqrt(c2),T.a)))
t1,t2=Q(1,7),Q(1,5)
for nm,s1,s2 in(("moving",Q(1,4),Q(-1,5)),("at rest",Q(0),Q(0)),("both boosted alike",Q(1,4),Q(1,4)),("control: wrong sign of one boost",Q(1,4),Q(1,5))):
    c2,a=angle([kink(t1,s1),kink(t2,s2)]);print(nm,"cos^2(half angle)",c2,"angle %.4f"%a)
r1,r2=2*math.atan(1/7),2*math.atan(1/5);ch=math.cosh(math.atanh(8/17)+math.atanh(5/13));print("special relativity without gravity: sqrt(m1^2+m2^2+2m1m2cosh) = %.4f"%math.degrees(math.sqrt(r1*r1+r2*r2+2*r1*r2*ch)),"cosh",ch)
# whole-number lattice: sixfold turns g=(1/sqrt3)[[3a,b],[3c,3d]], 3ad-bc=1, a+d=1 ; C=-p1.p2
import itertools
E=[]
for a in range(-6,8):
    d=1-a;n=3*a*d-1
    if n==0:continue
    for b in range(-abs(n),abs(n)+1):
        if b and n%b==0:E.append((a,b,n//b,d))
def ax(g): # traceless part times 2 : [[3(a-d),2b],[6c,-3(a-d)]]/sqrt3 ; orientation by sign of c
    a,b,c,d=g;s=1 if c>0 else -1;return [s*3*(a-d),s*2*b,s*6*c]
vals=set()
for g,h in itertools.product(E,E):
    x,y=ax(g),ax(h);dot=-(2*x[0]*y[0]+x[1]*y[2]+x[2]*y[1])  # -tr(XY); normalised by self value
    self_=-(2*x[0]*x[0]+2*x[1]*x[2]);vals.add(Q(dot,self_))
v=sorted(vals)[:8];print("sixfold centres in one arithmetic group: cosh of relative rapidity",[str(q) for q in v],"speeds",[round(math.sqrt(1-1/float(q)**2),3) for q in v])
