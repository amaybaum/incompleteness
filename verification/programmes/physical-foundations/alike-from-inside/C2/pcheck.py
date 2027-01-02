"""C2, condition P: exact checks with fractions. A state of a body: (weight, x, z) or (weight, x, y, z); allowed if weight >= length of the arrow."""
from fractions import Fraction as F
from itertools import product
def form(u): return u[0]**2-sum(a*a for a in u[1:])
pts=[(F(1-t*t,1+t*t),F(2*t,1+t*t)) for t in [F(a,b) for a in range(-6,7) for b in range(1,6)]]
def T(v,u):   # partner asked a yes/no question with arrow u -> part of the near spread with average v along X: stretch along X, shrink across
    g={F(3,5):F(4,5),F(4,5):F(3,5),F(0):F(1)}[v]; return (u[0]+v*u[1],v*u[0]+u[1],*[g*a for a in u[2:]])
ok=True
for v in (F(0),F(3,5),F(4,5)):
    g2=1-v*v
    for c,s in pts:
        for c2,s2 in ((F(1),F(0)),(F(3,5),F(4,5)),(F(0),F(1))):
            u=(F(1),c,s*c2,s*s2); ok&= form(T(v,u))==g2*form(u)==0 and T(v,u)[0]>=0
    ok&= T(v,(F(1),F(0),F(0),F(0)))==(1,v,0,0)
    for u in product((F(0),F(1,3),F(-2,7),F(5)),repeat=4): ok&= form(T(v,u))==g2*form(u)
print("1. disc and ball obey P, uneven spreads included: one linear map takes the partner's questions onto the parts of the spread, 'always yes' onto the whole spread, border onto border:",ok)
d=(F(3,5),F(4,5)); e=(F(3,5),F(-4,5))
print("2. fair couple of two such bodies, near X, Z; far directions (3/5, ±4/5): S =",(d[0]+d[1])+(e[0]-e[1]),"=",float(14/5),"; at 45° it is 2√2, the limit for near arrows inside the circle")
print("3. ordinary two-bit body, letters x, z, xz: contains the octahedron, is a tetrahedron, obeys P, and X, Z can be sure together: corners",[(x,z,x*z) for x,z in product((1,-1),repeat=2)])
import itertools
octa=[tuple(s if i==k else 0 for i in range(3)) for k in range(3) for s in (1,-1)]
def det3(a,b,c): return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
flat=0
for five in itertools.combinations(octa,5):
    o=five[0]; v=[tuple(a-b for a,b in zip(p,o)) for p in five[1:]]; flat+=all(det3(*t)==0 for t in itertools.combinations(v,3))
print("4. disc plus a separate point: it would need five of the six sure states in one plane; choices of five that lie in a plane:",flat)
print("5. three bodies, gentle even comparisons: slanted questions demand 64·xxx+36·(xyy+yxy+yyx) ≤ 125; even sign gives",64+36*3,"; odd sign gives",64-36*3)
c=lambda a:{0:F(1),60:F(1,2),120:F(-1,2)}[abs(a)]
print("6. one couple that sorts the even mixtures along 0° and 60°, quantum chances; near 0° and 120°: S =",c(0-0)+c(0-60)-c(120-0)+c(120-60),"; own contents allow 2; for 0° and 90° alone S = 1+0-0+1 = 2")
