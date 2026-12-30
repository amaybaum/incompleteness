"""Rational checks of the near-neutral return and its saturators."""
from fractions import Fraction as F
from itertools import product

def circle(t):
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def norm2(a):
    return dot(a,a)

def contact(a,b,l,m,r):
    d = [(x-y)/2 for x,y in zip(a,b)]
    u = [(x+y)/2 for x,y in zip(a,b)]
    z = [a[i-2]*b[i-1]-a[i-1]*b[i-2] for i in range(3)]
    f = [l*x+m*y+(1-dot(a,b))*k for x,y,k in zip(d,z,r)]
    for sign in [-1,1]:
        assert sum((x+sign*y)**2 for x,y in zip(u,f))<=1
    return d,f

count=0
for i in range(-50,51):
    root,z=circle(F(i,50))
    l=2*z/(1+z*z)
    m=(1-z*z)/(2*(1+z*z))
    assert l*l+4*m*m==1
    for r in [-1,1]:
        d,f=contact((r*root,0,z),(0,r*root,-z),l,m,(0,0,0))
        assert d[2]==z and 2*f[2]==1+z*z
        count+=1
print("Longitudinal drift, exact saturation cases",count)

# General tangent-budget boundary. Test antipodes and off-axis fixed terms.
count=0
for i,j,k in product(range(-5,6),range(-10,11),range(-6,7)):
    a,c=circle(F(i,5))
    b,d=circle(F(j,9))
    x,y=circle(F(k,4))
    h=(a,c,F(0))
    g=(b*x,b*y,d)
    l=x*a
    m=y*a/2
    R=c*c/4
    r=(R*b*x,R*b*y,R*d)
    assert norm2(h)==norm2(g)==1 and norm2(r)==R*R
    assert l*l+4*m*m+4*R==1
    D,f=contact(h,g,l,m,r)
    # Each coordinate-axis score is also a one-term replacement.
    assert all(2*abs(t)<=1+w*w for w,t in zip(D,f))
    count+=1
print("Budget-saturating calibrations with fixed-axis term",count)
