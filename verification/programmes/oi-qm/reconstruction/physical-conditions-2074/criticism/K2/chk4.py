import math
from fractions import Fraction as F
# 1 shared-noise world. Effects E_y=(1+F_y)/2, F0=(Z+X)/r2, F1=(Z-X)/r2. x=0 sends Z eigenvectors, x=1 X eigenvectors (1/2 each).
# noise u uniform in [0,1): click "+" at y iff u<P for y=0; y=1: same if P1=P0, else u>=1-P1. Alice knows u: a=b(y=0).
r2=math.sqrt(2); beams={0:[(1,0),(-1,0)],1:[(0,1),(0,-1)]} # (z,x)
P=lambda y,v:(1+(v[0]+(1-2*y)*v[1])/r2)/2
def click(y,v,u):
    p0,p1=P(0,v),P(1,v)
    if y==0 or abs(p0-p1)<1e-12: return 1 if u<P(0 if y==0 else 1,v) else -1
    return 1 if u>=1-p1 else -1
n=100000;S=0;law=0;sil={}
us=[(i+.5)/n for i in range(0,n,50)]
for x in(0,1):
    for y in(0,1):
        e=m=0
        for v in beams[x]:
            q=0
            for u in us: b=click(y,v,u);a=click(0,v,u);e+=a*b;m+=b;q+=b==1
            law=max(law,abs(q/len(us)-P(y,v)))
        e/=2*len(us);m/=2*len(us);sil[x,y]=round(m,3);S+=-e if x==y==1 else e
rho={x:[sum(v[i]*v[j] for v in beams[x]) for i,j in()] for x in(0,1)}
print("shared noise: S",S,"max dev from quadratic law",law,"Bob means",sil,"; beam average (z,x) =",[tuple(sum(v[i] for v in beams[x])/2 for i in(0,1)) for x in(0,1)],"=> every quadratic reading silent")
# 2 K2.23 thresholds
def ok(e,V):
    s=math.sqrt(e);D=(4*math.sqrt(3)+4*r2)*s+4*e;t=(V-D)/2;y=(V-D)/(1+4*r2*s+4*e)
    t=max(t,y/(2-y) if y>0 else 0);return t*t>8*e-16*e*e and t>0
for V in(1,.9,.5):
    e=0
    while ok(e+1e-6,V): e+=1e-6
    print("K2.23 V",V,"eps*",round(e,5))
# 3 K2.24: t=1/2, reading .6z+.6w beats the coin, all CHSH for A={Z,X}, B={z,w,g+,g-} <=2 (complete for 2 settings on one side)
t=F(1,2);g=F(3,5);E={'z':(F(1),F(0)),'w':(F(0),t),'g+':(g,g*t),'g-':(g,-g*t)}
print("K2.24 max CHSH",max(abs(E[i][0]+s*E[j][0])+abs(E[i][1]-s*E[j][1]) for i in E for j in E if i!=j for s in(1,-1)))
# 4 K2.28, K2.29
Pg=lambda k:F(k,3)**4
print("K2.28",Pg(3)-3*Pg(2)+3*Pg(1))
