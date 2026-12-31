from itertools import product, combinations
from fractions import Fraction as F
import sympy as sp, random
# A quantum side: CNOT record of +-z perfect; undo restores x fully; intermediate state for x is non-product
CN=sp.Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
psi=CN*sp.Matrix([1,0,1,0])/sp.sqrt(2)
print("A det of pair field after recording x:",psi[0]*psi[3]-psi[1]*psi[2],"undo exact:",CN*CN==sp.eye(4))
# B toy cells: law (x1,p1,x2,p2)->(x1,p1+p2,x2+x1,p2); system p1=0 known, device x2=0 known
law=lambda s:(s[0],s[1]^s[3],s[2]^s[0],s[3])
allst=list(product((0,1),repeat=4))
print("B bijective",len(set(map(law,allst)))==16,"own inverse",all(law(law(s))==s for s in allst))
sup={law((x,0,0,p)) for x in(0,1) for p in(0,1)}
cells=list(product((0,1),repeat=2)); pairs=list(combinations(cells,2))
print("  records agree",all(s[0]==s[2] for s in sup),"preparable product blocks (2x2) inside the support:",sum(all(a+b in sup for a in A for b in B) for A in pairs for B in pairs))
# C joint junction on (00),(11) applied to product field (1,1)x(1,1): 3-4-5 rotation
c,s=F(3,5),F(4,5); a,b,cc,d=map(F,(1,1,1,1)); a2,d2=c*a-s*d,s*a+c*d
print("C det before",a*d-b*cc,"after",a2*d2-b*cc)
# D pointwise bound |R-h|<=2sqrt2 sqrt(w)+2w for random multi-affine R in [-1,1] (evidence only, floating point)
import math; random.seed(2); bad=0; worst=0
def u():
    v=[random.gauss(0,1) for _ in range(3)]; r=math.sqrt(sum(x*x for x in v)); return [x/r for x in v]
def near(t):
    v=[random.gauss(0,t) for _ in range(2)]+[1.]; r=math.sqrt(sum(x*x for x in v)); g=random.choice((1,-1)); return [g*x/r for x in v],g
dot=lambda p,q:sum(x*y for x,y in zip(p,q))
for _ in range(20000):
    m,n=u(),u(); al=random.random(); m2=u()
    R=lambda A,B:al*dot(m,A)*dot(n,B)+(1-al)*dot(m2,A)
    t=random.choice((.1,.5,2)); A,g=near(t);B,_=near(t)
    z=[0,0,1.];y=[0,0,-1.];p,q=R(z,z),R(y,y); h=(p+q)/2+A[2]*(p-q)/2; w=1-A[2]*B[2]
    worst=max(worst,abs(R(A,B)-h)/(2*math.sqrt(2*w)+2*w))
print("D largest ratio to bound",round(worst,3))
# E numbers
V=.99
print("E n needed for V=.99, k=1,10:",[math.ceil(math.pi/math.atan(-math.log(V)/(2*math.pi*k))) for k in(1,10)],
 "eps below which V=.99 is impossible when divided:",round(((-(2+4*2**.5)+math.sqrt((2+4*2**.5)**2+32*V))/16)**2,5))
