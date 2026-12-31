"""Small exact controls of selection, reversal and residual records."""
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise RuntimeError("Checks require assertions")

def mix(points, p):
    return sum(m*p(x) for m,x in points)/sum(m for m,_ in points)

def uniform(t):
    return (1-t)/2

def blocks(t):
    # Sum of two independent uniform [-1,1] projections, divided by two.
    return (1-t)**2/2 if t>=0 else 1-(1+t)**2/2

for c in (uniform,blocks):
    for x in (F(j,64) for j in range(-64,65)):
        assert c(x)+c(-x)==1 and 0<=c(x)<=1

tri=[(1,F(1)),(1,F(-1,2)),(1,F(-1,2))]
rev=[(1,-x) for length,x in tri]
assert mix(tri,uniform)==mix(rev,uniform)==F(1,2)
assert mix(tri,blocks)-mix(rev,blocks)==F(1,6)
print("Three-leg reversal TV, sphere and summed blocks",0,F(1,6))

# Use rational right triangles in a meridian. Compare both traversal laws.
def tv(x,y):
    return sum(abs(a-b) for a,b in zip(x,y))/2

def leak(x,y,w):
    p=uniform(x)
    plus=min(p/2,max(-p/2,w*y))
    return [p/2+plus,p/2-plus,(1-p)/2,(1-p)/2]

def triangle(x,y,w):
    # (x,y), (-x,0), (0,-y)
    a=leak(x,y,w)
    b=leak(F(-1 if x>0 else 1),F(0),w)
    c=leak(F(0),F(-1 if y>0 else 1),w)
    return [(i+abs(x)*j+abs(y)*k)/(1+abs(x)+abs(y)) for i,j,k in zip(a,b,c)]

counts=0
for n in (4,8,16,32):
    w=F(1,n)
    assert tv(leak(F(0),F(1),w),leak(F(0),F(-1),w))==2*w
    high=0
    for j,s in product(range(65),(-1,1)):
        t=F(j,64)
        x=s*(1-t*t)/(1+t*t)
        y=2*t/(1+t*t)
        assert x*x+y*y==1
        assert sum(leak(x,y,w))==1 and min(leak(x,y,w))>=0
        e=tv(triangle(x,y,w),triangle(-x,-y,w))
        assert e<=4*w*w
        high=max(high,e)
        counts+=1
    assert high>0
print("Record triangle comparisons",counts)
